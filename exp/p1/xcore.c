/* cross-core Flush+Reload (attacker core A, victim core B, shared page) and
   remote-flush coherence check. usage: xcore <method> <attcpu> <viccpu>
   method: civa | cipa | cbo | walk | none */
#include "common.h"

struct ctl { volatile uint64_t flag; char p0[120]; volatile uint64_t ack; char p1[120]; volatile uint64_t mode; };
static char *big;
static void walk(size_t sz) { for (size_t i = 0; i < sz; i += 64) ld(big + i); fence(); }
static int method;
static uint64_t tpa;
static void doflush(volatile char *t) {
  switch (method) {
    case 0: op_dcache_civa((uintptr_t)t); break;
    case 1: op_dcache_cipa(tpa); break;
    case 2: op_cbo_flush((uintptr_t)t); break;
    case 3: walk(24u << 20); break;
    default: break;
  }
  fence();
}
#define R 3000
static uint64_t lat[R]; static int bit[R];

int main(int argc, char **argv) {
  setvbuf(stdout, 0, _IONBF, 0);
  const char *m = argv[1]; int ac = atoi(argv[2]), vc = atoi(argv[3]);
  method = !strcmp(m, "civa") ? 0 : !strcmp(m, "cipa") ? 1 : !strcmp(m, "cbo") ? 2 : !strcmp(m, "walk") ? 3 : 4;
  sig_init(); ts_init();
  /* shared target: file-backed shared mapping (like a shared library page) */
  char fn[] = "/tmp/xcoreXXXXXX"; int fd = mkstemp(fn); unlink(fn);
  ftruncate(fd, 1 << 16);
  char *sh = mmap(0, 1 << 16, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
  memset(sh, 3, 1 << 16);
  struct ctl *c = mmap(0, 4096, PROT_READ | PROT_WRITE, MAP_SHARED | MAP_ANONYMOUS, -1, 0);
  volatile char *t = sh + 4096 + 64 * 9;
  tpa = va2pa((void *)t);
  if (method == 1 && !tpa) { printf("%s: no PA, skip\n", m); return 0; }
  if (method == 3) { big = mmap(0, 32u << 20, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0); memset(big, 1, 32u << 20); }
  if (method <= 2) { pin(ac); if (try_op(method == 0 ? op_dcache_civa : method == 1 ? op_dcache_cipa : op_cbo_flush, method == 1 ? tpa : (uintptr_t)t)) { printf("%s traps (sig %d), skip\n", m, g_sig); return 0; } }
  srand(12345);
  for (int i = 0; i < R; i++) bit[i] = rand() & 1;
  c->flag = 0; c->ack = 0;
  pid_t pid = fork();
  if (pid == 0) {
    pin(vc);
    /* phase 1: victim accesses t iff bit */
    for (int i = 0; i < R; i++) {
      while (c->flag != (uint64_t)(2 * i + 1));
      if (bit[i]) ld(t);
      fence(); c->ack = i + 1;
    }
    /* phase 2: coherence: victim loads t into its cache, attacker flushes (or not), victim times reload */
    uint64_t hv[2][R / 2]; int hn[2] = {0, 0};
    for (int i = 0; i < R; i++) {
      while (c->flag != (uint64_t)(1000000 + 2 * i + 1));
      ld(t); ld(t); fence();
      c->ack = 1000000 + i + 1;
      while (c->flag != (uint64_t)(1000000 + 2 * i + 2));
      uint64_t l = tload(t);
      int b = i & 1; if (hn[b] < R / 2) hv[b][hn[b]++] = l;
      c->ack = 2000000 + i + 1;
    }
    char tag[96];
    snprintf(tag, 96, "[%s A%d V%d] coh: victim reload, attacker did NOT flush", m, ac, vc); hist(tag, hv[0], hn[0], 5, 400); stats(tag, hv[0], hn[0]);
    snprintf(tag, 96, "[%s A%d V%d] coh: victim reload after ATTACKER flush", m, ac, vc); hist(tag, hv[1], hn[1], 5, 400); stats(tag, hv[1], hn[1]);
    _exit(0);
  }
  pin(ac);
  for (int i = 0; i < R; i++) {
    doflush(t);
    c->flag = 2 * i + 1;
    while (c->ack != (uint64_t)(i + 1));
    lat[i] = tload(t);
  }
  for (int i = 0; i < R; i++) {
    c->flag = 1000000 + 2 * i + 1;
    while (c->ack != (uint64_t)(1000000 + i + 1));
    if (i & 1) doflush(t);
    c->flag = 1000000 + 2 * i + 2;
    while (c->ack != (uint64_t)(2000000 + i + 1));
  }
  waitpid(pid, 0, 0);
  /* analyse phase 1 */
  static uint64_t a1[R], a0[R]; int n1 = 0, n0 = 0;
  for (int i = 0; i < R; i++) { if (bit[i]) a1[n1++] = lat[i]; else a0[n0++] = lat[i]; }
  char tag[96];
  snprintf(tag, 96, "[%s A%d V%d] F+R reload, victim accessed", m, ac, vc); hist(tag, a1, n1, 5, 400);
  snprintf(tag, 96, "[%s A%d V%d] F+R reload, victim idle", m, ac, vc); hist(tag, a0, n0, 5, 400);
  /* best threshold */
  int bestth = 0, bestc = -1;
  for (int th = 0; th < 600; th++) { int cc = 0; for (int i = 0; i < R; i++) cc += ((lat[i] < (uint64_t)th) == bit[i]); if (cc > bestc) { bestc = cc; bestth = th; } }
  int tp = 0, fp = 0; for (int i = 0; i < R; i++) { if (lat[i] < (uint64_t)bestth) { if (bit[i]) tp++; else fp++; } }
  snprintf(tag, 96, "[%s A%d V%d] F+R reload, victim accessed", m, ac, vc); stats(tag, a1, n1);
  snprintf(tag, 96, "[%s A%d V%d] F+R reload, victim idle", m, ac, vc); stats(tag, a0, n0);
  printf("[%s A%d V%d] best threshold %d: accuracy %.2f%%  TPR %.2f%%  FPR %.2f%%\n", m, ac, vc, bestth, 100.0 * bestc / R, 100.0 * tp / n1, 100.0 * fp / n0);
  return 0;
}
