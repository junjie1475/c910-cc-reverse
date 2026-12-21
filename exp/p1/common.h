#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <signal.h>
#include <setjmp.h>
#include <unistd.h>
#include <fcntl.h>
#include <sched.h>
#include <time.h>
#include <sys/mman.h>
#include <sys/wait.h>
#include <pthread.h>

/* ---------- timestamp ---------- */
#if defined(TS_THREAD)
static volatile uint64_t g_tick;
static void *ticker(void *a) {
  (void)a;
  cpu_set_t s; CPU_ZERO(&s); CPU_SET(3, &s);
  sched_setaffinity(0, sizeof s, &s);
  for (;;) { asm volatile("addi %0,%0,1" : "+r"(g_tick)); g_tick = g_tick + 1; }
  return 0;
}
static inline uint64_t ts(void) { uint64_t x; asm volatile("fence rw,rw" ::: "memory"); x = g_tick; asm volatile("fence rw,rw" ::: "memory"); return x; }
static void ts_init(void) { pthread_t t; pthread_create(&t, 0, ticker, 0); while (g_tick < 1000000); }
#else
static inline uint64_t ts(void) { uint64_t x; asm volatile("rdcycle %0" : "=r"(x) :: "memory"); return x; }
static void ts_init(void) {}
#endif

static inline void fence(void) { asm volatile("fence rw,rw" ::: "memory"); }

/* time one load, fenced */
static inline uint64_t tload(volatile void *p) {
  uint64_t a, b, v;
  asm volatile("fence rw,rw\n\t");
  a = ts();
  asm volatile("ld %0,0(%1)" : "=r"(v) : "r"(p) : "memory");
  asm volatile("fence rw,rw\n\t" ::: "memory");
  b = ts();
  asm volatile("" :: "r"(v));
  return b - a;
}

static inline void ld(volatile void *p) { uint64_t v; asm volatile("ld %0,0(%1)" : "=r"(v) : "r"(p) : "memory"); }

/* ---------- raw instruction emitters, operand in a0 ---------- */
#define OPFN(name, word) static void name(uintptr_t x) { register uintptr_t a0 asm("a0") = x; asm volatile(".word " #word :: "r"(a0) : "memory"); }
OPFN(op_dcache_call,   0x0010000b)
OPFN(op_dcache_ciall,  0x0030000b)
OPFN(op_dcache_iall,   0x0020000b)   /* DANGEROUS - never executed */
OPFN(op_dcache_cva,    0x0255000b)
OPFN(op_dcache_civa,   0x0275000b)
OPFN(op_dcache_iva,    0x0265000b)
OPFN(op_dcache_cpa,    0x0295000b)
OPFN(op_dcache_cipa,   0x02b5000b)
OPFN(op_dcache_ipa,    0x02a5000b)
OPFN(op_dcache_csw,    0x0215000b)
OPFN(op_dcache_cisw,   0x0235000b)
OPFN(op_dcache_isw,    0x0225000b)   /* DANGEROUS - never executed */
OPFN(op_dcache_cval1,  0x0245000b)
OPFN(op_dcache_cpal1,  0x0285000b)
OPFN(op_icache_iall,   0x0100000b)
OPFN(op_icache_ialls,  0x0110000b)
OPFN(op_icache_iva,    0x0305000b)
OPFN(op_icache_ipa,    0x0385000b)
OPFN(op_l2cache_call,  0x0150000b)
OPFN(op_l2cache_ciall, 0x0170000b)
OPFN(op_l2cache_iall,  0x0160000b)   /* DANGEROUS - never executed */
OPFN(op_sync,          0x0180000b)
OPFN(op_sync_s,        0x0190000b)
OPFN(op_sync_i,        0x01a0000b)
OPFN(op_sync_is,       0x01b0000b)
OPFN(op_cbo_clean,     0x0015200f)
OPFN(op_cbo_flush,     0x0025200f)
OPFN(op_cbo_inval,     0x0005200f)
OPFN(op_cbo_zero,      0x0045200f)
OPFN(op_fence_i,       0x0000100f)
OPFN(op_fence,         0x0ff0000f)
OPFN(op_fence_tso,     0x8330000f)
OPFN(op_sfence_vma,    0x12000073)
OPFN(op_pause,         0x0100000f)
OPFN(op_prefetch_r,    0x00156013)   /* ori x0,a0,1  (Zicbop prefetch.r 0(a0)) */
OPFN(op_prefetch_w,    0x00356013)   /* ori x0,a0,3  (Zicbop prefetch.w 0(a0)) */
OPFN(op_prefetch_i,    0x00056013)   /* ori x0,a0,0  (prefetch.i 0(a0)) */
static void op_rdcycle(uintptr_t x)  { (void)x; uint64_t v; asm volatile("csrr %0, 0xc00" : "=r"(v)); }
static void op_rdtime(uintptr_t x)   { (void)x; uint64_t v; asm volatile("csrr %0, 0xc01" : "=r"(v)); }
static void op_rdinstret(uintptr_t x){ (void)x; uint64_t v; asm volatile("csrr %0, 0xc02" : "=r"(v)); }
static void op_hpm3(uintptr_t x)     { (void)x; uint64_t v; asm volatile("csrr %0, 0xc03" : "=r"(v)); }
static void op_hpm4(uintptr_t x)     { (void)x; uint64_t v; asm volatile("csrr %0, 0xc04" : "=r"(v)); }

/* ---------- signal-protected execution ---------- */
static sigjmp_buf g_jb;
static volatile int g_sig, g_code;
static void sh(int s, siginfo_t *si, void *u) { (void)u; g_sig = s; g_code = si->si_code; siglongjmp(g_jb, 1); }
static void sig_init(void) {
  struct sigaction sa; memset(&sa, 0, sizeof sa);
  sa.sa_sigaction = sh; sa.sa_flags = SA_SIGINFO | SA_NODEFER;
  sigaction(SIGILL, &sa, 0); sigaction(SIGSEGV, &sa, 0); sigaction(SIGBUS, &sa, 0); sigaction(SIGTRAP, &sa, 0);
}
/* returns 0 if executed, else signal number */
static int try_op(void (*f)(uintptr_t), uintptr_t a) {
  g_sig = 0;
  if (sigsetjmp(g_jb, 1) == 0) { f(a); return 0; }
  return g_sig;
}

static void pin(int cpu) { cpu_set_t s; CPU_ZERO(&s); CPU_SET(cpu, &s); sched_setaffinity(0, sizeof s, &s); }

static uint64_t va2pa(void *v) {
  int fd = open("/proc/self/pagemap", O_RDONLY);
  if (fd < 0) return 0;
  uint64_t e = 0; uintptr_t va = (uintptr_t)v;
  if (pread(fd, &e, 8, (va / 4096) * 8) != 8) e = 0;
  close(fd);
  if (!(e >> 63)) return 0;
  uint64_t pfn = e & ((1ULL << 55) - 1);
  if (!pfn) return 0;
  return pfn * 4096 + (va & 4095);
}

static int cmpu(const void *a, const void *b) { uint64_t x = *(const uint64_t *)a, y = *(const uint64_t *)b; return x < y ? -1 : x > y; }
static void stats(const char *tag, uint64_t *v, int n) {
  qsort(v, n, sizeof *v, cmpu);
  printf("%-44s n=%5d min=%4lu p10=%4lu p25=%4lu med=%4lu p75=%4lu p90=%4lu max=%6lu\n", tag, n,
         v[0], v[n / 10], v[n / 4], v[n / 2], v[3 * n / 4], v[9 * n / 10], v[n - 1]);
}
/* histogram with bin width w, up to lim */
static void hist(const char *tag, const uint64_t *v, int n, int w, int lim) {
  int nb = lim / w + 1; int *h = calloc(nb, sizeof(int));
  for (int i = 0; i < n; i++) { uint64_t b = v[i] / w; if (b >= (uint64_t)nb) b = nb - 1; h[b]++; }
  printf("HIST %s (bin=%d):", tag, w);
  for (int i = 0; i < nb; i++) if (h[i]) printf(" %d:%d", i * w, h[i]);
  printf("\n"); free(h);
}
