#include "common.h"
#include <dirent.h>
#include <ctype.h>
#include <errno.h>
#include <linux/perf_event.h>
#include <sys/ioctl.h>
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


/* ---------------- PMU ---------------- */
static int npmu = 0, pfd[8]; static char pname[8][64];
static void pmu_init(void) {
    const char *base = "/sys/bus/event_source/devices/thead_xt_pmu";
    char path[512]; FILE *f; int type = -1;
    snprintf(path, sizeof path, "%s/type", base);
    if (!(f = fopen(path, "r"))) { printf("pmu: no type file\n"); return; }
    if (fscanf(f, "%d", &type) != 1) type = -1; fclose(f);
    snprintf(path, sizeof path, "%s/events", base);
    DIR *d = opendir(path);
    if (!d) { printf("pmu: no events dir\n"); return; }
    struct dirent *e;
    printf("pmu type %d events:", type);
    char names[128][64]; uint64_t cfgs[128]; int n = 0;
    while ((e = readdir(d)) && n < 128) {
        if (e->d_name[0] == '.') continue;
        char p2[700]; snprintf(p2, sizeof p2, "%s/%s", path, e->d_name);
        FILE *g = fopen(p2, "r"); if (!g) continue;
        char buf[128] = {0}; if (!fgets(buf, sizeof buf, g)) buf[0] = 0; fclose(g);
        unsigned long long v = 0; char *q = strstr(buf, "event=");
        if (q) v = strtoull(q + 6, 0, 0);
        printf(" %s=%s", e->d_name, buf[0] ? strtok(buf, "\n") : "?");
        snprintf(names[n], 64, "%s", e->d_name); cfgs[n] = v; n++;
    }
    printf("\n"); closedir(d);
    const char *want[4][2] = {{"icache", "miss"}, {"icache", "access"}, {"dcache", "read_miss"}, {"dcache", "read_access"}};
    for (int w = 0; w < 4; w++)
        for (int i = 0; i < n; i++) {
            char lo[64]; for (int c = 0; c < 64; c++) lo[c] = tolower((unsigned char)names[i][c]);
            if (strstr(lo, want[w][0]) && strstr(lo, want[w][1])) {
                struct perf_event_attr a; memset(&a, 0, sizeof a);
                a.size = sizeof a; a.type = type; a.config = cfgs[i]; a.disabled = 1; a.exclude_kernel = 1; a.exclude_hv = 1;
                int fd = syscall(SYS_perf_event_open, &a, 0, -1, -1, 0);
                printf("pmu open %s (0x%llx): %s\n", names[i], (unsigned long long)cfgs[i], fd >= 0 ? "ok" : strerror(errno));
                if (fd >= 0 && npmu < 8) { pfd[npmu] = fd; snprintf(pname[npmu], 64, "%s", names[i]); npmu++; }
                break;
            }
        }
}
static void pmu_start(void) { for (int i = 0; i < npmu; i++) { ioctl(pfd[i], PERF_EVENT_IOC_RESET, 0); ioctl(pfd[i], PERF_EVENT_IOC_ENABLE, 0); } }
static void pmu_stop(long long *v) { for (int i = 0; i < npmu; i++) { ioctl(pfd[i], PERF_EVENT_IOC_DISABLE, 0); if (read(pfd[i], &v[i], 8) != 8) v[i] = -1; } }
static char pmu_str[512];
/* run list with timing and, separately, counters; returns cycles/access, fills pmu_str with counts per access */
static double run_list_pmu(char **a, int n, int is_i) {
    double t = run_list(a, n, is_i);
    long long v[8];
    long reps = 200000 / n + 1, acc;
    if (is_i) { fn_t f = (fn_t)a[0]; pmu_start(); f(reps); pmu_stop(v); acc = reps * n; }
    else { acc = (200000 / 8) * 8; pmu_start(); sink = chase((void **)a[0], acc); pmu_stop(v); }
    int o = 0; pmu_str[0] = 0;
    for (int i = 0; i < npmu; i++) o += snprintf(pmu_str + o, sizeof pmu_str - o, " %s/acc=%.3f", pname[i], (double)v[i] / acc);
    return t;
}

static void lineconf2(int is_i, int base, int dmax, int step) {
    pl_t p[3];
    if (sel('C', 3, p)) return;
    printf("# %s line/index conflict: P0+B -> P1+B -> P2+B+d, B=0x%x (pages congruent in VA and PA)\n", is_i ? "L1I" : "L1D", base);
    int extra[] = {768, 1024, 1536, 2048, 2560, 3072};
    for (int i = 0;; i++) {
        int d = i * step;
        if (d > dmax) { int x = (d - dmax) / step - 1; if (x >= 6 || base + extra[x] + 32 > 4096) break; d = extra[x]; }
        char *a[3] = {va(&p[0]) + base, va(&p[1]) + base, va(&p[2]) + base + d};
        double t = run_list_pmu(a, 3, is_i);
        printf("%s_line B=0x%03x d=%4d %7.2f %s\n", is_i ? "I" : "D", base, d, t, pmu_str);
    }
    unplace(p, 3);
}

/* BTB-matched control: same layout as alias test (block j at +0x100+8j), but distinct physical pages */
static void btbctl(void) {
    printf("# L1I control: k=3 blocks at V_j+0x100+8j; distinct-PA pages with VA congruent (B) vs both congruent (C) vs VA distinct (D); then the 1-page alias case\n");
    const char *T = "BCD";
    for (int t = 0; t < 3; t++) for (int k = 3; k <= 4; k++) {
        pl_t p[4]; char *a[4];
        if (sel(T[t], k, p)) continue;
        for (int j = 0; j < k; j++) a[j] = va(&p[j]) + 0x100 + 8 * j;
        double v = run_list_pmu(a, k, 1);
        printf("I_btbctl type %c k=%d %7.2f %s\n", T[t], k, v, pmu_str);
        unplace(p, k);
    }
    int fd = memfd_create("al2", 0);
    if (fd < 0 || ftruncate(fd, 4096)) return;
    for (int k = 3; k <= 4; k++) {
        char *a[4];
        for (int j = 0; j < k; j++) { mmap(win2 + j * 32768, 4096, PROT_READ | PROT_WRITE | PROT_EXEC, MAP_SHARED | MAP_FIXED, fd, 0); a[j] = win2 + j * 32768 + 0x100 + 8 * j; }
        double v = run_list_pmu(a, k, 1);
        printf("I_btbctl alias-cong32K k=%d %7.2f %s\n", k, v, pmu_str);
        for (int j = 0; j < k; j++) munmap(win2 + j * 32768, 4096);
    }
    close(fd);
}

/* replacement with two sets: A-D at offset 0x100 of congruent pages, X-Z at offset 0x200 of other congruent pages */
static const char *seqs2[] = {"AB", "ABC", "ABAC", "ABACBC", "ABCBA", "ABBC", "AXYZ", "AXBYCZ", "ABXYZAC", "AXYZBAC", "XYZ", 0};
static void repl2(int is_i, int nsets) {
    printf("# %s replacement, 2 sets (A-D @0x100, X-Z @0x200); per-iteration cycles and PMU counts per access\n", is_i ? "L1I" : "L1D");
    for (int set = 0; set < nsets; set++) {
        pl_t p[7];
        if (sel('C', 7, p)) return;
        for (int s = 0; seqs2[s]; s++) {
            const char *q = seqs2[s]; int n = strlen(q), cnt[7] = {0}; char *a[16];
            for (int j = 0; j < n; j++) {
                int L = q[j] >= 'X' ? 4 + q[j] - 'X' : q[j] - 'A';
                a[j] = va(&p[L]) + (q[j] >= 'X' ? 0x200 : 0x100) + 8 * cnt[L]; cnt[L]++;
            }
            double v = run_list_pmu(a, n, is_i);
            printf("%s_repl2 set%d %-8s per-iter %7.2f %s\n", is_i ? "I" : "D", set, q, v * n, pmu_str);
        }
        unplace(p, 7);
    }
}

int main(int argc, char **argv) {
    setvbuf(stdout, NULL, _IOLBF, 0);
    pin(argc > 1 ? atoi(argv[1]) : 2);
    init();
    pmu_init();
    g_far = 0;
    btbctl();
    lineconf2(1, 0x100, 512, 4);
    lineconf2(1, 0x000, 256, 4);
    lineconf2(1, 0x200, 256, 4);
    repl2(1, 4);
    lineconf2(0, 0x100, 512, 8);
    repl2(0, 2);
    printf("# repeat I line B=0x100\n");
    lineconf2(1, 0x100, 512, 4);
    printf("mremap verify failures: %d\n", verify_fail);
    return 0;
}
