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

static chain_t C;
static long SB[4096];
static char KB[4096];
static long NB[4096];
static int built = 0;
// begin a new chain: clears old one; caller fills SB/KB/NB then calls fin()
static void beginc(void) { if (built) chain_clear(&C); built = 0; memset(&C, 0, sizeof C); }
static void fin(int n, int usekinds, int usend, int pad, int notime) {
  C.n = n; C.sites = SB; C.type = 'j'; C.pad = pad; C.kinds = usekinds ? KB : NULL; C.nd = usend ? NB : NULL;
  C.notime = notime; C.entry = TAILS + 0x3a40; C.tail = TAILS + 0x7a5c;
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


static void smaps(void) {
  FILE *f = fopen("/proc/self/smaps", "r"); char l[256]; int in = 0;
  while (fgets(l, sizeof l, f)) {
    if (strstr(l, "20000000-")) in = 1; else if (in && strchr(l, '-') && strstr(l, " r")) in = 0;
    if (in && (strstr(l, "AnonHugePages") || strstr(l, "20000000-"))) printf("SMAPS %s", l);
  }
  fclose(f);
}
int main(int argc, char **argv) {
  setvbuf(stdout, NULL, _IOLBF, 0);
  pin(argc > 1 ? atoi(argv[1]) : 2);
  region_init(BASE, RSZ);
  sled_build(); ev_build(8192, 4); flush_all();
  const char *mode = argc > 2 ? argv[2] : "all";
  const char *tg = getenv("THP") ? "THP" : "4K ";
#define M(x) (!strcmp(mode, x) || !strcmp(mode, "all"))
  if (M("info")) {
    char h[128]; gethostname(h, sizeof h); printf("INFO host=%s %s\n", h, tg); smaps();
    int ks[] = {4, 8, 16, 24, 32, 64};
    for (int i = 0; i < 6; i++) { mk(ks[i], SITES, 64); printf("INFO %s S=64 K=%d steady=%.0f\n", tg, ks[i], steady_ev()); }
  }
  if (M("sweep")) {
    long strides[] = {64, 1024, 2048, 4096, 4160, 8192, 16384, 32768, 65536};
    int ks[] = {1, 2, 3, 4, 5, 6, 7, 8, 10, 12, 16, 24, 32};
    for (unsigned si = 0; si < 9; si++) {
      printf("SW %s S=%5ld:", tg, strides[si]);
      for (unsigned ki = 0; ki < 13; ki++) {
        if (ks[ki] * strides[si] > 900000) { printf(" K%d=-", ks[ki]); continue; }
        mk(ks[ki], SITES, strides[si]);
        printf(" K%d=%.0f", ks[ki], steady_ev());
      }
      printf("\n");
    }
  }
  if (M("tog")) {
    // K sites at stride 8192 (same low 13 bits); toggle bit b on alternate sites; K=4 and 8
    for (int K = 4; K <= 8; K += 4) {
      printf("TOG %s K=%d S=8192 toggle-odd:", tg, K);
      for (int b = 0; b <= 12; b++) {
        beginc();
        for (int k = 0; k < K; k++) SB[k] = SITES + k * 8192L + ((b && (k & 1)) ? (1L << b) : 0);
        fin(K, 0, 0, 0, 0);
        printf(" b%d=%.0f", b, steady_ev());
      }
      printf("\n");
    }
  }
  if (M("cap")) {
    long strides[] = {4, 8, 16, 32, 64, 128, 256};
    int ks[] = {64, 128, 192, 256, 384, 512, 768, 1024, 1536, 2048, 3072, 4096};
    for (unsigned si = 0; si < 7; si++) {
      printf("CAP %s S=%3ld:", tg, strides[si]);
      for (unsigned ki = 0; ki < 12; ki++) {
        if (ks[ki] * strides[si] > 900000) { printf(" K%d=-", ks[ki]); continue; }
        mk(ks[ki], SITES, strides[si]); ev_run();
        printf(" K%d=%.2f", ks[ki], steady(40, 3) / ks[ki]);
      }
      printf("\n");
    }
  }
  if (M("latpad")) {
    int pads[] = {0, 4, 8, 16, 32, 64};
    for (int pi = 0; pi < 6; pi++) {
      beginc(); SB[0] = SITES + 0x60000; fin(1, 0, 0, pads[pi], 1);
      for (int cold = 1; cold >= 0; cold--) {
        printf("LATPAD %s K=1 pad=%d %s T(N):", tg, pads[pi], cold ? "cold" : "warm");
        for (int N = 1; N <= 8; N++) {
          static uint64_t d[512];
          for (int r = 0; r < 401; r++) {
            if (cold) ev_run(); else chain_run(&C, 40, TS);
            uint64_t t0 = rdcyc(); chain_run(&C, N, TS); uint64_t t1 = rdcyc(); d[r] = t1 - t0;
          }
          printf(" %lu", (unsigned long)quant(d, 401, .5));
        }
        printf("\n");
      }
    }
  }
  printf("done\n");
  return 0;
}
