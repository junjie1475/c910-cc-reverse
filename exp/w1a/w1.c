#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <signal.h>
#include <setjmp.h>
#include <sched.h>
#include <stdint.h>
#include <sys/mman.h>
#include <ucontext.h>
#include <unistd.h>
#include <time.h>

typedef void (*gfn)(long, long, long);
extern gfn gtab[];
extern long gNS[], gNN;
extern void fault_ret(void);
extern void th_civa(void *), th_sync(void), touch(void *);
extern long rd_cycle(void), rd_time(void), time_load(void *), time_empty(void);

static volatile int faults;
static sigjmp_buf jb;
static volatile int probing;
static void segv(int s, siginfo_t *si, void *uc) {
  ucontext_t *u = uc;
  if (probing) siglongjmp(jb, 1);
  faults++;
  u->uc_mcontext.__gregs[0] = (long)fault_ret;  /* REG_PC */
}
static void sigill(int s, siginfo_t *si, void *uc) { if (probing) siglongjmp(jb, 1); _exit(99); }

static int use_civa = 1;
static char *evbuf; static size_t evsz = 16u << 20;
static void evict_all(void) { volatile char *p = evbuf; long s = 0; for (size_t i = 0; i < evsz; i += 64) s += p[i]; (void)s; }
static inline void flush(void *p) { if (use_civa) th_civa(p); }
static inline void sync_(void) { if (use_civa) th_sync(); asm volatile("fence rw,rw" ::: "memory"); }

static int cmpl(const void *a, const void *b) { long x = *(long *)a, y = *(long *)b; return x < y ? -1 : x > y; }
static void pct(const char *nm, long *v, int n) {
  qsort(v, n, sizeof(long), cmpl);
  printf("  %-28s p1=%ld p10=%ld p50=%ld p90=%ld p99=%ld\n", nm, v[n / 100], v[n / 10], v[n / 2], v[n * 9 / 10], v[n * 99 / 100]);
}

static char *mem;
#define PG 4096
static char *target, *dummy, *validp, *boundp;
static long thr;

int main(int argc, char **argv) {
  int TR = argc > 1 ? atoi(argv[1]) : 400;
  int cpu = argc > 2 ? atoi(argv[2]) : 2;
  cpu_set_t cs; CPU_ZERO(&cs); CPU_SET(cpu, &cs);
  if (sched_setaffinity(0, sizeof cs, &cs)) perror("affinity");
  struct sigaction sa; memset(&sa, 0, sizeof sa); sa.sa_flags = SA_SIGINFO | SA_NODEFER;
  sa.sa_sigaction = segv; sigaction(SIGSEGV, &sa, 0); sigaction(SIGBUS, &sa, 0);
  sa.sa_sigaction = sigill; sigaction(SIGILL, &sa, 0);
  mem = mmap(0, 64 * PG, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS | MAP_POPULATE, -1, 0);
  memset(mem, 1, 64 * PG);
  target = mem + 8 * PG + 1024; dummy = mem + 20 * PG + 2048; validp = mem + 30 * PG + 512; boundp = mem + 40 * PG + 3072;
  *(long *)boundp = 16;
  evbuf = malloc(evsz); memset(evbuf, 1, evsz);

  /* primitive checks */
  probing = 1;
  if (sigsetjmp(jb, 1) == 0) { long c = rd_cycle(); printf("rdcycle OK %ld\n", c); } else { printf("rdcycle SIGILL\n"); return 1; }
  if (sigsetjmp(jb, 1) == 0) { th_civa(target); th_sync(); printf("th.dcache.civa + th.sync OK\n"); } else { printf("civa SIGILL -> eviction fallback\n"); use_civa = 0; }
  probing = 0;
  { struct timespec a, b; long c0 = rd_cycle(), t0 = rd_time(); clock_gettime(CLOCK_MONOTONIC, &a);
    do clock_gettime(CLOCK_MONOTONIC, &b); while ((b.tv_sec - a.tv_sec) * 1e9 + (b.tv_nsec - a.tv_nsec) < 2e8);
    long c1 = rd_cycle(), t1 = rd_time(); double ns = (b.tv_sec - a.tv_sec) * 1e9 + (b.tv_nsec - a.tv_nsec);
    printf("cycle freq %.1f MHz, time freq %.3f MHz\n", (c1 - c0) / ns * 1e3, (t1 - t0) / ns * 1e3); }

  /* calibration */
  int CN = 2000; long *v = malloc(sizeof(long) * CN), *v2 = malloc(sizeof(long) * CN);
  printf("calibration (cycles):\n");
  for (int i = 0; i < CN; i++) v[i] = time_empty(); pct("empty", v, CN);
  for (int i = 0; i < CN; i++) { touch(target); touch(target); v[i] = time_load(target); } pct("L1 hit", v, CN);
  memcpy(v2, v, sizeof(long) * CN);
  if (use_civa) { for (int i = 0; i < CN; i++) { touch(target); flush(target); sync_(); v[i] = time_load(target); } pct("after civa+sync", v, CN); }
  for (int i = 0; i < 300; i++) { touch(target); evict_all(); v[i] = time_load(target); } pct("after 16MB sweep", v, 300);
  { long *hv = v2; long hm = hv[CN / 2];
    for (int i = 0; i < CN; i++) { touch(target); flush(target); sync_(); v[i] = time_load(target); } qsort(v, CN, sizeof(long), cmpl);
    thr = (hm + v[CN / 2]) / 2; if (thr > hv[CN * 99 / 100] + 10 && hv[CN*99/100] < v[CN/100]) thr = (hv[CN * 99 / 100] + v[CN / 100]) / 2;
    printf("threshold = %ld (hit<thr)\n", thr); }
  /* bound load latency check */
  for (int i = 0; i < CN; i++) { touch(boundp); flush(boundp); sync_(); v[i] = time_load(boundp); } pct("bound after civa", v, CN);

  int NN = gNN;
  const char *tn[3] = {"a_fault", "b_branch_reg", "c_branch_flushedbound"};
  const char *fn[3] = {"indep_addi", "nop", "dep_chain"};
  long xs[3][32]; char *tg[3][32];
  for (int m = 0; m < 3; m++) for (int i = 0; i < 32; i++) {
    xs[m][i] = (m == 2) ? 100 : 0; tg[m][i] = dummy;
    if (i == 31) { tg[m][i] = target; if (m == 0) xs[m][i] = 100; }
  }
  printf("\nRESULTS: hit%% of target line. ATT=attack, ARCH=architectural control (should be ~100), NOSPEC=no-transient control (should be ~0). medATT=median latency in attack\n");
  for (int pass = 0; pass < 2; pass++)
  for (int tr = 0; tr < 3; tr++) for (int f = 0; f < 3; f++) {
    printf("== pass %d trig %s fill %s\n", pass, tn[tr], fn[f]);
    printf("%5s %6s %6s %6s %7s\n", "N", "ATT", "ARCH", "NOSPEC", "medATT");
    for (int ni = 0; ni < NN; ni++) {
      gfn g = gtab[(tr * 3 + f) * NN + ni];
      int hit[3] = {0, 0, 0}; long *lat = v;
      for (int t = 0; t < TR; t++) for (int m = 0; m < 3; m++) {
        if (tr == 0) {
          g((long)validp, 0, (long)dummy);  /* warm icache/arch path */
          flush(target); sync_();
          if (m == 0) g(0, 0, (long)target);
          else if (m == 1) g((long)validp, 0, (long)target);
          else g(0, 0, (long)dummy);
        } else {
          long bnd = tr == 1 ? 16 : (long)boundp;
          for (int i = 0; i < 32; i++) {
            flush(tg[m][i]); flush(boundp); sync_();
            g(xs[m][i], bnd, (long)tg[m][i]);
          }
        }
        long l = time_load(target);
        if (l < thr) hit[m]++;
        if (m == 0) lat[t] = l;
      }
      qsort(lat, TR, sizeof(long), cmpl);
      printf("%5ld %6.1f %6.1f %6.1f %7ld\n", gNS[ni], 100.0 * hit[0] / TR, 100.0 * hit[1] / TR, 100.0 * hit[2] / TR, lat[TR / 2]);
      fflush(stdout);
    }
  }
  printf("faults=%d\n", faults);
  return 0;
}
