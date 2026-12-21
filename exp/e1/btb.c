#include "jit.h"
#include <linux/perf_event.h>
#include <time.h>

#define BASE 0x20000000UL
#define RSZ (8UL << 20)
#define TAILS 0x0           // tails/entries for experiment chains [0,64K)
#define SITES 0x10000       // experiment sites [64K, 1M)
#define EVB (2UL << 20)     // evict chain
#define SLB (4UL << 20)     // nop sled
#define SLED_N (256 * 1024 / 4)

static chain_t EV;  // btb evict chain
static uint64_t TS[1 << 16];

static void sled_build(void) {
  for (long i = 0; i < SLED_N; i++) put32(SLB + 4 * i, enc_nop());
  put32(SLB + 4L * SLED_N, enc_ret());
}
static void sled_run(void) { ((void (*)(void))(B + SLB))(); }

static void ev_build(int n, int stride) {
  EV.n = n; EV.sites = malloc(sizeof(long) * n);
  for (int i = 0; i < n; i++) EV.sites[i] = EVB + 0x10000 + (long)i * stride;
  EV.entry = EVB + 0x100; EV.tail = EVB + 0x200; EV.type = 'j'; EV.pad = 0; EV.padkind = 0;
  chain_build(&EV);
}
static void ev_run(void) { chain_run(&EV, 2, TS + 60000); }

static chain_t C;
static long sitebuf[1 << 16];
// tail placement: odd-ish offset in tails area
static void mk(char type, int n, long stride, long off0, int pad, int padkind) {
  if (C.sites) chain_clear(&C);
  C.n = n; C.sites = sitebuf; C.type = type; C.pad = pad; C.padkind = padkind;
  for (int i = 0; i < n; i++) sitebuf[i] = SITES + off0 + (long)i * stride;
  C.entry = TAILS + 0x3a40; C.tail = TAILS + 0x7a5c - 0x5c + 0x5c; // tail at 0x7a5c
  if (sitebuf[n - 1] >= (1L << 20) - 0x100) { fprintf(stderr, "span too big\n"); exit(4); }
  chain_build(&C);
  flush_all();
}

// steady-state cycles per pass (median over passes, min over reps)
static double steady(int passes, int reps) {
  double best = 1e18;
  uint64_t d[4096];
  for (int r = 0; r < reps; r++) {
    chain_run(&C, passes, TS);
    int m = 0;
    for (int i = passes / 4; i < passes; i++) d[m++] = TS[i + 1] - TS[i];
    double md = (double)quant(d, m, 0.5);
    if (md < best) best = md;
  }
  return best;
}

// per-pass costs after an eviction condition. cond: 0 none, 1 sled, 2 btb, 3 btb+sled
#define NP 8
static void passes_after(int cond, int reps, double *med, double *p25, double *p75) {
  static uint64_t d[NP][1024];
  for (int r = 0; r < reps; r++) {
    if (cond == 0) chain_run(&C, 1, TS); // keep warm-ish? no: just warm run
    if (cond & 2) ev_run();
    if (cond & 1) sled_run();
    chain_run(&C, NP, TS);
    for (int i = 0; i < NP; i++) d[i][r] = TS[i + 1] - TS[i];
  }
  for (int i = 0; i < NP; i++) { med[i] = quant(d[i], reps, .5); p25[i] = quant(d[i], reps, .25); p75[i] = quant(d[i], reps, .75); }
}

// ---------------- perf probe ----------------
static long peo(struct perf_event_attr *a) { return syscall(__NR_perf_event_open, a, 0, -1, -1, 0); }
static long pcount(int type, uint64_t cfg, void (*fn)(void)) {
  struct perf_event_attr a; memset(&a, 0, sizeof a);
  a.size = sizeof a; a.type = type; a.config = cfg; a.disabled = 1; a.exclude_kernel = 1; a.exclude_hv = 1;
  long fd = peo(&a);
  if (fd < 0) return -errno - 1000000;
  ioctl(fd, PERF_EVENT_IOC_RESET, 0); ioctl(fd, PERF_EVENT_IOC_ENABLE, 0);
  fn();
  ioctl(fd, PERF_EVENT_IOC_DISABLE, 0);
  long long v = 0; if (read(fd, &v, 8) != 8) v = -1;
  close(fd); return v;
}
static void k_warm(void) { chain_run(&C, 1000, TS); }
static void k_sled(void) { for (int i = 0; i < 4; i++) sled_run(); }
static void k_thr(void) { chain_run(&EV, 20, TS + 60000); }

int main(int argc, char **argv) {
  setvbuf(stdout, NULL, _IOLBF, 0);
  int cpu = argc > 1 ? atoi(argv[1]) : 2;
  pin(cpu);
  region_init(BASE, RSZ);
  int okc = try_csr(0xC00), okt = try_csr(0xC01), oki = try_csr(0xC02);
  printf("csr cycle=%d time=%d instret=%d\n", okc, okt, oki);
  for (int h = 3; h < 32; h++) { int ok = try_csr(0xC00 + h); if (ok) printf("hpmcounter%d readable\n", h); }
  if (!okc) TSCSR = 0xC01;
  // clock estimate
  {
    struct timespec t0, t1; uint64_t c0, c1;
    put32(RSZ - 128, enc_csrr(REG_A0, TSCSR)); put32(RSZ - 124, enc_ret()); flush_all();
    uint64_t (*f)(void) = (uint64_t(*)(void))(B + RSZ - 128);
    clock_gettime(CLOCK_MONOTONIC, &t0); c0 = f();
    do { clock_gettime(CLOCK_MONOTONIC, &t1); } while ((t1.tv_sec - t0.tv_sec) * 1e9 + (t1.tv_nsec - t0.tv_nsec) < 3e8);
    c1 = f();
    printf("ticks per ns = %.4f (csr 0x%x)\n", (c1 - c0) / ((t1.tv_sec - t0.tv_sec) * 1e9 + (t1.tv_nsec - t0.tv_nsec)), TSCSR);
  }
  sled_build();
  ev_build(8192, 4);
  flush_all();

  const char *mode = argc > 2 ? argv[2] : "all";

  if (!strcmp(mode, "perf") || !strcmp(mode, "all")) {
    mk('j', 16, 64, 0, 0, 0);
    const char *hn[] = {"cycles", "instr", "cache-ref", "cache-miss", "br-instr", "br-miss", "bus", "stalled-fe", "stalled-be", "ref-cyc"};
    for (int e = 0; e < 10; e++)
      printf("PERF hw %-10s warm16=%ld sled=%ld thr8192=%ld\n", hn[e], pcount(PERF_TYPE_HARDWARE, e, k_warm), pcount(PERF_TYPE_HARDWARE, e, k_sled), pcount(PERF_TYPE_HARDWARE, e, k_thr));
    for (int e = 1; e < 0x30; e++)
      printf("PERF raw 0x%02x warm16=%ld sled=%ld thr8192=%ld\n", e, pcount(PERF_TYPE_RAW, e, k_warm), pcount(PERF_TYPE_RAW, e, k_sled), pcount(PERF_TYPE_RAW, e, k_thr));
    printf("(warm16: 16 jumps x1000 passes = 16000+ taken; thr8192: 8192 jumps x20 = 163840 taken; sled: 4x65536 nops)\n");
  }

  if (!strcmp(mode, "sweep") || !strcmp(mode, "all")) {
    long strides[] = {4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096, 8192, 16384, 32768, 65536};
    int ks[] = {1, 2, 3, 4, 5, 6, 8, 10, 12, 16, 20, 24, 32, 48, 64, 128};
    for (unsigned si = 0; si < sizeof strides / sizeof *strides; si++) {
      printf("SWEEP S=%6ld:", strides[si]);
      for (unsigned ki = 0; ki < sizeof ks / sizeof *ks; ki++) {
        if (ks[ki] * strides[si] > 900000) { printf("  K%d=  -   ", ks[ki]); continue; }
        mk('j', ks[ki], strides[si], 0, 0, 0);
        double s = steady(200, 5);
        printf("  K%d=%6.1f", ks[ki], s);
      }
      printf("\n");
    }
    printf("(values: cycles per pass incl. tail; per-jump = slope)\n");
  }

  if (!strcmp(mode, "cap") || !strcmp(mode, "all")) {
    long strides[] = {4, 8, 16, 32, 64};
    int ks[] = {64, 128, 256, 384, 512, 640, 768, 1024, 1280, 1536, 2048, 3072, 4096, 8192};
    for (unsigned si = 0; si < 5; si++) {
      printf("CAP S=%3ld:", strides[si]);
      for (unsigned ki = 0; ki < sizeof ks / sizeof *ks; ki++) {
        if (ks[ki] * strides[si] > 900000) { printf(" K%d=  -  ", ks[ki]); continue; }
        mk('j', ks[ki], strides[si], 0, 0, 0);
        double s = steady(40, 5);
        printf(" K%d=%.3f", ks[ki], s / ks[ki]);
      }
      printf("\n");
    }
    printf("(values: cycles per pass / K)\n");
  }

  if (!strcmp(mode, "ins") || !strcmp(mode, "all")) {
    struct { char t; int k; long s; } cfg[] = {{'j', 32, 64}, {'j', 32, 16}, {'b', 32, 64}, {'j', 8, 64}, {'j', 64, 64}};
    double m[NP], a[NP], b[NP];
    for (unsigned ci = 0; ci < 5; ci++) {
      mk(cfg[ci].t, cfg[ci].k, cfg[ci].s, 0, 0, 0);
      for (int cond = 0; cond < 4; cond++) {
        passes_after(cond, 301, m, a, b);
        printf("INS type=%c K=%d S=%ld cond=%d:", cfg[ci].t, cfg[ci].k, cfg[ci].s, cond);
        for (int i = 0; i < NP; i++) printf(" %5.0f[%3.0f-%3.0f]", m[i], a[i], b[i]);
        printf("\n");
      }
    }
    printf("(cond 0=none 1=icache-evict(sled) 2=btb-evict(jumps) 3=both; per-pass median [p25-p75], pass1..8)\n");
  }

  if (!strcmp(mode, "defer") || !strcmp(mode, "all")) {
    int ks[] = {1, 2, 4, 8, 16};
    int pads[] = {0, 8, 32, 128};
    double m[NP], a[NP], b[NP];
    for (int pk = 0; pk < 2; pk++)
      for (unsigned ki = 0; ki < 5; ki++)
        for (unsigned pi = 0; pi < 4; pi++) {
          if (pk == 1 && pads[pi] > 32) continue;
          mk('j', ks[ki], 64, 0, pads[pi], pk);
          for (int cond = 2; cond <= 3; cond++) {
            passes_after(cond, 301, m, a, b);
            printf("DEF K=%2d pad=%3d kind=%s cond=%d:", ks[ki], pads[pi], pk ? "div" : "nop", cond);
            for (int i = 0; i < NP; i++) printf(" %5.0f", m[i]);
            passes_after(0, 101, m, a, b);
            printf("  | warm:");
            for (int i = 0; i < NP; i++) printf(" %5.0f", m[i]);
            printf("\n");
          }
        }
  }
  printf("done\n");
  return 0;
}
