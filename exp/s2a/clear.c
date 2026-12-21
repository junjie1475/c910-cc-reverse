// S2 clearing experiment: train predictor structures, perform an action, measure one pass.
// Kinds:
//  DIR_A  : 256 cond branches, pattern A (random, new each trial) trained 16x, measured after action
//  DIR_F  : same, but measure a fresh random pattern F (untrained reference)
//  IND_A  : 64 indirect jumps, targets A (random new each trial) trained, measured after action
//  IND_B  : measure complement targets B (always mispredicted whether trained or cleared)
//  CHk_P  : jump chain of k jumps (64B slots, offset 0) trained, measured after action
//  CHk_QP : same, but after the action run chain Q (offset 32 in the same lines) once to
//           warm I-cache/ITLB, then measure P
//  CHk_FQP: (action none only) fresh never-executed chain copy: run its Q, then measure its P
#define _GNU_SOURCE
#include "jit.h"
#include <setjmp.h>
#include <signal.h>
#include <unistd.h>
#include <time.h>
#include <errno.h>
#ifdef __linux__
#include <sched.h>
#include <sys/syscall.h>
#include <sys/wait.h>
#endif

#define ND 256
#define NI 64
#define W 16
static int CORE = 1, CORE2 = 2;
static uint8_t patA[ND], patF[ND];
static uint64_t tg[2 * NI], tgA[NI], tgB[NI];
static kfn kdir, kind;
static uint32_t *cb8, *cb256; static kfn c8p, c8q, c256p, c256q;
#define NFRESH 120
static kfn f8p[NFRESH], f8q[NFRESH], f256p[NFRESH], f256q[NFRESH];
static int nf8, nf256;
static kfn thr_dir[4], thr_ind[2], thr_ch;
static uint8_t thr_pat[4][2048];
static uint64_t thr_tg[2][2 * 256], thr_tp[256];
static uint8_t *code_lo, *code_hi;

static sigjmp_buf jb;
static volatile int lastsig;
static void hnd(int s) { lastsig = s; siglongjmp(jb, 1); }
static void usr1(int s) { (void)s; }

static void pin(int c) {
#ifdef __linux__
  cpu_set_t cs; CPU_ZERO(&cs); CPU_SET(c, &cs);
  if (sched_setaffinity(0, sizeof cs, &cs)) perror("setaffinity");
#endif
}

static void thrash(void) {
  for (int r = 0; r < 2; r++) {
    for (int j = 0; j < 4; j++) { for (int i = 0; i < 2048; i++) thr_pat[j][i] = rnd() & 1; thr_dir[j](thr_pat[j], 0); }
    for (int j = 0; j < 2; j++) { for (int i = 0; i < 256; i++) thr_tp[i] = thr_tg[j][2 * i + (rnd() & 1)]; thr_ind[j](0, thr_tp); }
    thr_ch(0, 0);
  }
}

// ---- custom instructions (via JIT stubs) ----
typedef void (*f1)(uint64_t);
static f1 st_iall, st_ialls, st_iva, st_sync, st_synci, st_syncis, st_dciall, st_syncs;
static int legal_iall, legal_ialls, legal_iva, legal_sync, legal_synci, legal_syncis, legal_dciall, legal_syncs;
static f1 mkstub(uint32_t w) { uint32_t *p = jit_alloc(16, 16); p[0] = w; p[1] = RET; return (f1)p; }
static int test_stub(f1 f, uint64_t a) {
  lastsig = 0;
  if (sigsetjmp(jb, 1) == 0) { f(a); return 1; }
  return 0;
}

// ---- helper process for context-switch actions ----
static int p2c[2], c2p[2];
static pid_t helper;
static void helper_loop(int dothrash) {
  char b;
  for (;;) {
    if (read(p2c[0], &b, 1) != 1) _exit(0);
    if (b == 't' || dothrash) thrash();
    if (write(c2p[1], &b, 1) != 1) _exit(0);
  }
}
static void pingpong(char c) { char b = c; if (write(p2c[1], &b, 1) != 1 || read(c2p[0], &b, 1) != 1) perror("pp"); }

// ---- actions ----
static void a_none(void) {}
static void a_thrash(void) { thrash(); }
static void a_getpid(void) { syscall(SYS_getpid); }
static void a_getpid1000(void) { for (int i = 0; i < 1000; i++) syscall(SYS_getpid); }
static void a_yield(void) { sched_yield(); }
static void a_sleep(long ns) { struct timespec t = {ns / 1000000000L, ns % 1000000000L}; nanosleep(&t, 0); }
static void a_sleep1ms(void) { a_sleep(1000000); }
static void a_sleep100ms(void) { a_sleep(100000000); }
static void a_fencei(void) { __asm__ volatile("fence.i" ::: "memory"); }
static void a_flush_local(void) { syscall(259, code_lo, code_hi, 1UL); }
static void a_flush_all(void) { syscall(259, code_lo, code_hi, 0UL); }
static void a_iall(void) { st_iall(0); }
static void a_ialls(void) { st_ialls(0); }
static void a_iva(void) { for (uint8_t *p = code_lo; p < code_hi; p += 64) st_iva((uint64_t)(uintptr_t)p); }
static void a_sync(void) { st_sync(0); }
static void a_syncs(void) { st_syncs(0); }
static void a_synci(void) { st_synci(0); }
static void a_syncis(void) { st_syncis(0); }
static void a_dciall(void) { st_dciall(0); }
static void a_migrate(void) { pin(CORE2); pin(CORE); }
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

struct action { const char *name; void (*fn)(void); int *legal; int trials; int xcore; int childtrain; };

// ---- trial ----
enum { DIR_A, DIR_F, IND_A, IND_B, CH8_P, CH8_QP, CH256_P, CH256_QP, CH8_FQP, CH256_FQP, NK };
static const char *kn[NK] = {"DIR_A", "DIR_F", "IND_A", "IND_B", "CH8_P", "CH8_QP", "CH256_P", "CH256_QP", "CH8_FQP", "CH256_FQP"};

static void train(int k) {
  for (int w = 0; w < W; w++) {
    if (k <= DIR_F) kdir(patA, 0);
    else if (k <= IND_B) kind(0, tgA);
    else if (k == CH8_P || k == CH8_QP) c8p(0, 0);
    else if (k == CH256_P || k == CH256_QP) c256p(0, 0);
  }
}

static uint64_t trial(int k, struct action *a, uint64_t *second) {
  for (int i = 0; i < ND; i++) { patA[i] = rnd() & 1; patF[i] = rnd() & 1; }
  for (int i = 0; i < NI; i++) { int b = rnd() & 1; tgA[i] = tg[2 * i + b]; tgB[i] = tg[2 * i + 1 - b]; }
  kfn fp = 0, fq = 0;
  if (k == CH8_FQP) { fp = f8p[nf8]; fq = f8q[nf8]; nf8++; }
  if (k == CH256_FQP) { fp = f256p[nf256]; fq = f256q[nf256]; nf256++; }
  if (a->childtrain) {
#ifdef __linux__
    pid_t p = fork();
    if (p == 0) { train(k); _exit(0); }
    int st; waitpid(p, &st, 0);
#endif
  } else train(k);
  a->fn();
  uint64_t c0, c1, c2 = 0, c3;
  switch (k) {
  case DIR_A: c0 = rdcyc(); kdir(patA, 0); c1 = rdcyc(); kdir(patA, 0); c3 = rdcyc(); break;
  case DIR_F: c0 = rdcyc(); kdir(patF, 0); c1 = rdcyc(); kdir(patF, 0); c3 = rdcyc(); break;
  case IND_A: c0 = rdcyc(); kind(0, tgA); c1 = rdcyc(); kind(0, tgA); c3 = rdcyc(); break;
  case IND_B: c0 = rdcyc(); kind(0, tgB); c1 = rdcyc(); kind(0, tgB); c3 = rdcyc(); break;
  case CH8_P: c0 = rdcyc(); c8p(0, 0); c1 = rdcyc(); c8p(0, 0); c3 = rdcyc(); break;
  case CH256_P: c0 = rdcyc(); c256p(0, 0); c1 = rdcyc(); c256p(0, 0); c3 = rdcyc(); break;
  case CH8_QP: c8q(0, 0); c0 = rdcyc(); c8p(0, 0); c1 = rdcyc(); c8p(0, 0); c3 = rdcyc(); break;
  case CH256_QP: c256q(0, 0); c0 = rdcyc(); c256p(0, 0); c1 = rdcyc(); c256p(0, 0); c3 = rdcyc(); break;
  default: fq(0, 0); c0 = rdcyc(); fp(0, 0); c1 = rdcyc(); fp(0, 0); c3 = rdcyc(); break;
  }
  c2 = c3 - c1;
  if (a->xcore) pin(CORE);
  *second = c2;
  return c1 - c0;
}

int main(int argc, char **argv) {
  int T = argc > 1 ? atoi(argv[1]) : 100;
  pin(CORE);
  jit_init(64 << 20);
  struct sigaction sa; memset(&sa, 0, sizeof sa); sa.sa_handler = hnd; sa.sa_flags = SA_NODEFER;
  sigaction(SIGILL, &sa, 0);
  signal(SIGUSR1, usr1);

  code_lo = jit_cur;
  kdir = gen_dir(ND);
  kind = gen_ind(NI, tg);
  cb8 = gen_chain_buf(8, 64); c8p = gen_chain_in(cb8, 8, 64, 0); c8q = gen_chain_in(cb8, 8, 64, 32);
  cb256 = gen_chain_buf(256, 64); c256p = gen_chain_in(cb256, 256, 64, 0); c256q = gen_chain_in(cb256, 256, 64, 32);
  code_hi = jit_cur;
  for (int i = 0; i < NFRESH; i++) {
    uint32_t *b = gen_chain_buf(8, 64); f8p[i] = gen_chain_in(b, 8, 64, 0); f8q[i] = gen_chain_in(b, 8, 64, 32);
    b = gen_chain_buf(256, 64); f256p[i] = gen_chain_in(b, 256, 64, 0); f256q[i] = gen_chain_in(b, 256, 64, 32);
  }
  for (int j = 0; j < 4; j++) thr_dir[j] = gen_dir(2048);
  for (int j = 0; j < 2; j++) thr_ind[j] = gen_ind(256, thr_tg[j]);
  { uint32_t *b = gen_chain_buf(8192, 16); thr_ch = gen_chain_in(b, 8192, 16, 0); }
  st_iall = mkstub(0x0100000b); st_ialls = mkstub(0x0110000b); st_iva = mkstub(0x0300000b | (10 << 15));
  st_sync = mkstub(0x0180000b); st_syncs = mkstub(0x0190000b); st_synci = mkstub(0x01a0000b);
  st_syncis = mkstub(0x01b0000b); st_dciall = mkstub(0x0030000b);
  jit_sync();
  legal_iall = test_stub(st_iall, 0); legal_ialls = test_stub(st_ialls, 0);
  legal_iva = test_stub(st_iva, (uint64_t)(uintptr_t)code_lo);
  legal_sync = test_stub(st_sync, 0); legal_syncs = test_stub(st_syncs, 0);
  legal_synci = test_stub(st_synci, 0); legal_syncis = test_stub(st_syncis, 0);
  legal_dciall = test_stub(st_dciall, 0);
  printf("legal: iall=%d ialls=%d iva=%d sync=%d sync.s=%d sync.i=%d sync.is=%d dcache.ciall=%d\n",
         legal_iall, legal_ialls, legal_iva, legal_sync, legal_syncs, legal_synci, legal_syncis, legal_dciall);

#ifdef __linux__
  if (pipe(p2c) || pipe(c2p)) { perror("pipe"); return 1; }
  helper = fork();
  if (helper == 0) { pin(CORE); helper_loop(0); }
#endif

  static int one = 1;
  struct action acts[] = {
      {"none", a_none, &one, T, 0, 0},
      {"thrash", a_thrash, &one, T, 0, 0},
      {"getpid", a_getpid, &one, T, 0, 0},
      {"getpid1000", a_getpid1000, &one, T, 0, 0},
      {"yield", a_yield, &one, T, 0, 0},
      {"sleep1ms", a_sleep1ms, &one, T, 0, 0},
      {"sleep100ms", a_sleep100ms, &one, T / 4, 0, 0},
      {"fence.i", a_fencei, &one, T, 0, 0},
      {"flush_icache_local", a_flush_local, &one, T, 0, 0},
      {"flush_icache_all", a_flush_all, &one, T, 0, 0},
      {"th.icache.iall", a_iall, &legal_iall, T, 0, 0},
      {"th.icache.ialls", a_ialls, &legal_ialls, T, 0, 0},
      {"th.icache.iva", a_iva, &legal_iva, T, 0, 0},
      {"th.sync", a_sync, &legal_sync, T, 0, 0},
      {"th.sync.s", a_syncs, &legal_syncs, T, 0, 0},
      {"th.sync.i", a_synci, &legal_synci, T, 0, 0},
      {"th.sync.is", a_syncis, &legal_syncis, T, 0, 0},
      {"th.dcache.ciall", a_dciall, &legal_dciall, T, 0, 0},
      {"signal", a_signal, &one, T, 0, 0},
      {"mprotect", a_mprotect, &one, T, 0, 0},
      {"fork_wait", a_fork, &one, T, 0, 0},
      {"ctxsw_pingpong", a_pp, &one, T, 0, 0},
      {"ctxsw_pingpong_thrash", a_ppthrash, &one, T, 0, 0},
      {"migrate_and_back", a_migrate, &one, T, 0, 0},
      {"measure_on_other_core", a_xcore_pre, &one, T, 1, 0},
      {"train_in_child_process", a_none, &one, T, 0, 1},
  };
  int na = sizeof acts / sizeof *acts;
  uint64_t *v = malloc(sizeof(uint64_t) * T * 2), *v2 = v + T;
  printf("%-24s %-10s %8s %8s %8s %8s   (cycles of first pass after action; p25/p75; median 2nd pass)\n",
         "action", "kind", "med", "p25", "p75", "2nd");
  for (int ai = 0; ai < na; ai++) {
    struct action *a = &acts[ai];
    if (!*a->legal) { printf("%-24s skipped (illegal)\n", a->name); continue; }
    int nk = (ai == 0) ? NK : CH8_FQP;
    int tr = a->trials;
    // interleave kinds within trials
    uint64_t *res = malloc(sizeof(uint64_t) * nk * tr * 2);
    for (int t = 0; t < tr; t++) {
      int ord[NK]; for (int i = 0; i < nk; i++) ord[i] = i;
      for (int i = nk - 1; i > 0; i--) { int j = rnd() % (i + 1); int x = ord[i]; ord[i] = ord[j]; ord[j] = x; }
      for (int i = 0; i < nk; i++) {
        int k = ord[i];
        if ((k == CH8_FQP && nf8 >= NFRESH) || (k == CH256_FQP && nf256 >= NFRESH)) { res[(k * tr + t) * 2] = 0; continue; }
        uint64_t s2; uint64_t c = trial(k, a, &s2);
        res[(k * tr + t) * 2] = c; res[(k * tr + t) * 2 + 1] = s2;
      }
    }
    for (int k = 0; k < nk; k++) {
      int n = 0;
      for (int t = 0; t < tr; t++) if (res[(k * tr + t) * 2]) { v[n] = res[(k * tr + t) * 2]; v2[n] = res[(k * tr + t) * 2 + 1]; n++; }
      if (!n) continue;
      printf("%-24s %-10s %8llu %8llu %8llu %8llu  n=%d\n", a->name, kn[k], (unsigned long long)median(v, n),
             (unsigned long long)pct(v, n, 25), (unsigned long long)pct(v, n, 75), (unsigned long long)median(v2, n), n);
    }
    free(res);
    fflush(stdout);
  }
#ifdef __linux__
  close(p2c[1]); waitpid(helper, 0, 0);
#endif
  return 0;
}
