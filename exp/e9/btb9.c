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


static chain_t X[3]; static long XS[3][64];
static void xbuild(int n, long stride, int samepos) {
  for (int j = 0; j < 3; j++) {
    memset(&X[j], 0, sizeof X[j]);
    for (int i = 0; i < n; i++) XS[j][i] = SITES + 0x20000 + j * 4096L + i * stride + (samepos ? 0 : j * 4);
    X[j].n = n; X[j].sites = XS[j]; X[j].type = 'j'; X[j].entry = 0x3a40 + j * 0x40; X[j].tail = 0x7a5c + j * 0x100;
    chain_build(&X[j]);
  }
  flush_all();
}
static uint64_t probe(int j) { chain_run(&X[j], 1, TS); return TS[1] - TS[0]; }
static void runx(int j, int n) { chain_run(&X[j], n, TS); }



int main(int argc, char **argv) {
  setvbuf(stdout, NULL, _IOLBF, 0);
  pin(argc > 1 ? atoi(argv[1]) : 2);
  region_init(BASE, RSZ);
  sled_build(); ev_build(8192, 4); flush_all();
  { char h[128]; gethostname(h, sizeof h); printf("INFO host=%s\n", h); }
  chain_t A; static long as[32]; memset(&A, 0, sizeof A);
  for (int i = 0; i < 32; i++) as[i] = SITES + 0x40000 + i * 64;
  A.n = 32; A.sites = as; A.type = 'j'; A.entry = 0x3b40; A.tail = 0x7d5c;
  long ds[] = {1L << 12, 1L << 13, 1L << 14, 1L << 15, (1L << 13) + (1L << 14), 1L << 16, 1L << 18};
  const char *dn[] = {"2^12", "2^13", "2^14", "2^15", "2^13+2^14", "2^16", "2^18"};
  for (int order = 0; order < 2; order++)
    for (int di = 0; di < 7; di++) {
      beginc(); for (int i = 0; i < 32; i++) SB[i] = SITES + 0x40000 + ds[di] + (order ? (31 - i) : i) * 64; fin(32, 0, 0, 0, 0);
      chain_build(&A); flush_all();
      static uint64_t pv[40][16], pa[16]; int R = 9;
      for (int r = 0; r < R; r++) {
        ev_run(); chain_run(&A, 20, TS); chain_run(&C, 40, TS);
        for (int q = 0; q < 40; q++) pv[q][r] = TS[q + 1] - TS[q];
        chain_run(&A, 1, TS); pa[r] = TS[1] - TS[0];
      }
      printf("TAKE C=A+%-9s %s: C passes1..40:", dn[di], order ? "reversed order" : "same rel.tgts ");
      for (int q = 0; q < 40; q++) printf(" %lu", (unsigned long)quant(pv[q], R, .5));
      printf(" | then probe A=%lu\n", (unsigned long)quant(pa, R, .5));
      chain_clear(&A);
    }
  // signature: same-address stale (reverse rewrite) K=32
  {
    static uint64_t pv[40][16]; int R = 9;
    for (int r = 0; r < R; r++) {
      beginc(); for (int i = 0; i < 32; i++) SB[i] = SITES + 0x40000 + i * 64; fin(32, 0, 0, 0, 0); chain_run(&C, 50, TS);
      beginc(); for (int i = 0; i < 32; i++) SB[i] = SITES + 0x40000 + (31 - i) * 64; fin(32, 0, 0, 0, 0);
      chain_run(&C, 40, TS); for (int q = 0; q < 40; q++) pv[q][r] = TS[q + 1] - TS[q];
    }
    printf("SIGSTALE same-address reverse rewrite passes1..40:");
    for (int q = 0; q < 40; q++) printf(" %lu", (unsigned long)quant(pv[q], R, .5));
    printf("\n");
  }
  printf("done\n");
  return 0;
}
