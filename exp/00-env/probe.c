// Probe user-mode interfaces on a RISC-V core (aimed at XuanTie C910).
// 1. Which instructions trap (SIGILL/SIGSEGV): counters, flush ops, fences.
// 2. Pointer-chase latency sweep (L1/L2 size hint).
// 3. Flush+Reload hit/miss separation with whatever flush works.
#define _GNU_SOURCE
#include <setjmp.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

static sigjmp_buf jb;
static volatile int last_sig;
static void on_sig(int s) { last_sig = s; siglongjmp(jb, 1); }

static uint8_t buf[4096] __attribute__((aligned(4096)));

#define TRY(name, body)                                                     \
  do {                                                                      \
    last_sig = 0;                                                           \
    if (sigsetjmp(jb, 1) == 0) {                                            \
      body;                                                                 \
      printf("  %-22s OK\n", #name);                                         \
      ok_##name = 1;                                                        \
    } else {                                                                \
      printf("  %-22s TRAP (sig %d)\n", #name, last_sig);                    \
    }                                                                       \
  } while (0)

static int ok_rdcycle, ok_rdtime, ok_rdinstret, ok_cbo_flush, ok_cbo_inval,
    ok_th_dcache_civa, ok_th_dcache_cva, ok_th_dcache_iva, ok_th_sync,
    ok_th_sync_i, ok_fence_i, ok_fence_tso;

static inline uint64_t rdcycle(void) { uint64_t v; __asm__ volatile("rdcycle %0" : "=r"(v)); return v; }
static inline uint64_t rdtime(void) { uint64_t v; __asm__ volatile("rdtime %0" : "=r"(v)); return v; }
static inline uint64_t rdinstret(void) { uint64_t v; __asm__ volatile("rdinstret %0" : "=r"(v)); return v; }
// Zicbom cbo.flush / cbo.inval: MISC-MEM, funct3=2, imm=2 / 0
static inline void cbo_flush(void *p) { __asm__ volatile(".insn i 0x0f, 2, x0, 2(%0)" ::"r"(p) : "memory"); }
static inline void cbo_inval(void *p) { __asm__ volatile(".insn i 0x0f, 2, x0, 0(%0)" ::"r"(p) : "memory"); }
// T-Head XTheadCmo: custom-0 opcode 0x0b, funct3=0, funct7=1, rs2 field selects op
//   th.dcache.civa rs2=0b00111, th.dcache.cva rs2=0b00101, th.dcache.iva rs2=0b00110
static inline void th_dcache_civa(void *p) { __asm__ volatile(".insn r 0x0b, 0, 1, x0, %0, x7" ::"r"(p) : "memory"); }
static inline void th_dcache_cva(void *p) { __asm__ volatile(".insn r 0x0b, 0, 1, x0, %0, x5" ::"r"(p) : "memory"); }
static inline void th_dcache_iva(void *p) { __asm__ volatile(".insn r 0x0b, 0, 1, x0, %0, x6" ::"r"(p) : "memory"); }
// XTheadSync: th.sync = 0x0180000b, th.sync.i = 0x01a0000b
static inline void th_sync(void) { __asm__ volatile(".word 0x0180000b" ::: "memory"); }
static inline void th_sync_i(void) { __asm__ volatile(".word 0x01a0000b" ::: "memory"); }

static uint64_t ns_now(void) {
  struct timespec ts;
  clock_gettime(CLOCK_MONOTONIC_RAW, &ts);
  return (uint64_t)ts.tv_sec * 1000000000ull + ts.tv_nsec;
}

static void probe_insns(void) {
  printf("[instructions]\n");
  TRY(rdcycle, (void)rdcycle());
  TRY(rdtime, (void)rdtime());
  TRY(rdinstret, (void)rdinstret());
  TRY(fence_i, __asm__ volatile("fence.i" ::: "memory"));
  TRY(fence_tso, __asm__ volatile(".word 0x8330000f" ::: "memory"));
  TRY(cbo_flush, cbo_flush(buf));
  TRY(cbo_inval, cbo_inval(buf));
  TRY(th_dcache_civa, th_dcache_civa(buf));
  TRY(th_dcache_cva, th_dcache_cva(buf));
  TRY(th_dcache_iva, th_dcache_iva(buf));
  TRY(th_sync, th_sync());
  TRY(th_sync_i, th_sync_i());
}

static void clock_rates(void) {
  printf("[clock rates]\n");
  uint64_t n0 = ns_now(), c0 = ok_rdcycle ? rdcycle() : 0, t0 = ok_rdtime ? rdtime() : 0;
  volatile uint64_t x = 0;
  for (uint64_t i = 0; i < 200000000ull; i++) x += i;
  uint64_t n1 = ns_now(), c1 = ok_rdcycle ? rdcycle() : 0, t1 = ok_rdtime ? rdtime() : 0;
  double ns = (double)(n1 - n0);
  printf("  elapsed %.3f s\n", ns / 1e9);
  if (ok_rdcycle) printf("  rdcycle rate  %.1f MHz\n", (c1 - c0) / ns * 1e3);
  if (ok_rdtime) printf("  rdtime rate   %.3f MHz\n", (t1 - t0) / ns * 1e3);
}

// Random cyclic pointer chase over `bytes`, one pointer per 64 B line.
static double chase(size_t bytes, size_t steps, int use_cycles) {
  size_t n = bytes / 64;
  char *mem = aligned_alloc(4096, bytes);
  size_t *idx = malloc(n * sizeof *idx);
  for (size_t i = 0; i < n; i++) idx[i] = i;
  for (size_t i = n - 1; i > 0; i--) { size_t j = rand() % (i + 1); size_t t = idx[i]; idx[i] = idx[j]; idx[j] = t; }
  for (size_t i = 0; i < n; i++) *(void **)(mem + idx[i] * 64) = mem + idx[(i + 1) % n] * 64;
  void **p = (void **)(mem + idx[0] * 64);
  for (size_t i = 0; i < n * 4; i++) p = *p;  // warm
  uint64_t a = use_cycles ? rdcycle() : ns_now();
  for (size_t i = 0; i < steps; i++) p = *p;
  uint64_t b = use_cycles ? rdcycle() : ns_now();
  __asm__ volatile("" ::"r"(p));
  free(idx); free(mem);
  return (double)(b - a) / steps;
}

static void latency_sweep(int quick) {
  int cyc = ok_rdcycle;
  printf("[pointer chase, %s per load]\n", cyc ? "cycles" : "ns");
  size_t sizes_k[] = {4, 8, 16, 24, 32, 48, 64, 80, 96, 128, 192, 256, 384, 512, 768, 1024, 1536, 2048, 4096, 8192};
  int ns = quick ? 8 : (int)(sizeof sizes_k / sizeof *sizes_k);
  for (int i = 0; i < ns; i++) {
    size_t b = sizes_k[i] * 1024;
    printf("  %6zu KiB  %8.2f\n", sizes_k[i], chase(b, quick ? 1 << 20 : 1 << 22, cyc));
  }
}

static int cmp(const void *x, const void *y) { uint64_t u = *(const uint64_t *)x, v = *(const uint64_t *)y; return (u > v) - (u < v); }

typedef void (*flush_fn)(void *);
static void flush_reload(const char *name, flush_fn f) {
  if (!ok_rdcycle) { printf("[flush+reload %s] skipped: no rdcycle\n", name); return; }
  enum { N = 2000 };
  static uint64_t hit[N], miss[N];
  volatile uint8_t *p = buf + 128;
  for (int i = 0; i < N; i++) {
    (void)*p; __asm__ volatile("fence" ::: "memory");
    uint64_t a = rdcycle(); (void)*p; __asm__ volatile("fence" ::: "memory"); uint64_t b = rdcycle();
    hit[i] = b - a;
    f((void *)p);
    __asm__ volatile("fence" ::: "memory");
    a = rdcycle(); (void)*p; __asm__ volatile("fence" ::: "memory"); b = rdcycle();
    miss[i] = b - a;
  }
  qsort(hit, N, 8, cmp); qsort(miss, N, 8, cmp);
  printf("[flush+reload via %s] cycles  hit p10/p50/p90 = %llu/%llu/%llu   flushed p10/p50/p90 = %llu/%llu/%llu\n",
         name, (unsigned long long)hit[N / 10], (unsigned long long)hit[N / 2], (unsigned long long)hit[9 * N / 10],
         (unsigned long long)miss[N / 10], (unsigned long long)miss[N / 2], (unsigned long long)miss[9 * N / 10]);
}

int main(int argc, char **argv) {
  int quick = argc > 1 && !strcmp(argv[1], "--quick");
  struct sigaction sa = {0};
  sa.sa_handler = on_sig;
  sigaction(SIGILL, &sa, 0);
  sigaction(SIGSEGV, &sa, 0);
  sigaction(SIGBUS, &sa, 0);
  memset(buf, 1, sizeof buf);
  setvbuf(stdout, 0, _IOLBF, 0);

  probe_insns();
  if (quick) { latency_sweep(1); return 0; }
  clock_rates();
  latency_sweep(0);
  if (ok_th_dcache_civa) flush_reload("th.dcache.civa", th_dcache_civa);
  if (ok_cbo_flush) flush_reload("cbo.flush", cbo_flush);
  return 0;
}
