// S2 clearing experiment v2: like clear.c, plus per-pass hardware-counter snapshots
// (cycle, instret, hpmcounter3..31 read directly in U-mode around the single measured pass),
// an indirect-jump chain kind, and a CPU-hotplug mode (argv[2]=="hotplug", needs sudo).
#define _GNU_SOURCE
#include "jit.h"
#include <setjmp.h>
#include <signal.h>
#include <unistd.h>
#include <time.h>
#include <errno.h>
#include <sched.h>
#include <sys/syscall.h>
#include <sys/wait.h>
#include <linux/perf_event.h>

#define ND 256
#define NI 64
#define W 16
static int CORE = 1, CORE2 = 2;
static uint8_t patA[ND], patF[ND];
static uint64_t tg[2 * NI], tgA[NI], tgB[NI];
static kfn kdir, kind;
static kfn c8p, c8q, c256p, c256q, icp, icq;
#define NFRESH 120
static kfn f8p[NFRESH], f8q[NFRESH], f256p[NFRESH], f256q[NFRESH], ficp[NFRESH], ficq[NFRESH];
static int nf8, nf256, nfic;
static kfn thr_dir[4], thr_ind[2], thr_ch;
static uint8_t thr_pat[4][2048];
static uint64_t thr_tg[2][2 * 256], thr_tp[256];
static uint8_t *code_lo, *code_hi;
static ctrfn ctr;

static sigjmp_buf jb;
static volatile int lastsig;
static void hnd(int s) { lastsig = s; siglongjmp(jb, 1); }
static void usr1(int s) { (void)s; }
static void pin(int c) {
  cpu_set_t cs; CPU_ZERO(&cs); CPU_SET(c, &cs);
  for (int i = 0; i < 200; i++) { if (!sched_setaffinity(0, sizeof cs, &cs)) return; usleep(1000); }
  perror("setaffinity");
}
static void thrash(void) {
  for (int r = 0; r < 2; r++) {
    for (int j = 0; j < 4; j++) { for (int i = 0; i < 2048; i++) thr_pat[j][i] = rnd() & 1; thr_dir[j](thr_pat[j], 0); }
    for (int j = 0; j < 2; j++) { for (int i = 0; i < 256; i++) thr_tp[i] = thr_tg[j][2 * i + (rnd() & 1)]; thr_ind[j](0, thr_tp); }
    thr_ch(0, 0);
  }
}
typedef void (*f1)(uint64_t);
static f1 st_iva, st_syncis;
static int legal_iva, legal_syncis;
static f1 mkstub(uint32_t w) { uint32_t *p = jit_alloc(16, 16); p[0] = w; p[1] = RET; return (f1)p; }
static int test_stub(f1 f, uint64_t a) { lastsig = 0; if (sigsetjmp(jb, 1) == 0) { f(a); return 1; } return 0; }

static int p2c[2], c2p[2];
static pid_t helper;
static void helper_loop(void) {
  char b;
  for (;;) {
    if (read(p2c[0], &b, 1) != 1) _exit(0);
    if (b == 't') thrash();
    if (write(c2p[1], &b, 1) != 1) _exit(0);
  }
}
static void pingpong(char c) { char b = c; if (write(p2c[1], &b, 1) != 1 || read(c2p[0], &b, 1) != 1) perror("pp"); }

static void a_none(void) {}
static void a_thrash(void) { thrash(); }
static void a_getpid(void) { syscall(SYS_getpid); }
static void a_yield(void) { sched_yield(); }
static void a_sleep(long ns) { struct timespec t = {ns / 1000000000L, ns % 1000000000L}; nanosleep(&t, 0); }
static void a_sleep1ms(void) { a_sleep(1000000); }
static void a_sleep10ms(void) { a_sleep(10000000); }
static void a_sleep100ms(void) { a_sleep(100000000); }
static void a_spin1ms(void) { uint64_t c = rdcyc(); while (rdcyc() - c < 1850000) ; }
static void a_fencei(void) { __asm__ volatile("fence.i" ::: "memory"); }
static void a_flush_local(void) { syscall(259, code_lo, code_hi, 1UL); }
static void a_iva(void) { for (uint8_t *p = code_lo; p < code_hi; p += 64) st_iva((uint64_t)(uintptr_t)p); }
static void a_syncis(void) { st_syncis(0); }
static void a_migrate(void) { pin(CORE2); pin(CORE); }
static void a_migrate_sys(void) { pin(CORE2); if (system("sudo true")) {} pin(CORE); }
static void a_xcore_pre(void) { pin(CORE2); }
static void a_signal(void) { raise(SIGUSR1); }
static void a_mprotect(void) {
  uint8_t *lo = (uint8_t *)((uintptr_t)code_lo & ~4095UL);
  mprotect(lo, code_hi - lo, PROT_READ | PROT_WRITE);
  mprotect(lo, code_hi - lo, PROT_READ | PROT_WRITE | PROT_EXEC);
}
static void a_fork(void) { pid_t p = fork(); if (p == 0) _exit(0); int st; waitpid(p, &st, 0); }
static void a_pp(void) { pingpong('n'); }
static void a_ppthrash(void) { pingpong('t'); }
static void a_hotplug(void) {
  char cmd[256];
  pin(CORE2);
  snprintf(cmd, sizeof cmd, "sudo sh -c 'echo 0 > /sys/devices/system/cpu/cpu%d/online; echo 1 > /sys/devices/system/cpu/cpu%d/online'", CORE, CORE);
  if (system(cmd)) printf("hotplug cmd failed\n");
  pin(CORE);
}

struct action { const char *name; void (*fn)(void); int *legal; int trials; int xcore; int childtrain; };

enum { DIR_A, DIR_F, IND_A, IND_B, CH8_P, CH8_QP, CH256_P, CH256_QP, ICH_P, ICH_QP, CH8_FQP, CH256_FQP, ICH_FQP, NK };
static const char *kn[NK] = {"DIR_A", "DIR_F", "IND_A", "IND_B", "CH8_P", "CH8_QP", "CH256_P", "CH256_QP", "ICH_P", "ICH_QP", "CH8_FQP", "CH256_FQP", "ICH_FQP"};

static void train(int k) {
  for (int w = 0; w < W; w++) {
    if (k <= DIR_F) kdir(patA, 0);
    else if (k <= IND_B) kind(0, tgA);
    else if (k == CH8_P || k == CH8_QP) c8p(0, 0);
    else if (k == CH256_P || k == CH256_QP) c256p(0, 0);
    else if (k == ICH_P || k == ICH_QP) icp(0, 0);
  }
}

static uint64_t ca[32], cb[32];
static void trial(int k, struct action *a, uint64_t *out /*33: 32 ctr deltas + 2nd pass cycles*/) {
  for (int i = 0; i < ND; i++) { patA[i] = rnd() & 1; patF[i] = rnd() & 1; }
  for (int i = 0; i < NI; i++) { int b = rnd() & 1; tgA[i] = tg[2 * i + b]; tgB[i] = tg[2 * i + 1 - b]; }
  kfn fp = 0, fq = 0, m;
  if (k == CH8_FQP) { fp = f8p[nf8]; fq = f8q[nf8]; nf8++; }
  if (k == CH256_FQP) { fp = f256p[nf256]; fq = f256q[nf256]; nf256++; }
  if (k == ICH_FQP) { fp = ficp[nfic]; fq = ficq[nfic]; nfic++; }
  if (a->childtrain) {
    pid_t p = fork();
    if (p == 0) { train(k); _exit(0); }
    int st; waitpid(p, &st, 0);
  } else train(k);
  a->fn();
  const void *x0 = 0, *x1 = 0;
  switch (k) {
  case DIR_A: m = kdir; x0 = patA; break;
  case DIR_F: m = kdir; x0 = patF; break;
  case IND_A: m = kind; x1 = tgA; break;
  case IND_B: m = kind; x1 = tgB; break;
  case CH8_P: m = c8p; break;
  case CH256_P: m = c256p; break;
  case ICH_P: m = icp; break;
  case CH8_QP: c8q(0, 0); m = c8p; break;
  case CH256_QP: c256q(0, 0); m = c256p; break;
  case ICH_QP: icq(0, 0); m = icp; break;
  default: fq(0, 0); m = fp; break;
  }
  ctr(ca);
  m(x0, x1);
  ctr(cb);
  uint64_t c2 = rdcyc(); m(x0, x1); c2 = rdcyc() - c2;
  if (a->xcore) pin(CORE);
  for (int n = 0; n < 32; n++) out[n] = cb[n] - ca[n];
  out[32] = c2;
}

static int peo(uint64_t cfg) {
  struct perf_event_attr at; memset(&at, 0, sizeof at);
  at.size = sizeof at; at.type = PERF_TYPE_RAW; at.config = cfg; at.exclude_kernel = 1; at.exclude_hv = 1;
  return syscall(SYS_perf_event_open, &at, 0, -1, -1, 0);
}

int main(int argc, char **argv) {
  int T = argc > 1 ? atoi(argv[1]) : 100;
  int hot = argc > 2 && !strcmp(argv[2], "hotplug");
  if (hot) { CORE = 3; CORE2 = 2; }
  // keep perf events open so their counters are programmed while we run
  uint64_t evs[] = {0x4, 0x5, 0x8, 0xa, 0xb, 0x12, 0x3, 0x9, 0x13, 0x14};
  for (unsigned e = 0; e < sizeof evs / sizeof *evs; e++) if (peo(evs[e]) < 0) printf("perf open 0x%llx failed\n", (unsigned long long)evs[e]);
  pin(CORE);
  jit_init(64 << 20);
  struct sigaction sa; memset(&sa, 0, sizeof sa); sa.sa_handler = hnd; sa.sa_flags = SA_NODEFER;
  sigaction(SIGILL, &sa, 0);
  signal(SIGUSR1, usr1);
  ctr = gen_ctr();
  code_lo = jit_cur;
  kdir = gen_dir(ND);
  kind = gen_ind(NI, tg);
  { uint32_t *b = gen_chain_buf(8, 64); c8p = gen_chain_in(b, 8, 64, 0); c8q = gen_chain_in(b, 8, 64, 32); }
  { uint32_t *b = gen_chain_buf(256, 64); c256p = gen_chain_in(b, 256, 64, 0); c256q = gen_chain_in(b, 256, 64, 32); }
  { uint32_t *b = gen_chain_buf(64, 64); icp = gen_ichain_in(b, 64, 0); icq = gen_ichain_in(b, 64, 32); }
  code_hi = jit_cur;
  for (int i = 0; i < NFRESH; i++) {
    uint32_t *b = gen_chain_buf(8, 64); f8p[i] = gen_chain_in(b, 8, 64, 0); f8q[i] = gen_chain_in(b, 8, 64, 32);
    b = gen_chain_buf(256, 64); f256p[i] = gen_chain_in(b, 256, 64, 0); f256q[i] = gen_chain_in(b, 256, 64, 32);
    b = gen_chain_buf(64, 64); ficp[i] = gen_ichain_in(b, 64, 0); ficq[i] = gen_ichain_in(b, 64, 32);
  }
  for (int j = 0; j < 4; j++) thr_dir[j] = gen_dir(2048);
  for (int j = 0; j < 2; j++) thr_ind[j] = gen_ind(256, thr_tg[j]);
  { uint32_t *b = gen_chain_buf(8192, 16); thr_ch = gen_chain_in(b, 8192, 16, 0); }
  st_iva = mkstub(0x0300000b | (10 << 15));
  st_syncis = mkstub(0x01b0000b);
  jit_sync();
  legal_iva = test_stub(st_iva, (uint64_t)(uintptr_t)code_lo);
  legal_syncis = test_stub(st_syncis, 0);

  if (pipe(p2c) || pipe(c2p)) { perror("pipe"); return 1; }
  helper = fork();
  if (helper == 0) { pin(CORE); helper_loop(); }

  static int one = 1;
  struct action acts_main[] = {
      {"none", a_none, &one, T, 0, 0},
      {"thrash", a_thrash, &one, T, 0, 0},
      {"getpid", a_getpid, &one, T, 0, 0},
      {"yield", a_yield, &one, T, 0, 0},
      {"spin1ms", a_spin1ms, &one, T / 2, 0, 0},
      {"sleep1ms", a_sleep1ms, &one, T, 0, 0},
      {"sleep10ms", a_sleep10ms, &one, T / 2, 0, 0},
      {"sleep100ms", a_sleep100ms, &one, T / 5, 0, 0},
      {"fence.i", a_fencei, &one, T, 0, 0},
      {"flush_icache_local", a_flush_local, &one, T, 0, 0},
      {"th.icache.iva", a_iva, &legal_iva, T, 0, 0},
      {"th.sync.is", a_syncis, &legal_syncis, T, 0, 0},
      {"signal", a_signal, &one, T, 0, 0},
      {"mprotect", a_mprotect, &one, T, 0, 0},
      {"fork_wait", a_fork, &one, T, 0, 0},
      {"ctxsw_pingpong", a_pp, &one, T, 0, 0},
      {"ctxsw_pingpong_thrash", a_ppthrash, &one, T, 0, 0},
      {"migrate_and_back", a_migrate, &one, T, 0, 0},
      {"measure_on_other_core", a_xcore_pre, &one, T, 1, 0},
      {"train_in_child_process", a_none, &one, T, 0, 1},
  };
  struct action acts_hot[] = {
      {"none", a_none, &one, T, 0, 0},
      {"migrate_sys_and_back", a_migrate_sys, &one, T, 0, 0},
      {"cpu_hotplug_off_on", a_hotplug, &one, T, 0, 0},
      {"none_again", a_none, &one, T, 0, 0},
  };
  struct action *acts = hot ? acts_hot : acts_main;
  int na = hot ? (int)(sizeof acts_hot / sizeof *acts_hot) : (int)(sizeof acts_main / sizeof *acts_main);
  uint64_t *v = malloc(sizeof(uint64_t) * T);
  printf("columns: action kind n | c0=cycles(1st pass after action) c2=instret c3..c31=hpmcounterN deltas | s=cycles 2nd pass  (all medians)\n");
  for (int ai = 0; ai < na; ai++) {
    struct action *a = &acts[ai];
    if (!*a->legal) { printf("%s skipped (illegal)\n", a->name); continue; }
    int nk = (ai == 0) ? NK : CH8_FQP;
    int tr = a->trials;
    uint64_t *res = calloc((size_t)nk * tr * 33, sizeof(uint64_t));
    char *ok = calloc((size_t)nk * tr, 1);
    for (int t = 0; t < tr; t++) {
      int ord[NK]; for (int i = 0; i < nk; i++) ord[i] = i;
      for (int i = nk - 1; i > 0; i--) { int j = rnd() % (i + 1); int x = ord[i]; ord[i] = ord[j]; ord[j] = x; }
      for (int i = 0; i < nk; i++) {
        int k = ord[i];
        if ((k == CH8_FQP && nf8 >= NFRESH) || (k == CH256_FQP && nf256 >= NFRESH) || (k == ICH_FQP && nfic >= NFRESH)) continue;
        trial(k, a, &res[((size_t)k * tr + t) * 33]);
        ok[k * tr + t] = 1;
      }
    }
    for (int k = 0; k < nk; k++) {
      int n = 0;
      printf("%-22s %-9s", a->name, kn[k]);
      for (int col = 0; col < 33; col++) {
        if (col == 1) continue;
        n = 0;
        for (int t = 0; t < tr; t++) if (ok[k * tr + t]) v[n++] = res[((size_t)k * tr + t) * 33 + col];
        if (!n) break;
        if (col == 0) printf(" n=%d c0=%llu[%llu,%llu]", n, (unsigned long long)median(v, n), (unsigned long long)pct(v, n, 25), (unsigned long long)pct(v, n, 75));
        else if (col == 32) printf(" s=%llu", (unsigned long long)median(v, n));
        else { uint64_t md = median(v, n); if (md || col < 9) printf(" c%d=%llu", col, (unsigned long long)md); }
      }
      printf("\n");
    }
    free(res); free(ok);
    fflush(stdout);
  }
  close(p2c[1]); waitpid(helper, 0, 0);
  return 0;
}
