#include "common.h"

#define POOL_MB 128
#define NPG (POOL_MB * 256)
static char *pool;
static int vcol[NPG], pcol[NPG];   /* bits 12..16 of VA / PA */
static uint64_t pas[NPG];
static char used[NPG];

static void pool_init(void) {
    pool = alloc_buf((size_t)POOL_MB << 20, 0, 1);
    if (!pool) { printf("pool alloc failed\n"); exit(1); }
    int bad = 0, contig = 0;
    for (int i = 0; i < NPG; i++) {
        char *v = pool + ((size_t)i << 12);
        pas[i] = v2p(v);
        if (!pas[i]) bad++;
        vcol[i] = ((uintptr_t)v >> 12) & 31;
        pcol[i] = (pas[i] >> 12) & 31;
        if (i && pas[i] == pas[i - 1] + 4096) contig++;
    }
    int same = 0; for (int i = 0; i < NPG; i++) same += vcol[i] == pcol[i];
    printf("pool %d pages, pagemap failures %d, phys-contiguous successors %d, vcol==pcol %d\n", NPG, bad, contig, same);
    int hist[32] = {0}; for (int i = 0; i < NPG; i++) hist[pcol[i]]++;
    printf("pcol histogram:"); for (int c = 0; c < 32; c++) printf(" %d", hist[c]); printf("\n");
}
/* find unused page with given vcol mask/value and pcol mask/value */
static int find_pg(int vm, int vv, int pm, int pv) {
    for (int i = 0; i < NPG; i++)
        if (!used[i] && (vcol[i] & vm) == vv && (pcol[i] & pm) == pv) { used[i] = 1; return i; }
    return -1;
}
static char *pg(int i) { return pool + ((size_t)i << 12); }

/* selection types: A: pcol==0, vcol=j ; B: vcol==0, pcol=j ; C: both 0 ; D: vcol=pcol=j */
static int select_pages(char type, int k, int *out) {
    for (int j = 0; j < k; j++) {
        int c = j & 31, r = -1;
        switch (type) {
        case 'A': r = find_pg(31, c, 31, 0); break;
        case 'B': r = find_pg(31, 0, 31, c); break;
        case 'C': r = find_pg(31, 0, 31, 0); break;
        case 'D': r = find_pg(31, c, 31, c); break;
        }
        if (r < 0) return -1;
        out[j] = r;
    }
    return 0;
}
static void release(int *p, int k) { for (int j = 0; j < k; j++) used[p[j]] = 0; }

/* ---------- D side ---------- */
static double d_chase_pages(int *p, int k, int off) {
    char *a[64];
    for (int j = 0; j < k; j++) a[j] = pg(p[j]) + off;
    link_chain(a, k);
    return time_chase(a[0], 1000000, 5);
}
static double i_chain_pages(int *p, int k, int off) {
    char *a[64];
    for (int j = 0; j < k; j++) a[j] = pg(p[j]) + off;
    emit_chain(a, k, 0);
    __builtin___clear_cache(pool, pool + ((size_t)POOL_MB << 20));
    long reps = 1000000 / k;
    return time_code(a[0], reps, k, 5);
}

static void ksweep(int is_i) {
    const char *types = "ABCD";
    printf("# %s k-sweep, same in-page offset 0x%x; A: PA bits12-16 equal, VA distinct; B: VA equal, PA distinct; C: both equal; D: both distinct. cyc/access\n",
           is_i ? "L1I" : "L1D", is_i ? 0x100 : 0x200);
    printf("%s_k   k     A       B       C       D\n", is_i ? "I" : "D");
    for (int k = 1; k <= 16; k++) {
        double r[4];
        for (int t = 0; t < 4; t++) {
            int p[64];
            if (select_pages(types[t], k, p)) { r[t] = -1; continue; }
            r[t] = is_i ? i_chain_pages(p, k, 0x100) : d_chase_pages(p, k, 0x200);
            release(p, k);
        }
        printf("%s_k %3d %7.2f %7.2f %7.2f %7.2f\n", is_i ? "I" : "D", k, r[0], r[1], r[2], r[3]);
    }
}

/* way-size test: k lines whose PA (or VA) bits [12,m) are zero and bits [m,17) distinct; other domain distinct */
static void waysize(int is_i) {
    printf("# %s way-size test: k=3/4 lines, matched domain bits[12,m) equal, rest distinct; cyc/access\n", is_i ? "L1I" : "L1D");
    for (int dom = 0; dom < 2; dom++) {
        for (int m = 12; m <= 17; m++) {
            int nb = m - 12, mask = (1 << nb) - 1;
            double r[2];
            for (int kk = 0; kk < 2; kk++) {
                int k = 3 + kk, p[8], ok = 1;
                for (int j = 0; j < k; j++) {
                    int hi = (j << nb) & 31;   /* distinct upper bits where possible */
                    int other = (j * 5 + 1) & 31;
                    int r_ = dom == 0 ? find_pg(31, other, 31, hi) : find_pg(31, hi, 31, other);
                    (void)mask;
                    if (r_ < 0) { ok = 0; break; }
                    p[j] = r_;
                }
                if (!ok) { r[kk] = -1; continue; }
                r[kk] = is_i ? i_chain_pages(p, k, 0x100) : d_chase_pages(p, k, 0x200);
                release(p, k);
            }
            printf("%s_way dom=%s m=%2d (match bits 12..%d) k3 %7.2f k4 %7.2f\n", is_i ? "I" : "D", dom == 0 ? "PA" : "VA", m, m - 1, r[0], r[1]);
        }
    }
}

/* line size via conflict: P0+0, P1+0, P2+d with all-congruent pages */
static void lineconf(int is_i) {
    int p[3];
    if (select_pages('C', 3, p)) { printf("lineconf: no pages\n"); return; }
    printf("# %s line-size conflict test: chain P0+0 -> P1+0 -> P2+d, P0..P2 VA&PA congruent; cyc/access\n", is_i ? "L1I" : "L1D");
    for (int d = 0; d <= 160; d += (is_i ? 4 : 8)) {
        char *a[3] = {pg(p[0]), pg(p[1]), pg(p[2]) + d};
        double v;
        if (is_i) {
            emit_chain(a, 3, 0);
            __builtin___clear_cache(pool, pool + ((size_t)POOL_MB << 20));
            v = time_code(a[0], 300000, 3, 5);
        } else {
            link_chain(a, 3);
            v = time_chase(a[0], 1000000, 5);
        }
        printf("%s_line d=%3d %7.2f\n", is_i ? "I" : "D", d, v);
    }
    release(p, 3);
}

/* replacement-policy sequences over congruent lines */
static const char *seqs[] = {"AB", "ABC", "ABCD", "ABAC", "ABCB", "ABACAD", "ABACBC", "ABCBA", "ABBC", "AABBCC", "ABCAB", 0};
static void repl(int is_i) {
    printf("# %s replacement sequences (lines in one set, VA&PA congruent pages); cyc/access, 3 independent page sets\n", is_i ? "L1I" : "L1D");
    for (int set = 0; set < 3; set++) {
        int p[4];
        if (select_pages('C', 4, p)) { printf("repl: no pages\n"); return; }
        for (int s = 0; seqs[s]; s++) {
            const char *q = seqs[s];
            int n = strlen(q), cnt[4] = {0};
            char *a[16];
            for (int j = 0; j < n; j++) {
                int L = q[j] - 'A';
                a[j] = pg(p[L]) + (is_i ? 8 : 8) * cnt[L];
                cnt[L]++;
            }
            double v;
            if (is_i) {
                emit_chain(a, n, 0);
                __builtin___clear_cache(pool, pool + ((size_t)POOL_MB << 20));
                v = time_code(a[0], 1000000 / n, n, 5);
            } else {
                link_chain(a, n);
                v = time_chase(a[0], 1000000 / n * n / 8 * 8, 5);
            }
            printf("%s_repl set%d %-7s %7.2f  per-iter %7.2f\n", is_i ? "I" : "D", set, q, v, v * n);
        }
        release(p, 4);
    }
}

/* ---------- alias tests ---------- */
static const int aj[] = {0, 1, 2, 3, 4, 7, 8, 16, 32};
#define NAJ 9
static char *map_aliases(int *fdout) {
    int fd = memfd_create("alias", 0);
    if (fd < 0) { perror("memfd"); return 0; }
    if (ftruncate(fd, 4096)) { perror("ftruncate"); return 0; }
    char *R = mmap(0, 2 << 20, PROT_NONE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    R = (char *)(((uintptr_t)R + (1 << 20) - 1) & ~(uintptr_t)((1 << 20) - 1));
    for (int i = 0; i < NAJ; i++) {
        void *m = mmap(R + aj[i] * 4096, 4096, PROT_READ | PROT_WRITE | PROT_EXEC, MAP_SHARED | MAP_FIXED, fd, 0);
        if (m == MAP_FAILED) { perror("mmap alias"); return 0; }
    }
    *fdout = fd;
    return R;
}

static void d_alias(void) {
    int fd; char *R = map_aliases(&fd);
    if (!R) return;
    memset(R, 0, 4096);
    printf("# L1D alias test: one physical page mapped at R+j*4K; pa(R)=%llx pa(R+4K)=%llx\n",
           (unsigned long long)v2p(R), (unsigned long long)v2p(R + 4096));
    for (int i = 0; i < NAJ; i++) {
        char *v1 = R, *v2 = R + aj[i] * 4096;
        *(char **)(v1 + 0) = v2 + 8;
        *(char **)(v2 + 8) = v1 + 0;
        double t = time_chase(v1, 1000000, 5);
        /* store via v1, load via v2 */
        long mism = 0;
        uint64_t c0 = rdcyc();
        for (long n = 0; n < 1000000; n++) {
            *(volatile long *)(v1 + 64) = n;
            long x = *(volatile long *)(v2 + 64);
            if (x != n) mism++;
        }
        uint64_t c1 = rdcyc();
        printf("D_alias j=%2d (VA delta %6d) chase v1+0<->v2+8: %7.2f cyc/access ; st v1/ld v2: %6.2f cyc/iter, mismatches %ld\n",
               aj[i], aj[i] * 4096, t, (double)(c1 - c0) / 1e6, mism);
    }
    /* 4-alias rotation */
    {
        char *v[4] = {R, R + 4096, R + 2 * 4096, R + 3 * 4096};
        for (int i = 0; i < 4; i++) *(char **)(v[i] + 8 * i) = v[(i + 1) % 4] + 8 * ((i + 1) % 4);
        printf("D_alias 4-way rotation j=0,1,2,3: %7.2f cyc/access\n", time_chase(v[0], 1000000, 5));
        char *w[4] = {R, R + 32 * 4096, R, R + 32 * 4096};
        for (int i = 0; i < 4; i++) *(char **)(w[i] + 8 * i) = w[(i + 1) % 4] + 8 * ((i + 1) % 4);
        printf("D_alias control rotation j=0,32,0,32: %7.2f cyc/access\n", time_chase(w[0], 1000000, 5));
    }
    close(fd);
}

static void run_alias(long n, void *entry, void *t1v, void *t2v) {
    register long a0 __asm__("a0") = n;
    register void *a1 __asm__("a1") = entry;
    register void *a2 __asm__("a2") = t1v;
    register void *a3 __asm__("a3") = t2v;
    __asm__ volatile("mv t1, %2\n\tmv t2, %3\n\tjalr ra, 0(%1)\n\t"
                     : "+r"(a0) : "r"(a1), "r"(a2), "r"(a3) : "ra", "t1", "t2", "memory");
}
static void i_alias(void) {
    int fd; char *R = map_aliases(&fd);
    if (!R) return;
    uint32_t *w = (uint32_t *)R;
    w[0] = I_ADDI_A0_M1;
    w[1] = enc_b(0, 10, 0, 16);     /* beqz a0, +16 -> w[5] */
    w[2] = 0x00030067;              /* jr t1 */
    w[3] = 0x00038067;              /* jr t2 */
    w[4] = I_NOP;
    w[5] = I_RET;
    for (int i = 0; i < NAJ; i++) __builtin___clear_cache(R + aj[i] * 4096, R + aj[i] * 4096 + 4096);
    printf("# L1I alias test: loop alternates fetch between R+0 and R+j*4K+12 (same physical line)\n");
    for (int i = 0; i < NAJ; i++) {
        char *v2 = R + aj[i] * 4096;
        long N = 1000000;
        run_alias(1000, R, v2 + 12, R);
        double best = 1e30;
        for (int t = 0; t < 5; t++) {
            uint64_t c0 = rdcyc();
            run_alias(N, R, v2 + 12, R);
            uint64_t c1 = rdcyc();
            double v = (double)(c1 - c0) / N;
            if (v < best) best = v;
        }
        printf("I_alias j=%2d (VA delta %6d): %7.2f cyc/iter (4 instr, 2 line fetches)\n", aj[i], aj[i] * 4096, best);
    }
    close(fd);
}

int main(int argc, char **argv) {
    pin(argc > 1 ? atoi(argv[1]) : 2);
    pool_init();
    ksweep(0);
    waysize(0);
    lineconf(0);
    repl(0);
    d_alias();
    ksweep(1);
    waysize(1);
    lineconf(1);
    repl(1);
    i_alias();
    /* repeat key tests once to check stability */
    printf("# repeat\n");
    ksweep(0);
    ksweep(1);
    return 0;
}
