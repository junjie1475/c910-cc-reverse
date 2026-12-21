#include "common.h"
/* j4: decouple VA and PA colours with mremap: physical pages chosen from a pool by PA (pagemap),
   then moved (mremap) to window slots with chosen VA. Window = 1MB so direct jal reaches. */

#define POOL_MB 64
#define NPG (POOL_MB * 256)
#define NSLOT 256
static char *pool, *win, *win2;
static uint64_t pas[NPG];
static char used[NPG], slot_used[NSLOT];
static int verify_fail = 0;

static char *pg(int i) { return pool + ((size_t)i << 12); }
static int pcol(int i) { return (pas[i] >> 12) & 31; }

static void init(void) {
    pool = alloc_buf((size_t)POOL_MB << 20, 0, 1);
    for (int i = 0; i < NPG; i++) pas[i] = v2p(pg(i));
    char *r = mmap(0, 8 << 20, PROT_NONE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    win = (char *)(((uintptr_t)r + (2 << 20) - 1) & ~(uintptr_t)((2 << 20) - 1));
    win2 = win + (2 << 20);
    int contig = 0; for (int i = 1; i < NPG; i++) contig += pas[i] == pas[i - 1] + 4096;
    printf("pool %d pages, phys-contiguous successors %d, win=%p win2=%p\n", NPG, contig, win, win2);
}
static int find_pg(int pm, int pv) {
    for (int i = 0; i < NPG; i++) if (!used[i] && (pcol(i) & pm) == pv) { used[i] = 1; return i; }
    return -1;
}
static int find_slot(int vm, int vv) {
    for (int s = 0; s < NSLOT; s++) if (!slot_used[s] && (s & vm) == vv) { slot_used[s] = 1; return s; }
    return -1;
}
typedef struct { int pidx, slot; } pl_t;
static int place(pl_t *p) {
    void *r = mremap(pg(p->pidx), 4096, 4096, MREMAP_MAYMOVE | MREMAP_FIXED, win + p->slot * 4096);
    if (r == MAP_FAILED) { perror("mremap"); exit(1); }
    if (v2p(win + p->slot * 4096) != pas[p->pidx]) verify_fail++;
    return 0;
}
static void unplace(pl_t *p, int k) {
    for (int j = 0; j < k; j++) {
        void *r = mremap(win + p[j].slot * 4096, 4096, 4096, MREMAP_MAYMOVE | MREMAP_FIXED, pg(p[j].pidx));
        if (r == MAP_FAILED) { perror("mremap back"); exit(1); }
        used[p[j].pidx] = 0; slot_used[p[j].slot] = 0;
    }
}
static int get(int pm, int pv, int vm, int vv, pl_t *o) {
    o->pidx = find_pg(pm, pv); o->slot = find_slot(vm, vv);
    if (o->pidx < 0 || o->slot < 0) return -1;
    place(o);
    return 0;
}
static char *va(pl_t *p) { return win + p->slot * 4096; }

/* type: A: PA bits12-14 equal, VA distinct; B: VA equal, PA distinct; C: both equal; D: both distinct */
static int sel(char t, int k, pl_t *o) {
    for (int j = 0; j < k; j++) {
        int c = j & 7, r = -1;
        switch (t) {
        case 'A': r = get(7, 0, 7, c, &o[j]); break;
        case 'B': r = get(7, c, 7, 0, &o[j]); break;
        case 'C': r = get(7, 0, 7, 0, &o[j]); break;
        case 'D': r = get(7, c, 7, c, &o[j]); break;
        }
        if (r) { printf("sel fail %c %d\n", t, k); return -1; }
    }
    return 0;
}
static void flush(void) { __builtin___clear_cache(win, win + (4 << 20)); }

static double run_list(char **a, int n, int is_i) {
    if (is_i) { emit_chain(a, n, 0); flush(); return time_code(a[0], 1000000 / n + 1, n, 5); }
    link_chain(a, n); return time_chase(a[0], 1000000, 5);
}
static double run_pl(pl_t *p, int k, int is_i, int off) {
    char *a[64];
    for (int j = 0; j < k; j++) a[j] = va(&p[j]) + off;
    return run_list(a, k, is_i);
}

static void ksweep(int is_i) {
    const char *T = "ABCD";
    printf("# %s k-sweep (direct jal for I), offset %s; colours = addr bits 12-14. A: PA equal/VA distinct, B: VA equal/PA distinct, C: both equal, D: both distinct\n",
           is_i ? "L1I" : "L1D", is_i ? "0x100" : "0x200");
    for (int k = 1; k <= 10; k++) {
        double r[4];
        for (int t = 0; t < 4; t++) {
            pl_t p[16];
            if (sel(T[t], k, p)) { r[t] = -1; continue; }
            r[t] = run_pl(p, k, is_i, is_i ? 0x100 : 0x200);
            unplace(p, k);
        }
        printf("%s_k %2d  A %7.2f  B %7.2f  C %7.2f  D %7.2f\n", is_i ? "I" : "D", k, r[0], r[1], r[2], r[3]);
    }
}

static void waysize(int is_i) {
    printf("# %s way-size test (bits 12-16): k lines, matched-domain bits[12,m) equal & bits[m,17) distinct, other domain distinct\n", is_i ? "L1I" : "L1D");
    for (int dom = 0; dom < 2; dom++)
        for (int m = 12; m <= 17; m++) {
            double r[2];
            for (int kk = 0; kk < 2; kk++) {
                int k = 3 + kk, nb = m - 12; pl_t p[8]; int ok = 1;
                for (int j = 0; j < k; j++) {
                    int hi = (j << nb) & 31, oth = (j * 5 + 1) & 31;
                    int r_ = dom == 0 ? get(31, hi, 31, oth, &p[j]) : get(31, oth, 31, hi, &p[j]);
                    if (r_) { ok = 0; unplace(p, j); break; }
                }
                if (!ok) { r[kk] = -1; continue; }
                r[kk] = run_pl(p, k, is_i, is_i ? 0x100 : 0x200);
                unplace(p, k);
            }
            printf("%s_way dom=%s m=%2d (bits 12..%2d equal) k3 %7.2f k4 %7.2f\n", is_i ? "I" : "D", dom ? "VA" : "PA", m, m - 1, r[0], r[1]);
        }
}

static void lineconf(int is_i) {
    pl_t p[3];
    if (sel('C', 3, p)) return;
    printf("# %s line-size conflict: P0+0x100 -> P1+0x100 -> P2+0x100+d (pages congruent in VA and PA)\n", is_i ? "L1I" : "L1D");
    for (int d = 0; d <= 160; d += is_i ? 4 : 8) {
        char *a[3] = {va(&p[0]) + 0x100, va(&p[1]) + 0x100, va(&p[2]) + 0x100 + d};
        printf("%s_line d=%3d %7.2f\n", is_i ? "I" : "D", d, run_list(a, 3, is_i));
    }
    unplace(p, 3);
}

static const char *seqs[] = {"AB", "ABC", "ABCD", "ABAC", "ABCB", "ABACAD", "ABACBC", "ABCBA", "ABBC", "AABBCC", "ABCAB", 0};
static void repl(int is_i) {
    printf("# %s replacement sequences, lines A..D in one set (pages congruent in VA and PA); per-iteration cycles\n", is_i ? "L1I" : "L1D");
    for (int set = 0; set < 3; set++) {
        pl_t p[4];
        if (sel('C', 4, p)) return;
        for (int s = 0; seqs[s]; s++) {
            const char *q = seqs[s]; int n = strlen(q), cnt[4] = {0}; char *a[16];
            for (int j = 0; j < n; j++) { int L = q[j] - 'A'; a[j] = va(&p[L]) + 0x100 + 8 * cnt[L]; cnt[L]++; }
            double v = run_list(a, n, is_i);
            printf("%s_repl set%d %-7s per-access %7.2f per-iter %7.2f\n", is_i ? "I" : "D", set, q, v, v * n);
        }
        unplace(p, 4);
    }
}

/* alias chains: one physical page (memfd) mapped at several VAs in win2; block j at V_j+0x100+8j */
static void alias(int is_i) {
    int fd = memfd_create("al", 0);
    if (fd < 0 || ftruncate(fd, 4096)) { perror("memfd"); return; }
    struct { const char *name; int k; long step; } cfg[] = {
        {"cong32K k=2", 2, 32768}, {"cong32K k=3", 3, 32768}, {"cong32K k=4", 4, 32768},
        {"cong128K k=3", 3, 131072}, {"noncong4K k=3", 3, 4096}, {"noncong4K k=4", 4, 4096}, {"same VA k=3", 3, 0},
    };
    printf("# %s alias test: one physical page mapped at V_j = base + j*step; chain V_0+0x100 -> V_1+0x108 -> ... (same physical line)\n", is_i ? "L1I" : "L1D");
    for (unsigned c = 0; c < sizeof cfg / sizeof cfg[0]; c++) {
        char *a[8];
        for (int j = 0; j < cfg[c].k; j++) {
            char *v = win2 + j * cfg[c].step;
            if (cfg[c].step || j == 0)
                if (mmap(v, 4096, PROT_READ | PROT_WRITE | PROT_EXEC, MAP_SHARED | MAP_FIXED, fd, 0) == MAP_FAILED) { perror("mmap"); return; }
            a[j] = v + 0x100 + 8 * j;
        }
        double t = run_list(a, cfg[c].k, is_i);
        printf("%s_alias %-14s %7.2f  (pa check %d)\n", is_i ? "I" : "D", cfg[c].name, t,
               v2p(win2 + cfg[c].step) == v2p(win2));
        for (int j = 0; j < cfg[c].k; j++) if (cfg[c].step || j == 0) munmap(win2 + j * cfg[c].step, 4096);
    }
    close(fd);
}


/* L1I replacement with filler accesses between the set-S references, to defeat any small L0/fetch buffer
   that could filter hits away from the L1I. Fillers are lines in other sets (hits after warm-up). */
static const char *fseqs[] = {"AB", "ABC", "ABAC", "ABCB", "ABCBA", "ABACBC", 0};
static void repl_fill(int is_i, int nsets) {
    static const int ns[] = {0, 1, 2, 4, 8, 12, 16, 24, 32};
    printf("# %s replacement with n filler lines after each set-S access; per-iteration cycles (whole chain)\n", is_i ? "L1I" : "L1D");
    for (int set = 0; set < nsets; set++) {
        pl_t p[6];
        if (sel('C', 6, p)) return;
        char *fill[96];
        for (int i = 0; i < 96; i++) fill[i] = va(&p[4 + i / 48]) + 0x400 + 64 * (i % 48);
        for (unsigned ni = 0; ni < sizeof ns / sizeof ns[0]; ni++) {
            int n = ns[ni];
            printf("%s_fill set%d n=%2d", is_i ? "I" : "D", set, n);
            for (int s = 0; fseqs[s]; s++) {
                const char *q = fseqs[s]; int L = strlen(q), cnt[4] = {0}, m = 0, fc = 0;
                static char *a[2048];
                for (int j = 0; j < L; j++) {
                    int c = q[j] - 'A';
                    a[m++] = va(&p[c]) + 0x100 + 8 * cnt[c]; cnt[c]++;
                    for (int f = 0; f < n; f++, fc++) a[m++] = fill[fc % 96] + 8 * (fc / 96);
                }
                double v = run_list(a, m, is_i);
                printf("  %s %7.2f", q, v * m);
            }
            printf("\n");
        }
        unplace(p, 6);
    }
}

int main(int argc, char **argv) {
    setvbuf(stdout, NULL, _IOLBF, 0);
    pin(argc > 1 ? atoi(argv[1]) : 2);
    init();
    g_far = 0;
    repl_fill(1, 3);
    repl_fill(0, 1);
    printf("# repeat L1I\n");
    repl_fill(1, 2);
    printf("mremap verify failures: %d\n", verify_fail);
    return 0;
}
