#include "jit.h"
#include <linux/perf_event.h>

#define BASE 0x20000000UL
#define RSZ (8UL << 20)
#define TAILS 0x0
#define SITES 0x10000
#define EVB (2UL << 20)
#define SLB (4UL << 20)
#define SLED_N (256 * 1024 / 4)
#define FOFF 0xA000

static chain_t EV;
static uint64_t TS[1 << 16];

static void sled_build(void) {
  for (long i = 0; i < SLED_N; i++) put32(SLB + 4 * i, enc_nop());
  put32(SLB + 4L * SLED_N, enc_ret());
}
static void sled_run(void) { ((void (*)(void))(B + SLB))(); }
static void ev_build(int n, int stride) {
  memset(&EV, 0, sizeof EV);
  EV.n = n; EV.sites = malloc(sizeof(long) * n);
  for (int i = 0; i < n; i++) EV.sites[i] = EVB + 0x10000 + (long)i * stride;
  EV.entry = EVB + 0x100; EV.tail = EVB + 0x200; EV.type = 'j';
  chain_build(&EV);
}
static void ev_run(void) { chain_run(&EV, 2, TS + 60000); }

static long TAILPOS = 0x7a5c;
static chain_t C;
static long SB[16384];
static char KB[16384];
static long NB[16384];
static int built = 0;
// begin a new chain: clears old one; caller fills SB/KB/NB then calls fin()
static void beginc(void) { if (built) chain_clear(&C); built = 0; memset(&C, 0, sizeof C); }
static void fin(int n, int usekinds, int usend, int pad, int notime) {
  C.n = n; C.sites = SB; C.type = 'j'; C.pad = pad; C.kinds = usekinds ? KB : NULL; C.nd = usend ? NB : NULL;
  C.notime = notime; C.entry = TAILS + 0x3a40; C.tail = TAILPOS;
  chain_build(&C); built = 1; flush_all();
}
static void mk(int n, long base, long stride) { beginc(); for (int i = 0; i < n; i++) SB[i] = base + i * stride; fin(n, 0, 0, 0, 0); }

static double steady(int passes, int reps) {
  double best = 1e18; static uint64_t d[8192];
  for (int r = 0; r < reps; r++) {
    chain_run(&C, passes, TS);
    int m = 0;
    for (int i = passes / 4; i < passes; i++) d[m++] = TS[i + 1] - TS[i];
    double md = (double)quant(d, m, 0.5);
    if (md < best) best = md;
  }
  return best;
}
static double steady_ev(void) { ev_run(); return steady(400, 3); }

static inline uint32_t enc_r(int f7, int rs2, int rs1, int f3, int rd) { return (f7 << 25) | (rs2 << 20) | (rs1 << 15) | (f3 << 12) | (rd << 7) | 0x33; }



static long long pc_run(int type, uint64_t cfg, int passes) {
  struct perf_event_attr a; memset(&a, 0, sizeof a);
  a.size = sizeof a; a.type = type; a.config = cfg; a.disabled = 1; a.exclude_kernel = 1; a.exclude_hv = 1;
  int fd = syscall(__NR_perf_event_open, &a, 0, -1, -1, 0);
  if (fd < 0) return -1;
  chain_run(&C, 50, TS);
  ioctl(fd, PERF_EVENT_IOC_RESET, 0); ioctl(fd, PERF_EVENT_IOC_ENABLE, 0);
  chain_run(&C, passes, TS);
  ioctl(fd, PERF_EVENT_IOC_DISABLE, 0);
  long long v = 0; if (read(fd, &v, 8) != 8) v = -1; close(fd); return v;
}
// build K sites over P pages; grouped (il=0) or interleaved (il=1); page j base = SITES + pagebase[j]
static long PB[64];
static void mkpages(int K, int P, int il, int tailin) {
  beginc();
  int per = (K + P - 1) / P;
  for (int i = 0; i < K; i++) {
    int j = il ? (i % P) : (i / per), w = il ? (i / P) : (i % per);
    SB[i] = SITES + PB[j] + w * 32 + (j % 8) * 4;
  }
  TAILPOS = tailin ? SITES + PB[0] + 0xa5c : 0x7a5c;
  fin(K, 0, 0, 0, 0);
}

int main(int argc, char **argv) {
  setvbuf(stdout, NULL, _IOLBF, 0);
  pin(argc > 1 ? atoi(argv[1]) : 2);
  region_init(BASE, RSZ);
  sled_build(); ev_build(8192, 4); flush_all();
  const char *mode = argc > 2 ? argv[2] : "all";
#define M(x) (!strcmp(mode, x) || !strcmp(mode, "all"))
  { char h[128]; gethostname(h, sizeof h); printf("INFO host=%s\n", h); }
  if (M("ft")) {
    // P contiguous pages; per page: jal@0 -> @0xff8 (same page); @0xff8: jal->next page@0 (J2) or 2 nops falling through (FT)
    for (int v = 0; v < 2; v++) {
      printf("FT %s:", v ? "fallthrough-crossing (same-page jumps only + 1 back jump)" : "jump-crossing (same-page jal + cross-page jal per page)    ");
      for (int P = 1; P <= 16; P++) {
        beginc(); int n = 0;
        for (int j = 0; j < P; j++) {
          SB[n] = SITES + j * 4096L; KB[n++] = 'j';
          SB[n] = SITES + j * 4096L + 0xff8; KB[n++] = (v && j < P - 1) ? 'f' : 'j';
        }
        TAILPOS = SITES + 0x800;
        fin(n, 1, 0, 0, 0);
        printf(" P%d=%.0f", P, steady_ev());
      }
      printf("\n");
    }
    TAILPOS = 0x7a5c;
  }
  if (M("pairs")) {
    for (int v = 0; v < 2; v++) {
      printf("PAIRS K=32 %s:", v ? "pairs (a->b same page, b->next cross)" : "all-cross interleaved              ");
      for (int P = 1; P <= 8; P++) {
        beginc();
        for (int i = 0; i < 32; i++) {
          if (v) { int pr = i / 2, j = pr % P, w = pr / P; SB[i] = SITES + j * 4096L + w * 64 + (i & 1) * 32; }
          else { int j = i % P, w = i / P; SB[i] = SITES + j * 4096L + w * 64; }
        }
        TAILPOS = SITES + 0xa5c;
        fin(32, 0, 0, 0, 0);
        printf(" P%d=%.0f", P, steady_ev());
      }
      printf("\n");
    }
    TAILPOS = 0x7a5c;
  }
  if (M("stale")) {
    int pts[] = {1, 2, 3, 4, 5, 6, 8, 12, 16, 24, 32, 48, 64, 96, 128, 256, 512, 1024, 1999};
    struct { char k; int K; int pad; } cf[] = {{'j', 8, 0}, {'j', 32, 0}, {'j', 64, 0}, {'b', 8, 0}, {'b', 32, 0}, {'b', 64, 0}, {'b', 32, 128}, {'j', 32, 128}};
    for (int c = 0; c < 8; c++)
      for (int ev = 0; ev < 2; ev++) {
        static uint64_t pv[19][16]; int R = 11;
        for (int r = 0; r < R; r++) {
          beginc(); for (int i = 0; i < cf[c].K; i++) { SB[i] = SITES + 0x40000 + i * 64; KB[i] = cf[c].k; } fin(cf[c].K, 1, 0, cf[c].pad, 0);
          chain_run(&C, 50, TS);
          beginc(); for (int i = 0; i < cf[c].K; i++) { SB[i] = SITES + 0x40000 + (cf[c].K - 1 - i) * 64; KB[i] = cf[c].k; } fin(cf[c].K, 1, 0, cf[c].pad, 0);
          if (ev) ev_run();
          chain_run(&C, 2000, TS);
          for (int q = 0; q < 19; q++) pv[q][r] = TS[pts[q]] - TS[pts[q] - 1];
        }
        printf("STALE %c K=%d pad=%d %s pass:", cf[c].k, cf[c].K, cf[c].pad, ev ? "evicted " : "no-evict");
        for (int q = 0; q < 19; q++) printf(" %d:%lu", pts[q], (unsigned long)quant(pv[q], R, .5));
        printf("\n");
      }
  }
  printf("done\n");
  return 0;
}
