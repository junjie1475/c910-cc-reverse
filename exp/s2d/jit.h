// Shared JIT helpers for S2 predictor-clearing experiments.
#pragma once
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>

#define NOP 0x00000013u
#define RET 0x00008067u

static inline uint32_t encI(int op, int rd, int f3, int rs1, int imm) {
  return ((uint32_t)(imm & 0xfff) << 20) | (rs1 << 15) | (f3 << 12) | (rd << 7) | op;
}
static inline uint32_t encB(int f3, int rs1, int rs2, int off) {
  uint32_t o = (uint32_t)off;
  return (((o >> 12) & 1) << 31) | (((o >> 5) & 0x3f) << 25) | (rs2 << 20) | (rs1 << 15) |
         (f3 << 12) | (((o >> 1) & 0xf) << 8) | (((o >> 11) & 1) << 7) | 0x63;
}
static inline uint32_t encJ(int rd, int off) {
  uint32_t o = (uint32_t)off;
  return (((o >> 20) & 1) << 31) | (((o >> 1) & 0x3ff) << 21) | (((o >> 11) & 1) << 20) |
         (((o >> 12) & 0xff) << 12) | (rd << 7) | 0x6f;
}
#define LBU_T0_A0(imm) encI(0x03, 5, 4, 10, (imm))
#define LD_T1_A1(imm) encI(0x03, 6, 3, 11, (imm))
#define JALR_T1 encI(0x67, 0, 0, 6, 0)
#define BNE_T0(off) encB(1, 5, 0, (off))
#define ADDI_A0(imm) encI(0x13, 10, 0, 10, (imm))
#define ADDI_A1(imm) encI(0x13, 11, 0, 11, (imm))

typedef void (*kfn)(const void *, const void *);

static uint8_t *jit_base, *jit_cur, *jit_end;
static void jit_init(size_t sz) {
  void *p = mmap(0, sz, PROT_READ | PROT_WRITE | PROT_EXEC, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
  if (p == MAP_FAILED) { perror("mmap rwx"); exit(1); }
  jit_base = jit_cur = (uint8_t *)p;
  jit_end = jit_base + sz;
}
static uint32_t *jit_alloc(size_t bytes, size_t align) {
  uintptr_t c = ((uintptr_t)jit_cur + align - 1) & ~(uintptr_t)(align - 1);
  if (c + bytes > (uintptr_t)jit_end) { fprintf(stderr, "jit full\n"); exit(1); }
  jit_cur = (uint8_t *)(c + bytes);
  return (uint32_t *)c;
}

// Conditional-branch (direction) kernel: N sites, branch i taken iff pat[i]!=0.
// site: lbu t0,i(a0); bne t0,x0,+8; nop
static kfn gen_dir(int n) {
  uint32_t *p = jit_alloc((size_t)n * 12 + 64 + (n / 1024) * 4, 64), *q = p;
  for (int i = 0; i < n; i++) {
    if (i && (i % 1024) == 0) *q++ = ADDI_A0(1024);
    *q++ = LBU_T0_A0(i % 1024);
    *q++ = BNE_T0(8);
    *q++ = NOP;
  }
  *q++ = RET;
  return (kfn)p;
}

// Indirect-jump kernel: M sites. site: ld t1,8i(a1); jalr x0,0(t1); nop(A); nop(B); nop(C)
// targets: B (tg[2i]) or C (tg[2i+1]). Sequential (fallthrough) prediction is never correct.
static kfn gen_ind(int m, uint64_t *tg) {
  uint32_t *p = jit_alloc((size_t)m * 20 + 64 + (m / 128) * 4, 64), *q = p;
  for (int i = 0; i < m; i++) {
    if (i && (i % 128) == 0) *q++ = ADDI_A1(1024);
    *q++ = LD_T1_A1((i % 128) * 8);
    *q++ = JALR_T1;
    *q++ = NOP;
    tg[2 * i] = (uint64_t)(uintptr_t)q; *q++ = NOP;
    tg[2 * i + 1] = (uint64_t)(uintptr_t)q; *q++ = NOP;
  }
  *q++ = RET;
  return (kfn)p;
}

// Jump chain: K unconditional jumps, spacing S bytes, starting at byte offset off within
// each slot. Two chains may share a buffer at different offsets.
static uint32_t *gen_chain_buf(int k, int s) {
  uint32_t *p = jit_alloc((size_t)k * s + 64, 64);
  for (size_t i = 0; i < (size_t)k * s / 4 + 16; i++) p[i] = NOP;
  return p;
}
static kfn gen_chain_in(uint32_t *buf, int k, int s, int off) {
  for (int i = 0; i < k; i++) {
    uint32_t *site = (uint32_t *)((uint8_t *)buf + (size_t)i * s + off);
    *site = (i == k - 1) ? RET : encJ(0, s);
  }
  return (kfn)((uint8_t *)buf + off);
}

static void jit_sync(void) {
  __builtin___clear_cache((char *)jit_base, (char *)jit_cur);
  __asm__ volatile("fence.i" ::: "memory");
}

static uint64_t rng_s = 88172645463325252ull;
static inline uint64_t rnd(void) {
  rng_s ^= rng_s << 13; rng_s ^= rng_s >> 7; rng_s ^= rng_s << 17; return rng_s;
}
static inline uint64_t rdcyc(void) {
  uint64_t x; __asm__ volatile("rdcycle %0" : "=r"(x)); return x;
}
static int cmpu(const void *a, const void *b) {
  uint64_t x = *(const uint64_t *)a, y = *(const uint64_t *)b; return x < y ? -1 : x > y;
}
static uint64_t median(uint64_t *v, int n) {
  uint64_t *t = malloc(n * sizeof *t); memcpy(t, v, n * sizeof *t);
  qsort(t, n, sizeof *t, cmpu); uint64_t m = t[n / 2]; free(t); return m;
}
static uint64_t pct(uint64_t *v, int n, int p) {
  uint64_t *t = malloc(n * sizeof *t); memcpy(t, v, n * sizeof *t);
  qsort(t, n, sizeof *t, cmpu); uint64_t m = t[(long)n * p / 100]; free(t); return m;
}

// ---- extra encoders ----
static inline uint32_t encS(int f3, int rs1, int rs2, int imm) {
  return ((uint32_t)((imm >> 5) & 0x7f) << 25) | (rs2 << 20) | (rs1 << 15) | (f3 << 12) | ((imm & 0x1f) << 7) | 0x23;
}
// counter snapshot stub: a0 = uint64_t[32]; reads cycle, instret, hpmcounter3..31
typedef void (*ctrfn)(uint64_t *);
static ctrfn gen_ctr(void) {
  uint32_t *p = jit_alloc(32 * 8 + 16, 64), *q = p;
  for (int n = 0; n < 32; n++) {
    if (n == 1) continue;  // time: skip (may be emulated)
    *q++ = encI(0x73, 5, 2, 0, 0xC00 + n);  // csrr t0, csr
    *q++ = encS(3, 10, 5, n * 8);           // sd t0, 8n(a0)
  }
  *q++ = RET;
  return (ctrfn)p;
}
// indirect chain with computed targets: slot S=64; site at off: auipc t1,0; addi t1,t1,64; jalr x0,0(t1)
static kfn gen_ichain_in(uint32_t *buf, int k, int off) {
  for (int i = 0; i < k; i++) {
    uint32_t *s = (uint32_t *)((uint8_t *)buf + (size_t)i * 64 + off);
    if (i == k - 1) { s[0] = RET; continue; }
    s[0] = 0x00000317;               // auipc t1,0
    s[1] = encI(0x13, 6, 0, 6, 64);  // addi t1,t1,64
    s[2] = JALR_T1;
  }
  return (kfn)((uint8_t *)buf + off);
}

static inline uint32_t encR(int f7, int rs2, int rs1, int f3, int rd, int op) {
  return ((uint32_t)f7 << 25) | (rs2 << 20) | (rs1 << 15) | (f3 << 12) | (rd << 7) | op;
}
// Timed jump chain: K jumps, slots of 64B, chain at byte offset off (0 or 32) of each slot.
// slot0: csrr t5,hpmcounter4; rdcycle t3; j slot1 ; slots 1..K-1: j next ; the last jump goes to
// the epilogue in slot K at the same offset: rdcycle t4; csrr t6,hpm4; sub t4,t4,t3; sd t4,0(a0);
// sub t6,t6,t5; sd t6,8(a0); ret.   Call as f(out) with out=uint64_t[2].
typedef void (*tfn)(uint64_t *);
static uint32_t *gen_tchain_buf(int k) {
  uint32_t *p = jit_alloc((size_t)(k + 1) * 64 + 64, 64);
  for (size_t i = 0; i < (size_t)(k + 1) * 16 + 16; i++) p[i] = NOP;
  return p;
}
static tfn gen_tchain_in(uint32_t *buf, int k, int off) {
  for (int i = 0; i < k; i++) {
    uint32_t *s = (uint32_t *)((uint8_t *)buf + (size_t)i * 64 + off);
    if (i == 0) {
      s[0] = encI(0x73, 30, 2, 0, 0xC04);
      s[1] = encI(0x73, 28, 2, 0, 0xC00);
      s[2] = encJ(0, 64 - 8);
    } else s[0] = encJ(0, 64);
  }
  uint32_t *e = (uint32_t *)((uint8_t *)buf + (size_t)k * 64 + off);
  e[0] = encI(0x73, 29, 2, 0, 0xC00);
  e[1] = encI(0x73, 31, 2, 0, 0xC04);
  e[2] = encR(0x20, 28, 29, 0, 29, 0x33);
  e[3] = encS(3, 10, 29, 0);
  e[4] = encR(0x20, 30, 31, 0, 31, 0x33);
  e[5] = encS(3, 10, 31, 8);
  e[6] = RET;
  return (tfn)((uint8_t *)buf + off);
}
