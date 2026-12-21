#include "common.h"
#include <linux/perf_event.h>
#include <sys/ioctl.h>

static int perf_open(uint32_t type, uint64_t cfg) {
    struct perf_event_attr a; memset(&a, 0, sizeof a);
    a.size = sizeof a; a.type = type; a.config = cfg; a.disabled = 1; a.exclude_kernel = 1; a.exclude_hv = 1;
    return syscall(SYS_perf_event_open, &a, 0, -1, -1, 0);
}

static void probe_perf(void) {
    struct { const char *n; uint32_t t; uint64_t c; } ev[] = {
        {"hw_cycles", PERF_TYPE_HARDWARE, PERF_COUNT_HW_CPU_CYCLES},
        {"hw_instr", PERF_TYPE_HARDWARE, PERF_COUNT_HW_INSTRUCTIONS},
        {"L1D_read_miss", PERF_TYPE_HW_CACHE, PERF_COUNT_HW_CACHE_L1D | (PERF_COUNT_HW_CACHE_OP_READ << 8) | (PERF_COUNT_HW_CACHE_RESULT_MISS << 16)},
        {"L1D_read_access", PERF_TYPE_HW_CACHE, PERF_COUNT_HW_CACHE_L1D | (PERF_COUNT_HW_CACHE_OP_READ << 8) | (PERF_COUNT_HW_CACHE_RESULT_ACCESS << 16)},
        {"L1I_read_miss", PERF_TYPE_HW_CACHE, PERF_COUNT_HW_CACHE_L1I | (PERF_COUNT_HW_CACHE_OP_READ << 8) | (PERF_COUNT_HW_CACHE_RESULT_MISS << 16)},
        {"L1I_read_access", PERF_TYPE_HW_CACHE, PERF_COUNT_HW_CACHE_L1I | (PERF_COUNT_HW_CACHE_OP_READ << 8) | (PERF_COUNT_HW_CACHE_RESULT_ACCESS << 16)},
    };
    for (unsigned i = 0; i < sizeof ev / sizeof ev[0]; i++) {
        int fd = perf_open(ev[i].t, ev[i].c);
        if (fd < 0) { printf("perf %s: open failed (%s)\n", ev[i].n, strerror(errno)); continue; }
        ioctl(fd, PERF_EVENT_IOC_RESET, 0); ioctl(fd, PERF_EVENT_IOC_ENABLE, 0);
        volatile long s = 0; for (long k = 0; k < 1000000; k++) s += k;
        ioctl(fd, PERF_EVENT_IOC_DISABLE, 0);
        long long v = -1; if (read(fd, &v, 8) != 8) v = -2;
        printf("perf %s: ok value=%lld (1M-iter loop)\n", ev[i].n, v);
        close(fd);
    }
}

static void dsize(int hp) {
    static const int kb[] = {4, 8, 12, 16, 20, 24, 28, 30, 32, 34, 36, 40, 44, 48, 52, 56, 60, 62, 64, 66, 68, 72, 80, 96, 112, 128, 160, 192, 256, 384, 512, 768, 1024, 1536, 2048, 4096, 8192};
    size_t maxsz = 8192u << 10;
    char *buf = alloc_buf(maxsz, hp, 0);
    if (!buf) { printf("dsize hp=%d alloc failed\n", hp); return; }
    printf("# dsize hp=%d stride=64 random chase: KB cyc/access\n", hp);
    for (unsigned s = 0; s < sizeof kb / sizeof kb[0]; s++) {
        size_t n = ((size_t)kb[s] << 10) / 64;
        char **a = malloc(n * sizeof *a); size_t *ix = malloc(n * sizeof *ix);
        for (size_t i = 0; i < n; i++) ix[i] = i;
        shuffle(ix, n);
        for (size_t i = 0; i < n; i++) a[i] = buf + ix[i] * 64;
        link_chain(a, n);
        long it = n * 8 > 2000000 ? (long)(n * 8) : 2000000;
        if (it > 8000000) it = 8000000;
        double v = time_chase(a[0], it, 3);
        printf("dsize hp=%d %6d KB %8.2f\n", hp, kb[s], v);
        free(a); free(ix);
    }
}

static void dline(void) {
    size_t blk = 1024, nb = 4096;
    char *buf = alloc_buf(nb * blk, 1, 0);
    static const int ds[] = {0, 8, 16, 24, 32, 40, 48, 56, 64, 72, 96, 120, 128, 136, 192, 248, 256, 264, 384, 512};
    size_t *ix = malloc(nb * sizeof *ix); char **a = malloc(2 * nb * sizeof *a);
    for (size_t i = 0; i < nb; i++) ix[i] = i;
    shuffle(ix, nb);
    printf("# dline: 4MB THP, random blocks of 1KB, per step: load b+0 then b+d (fwd) or b+d then b+0 (rev); cyc/step\n");
    for (unsigned k = 0; k < sizeof ds / sizeof ds[0]; k++) {
        int d = ds[k];
        for (int rev = 0; rev < 2; rev++) {
            size_t m = 0;
            for (size_t i = 0; i < nb; i++) {
                char *b = buf + ix[i] * blk;
                if (d == 0) { a[m++] = b; continue; }
                if (!rev) { a[m++] = b; a[m++] = b + d; } else { a[m++] = b + d; a[m++] = b; }
            }
            link_chain(a, m);
            long steps = 400000;
            long loads = d == 0 ? steps : 2 * steps;
            double v = time_chase(a[0], loads, 3) * (d == 0 ? 1 : 2);
            printf("dline d=%4d rev=%d %8.2f\n", d, rev, v);
        }
    }
}

static void isize(int spacing, int hp) {
    static const int kb[] = {4, 8, 16, 24, 32, 40, 48, 56, 60, 64, 68, 72, 80, 96, 128, 192, 256, 512, 1024};
    size_t maxsz = 1024u << 10;
    char *buf = alloc_buf(maxsz + 4096, hp, 1);
    if (!buf) { printf("isize alloc fail\n"); return; }
    printf("# isize spacing=%d hp=%d random jump chain: KB nblocks cyc/jump\n", spacing, hp);
    for (unsigned s = 0; s < sizeof kb / sizeof kb[0]; s++) {
        size_t n = ((size_t)kb[s] << 10) / spacing;
        char **a = malloc(n * sizeof *a); size_t *ix = malloc(n * sizeof *ix);
        for (size_t i = 0; i < n; i++) ix[i] = i;
        shuffle(ix, n);
        for (size_t i = 0; i < n; i++) a[i] = buf + ix[i] * spacing;
        emit_chain(a, n, 0);
        __builtin___clear_cache(buf, buf + maxsz + 4096);
        long reps = 3000000 / n; if (reps < 4) reps = 4;
        double v = time_code(a[0], reps, n, 3);
        printf("isize sp=%d hp=%d %6d KB %6zu %8.2f\n", spacing, hp, kb[s], n, v);
        free(a); free(ix);
    }
}

static void iline(void) {
    size_t blk = 512, nb = 1024;
    char *buf = alloc_buf(nb * blk, 1, 1);
    size_t *ix = malloc(nb * sizeof *ix); char **a = malloc(nb * sizeof *a);
    for (size_t i = 0; i < nb; i++) ix[i] = i;
    shuffle(ix, nb);
    for (size_t i = 0; i < nb; i++) a[i] = buf + ix[i] * blk;
    printf("# iline: 512KB THP code, 1024 blocks @512B random order, block = k nops + jal; cyc/block\n");
    for (int k = 0; k <= 72; k += 2) {
        emit_chain(a, nb, k);
        __builtin___clear_cache(buf, buf + nb * blk);
        double v = time_code(a[0], 3000, nb, 3);
        printf("iline nops=%3d bytes_exec=%4d %8.2f\n", k, 4 * k + 4, v);
    }
}

int main(int argc, char **argv) {
    int cpu = argc > 1 ? atoi(argv[1]) : 2;
    pin(cpu);
    double t0 = now_ns(); uint64_t c0 = rdcyc(), i0 = rdinst();
    volatile long s = 0; for (long k = 0; k < 200000000; k++) s += k;
    double t1 = now_ns(); uint64_t c1 = rdcyc(), i1 = rdinst();
    printf("rdcycle freq = %.1f MHz, IPC of add loop = %.2f\n", (c1 - c0) / (t1 - t0) * 1e3, (double)(i1 - i0) / (c1 - c0));
    probe_perf();
    char *t = alloc_buf(4 << 20, 1, 0);
    printf("pagemap: va %p -> pa %llx ; va+2MB-4K -> pa %llx (THP contiguous if diff = 0x1ff000)\n", t,
           (unsigned long long)v2p(t), (unsigned long long)v2p(t + (2 << 20) - 4096));
    char *h = alloc_buf(4 << 20, 2, 0);
    printf("MAP_HUGETLB: %s\n", h ? "ok" : "failed");
    dsize(0);
    dsize(1);
    dline();
    isize(64, 0);
    isize(64, 1);
    isize(32, 1);
    isize(128, 1);
    isize(256, 1);
    iline();
    return 0;
}
