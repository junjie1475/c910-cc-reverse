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
  const char *mode = argc > 2 ? argv[2] : "all";
#define M(x) (!strcmp(mode, x) || !strcmp(mode, "all"))
  { char h[128]; gethostname(h, sizeof h); printf("INFO host=%s\n", h); }
  if (M("sig")) {
    int ks[] = {8, 16, 32};
    for (int i = 0; i < 3; i++) { mk(ks[i], SITES, 64); printf("SIG S=64 K=%d steady=%.0f\n", ks[i], steady_ev()); }
  }
  if (M("ways")) {
    // P pages, same offsets (M=32 at stride 64 => offsets 0..0x7c0), tail in page 0 at 0xa5c (or separate)
    for (int ti = 1; ti >= 0; ti--) {
      printf("WAYS same-offset sites, 32/page stride 64, tail %s:", ti ? "inPage0" : "separate");
      for (int P = 1; P <= 6; P++) {
        beginc(); int n = 0;
        for (int j = 0; j < P; j++) for (int m = 0; m < 32; m++) SB[n++] = SITES + j * 4096L + m * 64;
        TAILPOS = ti ? SITES + 0xa5c : 0x7a5c; fin(n, 0, 0, 0, 0);
        double s = steady_ev();
        printf(" P%d=%.0f(%.2f/j)", P, s, s / n);
      }
      printf("\n");
    }
    printf("WAYS same as above but per-page offset skew +j*4 (different sets):");
    for (int P = 1; P <= 6; P++) {
      beginc(); int n = 0;
      for (int j = 0; j < P; j++) for (int m = 0; m < 32; m++) SB[n++] = SITES + j * 4096L + m * 64 + j * 4;
      TAILPOS = SITES + 0xa5c; fin(n, 0, 0, 0, 0);
      double s = steady_ev(); printf(" P%d=%.0f(%.2f/j)", P, s, s / n);
    }
    printf("\n");
    TAILPOS = 0x7a5c;
  }
  if (M("tog3")) {
    // 3 site pages, M=8 sites/page; page2 offsets toggled by 2^b; tail separate (page 7)
    for (int np = 3; np <= 4; np++) {
      printf("TOG%d pages, M=8/page, last page(s) offset +2^b:", np);
      for (int b = 0; b <= 11; b++) {
        long S0 = (b >= 1 && b <= 8) ? (2L << b) : 64;
        beginc(); int n = 0;
        for (int j = 0; j < np; j++) for (int m = 0; m < 8; m++) SB[n++] = SITES + j * 4096L + m * S0 + ((b && j >= 2) ? (1L << b) : 0);
        TAILPOS = 0x7a5c; fin(n, 0, 0, 0, 0);
        printf(" b%d=%.0f", b, steady_ev());
      }
      printf("   (b0 = no toggle)\n");
    }
    // reference: 2 pages only, same layouts
    printf("TOG ref 2 pages M=8:");
    for (int b = 1; b <= 11; b++) { long S0 = (b <= 8) ? (2L << b) : 64; beginc(); int n = 0; for (int j = 0; j < 2; j++) for (int m = 0; m < 8; m++) SB[n++] = SITES + j * 4096L + m * S0; fin(n, 0, 0, 0, 0); printf(" S0=%ld:%.0f", S0, steady_ev()); }
    printf("\n");
  }
  if (M("repl")) {
    beginc();
    xbuild(32, 64, 1);
    const char *nm[] = {"ref: A20 | probe A (warm)", "ref: EV | probe A (cold)", "A20 B20 | C pass1", "A20 B20 C1 | C pass2", "A20 B20 C30 | C pass31",
                        "A20 B20 C30 | probe A", "A20 B20 C30 | probe B", "(A1 B1)x20 C30 | probe A", "(A1 B1)x20 C30 | probe B",
                        "A20 B20 C1 | probe A", "A20 B20 C1 | probe B", "A20 C20 | probe B", "A20 B1 | probe A", "A20 B1 | probe B (B pass2)"};
    for (int s = 0; s < 14; s++) {
      static uint64_t v[128]; int R = 61;
      for (int r = 0; r < R; r++) {
        ev_run();
        uint64_t x = 0;
        switch (s) {
          case 0: runx(0, 20); x = probe(0); break;
          case 1: x = probe(0); break;
          case 2: runx(0, 20); runx(1, 20); x = probe(2); break;
          case 3: runx(0, 20); runx(1, 20); runx(2, 1); x = probe(2); break;
          case 4: runx(0, 20); runx(1, 20); runx(2, 30); x = probe(2); break;
          case 5: runx(0, 20); runx(1, 20); runx(2, 30); x = probe(0); break;
          case 6: runx(0, 20); runx(1, 20); runx(2, 30); x = probe(1); break;
          case 7: for (int i = 0; i < 20; i++) { runx(0, 1); runx(1, 1); } runx(2, 30); x = probe(0); break;
          case 8: for (int i = 0; i < 20; i++) { runx(0, 1); runx(1, 1); } runx(2, 30); x = probe(1); break;
          case 9: runx(0, 20); runx(1, 20); runx(2, 1); x = probe(0); break;
          case 10: runx(0, 20); runx(1, 20); runx(2, 1); x = probe(1); break;
          case 11: runx(0, 20); runx(2, 20); x = probe(1); break;
          case 12: runx(0, 20); runx(1, 1); x = probe(0); break;
          case 13: runx(0, 20); runx(1, 1); x = probe(1); break;
        }
        v[r] = x;
      }
      printf("REPL %-28s: %lu [%lu-%lu]\n", nm[s], (unsigned long)quant(v, R, .5), (unsigned long)quant(v, R, .25), (unsigned long)quant(v, R, .75));
    }
    // control: different sets (skewed) so A,B,C do not conflict
    xbuild(32, 64, 0);
    { static uint64_t v[128]; for (int r = 0; r < 61; r++) { ev_run(); runx(0, 20); runx(1, 20); runx(2, 30); v[r] = probe(0); }
      printf("REPL ctl skewed sets: A20 B20 C30 | probe A: %lu\n", (unsigned long)quant(v, 61, .5)); }
    for (int j = 0; j < 3; j++) chain_clear(&X[j]);
    flush_all();
  }
  if (M("stale2")) {
    const char *pk[] = {"none", "4 nop", "1 rdcycle extra", "3 rdcycle extra", "1 fence", "4 div"};
    int pads[] = {0, 4, 1, 3, 1, 4}, kinds[] = {0, 0, 2, 2, 3, 1};
    for (int c = 0; c < 6; c++) {
      static uint64_t pv[48][16]; int R = 9;
      for (int r = 0; r < R; r++) {
        beginc(); for (int i = 0; i < 32; i++) SB[i] = SITES + 0x40000 + i * 64; fin(32, 0, 0, pads[c], 0); C.padkind = kinds[c]; chain_build(&C); flush_all();
        chain_run(&C, 50, TS);
        beginc(); for (int i = 0; i < 32; i++) SB[i] = SITES + 0x40000 + (31 - i) * 64; C.padkind = kinds[c]; fin(32, 0, 0, pads[c], 0);
        // fin builds with padkind 0; rebuild with the kind
        C.padkind = kinds[c]; chain_build(&C); flush_all();
        chain_run(&C, 48, TS);
        for (int q = 0; q < 47; q++) pv[q][r] = TS[q + 1] - TS[q];
      }
      printf("STALE2 pad=%-16s passes1..47:", pk[c]);
      for (int q = 0; q < 47; q++) printf(" %lu", (unsigned long)quant(pv[q], R, .5));
      printf("\n");
    }
    // untimed loop, external timing T(N)
    printf("STALE2 untimed-loop marginal T(N)-T(N-1), stale vs evicted:\n");
    for (int ev = 0; ev < 2; ev++) {
      uint64_t prev = 0; printf("  %s:", ev ? "evicted" : "stale  ");
      for (int N = 1; N <= 40; N++) {
        static uint64_t d[16];
        for (int r = 0; r < 9; r++) {
          beginc(); for (int i = 0; i < 32; i++) SB[i] = SITES + 0x40000 + i * 64; fin(32, 0, 0, 0, 1);
          chain_run(&C, 50, TS);
          beginc(); for (int i = 0; i < 32; i++) SB[i] = SITES + 0x40000 + (31 - i) * 64; fin(32, 0, 0, 0, 1);
          if (ev) ev_run();
          uint64_t t0 = rdcyc(); chain_run(&C, N, TS); d[r] = rdcyc() - t0;
        }
        uint64_t T = quant(d, 9, .5); printf(" %ld", (long)(T - prev)); prev = T;
      }
      printf("\n");
    }
    // fence.i effect on BTB
    beginc(); for (int i = 0; i < 32; i++) SB[i] = SITES + 0x40000 + i * 64; fin(32, 0, 0, 0, 0);
    put32(RSZ - 256, 0x0000100f); put32(RSZ - 252, enc_ret()); flush_all();
    for (int c = 0; c < 3; c++) {
      static uint64_t p1[64], p2[64];
      for (int r = 0; r < 41; r++) {
        chain_run(&C, 20, TS);
        if (c == 1) ((void (*)(void))(B + RSZ - 256))();
        if (c == 2) ev_run();
        chain_run(&C, 3, TS); p1[r] = TS[1] - TS[0]; p2[r] = TS[2] - TS[1];
      }
      printf("FENCEI %s: pass1=%lu pass2=%lu\n", c == 0 ? "warm (no-op)" : c == 1 ? "after fence.i" : "after BTB evict", (unsigned long)quant(p1, 41, .5), (unsigned long)quant(p2, 41, .5));
    }
  }
  printf("done\n");
  return 0;
}
