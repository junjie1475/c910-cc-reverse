// S2 job3: (1) zero-bubble (L0) taken-branch calibration with looped jump chains;
// (2) BTB / L0 / direction-state retention after actions, timed inside the JIT code;
// (3) optional CPU-hotplug mode (argv[2]=="hotplug").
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

static int CORE = 1, CORE2 = 2;
#define ND 256
static uint8_t patA[ND], patF[ND];
typedef void (*dfn)(const uint8_t *, uint64_t *);
static dfn kdir;
// DIR kernel with in-JIT measurement: out[0]=cycles out[1]=hpmcounter8 delta (cond mispredicts)
static dfn gen_dir_t(int n) {
  uint32_t *p = jit_alloc((size_t)n * 12 + 128, 64), *q = p;
  *q++ = encI(0x73, 30, 2, 0, 0xC08);
  *q++ = encI(0x73, 28, 2, 0, 0xC00);
  for (int i = 0; i < n; i++) { *q++ = LBU_T0_A0(i); *q++ = BNE_T0(8); *q++ = NOP; }
  *q++ = encI(0x73, 29, 2, 0, 0xC00);
  *q++ = encI(0x73, 31, 2, 0, 0xC08);
  *q++ = encR(0x20, 28, 29, 0, 29, 0x33);
  *q++ = encS(3, 11, 29, 0);
  *q++ = encR(0x20, 30, 31, 0, 31, 0x33);
  *q++ = encS(3, 11, 31, 8);
  *q++ = RET;
  return (dfn)p;
}
// looped chain: K taken branches per iteration (K-1 forward + 1 backward bne), slot S
typedef uint64_t (*lfn)(uint64_t);
static lfn gen_loopchain(int k, int s, int cond) {
  uint32_t *p = jit_alloc((size_t)k * s + 64, 64);
  for (size_t i = 0; i < (size_t)k * s / 4 + 16; i++) p[i] = NOP;
  for (int i = 0; i < k - 1; i++) p[i * s / 4] = cond ? encB(0, 0, 0, s) : encJ(0, s);
  uint32_t *l = p + (size_t)(k - 1) * s / 4;
  l[0] = encI(0x13, 10, 0, 10, -1);
  l[1] = encB(1, 10, 0, -(int)((k - 1) * s + 4));
  l[2] = RET;
  return (lfn)p;
}

#define NKC 3
static int KC[NKC] = {8, 32, 64};
static tfn cp[NKC], cq[NKC], ev;
#define NFRESH 100
static tfn fp[NKC][NFRESH], fq[NKC][NFRESH];
static int nf[NKC];
static kfn thr_dir[4], thr_ind[2], thr_ch;
static uint8_t thr_pat[4][2048];
static uint64_t thr_tg[2][2 * 256], thr_tp[256];
static uint8_t *code_lo, *code_hi;
static sigjmp_buf jb;
static volatile int lastsig;
static void hnd(int s) { lastsig = s; siglongjmp(jb, 1); }
static void usr1(int s) { (void)s; }
static int pin(int c) {
  cpu_set_t cs; CPU_ZERO(&cs); CPU_SET(c, &cs);
  for (int i = 0; i < 50; i++) { if (!sched_setaffinity(0, sizeof cs, &cs)) return 0; usleep(2000); }
  return -1;
}
static void thrash(void) {
  for (int r = 0; r < 2; r++) {
    for (int j = 0; j < 4; j++) { for (int i = 0; i < 2048; i++) thr_pat[j][i] = rnd() & 1; thr_dir[j](thr_pat[j], 0); }
    for (int j = 0; j < 2; j++) { for (int i = 0; i < 256; i++) thr_tp[i] = thr_tg[j][2 * i + (rnd() & 1)]; thr_ind[j](0, thr_tp); }
    thr_ch(0, 0);
  }
}
typedef void (*f1)(uint64_t);
static f1 st_iva;
static f1 mkstub(uint32_t w) { uint32_t *p = jit_alloc(16, 16); p[0] = w; p[1] = RET; return (f1)p; }
static int p2c[2], c2p[2];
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
static void a_spin1ms(void) { uint64_t c = rdcyc(); while (rdcyc() - c < 1850000) ; }
static void a_fencei(void) { __asm__ volatile("fence.i" ::: "memory"); }
static void a_flush_local(void) { syscall(259, code_lo, code_hi, 1UL); }
static void a_iva(void) { for (uint8_t *p = code_lo; p < code_hi; p += 64) st_iva((uint64_t)(uintptr_t)p); }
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
static void a_evict_l0(void) { uint64_t o[2]; ev(o); ev(o); }
static int hot_fail;
static void a_hotplug(void) {
  char cmd[256];
  pin(CORE2);
  snprintf(cmd, sizeof cmd, "sudo sh -c 'echo 0 > /sys/devices/system/cpu/cpu%d/online' 2>/dev/null", CORE);
  int r1 = system(cmd);
  usleep(20000);
  int r2 = 1;
  for (int i = 0; i < 20 && r2; i++) {
    snprintf(cmd, sizeof cmd, "sudo sh -c 'echo 1 > /sys/devices/system/cpu/cpu%d/online' 2>/dev/null", CORE);
    r2 = system(cmd);
    if (r2) usleep(50000);
  }
  if (r1 || r2) hot_fail++;
  pin(CORE);
}
static void a_migrate_sys(void) { pin(CORE2); if (system("sudo true")) {} usleep(20000); pin(CORE); }

struct action { const char *name; void (*fn)(void); int trials; int xcore; int childtrain; };
// kinds: 0 DIR_A, 1 DIR_F, then for each chain c: P, QP ; fresh FQP only for 'none'
#define NKIND (2 + 2 * NKC)
#define NKALL (NKIND + NKC)
static const char *kname(int k, char *b) {
  if (k == 0) return "DIR_A";
  if (k == 1) return "DIR_F";
  if (k < NKIND) { sprintf(b, "CH%d_%s", KC[(k - 2) / 2], ((k - 2) & 1) ? "QP" : "P"); return b; }
  sprintf(b, "CH%d_FQP", KC[k - NKIND]); return b;
}
static void train(int k) {
  uint64_t o[2];
  for (int w = 0; w < 16; w++) {
    if (k < 2) kdir(patA, o);
    else if (k < NKIND) cp[(k - 2) / 2](o);
  }
}
static int trial(int k, struct action *a, uint64_t *out) {
  for (int i = 0; i < ND; i++) { patA[i] = rnd() & 1; patF[i] = rnd() & 1; }
  if (a->childtrain) {
    pid_t p = fork();
    if (p == 0) { train(k); _exit(0); }
    int st; waitpid(p, &st, 0);
  } else train(k);
  a->fn();
  int valid = sched_getcpu() == (a->xcore ? CORE2 : CORE);
  uint64_t o[2], o2[2];
  if (k == 0) { kdir(patA, o); kdir(patA, o2); }
  else if (k == 1) { kdir(patF, o); kdir(patF, o2); }
  else if (k < NKIND) {
    int c = (k - 2) / 2;
    if ((k - 2) & 1) cq[c](o2);
    cp[c](o); cp[c](o2);
  } else {
    int c = k - NKIND;
    if (nf[c] >= NFRESH) valid = 0;
    else { fq[c][nf[c]](o2); fp[c][nf[c]](o); fp[c][nf[c]](o2); nf[c]++; }
  }
  if (a->xcore) pin(CORE);
  out[0] = o[0]; out[1] = o[1]; out[2] = o2[0];
  return valid;
}

typedef void (*kf2)(const void *, const void *);
int main(int argc, char **argv) {
  int T = argc > 1 ? atoi(argv[1]) : 60;
  int hot = argc > 2 && !strcmp(argv[2], "hotplug");
  if (hot) { CORE = 3; CORE2 = 2; }
  pin(CORE);
  jit_init(64 << 20);
  struct sigaction sa; memset(&sa, 0, sizeof sa); sa.sa_handler = hnd; sa.sa_flags = SA_NODEFER;
  sigaction(SIGILL, &sa, 0);
  signal(SIGUSR1, usr1);

  // ---- Part 1 kernels ----
  int LK[] = {1, 2, 3, 4, 5, 6, 8, 10, 12, 14, 16, 20, 24, 32, 48, 64};
  int NLK = sizeof LK / sizeof *LK;
  lfn lc[2][2][16];
  int LS[2] = {16, 64};
  if (!hot)
    for (int s = 0; s < 2; s++) for (int c = 0; c < 2; c++) for (int i = 0; i < NLK; i++) lc[s][c][i] = gen_loopchain(LK[i], LS[s], c);

  code_lo = jit_cur;
  kdir = gen_dir_t(ND);
  for (int c = 0; c < NKC; c++) { uint32_t *b = gen_tchain_buf(KC[c]); cp[c] = gen_tchain_in(b, KC[c], 0); cq[c] = gen_tchain_in(b, KC[c], 32); }
  code_hi = jit_cur;
  { uint32_t *b = gen_tchain_buf(64); ev = gen_tchain_in(b, 64, 0); }
  for (int c = 0; c < NKC; c++) for (int i = 0; i < NFRESH; i++) {
    uint32_t *b = gen_tchain_buf(KC[c]); fp[c][i] = gen_tchain_in(b, KC[c], 0); fq[c][i] = gen_tchain_in(b, KC[c], 32);
  }
  for (int j = 0; j < 4; j++) thr_dir[j] = gen_dir(2048);
  for (int j = 0; j < 2; j++) thr_ind[j] = gen_ind(256, thr_tg[j]);
  { uint32_t *b = gen_chain_buf(8192, 16); thr_ch = gen_chain_in(b, 8192, 16, 0); }
  st_iva = mkstub(0x0300000b | (10 << 15));
  jit_sync();

  if (!hot) {
    printf("== Part1: looped chains, cycles per taken branch (median of 9 runs of 2000 iterations) ==\n");
    for (int s = 0; s < 2; s++) for (int c = 0; c < 2; c++) {
      printf("S=%d %s:", LS[s], c ? "beq-taken" : "j");
      for (int i = 0; i < NLK; i++) {
        uint64_t v[9];
        lc[s][c][i](200);
        for (int r = 0; r < 9; r++) { uint64_t c0 = rdcyc(); lc[s][c][i](2000); v[r] = rdcyc() - c0; }
        printf(" K%d=%.3f", LK[i], (double)median(v, 9) / (2000.0 * LK[i]));
      }
      printf("\n");
    }
    fflush(stdout);
  }

  if (pipe(p2c) || pipe(c2p)) { perror("pipe"); return 1; }
  if (!hot && fork() == 0) { pin(CORE); helper_loop(); }

  struct action acts_main[] = {
      {"none", a_none, T, 0, 0},
      {"evict_L0(64 other jumps x2)", a_evict_l0, T, 0, 0},
      {"thrash", a_thrash, T, 0, 0},
      {"getpid", a_getpid, T, 0, 0},
      {"yield", a_yield, T, 0, 0},
      {"spin1ms", a_spin1ms, T / 2, 0, 0},
      {"sleep1ms", a_sleep1ms, T, 0, 0},
      {"sleep10ms", a_sleep10ms, T / 3, 0, 0},
      {"fence.i", a_fencei, T, 0, 0},
      {"flush_icache_local", a_flush_local, T, 0, 0},
      {"th.icache.iva", a_iva, T, 0, 0},
      {"signal", a_signal, T, 0, 0},
      {"mprotect", a_mprotect, T, 0, 0},
      {"fork_wait", a_fork, T, 0, 0},
      {"ctxsw_pingpong", a_pp, T, 0, 0},
      {"ctxsw_pingpong_thrash", a_ppthrash, T, 0, 0},
      {"migrate_and_back", a_migrate, T, 0, 0},
      {"measure_on_other_core", a_xcore_pre, T, 1, 0},
      {"train_in_child_process", a_none, T, 0, 1},
  };
  struct action acts_hot[] = {
      {"none", a_none, T, 0, 0},
      {"migrate_sys_and_back", a_migrate_sys, T, 0, 0},
      {"cpu_hotplug_off_on", a_hotplug, T, 0, 0},
  };
  struct action *acts = hot ? acts_hot : acts_main;
  int na = hot ? 3 : (int)(sizeof acts_main / sizeof *acts_main);
  printf("== Part2: first pass after action (in-JIT timing): cyc=median[p25,p75] m=median of hpm8 (DIR) or hpm4 (chains) ; 2nd=median cycles of 2nd pass ==\n");
  uint64_t *v = malloc(sizeof(uint64_t) * T * 3);
  for (int ai = 0; ai < na; ai++) {
    struct action *a = &acts[ai];
    int nk = ai == 0 ? NKALL : NKIND, tr = a->trials;
    uint64_t *res = calloc((size_t)nk * tr * 3, 8);
    char *ok = calloc((size_t)nk * tr, 1);
    time_t t0 = time(0);
    hot_fail = 0;
    for (int t = 0; t < tr; t++) {
      int ord[NKALL]; for (int i = 0; i < nk; i++) ord[i] = i;
      for (int i = nk - 1; i > 0; i--) { int j = rnd() % (i + 1); int x = ord[i]; ord[i] = ord[j]; ord[j] = x; }
      for (int i = 0; i < nk; i++) { int k = ord[i]; ok[k * tr + t] = trial(k, a, &res[((size_t)k * tr + t) * 3]); }
    }
    for (int k = 0; k < nk; k++) {
      char nb[32]; int n = 0;
      uint64_t *v1 = v, *v2 = v + T, *v3 = v + 2 * T;
      for (int t = 0; t < tr; t++) if (ok[k * tr + t]) { v1[n] = res[((size_t)k * tr + t) * 3]; v2[n] = res[((size_t)k * tr + t) * 3 + 1]; v3[n] = res[((size_t)k * tr + t) * 3 + 2]; n++; }
      if (!n) { printf("%-28s %-9s no valid trials\n", a->name, kname(k, nb)); continue; }
      printf("%-28s %-9s n=%3d cyc=%llu[%llu,%llu] m=%llu[%llu,%llu] 2nd=%llu\n", a->name, kname(k, nb), n,
             (unsigned long long)median(v1, n), (unsigned long long)pct(v1, n, 25), (unsigned long long)pct(v1, n, 75),
             (unsigned long long)median(v2, n), (unsigned long long)pct(v2, n, 25), (unsigned long long)pct(v2, n, 75),
             (unsigned long long)median(v3, n));
    }
    printf("  [%s: %lds%s]\n", a->name, (long)(time(0) - t0), hot_fail ? " HOTPLUG FAILURES" : "");
    if (hot_fail) printf("  hotplug failures: %d\n", hot_fail);
    free(res); free(ok);
    fflush(stdout);
  }
  close(p2c[1]);
  return 0;
}
