// Cross-address-space direction predictor persistence test.
// A JIT block of N test branches (each preceded by H always-taken filler branches)
// is placed at a fixed VA. A trainer runs it K times with pattern T, then a victim
// (same thread / other thread / other process) runs it once with pattern V and is timed.
// Contrast: victim cycles when T==V (match) vs T==~V (mismatch) vs trainer idle.
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <unistd.h>
#include <sched.h>
#include <signal.h>
#include <setjmp.h>
#include <pthread.h>
#include <time.h>
#include <sys/mman.h>
#include <sys/wait.h>
#include <sys/syscall.h>
#include <linux/perf_event.h>
#include <math.h>

#define BASE ((uintptr_t)0x20000000UL)
#define REGION (8UL << 20)

typedef long (*blk_fn)(const uint8_t *);

static int g_use_rdcycle = 1;
static inline uint64_t now(void) {
  if (g_use_rdcycle) {
    uint64_t c;
    asm volatile("rdcycle %0" : "=r"(c)::"memory");
    return c;
  }
  struct timespec ts;
  clock_gettime(CLOCK_MONOTONIC, &ts);
  return (uint64_t)ts.tv_sec * 1000000000ull + ts.tv_nsec;
}
static sigjmp_buf jb;
static void onill(int s) { (void)s; siglongjmp(jb, 1); }
static void probe_rdcycle(void) {
  signal(SIGILL, onill);
  if (sigsetjmp(jb, 1) == 0) {
    uint64_t a, b;
    asm volatile("rdcycle %0" : "=r"(a));
    for (volatile int i = 0; i < 100000; i++);
    asm volatile("rdcycle %0" : "=r"(b));
    g_use_rdcycle = (b > a);
    printf("# rdcycle ok, delta for 100k loop = %llu\n", (unsigned long long)(b - a));
  } else {
    g_use_rdcycle = 0;
    printf("# rdcycle SIGILL, using clock_gettime ns\n");
  }
  signal(SIGILL, SIG_DFL);
}

static void pin(int cpu) {
  cpu_set_t s; CPU_ZERO(&s); CPU_SET(cpu, &s);
  if (sched_setaffinity(0, sizeof s, &s)) { perror("affinity"); exit(1); }
}

// ---- params
static int N = 64, H = 32, K = 8, R = 3000, CPUV = 2, CPUT = 2, PAT = 0;
static long OFF = 0;
static unsigned long long SEED = 1;
static const char *MODE = "inline";

static uint32_t enc_addi(int rd, int rs1, int imm) { return ((uint32_t)(imm & 0xfff) << 20) | (rs1 << 15) | (0 << 12) | (rd << 7) | 0x13; }
static uint32_t enc_lbu(int rd, int rs1, int imm) { return ((uint32_t)(imm & 0xfff) << 20) | (rs1 << 15) | (4 << 12) | (rd << 7) | 0x03; }
static uint32_t enc_bne(int rs1, int rs2, int off) {
  uint32_t im = (uint32_t)off;
  return (((im >> 12) & 1) << 31) | (((im >> 5) & 0x3f) << 25) | (rs2 << 20) | (rs1 << 15) | (1 << 12) |
         (((im >> 1) & 0xf) << 8) | (((im >> 11) & 1) << 7) | 0x63;
}

static uint8_t *region;
static blk_fn map_and_jit(long off) {
  if (!region) {
    void *p = mmap((void *)BASE, REGION, PROT_READ | PROT_WRITE | PROT_EXEC,
                   MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED_NOREPLACE, -1, 0);
    if (p == MAP_FAILED || (uintptr_t)p != BASE) { perror("mmap fixed"); exit(1); }
    region = p;
  }
  uint32_t *c = (uint32_t *)(region + 0x100000 + off);
  int n = 0;
  c[n++] = enc_addi(31, 0, 1);  // t6 = 1
  c[n++] = enc_addi(11, 0, 0);  // a1 = 0
  int CH = getenv("CHUNK") ? atoi(getenv("CHUNK")) : 0, Wd = CH / 4;
  if (Wd) while (n % Wd) c[n++] = 0x00000013;
  for (int i = 0; i < N; i++) {
    if (!Wd) {
      for (int h = 0; h < H; h++) { c[n++] = enc_bne(31, 0, 8); c[n++] = 0x00000013; }
      c[n++] = enc_lbu(5, 10, i);   // t0 = dirs[i]
      c[n++] = enc_bne(5, 0, 8);    // taken iff dirs[i]!=0
      c[n++] = enc_addi(11, 11, 1);
    } else {  // each branch alone in its own CH-byte aligned chunk
      for (int h = 0; h < H; h++) { c[n] = enc_bne(31, 0, CH); for (int j = 1; j < Wd; j++) c[n + j] = 0x00000013; n += Wd; }
      c[n] = enc_lbu(5, 10, i); c[n + 1] = enc_bne(5, 0, CH - 4); c[n + 2] = enc_addi(11, 11, 1);
      for (int j = 3; j < Wd; j++) c[n + j] = 0x00000013;
      n += Wd;
    }
  }
  c[n++] = enc_addi(10, 11, 0);
  c[n++] = 0x00008067;  // ret
  __builtin___clear_cache((char *)c, (char *)(c + n));
  return (blk_fn)c;
}

static uint8_t PV[2][2048], PT[2][2048];  // victim / trainer pattern copies: [0]=P, [1]=~P
static void make_patterns(void) {
  unsigned long long x = 0x9e3779b97f4a7c15ull;
  for (int i = 0; i < N; i++) {
    x ^= x << 13; x ^= x >> 7; x ^= x << 17;
    uint8_t b = PAT == 1 ? 1 : (uint8_t)(x & 1);
    PV[0][i] = PT[0][i] = b; PV[1][i] = PT[1][i] = !b;
  }
}
static __thread unsigned long long rs;
static int VFIX = -1;
static int pm_fd = -1, pb_fd = -1;
static int perf_open(uint32_t type, uint64_t cfg) {
  struct perf_event_attr a; memset(&a, 0, sizeof a); a.size = sizeof a; a.type = type; a.config = cfg;
  a.exclude_kernel = 1; a.exclude_hv = 1;
  return (int)syscall(SYS_perf_event_open, &a, 0, -1, -1, 0);
}
static inline uint64_t pmr(int fd) { uint64_t v = 0; if (fd >= 0 && read(fd, &v, 8) != 8) v = 0; return v; }
static unsigned long long rnd(void) { rs ^= rs << 13; rs ^= rs >> 7; rs ^= rs << 17; return rs; }

// per round: rv in {0,1} victim pattern; rt in {0,1,2}: 0 = trainer same as victim, 1 = opposite, 2 = idle
static void draw(int *rv, int *rt) { unsigned long long v = rnd(); *rv = VFIX >= 0 ? VFIX : (int)(v & 1); *rt = (int)((v >> 8) % 3); }

static int fdv[2], fdt[2];  // fdt: victim->trainer token ; fdv: trainer->victim done
static blk_fn tfn, vfn;

static void trainer_loop(void) {
  char ch;
  rs = SEED;
  volatile long sink = 0;
  for (int r = 0; r < R; r++) {
    int rv, rt; draw(&rv, &rt);
    if (read(fdt[0], &ch, 1) != 1) _exit(3);
    if (rt != 2) { const uint8_t *p = PT[rt == 0 ? rv : !rv]; for (int k = 0; k < K; k++) sink += tfn(p); }
    if (write(fdv[1], &ch, 1) != 1) _exit(4);
  }
}
static void *trainer_thread(void *a) { (void)a; pin(CPUT); trainer_loop(); return 0; }

static uint64_t *res1, *res2, *res3, *mis1, *mis2, *mis3; static int *crv, *crt;

static void victim_loop(int external) {
  char ch = 'x';
  rs = SEED;
  volatile long sink = 0;
  int pfd[2]; if (pipe(pfd)) exit(1);
  for (int r = 0; r < R; r++) {
    int rv, rt; draw(&rv, &rt);
    if (external) {
      if (write(fdt[1], &ch, 1) != 1) exit(5);
      if (read(fdv[0], &ch, 1) != 1) exit(6);
    } else {
      if (rt != 2) { const uint8_t *p = PT[rt == 0 ? rv : !rv]; for (int k = 0; k < K; k++) sink += tfn(p); }
      if (!strcmp(MODE, "inline_sys")) {
        if (write(pfd[1], &ch, 1) != 1 || read(pfd[0], &ch, 1) != 1) exit(7);
        sched_yield(); getppid();
      }
    }
    uint64_t m0 = pmr(pm_fd);
    uint64_t t0 = now(); sink += vfn(PV[rv]); uint64_t t1 = now();
    uint64_t m1 = pmr(pm_fd);
    sink += vfn(PV[rv]);
    uint64_t m2 = pmr(pm_fd);
    uint64_t t2 = now(); sink += vfn(PV[rv]); uint64_t t3 = now();
    uint64_t m3 = pmr(pm_fd);
    res1[r] = t1 - t0; res2[r] = t3 - t2; res3[r] = t3 - t2; crv[r] = rv; crt[r] = rt;
    mis1[r] = m1 - m0; mis2[r] = m2 - m1; mis3[r] = m3 - m2;
  }
}

static int cmpu(const void *a, const void *b) { uint64_t x = *(uint64_t *)a, y = *(uint64_t *)b; return x < y ? -1 : x > y; }
static void stats(const char *tag, uint64_t *v, int n) {
  if (!n) { printf(" %s:n=0", tag); return; }
  qsort(v, n, sizeof *v, cmpu);
  double m = 0; int lo = n / 10, hi = n - n / 10; for (int i = lo; i < hi; i++) m += v[i]; m /= (hi - lo);
  printf(" %s:n=%d med=%llu p10=%llu p90=%llu tmean=%.1f", tag, n, (unsigned long long)v[n / 2],
         (unsigned long long)v[n / 10], (unsigned long long)v[n * 9 / 10], m);
}
static double mwz(const uint64_t *a, int na, const uint64_t *b, int nb) {  // z>0 => b tends larger
  int n = na + nb; uint64_t *v = malloc(n * 8); int *g = malloc(n * 4); for (int i = 0; i < na; i++) v[i] = a[i];
  for (int i = 0; i < nb; i++) v[na + i] = b[i];
  int *ix = malloc(n * 4); for (int i = 0; i < n; i++) ix[i] = i;
  for (int i = 1; i < n; i++) { int k = ix[i], j = i - 1; while (j >= 0 && v[ix[j]] > v[k]) { ix[j + 1] = ix[j]; j--; } ix[j + 1] = k; }
  double rb = 0, tie = 0; int i = 0;
  while (i < n) { int j = i; while (j + 1 < n && v[ix[j + 1]] == v[ix[i]]) j++; double rk = (i + j) / 2.0 + 1; int t = j - i + 1; tie += (double)t * t * t - t;
    for (int k = i; k <= j; k++) if (ix[k] >= na) rb += rk; i = j + 1; }
  double U = rb - (double)nb * (nb + 1) / 2, mu = (double)na * nb / 2;
  double sd = sqrt((double)na * nb / 12.0 * ((n + 1) - tie / ((double)n * (n - 1))));
  free(v); free(g); free(ix); return (U - mu) / sd;
}
static double mean_of(const uint64_t *v, int n) { double m = 0; for (int i = 0; i < n; i++) m += v[i]; return n ? m / n : -1; }
static double med_of(uint64_t *v, int n) { if (!n) return -1; qsort(v, n, sizeof *v, cmpu); return (double)v[n / 2]; }

int main(int argc, char **argv) {
  setvbuf(stdout, 0, _IOLBF, 0);
  if (argc >= 2 && !strcmp(argv[1], "trainer")) {  // exec'd trainer: trainer rfd wfd N H K R CPUT PAT OFF SEED
    fdt[0] = atoi(argv[2]); fdv[1] = atoi(argv[3]); N = atoi(argv[4]); H = atoi(argv[5]); K = atoi(argv[6]);
    R = atoi(argv[7]); CPUT = atoi(argv[8]); PAT = atoi(argv[9]); OFF = strtol(argv[10], 0, 0); SEED = strtoull(argv[11], 0, 0);
    if (getenv("VFIX")) VFIX = atoi(getenv("VFIX"));
    pin(CPUT); make_patterns(); tfn = map_and_jit(OFF); trainer_loop(); return 0;
  }
  if (argc < 11) { fprintf(stderr, "usage: mode N H K R cpuv cput pat off seed\n"); return 1; }
  if (strtol(argv[9], 0, 0) != 0 && strcmp(argv[1], "fork_sep") && strcmp(argv[1], "exec")) { fprintf(stderr, "off only for fork_sep/exec\n"); return 1; }
  MODE = argv[1]; N = atoi(argv[2]); H = atoi(argv[3]); K = atoi(argv[4]); R = atoi(argv[5]);
  CPUV = atoi(argv[6]); CPUT = atoi(argv[7]); PAT = atoi(argv[8]); OFF = strtol(argv[9], 0, 0); SEED = strtoull(argv[10], 0, 0);
  probe_rdcycle();
  if (getenv("VFIX")) VFIX = atoi(getenv("VFIX"));
  mis1 = calloc(R, 8); mis2 = calloc(R, 8); mis3 = calloc(R, 8);
  res1 = calloc(R, 8); res2 = calloc(R, 8); res3 = calloc(R, 8); crv = calloc(R, 4); crt = calloc(R, 4);
  make_patterns();
  pin(CPUV);
  if (pipe(fdv) || pipe(fdt)) return 1;
  pid_t child = 0; pthread_t th;
  int external = 1;
  if (!strcmp(MODE, "inline") || !strcmp(MODE, "inline_sys")) {
    external = 0; vfn = tfn = map_and_jit(0);
  } else if (!strcmp(MODE, "thread")) {
    vfn = tfn = map_and_jit(0);
    pthread_create(&th, 0, trainer_thread, 0);
  } else if (!strcmp(MODE, "fork_shared")) {  // JIT before fork: same VA, same physical page (COW-shared)
    vfn = tfn = map_and_jit(0);
    child = fork();
    if (!child) { pin(CPUT); __builtin___clear_cache((char *)tfn, (char *)tfn + 4096 * 64); trainer_loop(); _exit(0); }
  } else if (!strcmp(MODE, "fork_sep")) {  // fork before JIT: same VA, separate physical pages
    child = fork();
    if (!child) { pin(CPUT); tfn = map_and_jit(OFF); trainer_loop(); _exit(0); }
    vfn = map_and_jit(0);
  } else if (!strcmp(MODE, "exec")) {
    child = fork();
    if (!child) {
      char a[11][32]; char *av[13];
      snprintf(a[0], 32, "%d", fdt[0]); snprintf(a[1], 32, "%d", fdv[1]); snprintf(a[2], 32, "%d", N);
      snprintf(a[3], 32, "%d", H); snprintf(a[4], 32, "%d", K); snprintf(a[5], 32, "%d", R); snprintf(a[6], 32, "%d", CPUT);
      snprintf(a[7], 32, "%d", PAT); snprintf(a[8], 32, "%ld", OFF); snprintf(a[9], 32, "%llu", SEED);
      av[0] = argv[0]; av[1] = "trainer"; for (int i = 0; i < 10; i++) av[2 + i] = a[i]; av[12] = 0;
      execv("/proc/self/exe", av); perror("execv"); _exit(1);
    }
    vfn = map_and_jit(0);
  } else { fprintf(stderr, "bad mode\n"); return 1; }

  pin(CPUV);
  pm_fd = perf_open(PERF_TYPE_HARDWARE, PERF_COUNT_HW_BRANCH_MISSES);
  pb_fd = perf_open(PERF_TYPE_HARDWARE, PERF_COUNT_HW_BRANCH_INSTRUCTIONS);
  {  // counter sanity: branches per block; misses with fixed vs fresh-random data
    static uint8_t rd[2048]; unsigned long long x = 12345; volatile long sk = 0;
    uint64_t b0 = pmr(pb_fd); sk += vfn(PV[0]); uint64_t b1 = pmr(pb_fd);
    uint64_t fx = 0, rn = 0;
    for (int it = 0; it < 200; it++) { uint64_t a = pmr(pm_fd); sk += vfn(PV[0]); fx += pmr(pm_fd) - a; }
    for (int it = 0; it < 200; it++) { for (int i = 0; i < N; i++) { x ^= x << 13; x ^= x >> 7; x ^= x << 17; rd[i] = x & 1; }
      uint64_t a = pmr(pm_fd); sk += vfn(rd); rn += pmr(pm_fd) - a; }
    uint64_t f1 = 0; for (int it = 0; it < 200; it++) { uint64_t a = pmr(pm_fd); sk += vfn(PV[1]); f1 += pmr(pm_fd) - a; }
    printf("# CHUNK=%s steady misses/block PV1(complement)=%.2f\n", getenv("CHUNK") ? getenv("CHUNK") : "0", f1 / 200.0);
    uint64_t e0 = pmr(pm_fd), e1 = pmr(pm_fd);
    printf("# perf fds miss=%d br=%d errno-ish; branches/block=%llu (expect ~%d) ; misses/block fixed=%.2f random=%.2f (expect ~%d) ; empty-read misses=%llu\n",
           pm_fd, pb_fd, (unsigned long long)(b1 - b0), N * (H + 1) + 1, fx / 200.0, rn / 200.0, N / 2, (unsigned long long)(e1 - e0));
  }
  victim_loop(external);
  if (child) waitpid(child, 0, 0);
  if (!strcmp(MODE, "thread")) pthread_join(th, 0);

  int W = 100;  // warmup discard
  static uint64_t b1[3][20000], b2[3][20000], b3[3][20000]; int nb[3] = {0, 0, 0};
  for (int r = W; r < R; r++) { int t = crt[r]; b1[t][nb[t]] = res1[r]; b2[t][nb[t]] = res2[r]; b3[t][nb[t]] = res3[r]; nb[t]++; }
  printf("CFG mode=%s N=%d H=%d K=%d R=%d cpuv=%d cput=%d pat=%d off=0x%lx seed=%llu vfn=%p tfn=%p\n", MODE, N, H, K, R, CPUV,
         CPUT, PAT, OFF, SEED, (void *)vfn, external && strcmp(MODE, "thread") ? (void *)(BASE + 0x100000 + OFF) : (void *)tfn);
  const char *nm[3] = {"match", "mismatch", "idle"};
  for (int t = 0; t < 3; t++) {
    printf("  run1 %-8s", nm[t]); stats("", b1[t], nb[t]); printf("\n");
  }
  double m1[3], m2[3], m3[3];
  for (int t = 0; t < 3; t++) { m1[t] = med_of(b1[t], nb[t]); m2[t] = med_of(b2[t], nb[t]); m3[t] = med_of(b3[t], nb[t]); }
  printf("  SUMMARY mode=%s H=%d pat=%d off=0x%lx cput=%d | run1 med match=%.0f mismatch=%.0f idle=%.0f DELTA(mis-match)=%.0f per-branch=%.2f | run3 med %.0f/%.0f/%.0f | run3dup med %.0f/%.0f/%.0f\n",
         MODE, H, PAT, OFF, CPUT, m1[0], m1[1], m1[2], m1[1] - m1[0], (m1[1] - m1[0]) / N, m2[0], m2[1], m2[2], m3[0], m3[1], m3[2]);
  {
    static uint64_t m1b[3][20000], m3b[3][20000], m2b[3][20000], c1b[3][20000]; int n3[3] = {0, 0, 0};
    for (int r = W; r < R; r++) { int t = crt[r]; m1b[t][n3[t]] = mis1[r]; m2b[t][n3[t]] = mis2[r]; m3b[t][n3[t]] = mis3[r]; c1b[t][n3[t]] = res1[r]; n3[t]++; }
    printf("  STAT mode=%s pat=%d vfix=%d off=0x%lx cput=%d K=%d | MISS run1 mean match=%.2f mismatch=%.2f idle=%.2f | run2 %.2f/%.2f/%.2f | run3 %.2f/%.2f/%.2f | z(miss1 mis>match)=%.1f z(cyc1 mis>match)=%.1f z(cyc1 idle>match)=%.1f\n",
           MODE, PAT, VFIX, OFF, CPUT, K, mean_of(m1b[0], n3[0]), mean_of(m1b[1], n3[1]), mean_of(m1b[2], n3[2]),
           mean_of(m2b[0], n3[0]), mean_of(m2b[1], n3[1]), mean_of(m2b[2], n3[2]),
           mean_of(m3b[0], n3[0]), mean_of(m3b[1], n3[1]), mean_of(m3b[2], n3[2]),
           mwz(m1b[0], n3[0], m1b[1], n3[1]), mwz(c1b[0], n3[0], c1b[1], n3[1]), mwz(c1b[0], n3[0], c1b[2], n3[2]));
  }
  // split mismatch/match by victim pattern (rv) for asymmetry
  for (int rv = 0; rv < 2; rv++) {
    static uint64_t tmp[3][20000]; int nt[3] = {0, 0, 0};
    for (int r = W; r < R; r++) if (crv[r] == rv) { int t = crt[r]; tmp[t][nt[t]++] = res1[r]; }
    printf("  byrv rv=%d med match=%.0f mismatch=%.0f idle=%.0f\n", rv, med_of(tmp[0], nt[0]), med_of(tmp[1], nt[1]), med_of(tmp[2], nt[2]));
  }
  return 0;
}
