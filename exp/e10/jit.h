// Minimal JIT for branch-chain experiments on riscv64 Linux.
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <sys/mman.h>
#include <sched.h>
#include <signal.h>
#include <setjmp.h>
#include <unistd.h>
#include <errno.h>
#include <sys/syscall.h>
#include <sys/ioctl.h>

#ifndef MAP_FIXED_NOREPLACE
#define MAP_FIXED_NOREPLACE 0x100000
#endif

#define REG_RA 1
#define REG_T0 5
#define REG_T1 6
#define REG_T2 7
#define REG_A0 10
#define REG_A1 11
#define REG_A2 12

static uint8_t *B;            // region base
static size_t BSZ;
static int TSCSR = 0xC00;     // cycle (or 0xC01 time)

static inline uint32_t enc_i(int imm, int rs1, int f3, int rd, int op) {
  return ((uint32_t)(imm & 0xfff) << 20) | (rs1 << 15) | (f3 << 12) | (rd << 7) | op;
}
static inline uint32_t enc_addi(int rd, int rs1, int imm) { return enc_i(imm, rs1, 0, rd, 0x13); }
static inline uint32_t enc_nop(void) { return enc_addi(0, 0, 0); }
static inline uint32_t enc_csrr(int rd, int csr) { return ((uint32_t)csr << 20) | (0 << 15) | (2 << 12) | (rd << 7) | 0x73; }
static inline uint32_t enc_sd(int rs2, int rs1, int imm) {
  return ((uint32_t)((imm >> 5) & 0x7f) << 25) | (rs2 << 20) | (rs1 << 15) | (3 << 12) | ((imm & 0x1f) << 7) | 0x23;
}
static inline uint32_t enc_jal(int rd, long off) {
  if (off < -(1L << 20) || off >= (1L << 20) || (off & 1)) { fprintf(stderr, "jal range %ld\n", off); exit(3); }
  uint32_t im = (uint32_t)off;
  return (((im >> 20) & 1) << 31) | (((im >> 1) & 0x3ff) << 21) | (((im >> 11) & 1) << 20) | (((im >> 12) & 0xff) << 12) | (rd << 7) | 0x6f;
}
static inline uint32_t enc_br(int f3, int rs1, int rs2, long off) {
  if (off < -4096 || off >= 4096 || (off & 1)) { fprintf(stderr, "br range %ld\n", off); exit(3); }
  uint32_t im = (uint32_t)off;
  return (((im >> 12) & 1) << 31) | (((im >> 5) & 0x3f) << 25) | (rs2 << 20) | (rs1 << 15) | (f3 << 12) | (((im >> 1) & 0xf) << 8) | (((im >> 11) & 1) << 7) | 0x63;
}
static inline uint32_t enc_div(int rd, int rs1, int rs2) { return (1 << 25) | (rs2 << 20) | (rs1 << 15) | (4 << 12) | (rd << 7) | 0x33; }
static inline uint32_t enc_ret(void) { return 0x00008067; }

static inline void put32(long off, uint32_t ins) { memcpy(B + off, &ins, 4); }

static void flush_all(void) { __builtin___clear_cache((char *)B, (char *)B + BSZ); }

static int cmpu64(const void *a, const void *b) {
  uint64_t x = *(const uint64_t *)a, y = *(const uint64_t *)b; return x < y ? -1 : x > y;
}
static uint64_t quant(const uint64_t *v, int n, double q) {
  uint64_t *t = malloc(sizeof(uint64_t) * n); memcpy(t, v, sizeof(uint64_t) * n);
  qsort(t, n, sizeof(uint64_t), cmpu64);
  int i = (int)(q * (n - 1) + 0.5); uint64_t r = t[i]; free(t); return r;
}

static sigjmp_buf jb;
static void onill(int s) { (void)s; siglongjmp(jb, 1); }
static int try_csr(int csr) {
  // run a tiny jit stub reading csr
  long o = BSZ - 64;
  put32(o, enc_csrr(REG_A0, csr)); put32(o + 4, enc_ret()); flush_all();
  signal(SIGILL, onill);
  if (sigsetjmp(jb, 1)) { signal(SIGILL, SIG_DFL); return 0; }
  uint64_t (*f)(void) = (uint64_t(*)(void))(B + o);
  volatile uint64_t a = f(); volatile uint64_t b = f();
  signal(SIGILL, SIG_DFL);
  return b != a || 1;
}

static void region_init(uintptr_t addr, size_t sz) {
  BSZ = sz;
  void *p = mmap((void *)addr, sz, PROT_READ | PROT_WRITE | PROT_EXEC, MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED_NOREPLACE, -1, 0);
  if (p == MAP_FAILED || p != (void *)addr) { perror("mmap"); exit(2); }
  if (getenv("THP")) { if (madvise(p, sz, 14 /*MADV_HUGEPAGE*/)) perror("madvise"); }
  B = p; memset(B, 0, sz);
}

static void pin(int cpu) {
  cpu_set_t s; CPU_ZERO(&s); CPU_SET(cpu, &s);
  if (sched_setaffinity(0, sizeof s, &s)) perror("affinity");
}

// ---------------- chains ----------------
// A chain: sites[0..n-1] each contains one taken branch to the next site; last -> tail.
// tail: csrr t1; sd t1,0(a1); addi a1,8; addi a0,-1; beq a0,0,exit; [pad]; jal site0; exit: ret
// kinds per site: 'j' jal->next; 'b' beq x0,x0->next; 'n' bne x0,x0 (never taken) + nops + jal at +ND -> next;
// 'o' same as 'n' but nop instead of bne (control)
#define ND 0x40
static inline uint32_t enc_mul(int rd, int rs1, int rs2) { return (1 << 25) | (rs2 << 20) | (rs1 << 15) | (0 << 12) | (rd << 7) | 0x33; }
typedef struct {
  int n; long *sites; long entry, tail; char type; int pad; int padkind; // padkind 0 nop, 1 div chain
  long jl;     // offset of the loop pad start
  char *kinds; // optional per-site kinds
  int notime;  // 1: no timestamps in tail/entry
  long *nd;    // optional per-site jal displacement for 'n'/'o'
} chain_t;

static void chain_build(chain_t *c) {
  long t = c->tail;
  if (!c->notime) {
    put32(t, enc_csrr(REG_T1, TSCSR)); t += 4;
    put32(t, enc_sd(REG_T1, REG_A1, 0)); t += 4;
    put32(t, enc_addi(REG_A1, REG_A1, 8)); t += 4;
  }
  put32(t, enc_addi(REG_A0, REG_A0, -1)); t += 4;
  long beq = t; t += 4;
  c->jl = t;
  for (int i = 0; i < c->pad; i++) {
    if (c->padkind == 1) put32(t, enc_div(REG_T2, REG_T2, REG_T0));
    else if (c->padkind == 2) put32(t, enc_csrr(REG_T2, 0xC00));
    else if (c->padkind == 3) put32(t, 0x0ff0000f);
    else if (c->padkind == 4) put32(t, enc_br(1, 0, 0, 4));
    else if (c->padkind == 5) put32(t, enc_br(0, 0, 0, 4));
    else if (c->padkind == 6) put32(t, enc_jal(0, 4));
    else put32(t, enc_nop());
    t += 4;
  }
  long jsite = t; t += 4;
  long ex = t; put32(ex, enc_ret()); t += 4;
  put32(beq, enc_br(0, REG_A0, 0, ex - beq));
  put32(jsite, enc_jal(0, c->sites[0] - jsite));
  for (int i = 0; i < c->n; i++) {
    long s = c->sites[i], d = (i + 1 < c->n) ? c->sites[i + 1] : c->tail;
    char k = c->kinds ? c->kinds[i] : c->type;
    if (k == 'n' || k == 'o') {
      put32(s, k == 'n' ? enc_br(1, 0, 0, 8) : enc_nop());
      long nd = c->nd ? c->nd[i] : ND;
      for (long q = s + 4; q < s + nd; q += 4) put32(q, enc_nop());
      put32(s + nd, enc_jal(0, d - (s + nd)));
    } else if (k == 'f') { put32(s, enc_nop()); put32(s + 4, enc_nop());
    } else if (k == 'b' && d - s < 4096 && d - s >= -4096) put32(s, enc_br(0, 0, 0, d - s));
    else put32(s, enc_jal(0, d - s));
  }
  long e = c->entry;
  if (!c->notime) {
    put32(e, enc_csrr(REG_T1, TSCSR)); e += 4;
    put32(e, enc_sd(REG_T1, REG_A1, 0)); e += 4;
    put32(e, enc_addi(REG_A1, REG_A1, 8)); e += 4;
  }
  put32(e, enc_jal(0, c->jl - e));
}
static void chain_clear(chain_t *c) {
  for (int i = 0; i < c->n; i++) {
    char k = c->kinds ? c->kinds[i] : c->type;
    if (k == 'f') memset(B + c->sites[i], 0, 8); else
    if (k == 'n' || k == 'o') memset(B + c->sites[i], 0, (c->nd ? c->nd[i] : ND) + 4); else put32(c->sites[i], 0);
  }
  memset(B + c->tail, 0, 24 + 4L * c->pad + 8);
  memset(B + c->entry, 0, 16);
}
typedef void (*jfn)(long, uint64_t *);
static inline void chain_run(chain_t *c, long passes, uint64_t *ts) {
  ((jfn)(B + c->entry))(passes, ts);
}
static inline uint64_t rdcyc(void) { uint64_t x; asm volatile("rdcycle %0" : "=r"(x)::"memory"); return x; }
