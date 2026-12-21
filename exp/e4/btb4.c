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
static long SB[4096];
static char KB[4096];
static long NB[4096];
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
  if (M("perf")) {
    struct { int K; long S; } cf[] = {{32, 64}, {2048, 4}, {3072, 4}, {4096, 4}, {8192, 4}, {3, 4096}, {8, 4096}, {8, 4160}, {8, 64}};
    for (int c = 0; c < 9; c++) {
      mk(cf[c].K, SITES, cf[c].S);
      int passes = cf[c].K >= 2048 ? 20 : 400;
      ev_run();
      printf("PERF K=%d S=%ld steady=%.1f per pass:", cf[c].K, cf[c].S, steady(passes, 3));
      printf(" brmiss=%.2f", pc_run(PERF_TYPE_HARDWARE, 5, passes) / (double)passes);
      for (int e = 2; e <= 0x1c; e++) printf(" r%x=%.2f", e, pc_run(PERF_TYPE_RAW, e, passes) / (double)passes);
      printf("\n");
    }
  }
  if (M("pages")) {
    int Ps[] = {1, 2, 3, 4, 5, 6, 8, 16};
    long pgs[] = {4096, 0x9000};
    for (int K = 16; K <= 64; K *= 4)
      for (int pg = 0; pg < 2; pg++)
        for (int il = 0; il < 2; il++)
          for (int ti = 1; ti >= 0; ti--) {
            printf("PAGES K=%d pagestride=0x%lx %s tail%s:", K, pgs[pg], il ? "interleaved" : "grouped    ", ti ? "InPage0" : "Separate");
            for (int pi = 0; pi < 8; pi++) {
              if (Ps[pi] > K) continue;
              for (int j = 0; j < Ps[pi]; j++) PB[j] = j * pgs[pg];
              mkpages(K, Ps[pi], il, ti);
              printf(" P%d=%.0f", Ps[pi], steady_ev());
            }
            printf("\n");
          }
    // which page-number bits: P pages at 0, d, 2d, 3d with d = 2^b
    for (int P = 2; P <= 4; P++) {
      printf("PAGEBITS K=16 P=%d grouped tailInPage0, page spacing 2^b:", P);
      for (int b = 12; b <= 18; b++) {
        if ((long)(P - 1) << b > 900000) continue;
        for (int j = 0; j < P; j++) PB[j] = (long)j << b;
        mkpages(16, P, 0, 1);
        printf(" b%d=%.0f", b, steady_ev());
      }
      printf("\n");
    }
    TAILPOS = 0x7a5c;
  }
  if (M("upd")) {
    // stale target for conditional (beq) chain, and phantom branch (jal replaced by nop, jal moved to +4)
    for (int test = 0; test < 2; test++)
      for (int cond = 0; cond < 3; cond++) {
        int K = 32, R = 21; static uint64_t pv[8][32], sv[32];
        for (int r = 0; r < R; r++) {
          beginc(); for (int i = 0; i < K; i++) { SB[i] = SITES + 0x40000 + i * 64; KB[i] = test == 0 ? 'b' : 'j'; } fin(K, 1, 0, 0, 0);
          chain_run(&C, 50, TS);
          beginc();
          for (int i = 0; i < K; i++) {
            if (test == 0) { SB[i] = SITES + 0x40000 + (cond == 2 ? i : (K - 1 - i)) * 64; KB[i] = 'b'; NB[i] = 0; }
            else { SB[i] = SITES + 0x40000 + i * 64; KB[i] = cond == 2 ? 'j' : 'o'; NB[i] = 4; }
          }
          fin(K, 1, 1, 0, 0);
          if (cond == 1) ev_run();
          chain_run(&C, 1000, TS);
          for (int i = 0; i < 8; i++) pv[i][r] = TS[i + 1] - TS[i];
          static uint64_t d[1000]; for (int i = 0; i < 500; i++) d[i] = TS[501 + i] - TS[500 + i];
          sv[r] = quant(d, 500, .5);
        }
        printf("UPD %s %s: passes", test == 0 ? "beq-chain stale target" : "phantom (jal->nop;jal@+4)",
               cond == 0 ? "rewrite, no evict" : cond == 1 ? "rewrite + BTB evict" : "control same code");
        for (int i = 0; i < 8; i++) printf(" %4lu", (unsigned long)quant(pv[i], R, .5));
        printf("  steady=%lu [min %lu max %lu]\n", (unsigned long)quant(sv, R, .5), (unsigned long)quant(sv, R, 0), (unsigned long)quant(sv, R, 1));
      }
  }
  if (M("latpad")) {
    int pads[] = {0, 8, 12, 16, 20, 24, 28, 32, 40, 48};
    for (int pi = 0; pi < 10; pi++) {
      beginc(); SB[0] = SITES + 0x60000; fin(1, 0, 0, pads[pi], 1);
      uint64_t T[2][8];
      for (int cold = 1; cold >= 0; cold--)
        for (int N = 1; N <= 7; N++) {
          static uint64_t d[1024];
          for (int r = 0; r < 801; r++) {
            if (cold) ev_run(); else chain_run(&C, 40, TS);
            uint64_t t0 = rdcyc(); chain_run(&C, N, TS); uint64_t t1 = rdcyc(); d[r] = t1 - t0;
          }
          T[cold][N] = quant(d, 801, .5);
        }
      printf("LATPAD K=1 pad=%2d warm:", pads[pi]);
      for (int N = 1; N <= 7; N++) printf(" %lu", (unsigned long)T[0][N]);
      printf("  cold-warm:");
      for (int N = 1; N <= 7; N++) printf(" %ld", (long)(T[1][N] - T[0][N]));
      printf("\n");
    }
  }
  printf("done\n");
  return 0;
}
