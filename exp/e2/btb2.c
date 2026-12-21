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

int main(int argc, char **argv) {
  setvbuf(stdout, NULL, _IOLBF, 0);
  pin(argc > 1 ? atoi(argv[1]) : 2);
  region_init(BASE, RSZ);
  sled_build(); ev_build(8192, 4); flush_all();
  const char *mode = argc > 2 ? argv[2] : "all";
#define M(x) (!strcmp(mode, x) || !strcmp(mode, "all"))

  // ---------- E5: clean stride sweep with BTB eviction before each config ----------
  if (M("sweep")) {
    long strides[] = {64, 256, 512, 1024, 2048, 4096, 8192, 16384};
    int ks[] = {1, 2, 3, 4, 5, 6, 7, 8, 10, 12, 14, 16, 20, 24, 32};
    for (unsigned si = 0; si < 8; si++) {
      printf("SWEEPEV S=%5ld:", strides[si]);
      for (unsigned ki = 0; ki < 15; ki++) {
        if (ks[ki] * strides[si] > 600000) { printf(" K%d=-", ks[ki]); continue; }
        mk(ks[ki], SITES, strides[si]);
        printf(" K%d=%.0f", ks[ki], steady_ev());
      }
      printf("\n");
    }
  }

  // ---------- E2: index-bit toggle test ----------
  if (M("idx")) {
    for (int K = 2; K <= 8; K++) { mk(K, SITES, 4096); printf("IDX sameset K=%d S=4096: %.0f\n", K, steady_ev()); }
    for (int K = 2; K <= 8; K++) { mk(K, SITES, 8192); printf("IDX sameset K=%d S=8192: %.0f\n", K, steady_ev()); }
    for (int K = 1; K <= 8; K++) { mk(K, SITES, 64 + 4096); printf("IDX diffset K=%d S=4160: %.0f\n", K, steady_ev()); }
    for (int pat = 0; pat < 2; pat++) {
      printf("IDX K=4 S=4096 toggle(%s):", pat ? "k odd" : "k>=2");
      for (int b = 0; b <= 12; b++) {
        beginc();
        for (int k = 0; k < 4; k++) { int t = pat ? (k & 1) : (k >= 2); SB[k] = SITES + k * 4096 + ((b && t) ? (1L << b) : 0); }
        fin(4, 0, 0, 0, 0);
        printf(" b%d=%.0f", b, steady_ev());
      }
      printf("   (b0 = no toggle)\n");
    }
    // K=8 at S=4096 with 1,2,3 toggled bits from a set of candidate pairs
    int cand[][3] = {{3, 0, 0}, {6, 0, 0}, {3, 4, 0}, {5, 6, 0}, {6, 7, 0}, {8, 9, 0}, {9, 10, 0}, {3, 4, 5}, {6, 7, 8}, {2, 3, 4}};
    for (unsigned c = 0; c < 10; c++) {
      beginc();
      for (int k = 0; k < 8; k++) {
        long o = 0;
        for (int j = 0; j < 3; j++) if (cand[c][j] && ((k >> j) & 1)) o += 1L << cand[c][j];
        SB[k] = SITES + k * 4096 + o;
      }
      fin(8, 0, 0, 0, 0);
      printf("IDX K=8 S=4096 toggles {%d,%d,%d}: %.0f\n", cand[c][0], cand[c][1], cand[c][2], steady_ev());
    }
    for (int K = 1; K <= 8; K++) { mk(K, SITES, 64); printf("IDX ref L0 K=%d S=64: %.0f\n", K, steady_ev()); }
  }

  // ---------- E3: are never-taken conditional branches allocated? ----------
  if (M("nt")) {
    for (int nnt = 0; nnt <= 6; nnt += 2)
      for (int ctl = 0; ctl < 2; ctl++) {
        for (int setX = 0; setX < 2; setX++) {
          beginc();
          int n = 0;
          // taken jumps s0 (k=0), s1 (k=1) in set X(offset 0); NT branches at k=2.. in set X (setX=0) or offset 0x800 (setX=1)
          SB[n] = SITES + 0; KB[n++] = 'j';
          for (int i = 0; i < nnt / 2; i++) { SB[n] = SITES + (2 + i) * 4096 + (setX ? 0x800 : 0); KB[n] = ctl ? 'o' : 'n'; NB[n] = 0x40 + 0x80 * i; n++; }
          SB[n] = SITES + 1 * 4096; KB[n++] = 'j';
          for (int i = nnt / 2; i < nnt; i++) { SB[n] = SITES + (2 + i) * 4096 + (setX ? 0x800 : 0); KB[n] = ctl ? 'o' : 'n'; NB[n] = 0x40 + 0x80 * i; n++; }
          fin(n, 1, 1, 0, 0);
          printf("NT nNT=%d %s %s: %.0f\n", nnt, ctl ? "nop-ctl" : "bne-NT ", setX ? "NTs other set" : "NTs same set ", steady_ev());
        }
      }
    // also: 3 taken in set X with NTs
    for (int nnt = 0; nnt <= 4; nnt += 2)
      for (int ctl = 0; ctl < 2; ctl++) {
        beginc(); int n = 0;
        for (int t = 0; t < 2; t++) { SB[n] = SITES + t * 4096; KB[n++] = 'j'; }
        for (int i = 0; i < nnt; i++) { SB[n] = SITES + (2 + i) * 4096; KB[n] = ctl ? 'o' : 'n'; NB[n] = 0x40 + 0x80 * i; n++; }
        fin(n, 1, 1, 0, 0);
        printf("NT2 2taken+%dNT consecutive %s: %.0f\n", nnt, ctl ? "nop-ctl" : "bne-NT ", steady_ev());
      }
  }

  // ---------- E1: stale target after code rewrite ----------
  if (M("stale")) {
    int Ks[] = {8, 32};
    for (int ki = 0; ki < 2; ki++)
      for (int cond = 0; cond < 3; cond++) {
        int K = Ks[ki], R = 31; static uint64_t pv[8][64], sv[64];
        for (int r = 0; r < R; r++) {
          mk(K, SITES + 0x40000, 64);
          chain_run(&C, 50, TS);
          beginc();
          for (int i = 0; i < K; i++) SB[i] = SITES + 0x40000 + (cond == 2 ? i : (K - 1 - i)) * 64;
          fin(K, 0, 0, 0, 0);
          if (cond == 1) ev_run();
          chain_run(&C, 1000, TS);
          for (int i = 0; i < 8; i++) pv[i][r] = TS[i + 1] - TS[i];
          static uint64_t d[1000];
          for (int i = 0; i < 500; i++) d[i] = TS[501 + i] - TS[500 + i];
          sv[r] = quant(d, 500, .5);
        }
        printf("STALE K=%d %s: passes", K, cond == 0 ? "P->Q (new targets), no evict" : cond == 1 ? "P->Q, BTB evicted         " : "P->P rewrite same targets  ");
        for (int i = 0; i < 8; i++) printf(" %4lu", (unsigned long)quant(pv[i], R, .5));
        printf("  steady(500-1000)=%lu [min %lu max %lu]\n", (unsigned long)quant(sv, R, .5), (unsigned long)quant(sv, R, 0), (unsigned long)quant(sv, R, 1));
      }
    // per-rep detail for K=32 no-evict
    printf("STALE detail K=32 P->Q no evict, steady per rep:");
    for (int r = 0; r < 15; r++) {
      mk(32, SITES + 0x40000, 64); chain_run(&C, 50, TS);
      beginc(); for (int i = 0; i < 32; i++) SB[i] = SITES + 0x40000 + (31 - i) * 64; fin(32, 0, 0, 0, 0);
      chain_run(&C, 1000, TS);
      static uint64_t d[1000]; for (int i = 0; i < 500; i++) d[i] = TS[501 + i] - TS[500 + i];
      printf(" %lu", (unsigned long)quant(d, 500, .5));
    }
    printf("\n");
  }

  // ---------- E4: tight-loop insertion latency, external timing ----------
  if (M("lat")) {
    int Ks[] = {1, 2, 4, 8, 32};
    int Ns[] = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 16, 24, 32};
    for (int ki = 0; ki < 5; ki++) {
      beginc(); for (int i = 0; i < Ks[ki]; i++) SB[i] = SITES + 0x60000 + i * 64; fin(Ks[ki], 0, 0, 0, 1);
      for (int cold = 1; cold >= 0; cold--) {
        printf("LAT K=%d %s T(N):", Ks[ki], cold ? "cold" : "warm");
        for (int ni = 0; ni < 14; ni++) {
          static uint64_t d[256];
          for (int r = 0; r < 201; r++) {
            if (cold) ev_run(); else chain_run(&C, 40, TS);
            uint64_t t0 = rdcyc(); chain_run(&C, Ns[ni], TS); uint64_t t1 = rdcyc();
            d[r] = t1 - t0;
          }
          printf(" N%d=%lu", Ns[ni], (unsigned long)quant(d, 201, .5));
        }
        printf("\n");
      }
    }
  }

  // ---------- E6: wrong-path insertion ----------
  if (M("wp")) {
    int K = 8;
    beginc(); for (int i = 0; i < K; i++) SB[i] = SITES + 0x80000 + i * 64; fin(K, 0, 0, 0, 0);
    // F: addi t2,a2,0; 40 hops (beq x0,x0,+8; nop); 32x mul t2,t2,t2; and t0,t2,x0; add t0,t0,a3; bne t0,x0,+8; jal site0; ret
    long f = FOFF;
    put32(f, enc_addi(REG_T2, REG_A2, 0)); f += 4;
    for (int i = 0; i < 40; i++) { put32(f, enc_br(0, 0, 0, 8)); put32(f + 4, enc_nop()); f += 8; }
    for (int i = 0; i < 32; i++) { put32(f, enc_mul(REG_T2, REG_T2, REG_T2)); f += 4; }
    put32(f, enc_r(0, 0, REG_T2, 7, REG_T0)); f += 4;
    put32(f, enc_r(0, 13, REG_T0, 0, REG_T0)); f += 4;   // add t0,t0,a3
    put32(f, enc_br(1, REG_T0, 0, 8)); f += 4;           // bne t0,x0,+8
    put32(f, enc_jal(0, SB[0] - f)); f += 4;
    put32(f, enc_ret()); f += 4;
    flush_all();
    typedef void (*ffn)(long, uint64_t *, long, long);
    ffn F = (ffn)(B + FOFF);
    const char *nm[] = {"A train-NT, evict, test-taken(mispredict)", "B train-NT, evict, no test              ",
                        "C train-NT, evict, test-NT (J on correct path)", "D train-T, evict, test-T (no wrong path)  ",
                        "A' as A + icache evict (sled) after evict", "B' as B + icache evict (sled)           ",
                        "D' as D + icache evict (sled)           "};
    for (int cond = 0; cond < 7; cond++) {
      static uint64_t p1[512], p2[512], tf[512]; int R = 301;
      for (int r = 0; r < R; r++) {
        int trainT = (cond == 3 || cond == 6);
        for (int i = 0; i < 30; i++) F(1, TS, 3, trainT);
        ev_run();
        if (cond >= 4) sled_run();
        uint64_t t0 = rdcyc();
        if (cond == 0 || cond == 4) F(1, TS, 3, 1);
        else if (cond == 2) F(1, TS, 3, 0);
        else if (cond == 3 || cond == 6) F(1, TS, 3, 1);
        uint64_t t1 = rdcyc();
        chain_run(&C, 2, TS);
        p1[r] = TS[1] - TS[0]; p2[r] = TS[2] - TS[1]; tf[r] = t1 - t0;
      }
      printf("WP %s: Fcall=%lu  J pass1=%lu [%lu-%lu] pass2=%lu\n", nm[cond], (unsigned long)quant(tf, R, .5),
             (unsigned long)quant(p1, R, .5), (unsigned long)quant(p1, R, .25), (unsigned long)quant(p1, R, .75), (unsigned long)quant(p2, R, .5));
    }
    // mispredict counts with perf (hw branch-misses), separate reps
    struct perf_event_attr a; memset(&a, 0, sizeof a);
    a.size = sizeof a; a.type = PERF_TYPE_HARDWARE; a.config = PERF_COUNT_HW_BRANCH_MISSES; a.exclude_kernel = 1; a.exclude_hv = 1;
    int fd = syscall(__NR_perf_event_open, &a, 0, -1, -1, 0);
    if (fd >= 0) {
      for (int trainT = 0; trainT < 2; trainT++) {
        long long tot = 0, v0, v1;
        for (int r = 0; r < 50; r++) {
          for (int i = 0; i < 30; i++) F(1, TS, 3, trainT);
          ev_run();
          if (read(fd, &v0, 8) != 8) v0 = 0;
          F(1, TS, 3, 1);
          if (read(fd, &v1, 8) != 8) v1 = 0;
          tot += v1 - v0;
        }
        long long base = 0;
        for (int r = 0; r < 50; r++) { if (read(fd, &v0, 8) != 8) v0 = 0; if (read(fd, &v1, 8) != 8) v1 = 0; base += v1 - v0; }
        printf("WP perf br-miss per test call (train %s, test taken): %.2f  (empty-read baseline %.2f)\n", trainT ? "T" : "NT", tot / 50.0, base / 50.0);
      }
    } else printf("perf open failed %d\n", errno);
  }
  printf("done\n");
  return 0;
}
