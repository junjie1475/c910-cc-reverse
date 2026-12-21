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
  if (M("repl")) {
    beginc(); xbuild(32, 64, 1);
    // R1: C pass curve with both ways full (A20 B20) vs one way free (A20)
    for (int v = 0; v < 2; v++) {
      static uint64_t pv[40][64]; int R = 41;
      for (int r = 0; r < R; r++) { ev_run(); runx(0, 20); if (!v) runx(1, 20); chain_run(&X[2], 40, TS); for (int q = 0; q < 40; q++) pv[q][r] = TS[q + 1] - TS[q]; }
      printf("R1 %s C passes 1..40:", v ? "A20      " : "A20 B20  ");
      for (int q = 0; q < 40; q++) printf(" %lu", (unsigned long)quant(pv[q], R, .5));
      printf("\n");
    }
    // R1b: per-rep detail of pass at which C becomes all-hit (A20 B20)
    printf("R1b per-rep C passes (A20 B20), first 16 passes, 6 reps:\n");
    for (int r = 0; r < 6; r++) { ev_run(); runx(0, 20); runx(1, 20); chain_run(&X[2], 16, TS); printf("  "); for (int q = 0; q < 16; q++) printf(" %lu", (unsigned long)(TS[q + 1] - TS[q])); printf("\n"); }
    // R2: victim choice
    const char *nm[] = {"A20 B20 A5 C40 | probe A", "A20 B20 A5 C40 | probe B", "B20 A20 C40 | probe A", "B20 A20 C40 | probe B",
                        "A20 B20 (A1)x1 C40 | probe A", "A20 B20 (A1)x1 C40 | probe B", "A1 B1 A30 C40 | probe A", "A1 B1 A30 C40 | probe B",
                        "(C1 A1 B1)x20 | probe C", "(C1 A1 B1)x20 | probe A", "(C1 A1 B1)x20 | probe B", "(C2 A1 B1)x20 | probe C",
                        "A20 B20 C2 | probe A", "A20 B20 C3 | probe A", "A20 B20 C4 | probe A", "A20 B20 C6 | probe A", "A20 B20 C8 | probe A", "A20 B20 C12 | probe A", "A20 B20 C16 | probe A",
                        "A20 B20 C3 | probe B", "A20 B20 C8 | probe B"};
    int N = sizeof nm / sizeof *nm;
    for (int s = 0; s < N; s++) {
      static uint64_t v[128]; int R = 41;
      for (int r = 0; r < R; r++) {
        ev_run(); uint64_t x = 0;
        switch (s) {
          case 0: case 1: runx(0, 20); runx(1, 20); runx(0, 5); runx(2, 40); x = probe(s == 0 ? 0 : 1); break;
          case 2: case 3: runx(1, 20); runx(0, 20); runx(2, 40); x = probe(s == 2 ? 0 : 1); break;
          case 4: case 5: runx(0, 20); runx(1, 20); runx(0, 1); runx(2, 40); x = probe(s == 4 ? 0 : 1); break;
          case 6: case 7: runx(0, 1); runx(1, 1); runx(0, 30); runx(2, 40); x = probe(s == 6 ? 0 : 1); break;
          case 8: case 9: case 10: for (int i = 0; i < 20; i++) { runx(2, 1); runx(0, 1); runx(1, 1); } x = probe(s == 8 ? 2 : s == 9 ? 0 : 1); break;
          case 11: for (int i = 0; i < 20; i++) { runx(2, 2); runx(0, 1); runx(1, 1); } x = probe(2); break;
          default: {
            int ks[] = {2, 3, 4, 6, 8, 12, 16, 3, 8}; int k = ks[s - 12];
            runx(0, 20); runx(1, 20); runx(2, k); x = probe(s >= 19 ? 1 : 0);
          }
        }
        v[r] = x;
      }
      printf("R2 %-30s: %lu [%lu-%lu]\n", nm[s], (unsigned long)quant(v, R, .5), (unsigned long)quant(v, R, .25), (unsigned long)quant(v, R, .75));
    }
    printf("R2 refs: warm probe ~88, all-miss probe ~150 (from e6)\n");
    for (int j = 0; j < 3; j++) chain_clear(&X[j]);
    flush_all();
  }
  if (M("trig")) {
    const char *pk[] = {"none", "1 NT bne", "2 NT bne", "4 NT bne", "1 taken beq+4", "2 taken beq+4", "1 jal+4", "2 jal+4"};
    int pads[] = {0, 1, 2, 4, 1, 2, 1, 2}, kinds[] = {0, 4, 4, 4, 5, 5, 6, 6};
    for (int c = 0; c < 8; c++) {
      static uint64_t pv[48][16]; int R = 9;
      for (int r = 0; r < R; r++) {
        beginc(); for (int i = 0; i < 32; i++) SB[i] = SITES + 0x40000 + i * 64; fin(32, 0, 0, pads[c], 0); C.padkind = kinds[c]; chain_build(&C); flush_all();
        chain_run(&C, 50, TS);
        beginc(); for (int i = 0; i < 32; i++) SB[i] = SITES + 0x40000 + (31 - i) * 64; fin(32, 0, 0, pads[c], 0); C.padkind = kinds[c]; chain_build(&C); flush_all();
        chain_run(&C, 40, TS);
        for (int q = 0; q < 40; q++) pv[q][r] = TS[q + 1] - TS[q];
      }
      printf("TRIG pad=%-14s passes1..40:", pk[c]);
      for (int q = 0; q < 40; q++) printf(" %lu", (unsigned long)quant(pv[q], R, .5));
      printf("\n");
    }
    // stale sites split into two separate calls (two chains of 16, each called alternately once per pass)
  }
  printf("done\n");
  return 0;
}
