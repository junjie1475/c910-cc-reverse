#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <unistd.h>
#include <sched.h>
#include <fcntl.h>
#include <time.h>
#include <signal.h>
#include <setjmp.h>
#include <errno.h>
#include <sys/mman.h>
#include <sys/syscall.h>

static inline uint64_t rdcyc(void) { uint64_t x; __asm__ volatile("rdcycle %0" : "=r"(x)); return x; }
static inline uint64_t rdinst(void) { uint64_t x; __asm__ volatile("rdinstret %0" : "=r"(x)); return x; }
static inline double now_ns(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return t.tv_sec * 1e9 + t.tv_nsec; }

static void pin(int cpu) {
    cpu_set_t s; CPU_ZERO(&s); CPU_SET(cpu, &s);
    if (sched_setaffinity(0, sizeof s, &s)) perror("setaffinity");
}

static uint64_t rng_s = 88172645463325252ull;
static inline uint64_t rnd(void) { rng_s ^= rng_s << 13; rng_s ^= rng_s >> 7; rng_s ^= rng_s << 17; return rng_s; }
static void shuffle(size_t *a, size_t n) { for (size_t i = n - 1; i > 0; i--) { size_t j = rnd() % (i + 1); size_t t = a[i]; a[i] = a[j]; a[j] = t; } }

/* 2MB-aligned allocation; hp=1 -> madvise hugepage, hp=2 -> MAP_HUGETLB, 0 -> nohugepage */
static void *alloc_buf(size_t sz, int hp, int exec) {
    size_t al = 2u << 20;
    size_t tot = sz + al;
    int prot = PROT_READ | PROT_WRITE | (exec ? PROT_EXEC : 0);
    if (hp == 2) {
        size_t s2 = (sz + al - 1) & ~(al - 1);
        void *p = mmap(0, s2, prot, MAP_PRIVATE | MAP_ANONYMOUS | MAP_HUGETLB, -1, 0);
        if (p == MAP_FAILED) return 0;
        memset(p, 0, s2);
        return p;
    }
    char *p = mmap(0, tot, prot, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    if (p == MAP_FAILED) return 0;
    char *a = (char *)(((uintptr_t)p + al - 1) & ~(uintptr_t)(al - 1));
    madvise(a, sz, hp == 1 ? MADV_HUGEPAGE : MADV_NOHUGEPAGE);
    memset(a, 0, sz);
    return a;
}

static int pagemap_fd = -1;
static uint64_t v2p(void *v) {
    if (pagemap_fd < 0) pagemap_fd = open("/proc/self/pagemap", O_RDONLY);
    if (pagemap_fd < 0) return 0;
    uint64_t e; uintptr_t va = (uintptr_t)v;
    if (pread(pagemap_fd, &e, 8, (va >> 12) * 8) != 8) return 0;
    if (!(e >> 63)) return 0;
    uint64_t pfn = e & ((1ull << 55) - 1);
    return (pfn << 12) | (va & 4095);
}

/* ---- pointer chase ---- */
static uint64_t chase(void **p, long n) {
    void **q = p;
    for (long i = 0; i < n; i += 8) {
        q = *q; q = *q; q = *q; q = *q; q = *q; q = *q; q = *q; q = *q;
    }
    return (uint64_t)(uintptr_t)q;
}
static volatile uint64_t sink;

/* build cyclic chain over addresses addrs[0..n-1] in given order */
static void link_chain(char **addrs, size_t n) {
    for (size_t i = 0; i < n; i++) *(char **)addrs[i] = addrs[(i + 1) % n];
}

/* cycles per access, min over reps */
static double time_chase(char *start, long n, int reps) {
    double best = 1e30;
    sink = chase((void **)start, n);
    for (int r = 0; r < reps; r++) {
        uint64_t c0 = rdcyc();
        sink = chase((void **)start, n);
        uint64_t c1 = rdcyc();
        double v = (double)(c1 - c0) / n;
        if (v < best) best = v;
    }
    return best;
}
static double median(double *v, int n) {
    for (int i = 1; i < n; i++) { double x = v[i]; int j = i - 1; while (j >= 0 && v[j] > x) { v[j + 1] = v[j]; j--; } v[j + 1] = x; }
    return v[n / 2];
}

/* ---- RISC-V encoders ---- */
static uint32_t enc_jal(int rd, long off) {
    uint32_t i = (uint32_t)off;
    return (((i >> 20) & 1) << 31) | (((i >> 1) & 0x3ff) << 21) | (((i >> 11) & 1) << 20) | (((i >> 12) & 0xff) << 12) | (rd << 7) | 0x6f;
}
static uint32_t enc_b(int f3, int rs1, int rs2, long off) {
    uint32_t i = (uint32_t)off;
    return (((i >> 12) & 1) << 31) | (((i >> 5) & 0x3f) << 25) | (rs2 << 20) | (rs1 << 15) | (f3 << 12) | (((i >> 1) & 0xf) << 8) | (((i >> 11) & 1) << 7) | 0x63;
}
#define I_NOP 0x00000013u
#define I_RET 0x00008067u
#define I_ADDI_A0_M1 0xfff50513u

/* Emit a jump chain through block addresses blk[0..n-1] (each gets 'body' nops then a jump to next).
   far=0: jal (needs +-1MB); far=1: auipc t0 + jalr x0 (any distance).
   last block: addi a0,-1; beqz a0,->ret; jump blk[0]; ret. */
static int g_far = 0;
static uint32_t enc_auipc(int rd, uint32_t hi) { return (hi << 12) | (rd << 7) | 0x17; }
static uint32_t enc_jalr(int rd, int rs1, int32_t lo) { return ((uint32_t)(lo & 0xfff) << 20) | (rs1 << 15) | (rd << 7) | 0x67; }
static uint32_t *emit_jump(uint32_t *w, char *target) {
    long off = target - (char *)w;
    if (!g_far) { *w++ = enc_jal(0, off); return w; }
    long hi = (off + 0x800) >> 12; long lo = off - (hi << 12);
    *w++ = enc_auipc(5, (uint32_t)hi & 0xfffff);
    *w++ = enc_jalr(0, 5, (int32_t)lo);
    return w;
}
static void emit_chain(char **blk, size_t n, int body_nops) {
    for (size_t i = 0; i < n; i++) {
        uint32_t *w = (uint32_t *)blk[i];
        for (int k = 0; k < body_nops; k++) *w++ = I_NOP;
        if (i + 1 < n) {
            emit_jump(w, blk[i + 1]);
        } else {
            w[0] = I_ADDI_A0_M1;
            w[1] = enc_b(0, 10, 0, g_far ? 12 : 8);
            uint32_t *e = emit_jump(&w[2], blk[0]);
            *e = I_RET;
        }
    }
}
typedef void (*fn_t)(long);
static double time_code(char *entry, long reps, long jumps_per_rep, int trials) {
    fn_t f = (fn_t)entry;
    f(2);
    double best = 1e30;
    for (int t = 0; t < trials; t++) {
        uint64_t c0 = rdcyc();
        f(reps);
        uint64_t c1 = rdcyc();
        double v = (double)(c1 - c0) / ((double)reps * jumps_per_rep);
        if (v < best) best = v;
    }
    return best;
}
