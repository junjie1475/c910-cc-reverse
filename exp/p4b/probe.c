// P4: does a wrong-path non-counter CSR read suppress the cache footprint of a
#define _GNU_SOURCE
// younger wrong-path load?  Spectre-v1-style gadget, flush+reload by eviction sweep.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>

#define NSLOT 16
#define SLOT_STRIDE (4096 + 64)   // different page and different line offset per slot
#define NITER 32                  // up to 31 training calls + 1 attack call (random count per trial)
#define FLAG_STRIDE 4096

typedef void (*gadget_t)(volatile uint64_t *flagp, uint64_t v, volatile uint8_t *probe, volatile uint8_t *slotA);

// Gadget: ld flag (miss) -> DIVCHAIN dependent divides -> beqz skip -> BODY -> skip: ret
// BODY contains the CSR read (or control) before the load of probe[v*SLOT_STRIDE].
#define DIVCHAIN \
  "li t2, 1\n" \
  "div t0, t0, t2\n" "div t0, t0, t2\n" "div t0, t0, t2\n" "div t0, t0, t2\n" \
  "div t0, t0, t2\n" "div t0, t0, t2\n" "div t0, t0, t2\n" "div t0, t0, t2\n"

#define ADDR "li t4, 4160\n" "mul t4, a1, t4\n" "add t4, a2, t4\n"

#define GADGET(name, pre, post) \
  __attribute__((noinline, naked)) void g_##name(volatile uint64_t *f, uint64_t v, volatile uint8_t *p, volatile uint8_t *a) { \
    __asm__ volatile( \
      "ld t0, 0(a0)\n" DIVCHAIN \
      "beqz t0, 1f\n" \
      ADDR \
      pre \
      "ld t5, 0(t4)\n" \
      post \
      "1: ret\n" ); }

GADGET(none,   "", "")
GADGET(nop,    "nop\n", "")
GADGET(addi,   "addi t3, t4, 1\n", "")
GADGET(fcsr,   "csrr t3, fcsr\n", "")
GADGET(fflags, "csrr t3, fflags\n", "")
GADGET(frm,    "csrr t3, frm\n", "")
GADGET(cycle,  "csrr t3, cycle\n", "")
GADGET(instret,"csrr t3, instret\n", "")
GADGET(after,  "", "csrr t3, fcsr\n")     // CSR read placed AFTER the load
GADGET(fence,  "fence\n", "")             // reference serializing-ish op

#define PGADGET(name, mid) \
  __attribute__((noinline, naked)) void p_##name(volatile uint64_t *f, uint64_t v, volatile uint8_t *p, volatile uint8_t *a) { \
    __asm__ volatile( \
      "ld t0, 0(a0)\n" DIVCHAIN \
      "beqz t0, 1f\n" \
      ADDR \
      "ld t6, 0(a3)\n" \
      mid \
      "ld t5, 0(t4)\n" \
      "1: ret\n" ); }
PGADGET(none, "")
PGADGET(fcsr, "csrr t3, fcsr\n")
PGADGET(fflags, "csrr t3, fflags\n")
PGADGET(frm, "csrr t3, frm\n")
PGADGET(cycle, "csrr t3, cycle\n")

// no-load gadget: same branch, body never loads probe -> false-positive baseline
__attribute__((noinline, naked)) void g_noload(volatile uint64_t *f, uint64_t v, volatile uint8_t *p, volatile uint8_t *a) {
  __asm__ volatile("ld t0, 0(a0)\n" DIVCHAIN "beqz t0, 1f\n" ADDR "addi t3, t4, 1\n" "1: ret\n");
}

struct { const char *n; gadget_t g; } G[] = {
  {"none", g_none}, {"nop", g_nop}, {"addi", g_addi}, {"fcsr", g_fcsr}, {"fflags", g_fflags},
  {"frm", g_frm}, {"cycle", g_cycle}, {"instret", g_instret}, {"after", g_after},
  {"fence", g_fence}, {"noload", g_noload}, {"arch", g_none},
  {"pre_none", p_none}, {"pre_fcsr", p_fcsr}, {"pre_fflags", p_fflags}, {"pre_frm", p_frm}, {"pre_cycle", p_cycle},
};

static inline uint64_t rdcyc(void) { uint64_t x; __asm__ volatile("rdcycle %0" : "=r"(x)); return x; }
static inline uint64_t rdtim(void) { uint64_t x; __asm__ volatile("rdtime %0" : "=r"(x)); return x; }
static inline uint64_t rdins(void) { uint64_t x; __asm__ volatile("rdinstret %0" : "=r"(x)); return x; }
static uint64_t ns(void) { struct timespec ts; clock_gettime(CLOCK_MONOTONIC, &ts); return ts.tv_sec * 1000000000ull + ts.tv_nsec; }

static int timer_kind = 0; // 0 rdcycle, 1 rdtime, 2 clock_gettime
static inline uint64_t T(void) { return timer_kind == 0 ? rdcyc() : timer_kind == 1 ? rdtim() : ns(); }

static uint64_t time_load(volatile uint8_t *p) {
  uint64_t t0, t1, v;
  __asm__ volatile("fence" ::: "memory");
  t0 = T();
  __asm__ volatile("fence\n ld %0, 0(%1)\n fence" : "=r"(v) : "r"(p) : "memory");
  t1 = T();
  __asm__ volatile("fence" ::: "memory");
  return t1 - t0;
}

static volatile uint8_t *evbuf; static size_t evsize;
static volatile uint64_t sink;
static void sweep(void) {
  uint64_t s = 0;
  for (size_t i = 0; i < evsize; i += 256) {
    s += evbuf[i]; s += evbuf[i + 64]; s += evbuf[i + 128]; s += evbuf[i + 192];
  }
  sink += s;
}
static void cbo_flush(volatile void *p) { __asm__ volatile(".insn i 0x0F, 0x2, x0, 0(%0)" :: "r"(p) : "memory"); }

static int cmpu(const void *a, const void *b) { uint64_t x = *(uint64_t*)a, y = *(uint64_t*)b; return x < y ? -1 : x > y; }
static uint64_t med(uint64_t *a, int n) { qsort(a, n, 8, cmpu); return a[n / 2]; }

int main(int argc, char **argv) {
  const char *vname = argc > 1 ? argv[1] : "none";
  int trials = argc > 2 ? atoi(argv[2]) : 100;
  double evmb = argc > 3 ? atof(argv[3]) : 8;
  timer_kind = 0; uint64_t seed = argc > 4 ? strtoull(argv[4], 0, 10) : 12345;
  setvbuf(stdout, NULL, _IONBF, 0);

  if (!strcmp(vname, "timers")) {
    uint64_t c0 = rdcyc(), t0 = rdtim(), i0 = rdins(), n0 = ns();
    for (volatile int i = 0; i < 100000; i++);
    uint64_t c1 = rdcyc(), t1 = rdtim(), i1 = rdins(), n1 = ns();
    printf("loop100k: cycle %lu time %lu instret %lu ns %lu\n", c1 - c0, t1 - t0, i1 - i0, n1 - n0);
    uint64_t f; __asm__ volatile("csrr %0, fcsr" : "=r"(f)); printf("fcsr=%lx", f);
    __asm__ volatile("csrr %0, fflags" : "=r"(f)); printf(" fflags=%lx", f);
    __asm__ volatile("csrr %0, frm" : "=r"(f)); printf(" frm=%lx\n", f);
    return 0;
  }
  if (!strcmp(vname, "cbotest")) {
    static uint8_t buf[4096] __attribute__((aligned(64)));
    volatile uint8_t *p = buf; p[0] = 1;
    for (int k = 0; k < 3; k++) {
      time_load(p); uint64_t h = time_load(p);
      cbo_flush(p); uint64_t m = time_load(p);
      printf("cbo: hit %lu after-flush %lu\n", h, m);
    }
    return 0;
  }

  evsize = (size_t)(evmb * 1048576); evsize &= ~(size_t)255;
  evbuf = malloc(evsize + 4096); memset((void*)evbuf, 1, evsize);
  volatile uint8_t *probe = (uint8_t*)(((uintptr_t)malloc(NSLOT * SLOT_STRIDE + 8192) + 4095) & ~4095ul);
  for (int s = 0; s < NSLOT; s++) probe[s * SLOT_STRIDE] = s;
  volatile uint64_t *flags = (uint64_t*)(((uintptr_t)malloc(NITER * FLAG_STRIDE + 8192) + 4095) & ~4095ul);
  int fperm[NITER]; for (int i = 0; i < NITER; i++) fperm[i] = (i * 13 + 5) % NITER; // scattered flag pages

  if (!strcmp(vname, "evcal")) {
    double sizes[] = {0, 0.25, 0.5, 1, 2, 4, 8, 16, 32};
    free((void*)evbuf); evbuf = malloc(33u << 20); memset((void*)evbuf, 1, 33u << 20);
    for (int si = 0; si < 9; si++) {
      evsize = (size_t)(sizes[si] * 1048576);
      uint64_t a[9];
      for (int r = 0; r < 9; r++) { probe[5 * SLOT_STRIDE]; sweep(); a[r] = time_load(probe + 5 * SLOT_STRIDE); }
      printf("evcal %.2fMB: median %lu  min %lu max %lu\n", sizes[si], med(a, 9), a[0], a[8]);
    }
    return 0;
  }

  gadget_t g = 0; int arch = !strcmp(vname, "arch");
  for (unsigned i = 0; i < sizeof G / sizeof G[0]; i++) if (!strcmp(G[i].n, vname)) g = G[i].g;
  if (!g) { printf("unknown variant\n"); return 1; }

  // latency calibration
  uint64_t h[15], m[15];
  for (int r = 0; r < 15; r++) {
    volatile uint8_t *p = probe + 7 * SLOT_STRIDE;
    sweep(); m[r] = time_load(p); h[r] = time_load(p);
  }
  uint64_t hm = med(h, 15), mm = med(m, 15), thr = (hm + mm) / 2;
  printf("variant %s trials %d ev %.2fMB timer %d: hit-med %lu miss-med %lu thr %lu\n", vname, trials, evmb, timer_kind, hm, mm, thr);

  uint64_t rng = seed;
  int hitA = 0;
  int hitV = 0, hit0 = 0, hitOther = 0, nOther = 0;
  uint64_t latV[1024], latO[1024 * 14]; int nV = 0, nO = 0;
  for (int t = 0; t < trials; t++) {
    uint64_t V = 1 + (t % 15);
    rng = rng * 6364136223846793005ull + 1442695040888963407ull;
    int n = 10 + (int)((rng >> 33) % 20);   // random number of calls: 10..29
    for (int i = 0; i < n; i++) flags[fperm[i] * (FLAG_STRIDE / 8)] = (i < n - 1) || arch;
    sweep();
    for (int i = 0; i < n; i++) {
      uint64_t last = (uint64_t)(i == n - 1);
      uint64_t v = V & (0 - last);  // training v=0, attack v=V (branchless)
      uint64_t A = ((V % 15) + 1) & (0 - last);   // slot A != V, != 0 on the attack call
      g(&flags[fperm[i] * (FLAG_STRIDE / 8)], v, probe, probe + A * SLOT_STRIDE);
    }
    uint64_t lat[NSLOT];
    for (int k = 0; k < NSLOT; k++) { int s = (k * 5 + 11 + t) % NSLOT; lat[s] = time_load(probe + s * SLOT_STRIDE); }
    int Aslot = (V % 15) + 1;
    if (lat[V] < thr) hitV++;
    if (lat[Aslot] < thr) hitA++;
    if (lat[0] < thr) hit0++;
    if (nV < 1024) latV[nV++] = lat[V];
    for (int s = 1; s < NSLOT; s++) if (s != (int)V && s != Aslot) { nOther++; if (lat[s] < thr) hitOther++; if (nO < 1024 * 14) latO[nO++] = lat[s]; }
  }
  uint64_t mv = med(latV, nV), mo = med(latO, nO);
  printf("SLOTA %s: slotA (wrong-path load before CSR in pre_* variants) hit %d/%d\n", vname, hitA, trials);
  printf("RESULT %s: slotV hit %d/%d (%.1f%%)  other-slots hit %d/%d (%.1f%%)  train-slot0 hit %d/%d  medlat V %lu other %lu\n",
         vname, hitV, trials, 100.0 * hitV / trials, hitOther, nOther, 100.0 * hitOther / nOther, hit0, trials, mv, mo);
  return 0;
}
