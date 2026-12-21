#include "jit.h"


// ================= E0: misprediction probe calibration =================
static uint8_t rbits[1 << 16];
static double g_pen = 0; static int g_H = 512, g_N = 8;
static void e0(void) {
  printf("\n## E0 probe calibration: f = [bne a0,x0,+K ; nops ; ret]; per-call cycles const1/const0/random(urandom array)/random(xorshift)\n");
  FILE *u = fopen("/dev/urandom", "rb"); if (!u || fread(rbits, 1, sizeof rbits, u) != sizeof rbits) { perror("urandom"); exit(1); } fclose(u);
  for (unsigned i = 0; i < sizeof rbits; i++) rbits[i] &= 1;
  uint32_t *buf = map_rwx(1 << 20, 1 << 16);
  int Ks[] = {8, 12, 16, 20, 24, 32, 48, 64, 128, 256};
  int chosen = 0;
  for (unsigned ki = 0; ki < sizeof Ks / sizeof *Ks; ki++) {
    g_skip = Ks[ki];
    for (int form = 0; form < 2; form++) {  // form0: single branch; form1: block N=32 H=0
      uint32_t *e;
      if (form == 0) { e = emit_test(buf); *e++ = RET; } else e = emit_block(buf, 32, 0, 'T');
      flush_ic(buf, e);
      blk_t f = (blk_t)buf;
      double r[4];
      for (int m = 0; m < 4; m++) {
        uint64_t best = ~0ull;
        for (int rep = 0; rep < 7; rep++) {
          uint64_t t0 = now();
          for (int i = 0; i < 20000; i++) {
            uint64_t x = rnd();
            long d = m == 0 ? 1 : m == 1 ? 0 : m == 2 ? rbits[i & 0xffff] : (long)(x & 1);
            f(d);
          }
          uint64_t t = now() - t0; if (t < best) best = t;
        }
        r[m] = best / 20000.0;
      }
      double pen = 2 * (r[2] - (r[0] + r[1]) / 2) / (form ? 32 : 1);
      printf("E0 K=%3d form=%s const1=%7.1f const0=%7.1f rand_arr=%7.1f rand_xs=%7.1f est_penalty_per_mispredict=%6.1f\n", g_skip,
             form ? "block32" : "single ", r[0], r[1], r[2], r[3], pen);
      if (!chosen && form == 0 && pen > 5) { chosen = g_skip; g_pen = pen; }
    }
  }
  g_skip = chosen ? chosen : 64;
  printf("# chosen K (taken-skip bytes of test branch) = %d%s\n", g_skip, chosen ? "" : " (fallback, no K showed penalty)");
}

// ================= E1: effective history length sweep =================
static void e1(void) {
  printf("\n## E1 history-length sweep: block of N units (H fillers + test branch), all tests in a call share dir d\n");
  printf("# cols: ft H N const1 const0 rand  delta/N=(rand-avg(const))/N  [cycles per call]\n");
  uint32_t *buf = map_rwx(4 << 20, 1 << 16);
  int Hs[] = {0, 1, 2, 3, 4, 5, 6, 8, 10, 12, 14, 16, 20, 24, 28, 32, 40, 48, 64, 80, 96, 128, 160, 192, 256, 384, 512};
  const char fts[] = {'T', 'R', 'Q'};
  double dR[64]; int nH = sizeof Hs / sizeof *Hs;
  for (int fi = 0; fi < 3; fi++)
    for (unsigned hi = 0; hi < sizeof Hs / sizeof *Hs; hi++) {
      int H = Hs[hi], N = H <= 64 ? 32 : 16;
      uint32_t *e = emit_block(buf, N, H, fts[fi]);
      flush_ic(buf, e);
      blk_t f = (blk_t)buf;
      double res[3];
      for (int m = 0; m < 3; m++) {
        uint64_t msk = (m == 2), c = (m == 0);
        for (int i = 0; i < 300; i++) f((rnd() & msk) | c);
        uint64_t best = ~0ull;
        for (int r = 0; r < 5; r++) {
          uint64_t t0 = now();
          for (int i = 0; i < 2000; i++) f((rnd() & msk) | c);
          uint64_t t = now() - t0; if (t < best) best = t;
        }
        res[m] = best / 2000.0;
      }
      double dn = (res[2] - (res[0] + res[1]) / 2) / N;
      if (fts[fi] == 'R') dR[hi] = dn;
      printf("E1 %c %3d %2d %9.1f %9.1f %9.1f %7.2f\n", fts[fi], H, N, res[0], res[1], res[2], dn);
    }
  int Hmin = -1;
  for (int i = 0; i + 1 < nH; i++) if (dR[i] >= 0.3 * g_pen && dR[i + 1] >= 0.3 * g_pen) { Hmin = Hs[i]; break; }
  if (g_pen <= 0 || Hmin < 0) { g_H = 512; printf("# WARNING: no H reached washout threshold; using H=512\n"); }
  else { g_H = 2 * Hmin; if (g_H < 32) g_H = 32; if (g_H > 512) g_H = 512; }
  g_N = 4096 / (g_H + 1); if (g_N < 8) g_N = 8; if (g_N > 64) g_N = 64;
  printf("# E1 'R' washout: Hmin=%d (penalty est %.1f) -> using H=%d N=%d with 'R' fillers for E2-E4\n", Hmin, g_pen, g_H, g_N);
}

// ================= E2: same core, context switches =================
#define E2Q_OFF (1 << 20)
static uint8_t *e2buf;
static void e2_build(int H, int N) {
  uint32_t *e = emit_block((uint32_t *)e2buf, N, H, 'R');
  flush_ic(e2buf, e);
  e = emit_block((uint32_t *)(e2buf + E2Q_OFF), N, H, 'R');
  flush_ic(e2buf + E2Q_OFF, e);
}
// trainer action: 0 idle, 1 same dir as victim, 2 opposite dir, 3 opposite dir on other copy (other VA)
static int g_act, g_V, g_R = 4;
static void trainer_do(void) {
  blk_t P = (blk_t)e2buf, Q = (blk_t)(e2buf + E2Q_OFF);
  for (int r = 0; r < g_R; r++) {
    if (g_act == 1) P(g_V);
    else if (g_act == 2) P(!g_V);
    else if (g_act == 3) Q(!g_V);
  }
}
static int p2t[2], t2p[2];
static void *trainer_thread(void *arg) {
  (void)arg; pin(0); char c;
  while (read(p2t[0], &c, 1) == 1) { if (c == 'q') break; trainer_do(); write(t2p[1], &c, 1); }
  return NULL;
}
#define E2T 3000
static void e2_run(int kind, int H, int N) {
  // kind: 0 in-process no switch, 1 thread same core, 2 fork same core (shared PA), 3 fork + child remaps new PA same VA
  static uint64_t v[E2T];
  const char *kn[] = {"inproc", "thread", "fork", "forkNewPA"};
  const char *an[] = {"idle", "same", "opp", "oppOtherVA"};
  for (int V = 1; V >= 0; V--)
    for (int act = 0; act < 4; act++) {
      g_act = act; g_V = V;
      blk_t P = (blk_t)e2buf;
      pthread_t th; pid_t pid = -1;
      if (kind >= 1) { if (pipe(p2t) || pipe(t2p)) { perror("pipe"); exit(1); } }
      if (kind == 1) pthread_create(&th, NULL, trainer_thread, NULL);
      if (kind >= 2) {
        pid = fork();
        if (pid == 0) {
          if (kind == 3) {
            void *r = mmap(e2buf, 2 << 20, PROT_READ | PROT_WRITE | PROT_EXEC, MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED, -1, 0);
            if (r != e2buf) { perror("remap"); _exit(1); }
            e2_build(H, N);
          }
          trainer_thread(NULL); _exit(0);
        }
      }
      for (int i = 0; i < E2T + 200; i++) {
        char c = 'g';
        if (kind == 0) trainer_do();
        else { write(p2t[1], &c, 1); read(t2p[0], &c, 1); }
        uint64_t t0 = now(); P(V); uint64_t t = now() - t0;
        if (i >= 200) v[i - 200] = t;
      }
      if (kind >= 1) { char c = 'q'; write(p2t[1], &c, 1); }
      if (kind == 1) pthread_join(th, NULL);
      if (kind >= 2) waitpid(pid, NULL, 0);
      if (kind >= 1) { close(p2t[0]); close(p2t[1]); close(t2p[0]); close(t2p[1]); }
      double tm = tmean(v, E2T);
      printf("E2 H=%d N=%d %-9s V=%d trainer=%-10s median=%6llu tmean=%8.1f p10=%6llu p90=%6llu\n", H, N, kn[kind], V, an[act],
             (unsigned long long)v[E2T / 2], tm, (unsigned long long)v[E2T / 10], (unsigned long long)v[E2T * 9 / 10]);
    }
}
static void e2(void) {
  printf("\n## E2 same-core cross-context: victim runs block(V) once after trainer ran block R=4 times; victim cycles per call\n");
  e2buf = map_rwx(2 << 20, 1 << 21);
  int cfg[][2] = {{g_H, g_N}};
  for (int c = 0; c < 1; c++) {
    e2_build(cfg[c][0], cfg[c][1]);
    for (int k = 0; k < 4; k++) e2_run(k, cfg[c][0], cfg[c][1]);
  }
}

// ================= E3: cross-core =================
static volatile int stop_flag;
static blk_t agg_f; static int agg_mode, agg_core;  // agg_mode: 0 const1 1 const0 2 random
static void agg_loop(void) {
  pin(agg_core);
  uint64_t s = 12345 + agg_core;
  while (!stop_flag) {
    for (int i = 0; i < 64; i++) {
      s ^= s << 13; s ^= s >> 7; s ^= s << 17;
      long d = agg_mode == 2 ? (long)(s & 1) : agg_mode == 0;
      agg_f(d);
    }
  }
}
static void *agg_thread(void *a) { (void)a; agg_loop(); return NULL; }
static double victim_measure(blk_t f, int mode) {
  // mode: 0 const1, 1 const0, 2 random, 3 alternate
  static uint64_t b[40];
  long d = 0;
  for (int i = 0; i < 500; i++) f(1);
  for (int k = 0; k < 40; k++) {
    uint64_t t0 = now();
    for (int i = 0; i < 1000; i++) {
      uint64_t r = rnd();
      d = mode == 0 ? 1 : mode == 1 ? 0 : mode == 2 ? (long)(r & 1) : (long)(i & 1);
      f(d);
    }
    b[k] = now() - t0;
  }
  return median(b, 40) / 1000.0;
}
static void e3(void) {
  printf("\n## E3 cross-core: victim pinned core0, aggressor on other core(s); victim cycles per call (median of 40 batches of 1000)\n");
  uint8_t *buf = map_rwx(4 << 20, 1 << 21);
  // F: long-H block (history-free, PC-indexed behaviour); G: short-H block (history-dependent predictable under random d)
  uint32_t *e = emit_block((uint32_t *)buf, g_N, g_H, 'R'); flush_ic(buf, e);
  e = emit_block((uint32_t *)(buf + (1 << 20)), 32, 1, 'R'); flush_ic(buf + (1 << 20), e);
  blk_t F = (blk_t)buf, G = (blk_t)(buf + (1 << 20));
  pin(0);
  printf("# sensitivity controls (no aggressor): F const1 %.1f const0 %.1f random %.1f alternate %.1f | G const1 %.1f random %.1f\n",
         victim_measure(F, 0), victim_measure(F, 1), victim_measure(F, 2), victim_measure(F, 3), victim_measure(G, 0), victim_measure(G, 2));
  struct { const char *vn; blk_t vf; int vm; } vics[] = {{"F_const1", F, 0}, {"G_random", G, 2}};
  const char *amn[] = {"const1", "const0", "random"};
  for (int vi = 0; vi < 2; vi++)
    for (int how = 0; how < 3; how++) {  // 0 thread core1, 1 thread cores1-3, 2 fork process core1
      for (int af = -1; af < 2; af++)    // -1 none, 0 aggressor runs F, 1 aggressor runs G
        for (int am = 0; am < 3; am++) {
          if (af == -1 && am > 0) continue;
          pthread_t th[3]; pid_t pid = -1; int nth = 0;
          stop_flag = 0;
          if (af >= 0) {
            agg_f = af == 0 ? F : G; agg_mode = am;
            if (how == 2) {
              pid = fork();
              if (pid == 0) { agg_core = 1; agg_loop(); _exit(0); }
            } else {
              nth = how == 0 ? 1 : 3;
              for (int t = 0; t < nth; t++) { agg_core = 1 + t; pthread_create(&th[t], NULL, agg_thread, NULL); usleep(20000); }
            }
            usleep(50000);
          }
          double r = victim_measure(vics[vi].vf, vics[vi].vm);
          stop_flag = 1;
          for (int t = 0; t < nth; t++) pthread_join(th[t], NULL);
          if (pid > 0) { kill(pid, SIGKILL); waitpid(pid, NULL, 0); }
          const char *hn[] = {"thr_c1", "thr_c123", "proc_c1"};
          printf("E3 victim=%s via=%-8s aggressor=%s %-6s : %.1f\n", vics[vi].vn, hn[how], af < 0 ? "none" : af == 0 ? "F" : "G",
                 af < 0 ? "" : amn[am], r);
        }
    }
}

// ================= E4: aliasing stride sweep =================
static uint8_t *e4buf;  // 64MB window
static blk_t place_inline(uint8_t *t, int H) {
  uint32_t *s = (uint32_t *)(t - 8 * H - 4);
  s[0] = LI_T1_0;
  uint32_t *p = emit_fill(s + 1, H, 'R');
  p = emit_test(p); *p++ = RET;
  flush_ic(s, p);
  return (blk_t)s;
}
static uint8_t *fillr;
static blk_t place_shared(uint8_t *t) {
  uint32_t *s = (uint32_t *)(t - 4);
  s[0] = enc_jal(T0, (int)((uint8_t *)fillr - (uint8_t *)s));
  uint32_t *p = emit_test(s + 1); *p++ = RET;
  flush_ic(s, p);
  return (blk_t)s;
}
static double pairtime(blk_t a, blk_t b, long da, long db) {
  for (int i = 0; i < 2000; i++) { a(da); b(db); }
  uint64_t best = ~0ull;
  for (int r = 0; r < 5; r++) {
    uint64_t t0 = now();
    for (int i = 0; i < 20000; i++) { a(da); b(db); }
    uint64_t t = now() - t0; if (t < best) best = t;
  }
  return best / 20000.0;
}
static void e4(void) {
  printf("\n## E4 alias stride: test branch A at X, B at X+S, identical filler history; loop{A(1);B(db)}; cycles/iter\n");
  printf("# cols: mode H S same(db=1) opp(db=0) delta\n");
  uint8_t *m = map_rwx(80 << 20, 1 << 25);
  e4buf = m;
  int Hs[] = {g_H};
  for (int hi = 0; hi < 1; hi++) {
    int H = Hs[hi];
    // inline: whole unit (fillers + test) shifted by S
    uint8_t *tA = e4buf + (1 << 16);
    blk_t A = place_inline(tA, H);
    printf("E4 inline H=%3d S=%9d same=%8.1f opp=%8.1f delta=%7.1f (self-alternation control)\n", H, 0, pairtime(A, A, 1, 1), pairtime(A, A, 1, 0),
           pairtime(A, A, 1, 0) - pairtime(A, A, 1, 1));
    for (int k = 4; k <= 25; k++) {
      long S = 1L << k;
      if (S < 8 * H + g_skip + 32) continue;
      memset(e4buf, 0, 0);  // keep
      A = place_inline(tA, H);
      blk_t B = place_inline(tA + S, H);
      double s = pairtime(A, B, 1, 1), o = pairtime(A, B, 1, 0);
      printf("E4 inline H=%3d S=%9ld same=%8.1f opp=%8.1f delta=%7.1f\n", H, S, s, o, o - s);
    }
    // shared filler routine, only the test branch shifts by S
    fillr = e4buf + 0x180000;
    *(uint32_t *)fillr = LI_T1_0;
    uint32_t *p = emit_fill((uint32_t *)fillr + 1, H, 'R'); *p++ = JR_T0; flush_ic(fillr, p);
    tA = e4buf + 0x200000;
    A = place_shared(tA);
    printf("E4 shared H=%3d S=%9d same=%8.1f opp=%8.1f delta=%7.1f (self-alternation control)\n", H, 0, pairtime(A, A, 1, 1), pairtime(A, A, 1, 0),
           pairtime(A, A, 1, 0) - pairtime(A, A, 1, 1));
    for (int k = 4; k <= 18; k++) {
      long S = 1L << k;
      if (S < g_skip + 16) continue;
      A = place_shared(tA);
      blk_t B = place_shared(tA + S);
      double s = pairtime(A, B, 1, 1), o = pairtime(A, B, 1, 0);
      printf("E4 shared H=%3d S=%9ld same=%8.1f opp=%8.1f delta=%7.1f\n", H, S, s, o, o - s);
    }
  }
}

int main(int argc, char **argv) {
  setvbuf(stdout, NULL, _IOLBF, 0);
  timer_init();
  pin(0);
  if (use_rdcycle) { uint64_t c0 = rdcycle(), t0 = rdtime(), n0 = nsnow(); usleep(200000); uint64_t c1 = rdcycle(), t1 = rdtime(), n1 = nsnow();
    printf("# rdcycle MHz %.1f, rdtime MHz %.2f\n", (c1 - c0) * 1e3 / (n1 - n0), (t1 - t0) * 1e3 / (n1 - n0)); }
  const char *which = argc > 1 ? argv[1] : "01234";
  if (strchr(which, '0')) e0();
  if (strchr(which, '1')) e1();
  if (strchr(which, '2')) e2();
  if (strchr(which, '3')) e3();
  if (strchr(which, '4')) e4();
  return 0;
}
