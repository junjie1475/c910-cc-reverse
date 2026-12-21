// Common helpers: timer, JIT encoders, pinning.
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <unistd.h>
#include <signal.h>
#include <setjmp.h>
#include <sched.h>
#include <time.h>
#include <sys/mman.h>
#include <sys/wait.h>
#include <sys/syscall.h>
#include <pthread.h>

static int use_rdcycle = 0;
static sigjmp_buf jb;
static void sigill(int s) { (void)s; siglongjmp(jb, 1); }

static inline uint64_t rdcycle(void) { uint64_t x; __asm__ volatile("rdcycle %0" : "=r"(x)); return x; }
static inline uint64_t rdtime(void) { uint64_t x; __asm__ volatile("rdtime %0" : "=r"(x)); return x; }
static inline uint64_t nsnow(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return t.tv_sec * 1000000000ull + t.tv_nsec; }
static inline uint64_t now(void) { return use_rdcycle ? rdcycle() : nsnow(); }

static void timer_init(void) {
  signal(SIGILL, sigill);
  if (!sigsetjmp(jb, 1)) { volatile uint64_t a = rdcycle(); volatile uint64_t b = rdcycle(); (void)a; (void)b;
    // check it advances
    uint64_t c0 = rdcycle(); for (volatile int i = 0; i < 100000; i++); uint64_t c1 = rdcycle();
    use_rdcycle = (c1 > c0);
  } else use_rdcycle = 0;
  signal(SIGILL, SIG_DFL);
  printf("# timer: %s\n", use_rdcycle ? "rdcycle" : "clock_gettime ns");
}

static void pin(int cpu) {
  cpu_set_t s; CPU_ZERO(&s); CPU_SET(cpu, &s);
  if (sched_setaffinity(0, sizeof s, &s)) perror("setaffinity");
}

// ---- RISC-V encoders ----
static uint32_t enc_b(int f3, int rs1, int rs2, int imm) {
  uint32_t i = (uint32_t)imm;
  return ((i >> 12) & 1) << 31 | ((i >> 5) & 0x3f) << 25 | rs2 << 20 | rs1 << 15 | f3 << 12 |
         ((i >> 1) & 0xf) << 8 | ((i >> 11) & 1) << 7 | 0x63;
}
static uint32_t enc_jal(int rd, int imm) {
  uint32_t i = (uint32_t)imm;
  return ((i >> 20) & 1) << 31 | ((i >> 1) & 0x3ff) << 21 | ((i >> 11) & 1) << 20 | ((i >> 12) & 0xff) << 12 | rd << 7 | 0x6f;
}
#define NOP 0x00000013u
#define RET 0x00008067u
#define JR_T0 0x00028067u
#define BNE 1
#define BEQ 0
#define A0 10
#define T0 5

// filler types: 'T' always-taken (beq x0,x0,+8; nop), 'N' never-taken (bne x0,x0,+8; nop)
static uint32_t *emit_fill(uint32_t *p, int H, char ft) {
  // 'R': beq t1,x0,+8 (t1==0 -> taken, real conditional), 'Q': bne t1,x0,+8 (not taken)
  for (int i = 0; i < H; i++) {
    int pt = (int)((0xB5297A4D3C6E1F83ull >> (i & 63)) & 1);  // 'P': fixed pseudo-random direction pattern
    if (ft == 'P') { *p++ = pt ? enc_b(BEQ, 6, 0, 8) : enc_b(BNE, 6, 0, 8); *p++ = NOP; continue; }
    uint32_t w = ft == 'T' ? enc_b(BEQ, 0, 0, 8) : ft == 'N' ? enc_b(BNE, 0, 0, 8) : ft == 'R' ? enc_b(BEQ, 6, 0, 8) : enc_b(BNE, 6, 0, 8);
    *p++ = w; *p++ = NOP;
  }
  return p;
}
// test branch: taken iff a0 != 0
static int g_skip = 8;  // bytes skipped by taken test branch
static uint32_t *emit_test(uint32_t *p) { *p++ = enc_b(BNE, A0, 0, g_skip); for (int i = 0; i < g_skip / 4 - 1; i++) *p++ = NOP; return p; }

typedef void (*blk_t)(long);

// Block: N units of (H fillers + test), then ret. Returns end pointer.
#define LI_T1_0 0x00000313u
static uint32_t *emit_block(uint32_t *p, int N, int H, char ft) {
  *p++ = LI_T1_0;
  for (int u = 0; u < N; u++) { p = emit_fill(p, H, ft); p = emit_test(p); }
  *p++ = RET;
  return p;
}

static void flush_ic(void *a, void *b) { __builtin___clear_cache((char *)a, (char *)b); }

static void *map_rwx(size_t sz, size_t align) {
  uint8_t *m = mmap(NULL, sz + align, PROT_READ | PROT_WRITE | PROT_EXEC, MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0);
  if (m == MAP_FAILED) { perror("mmap"); exit(1); }
  uintptr_t x = ((uintptr_t)m + align - 1) & ~(uintptr_t)(align - 1);
  return (void *)x;
}

static uint64_t lcg_state = 88172645463325252ull;
static inline uint64_t rnd(void) { lcg_state ^= lcg_state << 13; lcg_state ^= lcg_state >> 7; lcg_state ^= lcg_state << 17; return lcg_state; }

static int cmpu64(const void *a, const void *b) { uint64_t x = *(uint64_t *)a, y = *(uint64_t *)b; return x < y ? -1 : x > y; }
static uint64_t median(uint64_t *v, int n) { qsort(v, n, sizeof *v, cmpu64); return v[n / 2]; }
static double meanu(uint64_t *v, int n) { double s = 0; for (int i = 0; i < n; i++) s += v[i]; return s / n; }
// trimmed mean (drop top 10%) after sort
static double tmean(uint64_t *v, int n) { qsort(v, n, sizeof *v, cmpu64); int m = n * 9 / 10; double s = 0; for (int i = 0; i < m; i++) s += v[i]; return s / m; }
