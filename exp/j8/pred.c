#include "jit.h"
#include <linux/perf_event.h>
#include <sys/ioctl.h>

// ---------- perf counters (user-mode only) ----------
static __thread int fd_miss = -1, fd_br = -1;
static int perf_open1(uint32_t type, uint64_t cfg) {
  struct perf_event_attr a; memset(&a, 0, sizeof a);
  a.size = sizeof a; a.type = type; a.config = cfg; a.exclude_kernel = 1; a.exclude_hv = 1;
  return (int)syscall(__NR_perf_event_open, &a, 0, -1, -1, 0);
}
static void perf_thread_init(void) {
  fd_miss = perf_open1(PERF_TYPE_HARDWARE, PERF_COUNT_HW_BRANCH_MISSES);
  fd_br = perf_open1(PERF_TYPE_HARDWARE, PERF_COUNT_HW_BRANCH_INSTRUCTIONS);
}
static inline uint64_t rd(int fd) { uint64_t v = 0; if (fd >= 0 && read(fd, &v, 8) != 8) v = 0; return v; }
static inline uint64_t pmiss(void) { return rd(fd_miss); }

typedef struct { double cyc, miss; } m_t;

static uint8_t rbits[1 << 16];
static int g_H = 512, g_N = 8;

// ================= E0: counter validation =================
static void e0(void) {
  printf("\n## E0 validation: f=[bne a0,x0,+8; nop; ret]; 20000 calls; per call: cycles, branch-misses, branches (user-mode perf)\n");
  printf("# perf fds: miss=%d br=%d\n", fd_miss, fd_br);
  uint32_t *buf = map_rwx(1 << 20, 1 << 16);
  uint32_t *e = emit_test(buf); *e++ = RET; flush_ic(buf, e);
  blk_t f = (blk_t)buf;
  const char *mn[] = {"const1", "const0", "rand_arr", "alt", "period4(1100)"};
  for (int m = 0; m < 5; m++) {
    for (int rep = 0; rep < 3; rep++) {
      uint64_t c0 = now(), m0 = pmiss(), b0 = rd(fd_br);
      for (int i = 0; i < 20000; i++) {
        long d = m == 0 ? 1 : m == 1 ? 0 : m == 2 ? rbits[i & 0xffff] : m == 3 ? (i & 1) : ((i >> 1) & 1);
        f(d);
      }
      uint64_t c1 = now(), m1 = pmiss(), b1 = rd(fd_br);
      printf("E0 %-14s rep%d cyc/call=%7.2f miss/call=%7.4f br/call=%7.3f\n", mn[m], rep, (c1 - c0) / 20000.0, (m1 - m0) / 20000.0, (b1 - b0) / 20000.0);
    }
  }
}

// ================= E1: history length (P = fixed random-pattern fillers) =================
static void e1(void) {
  printf("\n## E1 history length: block = N=16 units of (H fillers + test); all tests in a call take the same random d\n");
  printf("# fillers: P = fixed pseudo-random T/NT pattern (beq/bne t1,x0; t1=0), Q = all not-taken, R = all taken\n");
  printf("# cols: ft H | miss/call const1 const0 rand | x=(rand-avg(const))/(N-1): ~0 if history reaches previous test, ~0.5 if not\n");
  uint32_t *buf = map_rwx(4 << 20, 1 << 16);
  int Hs[] = {0, 2, 4, 6, 8, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 32, 34, 36, 40, 48, 64, 96, 128};
  int nH = sizeof Hs / sizeof *Hs;
  const char fts[] = {'P', 'Q', 'R'};
  double dP[64];
  for (int fi = 0; fi < 3; fi++)
    for (int hi = 0; hi < nH; hi++) {
      int H = Hs[hi], N = 16;
      uint32_t *e = emit_block(buf, N, H, fts[fi]);
      flush_ic(buf, e);
      blk_t f = (blk_t)buf;
      double ms[3]; int calls = 4000;
      for (int m = 0; m < 3; m++) {
        for (int i = 0; i < 200; i++) f(m == 2 ? rbits[i] : m == 0);
        uint64_t m0 = pmiss();
        for (int i = 0; i < calls; i++) f(m == 2 ? rbits[(i * 7) & 0xffff] : m == 0);
        uint64_t m1 = pmiss();
        ms[m] = (m1 - m0) / (double)calls;
      }
      double dn = (ms[2] - (ms[0] + ms[1]) / 2) / (N - 1);
      if (fts[fi] == 'P') dP[hi] = dn;
      printf("E1 %c %4d | %7.3f %7.3f %7.3f | %6.3f\n", fts[fi], H, ms[0], ms[1], ms[2], dn);
    }
  int L = -1;
  for (int i = 0; i + 1 < nH; i++) if (dP[i] >= 0.35 && dP[i + 1] >= 0.35) { L = Hs[i]; break; }
  g_H = L < 0 ? 64 : L + 16;
  g_N = 32;
  printf("# P-washout at H=%d -> E2..E4 use P fillers H=%d, N=%d\n", L, g_H, g_N);
}

// ================= E2: same core, context switches =================
#define E2Q_OFF (2 << 20)
static uint8_t *e2buf;
static void e2_build(int H, int N) {
  uint32_t *e = emit_block((uint32_t *)e2buf, N, H, 'P'); flush_ic(e2buf, e);
  e = emit_block((uint32_t *)(e2buf + E2Q_OFF), N, H, 'P'); flush_ic(e2buf + E2Q_OFF, e);
  e = emit_block((uint32_t *)(e2buf + E2Q_OFF + 8192), N, H, 'P'); flush_ic(e2buf + E2Q_OFF + 8192, e);
}
static int g_act, g_V, g_R = 4;
static void trainer_do(void) {
  blk_t P = (blk_t)e2buf, Q = (blk_t)(e2buf + E2Q_OFF), Q2 = (blk_t)(e2buf + E2Q_OFF + 8192);
  for (int r = 0; r < g_R; r++) {
    if (g_act == 1) P(g_V); else if (g_act == 2) P(!g_V); else if (g_act == 3) Q(!g_V); else if (g_act == 4) Q2(!g_V);
  }
}
static int p2t[2], t2p[2];
static void *trainer_thread(void *arg) {
  (void)arg; pin(0); char c;
  while (read(p2t[0], &c, 1) == 1) { if (c == 'q') break; trainer_do(); if (write(t2p[1], &c, 1) != 1) break; }
  return NULL;
}
#define E2T 2000
static void e2_run(int kind, int H, int N) {
  static uint64_t v[E2T], mm[E2T];
  const char *kn[] = {"inproc", "thread", "fork", "forkNewPA"};
  const char *an[] = {"idle", "same", "opp", "opp@VA+2M", "opp@VA+2M+8K"};
  for (int V = 1; V >= 0; V--)
    for (int act = 0; act < 5; act++) {
      g_act = act; g_V = V;
      blk_t P = (blk_t)e2buf;
      pthread_t th; pid_t pid = -1;
      if (kind >= 1) { if (pipe(p2t) || pipe(t2p)) { perror("pipe"); exit(1); } }
      if (kind == 1) pthread_create(&th, NULL, trainer_thread, NULL);
      if (kind >= 2) {
        pid = fork();
        if (pid == 0) {
          if (kind == 3) {
            void *r = mmap(e2buf, 4 << 20 << 1, PROT_READ | PROT_WRITE | PROT_EXEC, MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED, -1, 0);
            if (r != e2buf) { perror("remap"); _exit(1); }
            e2_build(H, N);
          }
          trainer_thread(NULL); _exit(0);
        }
      }
      double msum = 0;
      for (int i = 0; i < E2T + 100; i++) {
        char c = 'g';
        if (kind == 0) trainer_do();
        else { if (write(p2t[1], &c, 1) != 1 || read(t2p[0], &c, 1) != 1) { perror("pipe io"); exit(1); } }
        uint64_t m0 = pmiss(), t0 = now(); P(V); uint64_t t = now() - t0, m1 = pmiss();
        if (i >= 100) { v[i - 100] = t; mm[i - 100] = m1 - m0; msum += m1 - m0; }
      }
      if (kind >= 1) { char c = 'q'; if (write(p2t[1], &c, 1) != 1) perror("q"); }
      if (kind == 1) pthread_join(th, NULL);
      if (kind >= 2) waitpid(pid, NULL, 0);
      if (kind >= 1) { close(p2t[0]); close(p2t[1]); close(t2p[0]); close(t2p[1]); }
      uint64_t med = median(v, E2T);
      printf("E2 H=%d N=%d %-9s V=%d trainer=%-12s miss/trial mean=%7.2f median=%3llu | cyc median=%6llu\n", H, N, kn[kind], V, an[act],
             msum / E2T, (unsigned long long)median(mm, E2T), (unsigned long long)med);
    }
}
static void e2(void) {
  printf("\n## E2 same-core cross-context: trainer runs block R=4 times, then victim runs block(V) once (counted: victim user-mode misses)\n");
  e2buf = map_rwx(8 << 20, 1 << 22);
  e2_build(g_H, g_N);
  for (int k = 0; k < 4; k++) e2_run(k, g_H, g_N);
}

// ================= E3: cross-core =================
static volatile int stop_flag;
static blk_t agg_f; static int agg_mode, agg_core;
static void agg_loop(void) {
  pin(agg_core);
  uint64_t s = 12345 + agg_core;
  while (!stop_flag)
    for (int i = 0; i < 64; i++) { s ^= s << 13; s ^= s >> 7; s ^= s << 17; agg_f(agg_mode == 2 ? (long)(s & 1) : agg_mode == 0); }
}
static void *agg_thread(void *a) { (void)a; agg_loop(); return NULL; }
static m_t victim_measure(blk_t f, int mode, int calls) {
  for (int i = 0; i < 200; i++) f(1);
  uint64_t c0 = now(), m0 = pmiss();
  for (int i = 0; i < calls; i++) {
    long d = mode == 0 ? 1 : mode == 1 ? 0 : mode == 2 ? rbits[i & 0xffff] : (i & 1);
    f(d);
  }
  uint64_t c1 = now(), m1 = pmiss();
  m_t r = {(c1 - c0) / (double)calls, (m1 - m0) / (double)calls};
  return r;
}
static void e3(void) {
  printf("\n## E3 cross-core: victim on core0; aggressor on core1 (thread), cores1-3 (threads) or core1 (separate process); victim misses/call\n");
  uint8_t *buf = map_rwx(8 << 20, 1 << 22);
  uint32_t *e = emit_block((uint32_t *)buf, g_N, g_H, 'P'); flush_ic(buf, e);
  e = emit_block((uint32_t *)(buf + (4 << 20)), 32, 1, 'Q'); flush_ic(buf + (4 << 20), e);
  blk_t F = (blk_t)buf, G = (blk_t)(buf + (4 << 20));
  pin(0);
  int FC = 20000 / g_N + 200;
  m_t a = victim_measure(F, 0, FC), b = victim_measure(F, 2, FC), c = victim_measure(G, 0, 20000), d = victim_measure(G, 2, 20000);
  printf("# no-aggressor controls: F const1 miss=%.3f  F random miss=%.3f (N=%d) | G const1 miss=%.3f  G random miss=%.3f\n", a.miss, b.miss, g_N, c.miss, d.miss);
  struct { const char *vn; blk_t vf; int vm, calls; } vics[] = {{"F_const1", F, 0, FC}, {"G_random", G, 2, 20000}};
  const char *amn[] = {"const1", "const0", "random"};
  const char *hn[] = {"thr_c1", "thr_c123", "proc_c1"};
  for (int vi = 0; vi < 2; vi++)
    for (int how = 0; how < 3; how++)
      for (int af = -1; af < 2; af++)
        for (int am = 0; am < 3; am++) {
          if (af == -1 && am > 0) continue;
          pthread_t th[3]; pid_t pid = -1; int nth = 0;
          stop_flag = 0;
          if (af >= 0) {
            agg_f = af == 0 ? F : G; agg_mode = am;
            if (how == 2) { pid = fork(); if (pid == 0) { agg_core = 1; agg_loop(); _exit(0); } }
            else { nth = how == 0 ? 1 : 3; for (int t = 0; t < nth; t++) { agg_core = 1 + t; pthread_create(&th[t], NULL, agg_thread, NULL); usleep(20000); } }
            usleep(50000);
          }
          m_t r = victim_measure(vics[vi].vf, vics[vi].vm, vics[vi].calls);
          stop_flag = 1;
          for (int t = 0; t < nth; t++) pthread_join(th[t], NULL);
          if (pid > 0) { kill(pid, SIGKILL); waitpid(pid, NULL, 0); }
          printf("E3 victim=%s via=%-8s aggressor=%s %-6s : miss/call=%.4f cyc/call=%.1f\n", vics[vi].vn, hn[how], af < 0 ? "none" : af == 0 ? "F" : "G",
                 af < 0 ? "" : amn[am], r.miss, r.cyc);
        }
}

// ================= E4: alias stride =================
static uint8_t *e4buf;
static blk_t place_inline(uint8_t *t, int H) {
  uint32_t *s = (uint32_t *)(t - 8 * H - 4);
  s[0] = LI_T1_0;
  uint32_t *p = emit_fill(s + 1, H, 'P');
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
static m_t pairm(blk_t a, blk_t b, long da, long db) {
  for (int i = 0; i < 500; i++) { a(da); b(db); }
  int it = 20000;
  uint64_t c0 = now(), m0 = pmiss();
  for (int i = 0; i < it; i++) { a(da); b(db); }
  uint64_t c1 = now(), m1 = pmiss();
  m_t r = {(c1 - c0) / (double)it, (m1 - m0) / (double)it};
  return r;
}
static void e4(void) {
  printf("\n## E4 alias stride (inline: fillers+test shifted by S). loop{A(1);B(db)}: misses/iter same(db=1) vs opp(db=0)\n");
  uint8_t *m = map_rwx(160 << 20, 1 << 26);
  e4buf = m;
  int H = g_H;
  uint8_t *tA = e4buf + (1 << 16);
  blk_t A = place_inline(tA, H);
  m_t s0 = pairm(A, A, 1, 1), o0 = pairm(A, A, 1, 0);
  printf("E4 inline H=%d S=%9d same=%.4f opp=%.4f (self-alternation positive control)\n", H, 0, s0.miss, o0.miss);
  for (int k = 3; k <= 26; k++) {
    long S = 1L << k;
    if (S < 8 * H + 32) continue;
    A = place_inline(tA, H);
    blk_t B = place_inline(tA + S, H);
    m_t s = pairm(A, B, 1, 1), o = pairm(A, B, 1, 0);
    printf("E4 inline H=%d S=%9ld same=%.4f opp=%.4f delta=%.4f\n", H, S, s.miss, o.miss, o.miss - s.miss);
  }
  // shared filler routine (only the test branch moves): FILL at X+0x180000, units at X+0x200000
  fillr = e4buf + 0x180000;
  *(uint32_t *)fillr = LI_T1_0;
  uint32_t *p = emit_fill((uint32_t *)fillr + 1, H, 'P'); *p++ = JR_T0; flush_ic(fillr, p);
  tA = e4buf + 0x200000;
  A = place_shared(tA);
  s0 = pairm(A, A, 1, 1); o0 = pairm(A, A, 1, 0);
  printf("E4 shared H=%d S=%9d same=%.4f opp=%.4f (self-alternation positive control)\n", H, 0, s0.miss, o0.miss);
  for (int k = 4; k <= 18; k++) {
    long S = 1L << k;
    A = place_shared(tA);
    blk_t B = place_shared(tA + S);
    m_t s = pairm(A, B, 1, 1), o = pairm(A, B, 1, 0);
    printf("E4 shared H=%d S=%9ld same=%.4f opp=%.4f delta=%.4f\n", H, S, s.miss, o.miss, o.miss - s.miss);
  }
}

// ================= E5: capacity: M distinct branches with fixed random directions =================
static void e5(void) {
  printf("\n## E5 capacity: M consecutive branches, each with a fixed (per-branch random) direction, block called repeatedly; misses per branch\n");
  uint8_t *buf = map_rwx(2 << 20, 1 << 16);
  int Ms[] = {64, 256, 1024, 2048, 4096, 8192, 16384, 32768, 65536};
  for (int bias = 0; bias < 2; bias++)
    for (unsigned mi = 0; mi < sizeof Ms / sizeof *Ms; mi++) {
      int M = Ms[mi];
      uint32_t *p = (uint32_t *)buf;
      *p++ = LI_T1_0;
      uint64_t s = 0x9e3779b97f4a7c15ull;
      for (int i = 0; i < M; i++) {
        s ^= s << 13; s ^= s >> 7; s ^= s << 17;
        int taken = bias == 0 ? (int)(s & 1) : ((s & 7) == 0);  // bias0: 50% taken; bias1: 12.5% taken
        *p++ = taken ? enc_b(BEQ, 6, 0, 8) : enc_b(BNE, 6, 0, 8); *p++ = NOP;
      }
      *p++ = RET; flush_ic(buf, p);
      blk_t f = (blk_t)buf;
      for (int i = 0; i < 5; i++) f(0);
      int calls = 2000000 / M + 3;
      uint64_t c0 = now(), m0 = pmiss(), b0 = rd(fd_br);
      for (int i = 0; i < calls; i++) f(0);
      uint64_t c1 = now(), m1 = pmiss(), b1 = rd(fd_br);
      printf("E5 taken%%=%s M=%6d miss/branch=%.4f br/call=%.1f cyc/branch=%.2f\n", bias ? "12.5" : "50", M, (m1 - m0) / (double)calls / M,
             (b1 - b0) / (double)calls, (c1 - c0) / (double)calls / M);
    }
}


// ================= E6: index function refinement =================
static uint32_t tmpc[1 << 16];
static void put(uint8_t *dst, uint32_t *src, uint32_t *end) { memcpy(dst, src, (end - src) * 4); flush_ic(dst, dst + (end - src) * 4); }
// inline unit with test branch at arbitrary 2-byte-aligned address t
static blk_t place_inline_any(uint8_t *t, int H) {
  uint32_t *p = tmpc; *p++ = LI_T1_0; p = emit_fill(p, H, 'P'); p = emit_test(p); *p++ = RET;
  uint8_t *start = t - 8 * H - 4; put(start, tmpc, p); return (blk_t)start;
}
// filler routine: P pattern of H, with filler (H - flip) inverted if flip>0, optional extra instr before jr t0
static void build_fill(uint8_t *dst, int H, int flip, int extra) {
  uint32_t *p = tmpc; *p++ = LI_T1_0;
  uint32_t *f0 = p; p = emit_fill(p, H, 'P');
  if (flip > 0) { uint32_t *w = f0 + 2 * (H - flip); uint32_t ins = *w; *w = ((ins >> 12) & 7) == 0 ? enc_b(BNE, 6, 0, 8) : enc_b(BEQ, 6, 0, 8); }
  if (extra == 1) *p++ = enc_jal(0, 4);          // unconditional jump to next
  if (extra == 2) *p++ = NOP;                     // control
  if (extra == 3) *p++ = enc_b(BEQ, 6, 0, 4);     // taken conditional to next
  if (extra == 4) *p++ = enc_b(BNE, 6, 0, 4);     // not-taken conditional
  *p++ = JR_T0; put(dst, tmpc, p);
}
static blk_t place_call(uint8_t *t, uint8_t *fill) {
  uint32_t *p = tmpc; *p++ = enc_jal(T0, (int)(fill - (t - 4))); p = emit_test(p); *p++ = RET;
  put(t - 4, tmpc, p); return (blk_t)(t - 4);
}
static void e6(void) {
  int H = 40;
  uint8_t *m = map_rwx(64 << 20, 1 << 24);
  printf("\n## E6a low PC bits: inline units (fillers+test) at X and X+S (S=16384+d); loop{A(1);B(db)} misses/iter\n");
  uint8_t *tA = m + (1 << 16);
  long Ss[] = {0, 16384, 16386, 16388, 16390, 16392, 16396, 16400, 16416, 16448, 16512, 16640, 16896, 17408, 18432, 20480, 24576, 32768, 49152, 8192, 12288, 4096, 6144};
  for (unsigned i = 0; i < sizeof Ss / sizeof *Ss; i++) {
    memset(m, 0, 1 << 20);  // clear old code
    blk_t A = place_inline_any(tA, H), B = Ss[i] ? place_inline_any(tA + Ss[i], H) : A;
    m_t s = pairm(A, B, 1, 1), o = pairm(A, B, 1, 0);
    printf("E6a S=%6ld (=16K%+ld) same=%.4f opp=%.4f\n", Ss[i], Ss[i] - 16384, s.miss, o.miss);
  }
  printf("\n## E6b history x PC: A=call FILL_A then test at t; B=call FILL_B then test at t+64K+dPC.\n");
  printf("# FILL_B = FILL_A pattern with the j-th most recent filler inverted (j=0: identical). opp misses/iter (~1 = same entry, ~0 = different)\n");
  uint8_t *FA = m + 0x480000, *FB = m + 0x480000 + 0x10000;
  tA = m + 0x500000;
  int js[] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 26, 30};
  printf("E6b   j |  dPC=0   ");
  for (int k = 1; k <= 13; k++) printf(" 2^%-4d", k);
  printf("\n");
  for (unsigned ji = 0; ji < sizeof js / sizeof *js; ji++) {
    int j = js[ji];
    build_fill(FA, H, 0, 0); build_fill(FB, H, j, 0);
    printf("E6b %3d |", j);
    for (int k = 0; k <= 13; k++) {
      long d = k ? (1L << k) : 0;
      memset(tA - 16, 0, 0x30000);
      blk_t A = place_call(tA, FA), B = place_call(tA + 0x10000 + d, FB);
      m_t o = pairm(A, B, 1, 0);
      printf(" %6.3f", o.miss);
    }
    printf("\n");
  }
  printf("\n## E6c what enters history: FILL_B = FILL_A + one extra instruction just before return; dPC=0 (B at t+64K); opp/same misses/iter\n");
  const char *xn[] = {"none(identical)", "jal x0,+4 (uncond jump)", "nop (control)", "beq taken +4", "bne not-taken"};
  for (int x = 0; x < 5; x++) {
    build_fill(FA, H, 0, 0); build_fill(FB, H, 0, x);
    memset(tA - 16, 0, 0x30000);
    blk_t A = place_call(tA, FA), B = place_call(tA + 0x10000, FB);
    m_t s = pairm(A, B, 1, 1), o = pairm(A, B, 1, 0);
    printf("E6c extra=%-24s same=%.4f opp=%.4f\n", xn[x], s.miss, o.miss);
  }
}

// ================= E7 =================
static double trainprobe(blk_t A, blk_t B, long v, long tdir, int R) {
  for (int i = 0; i < 200; i++) { for (int r = 0; r < R; r++) B(tdir); A(v); }
  uint64_t sum = 0; int T = 3000;
  for (int i = 0; i < T; i++) {
    for (int r = 0; r < R; r++) B(tdir);
    uint64_t m0 = pmiss(); A(v); uint64_t m1 = pmiss();
    sum += m1 - m0;
  }
  return sum / (double)T;
}
static void e7(void) {
  int H = 40;
  uint8_t *m = map_rwx(64 << 20, 1 << 24);
  uint8_t *FA = m + 0x400000, *tA = m + 0x480000;
  build_fill(FA, H, 0, 0);
  printf("\n## E7a train-then-probe (in-process): B (test at tA+S, same filler routine) run R times with dir tdir, then A(v) once; A's misses/trial\n");
  printf("# cols: S | R=4: v1/same v1/opp v0/same v0/opp | R=1: v1/opp v0/opp\n");
  long Ss[] = {0, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096, 8192, 16384, 16400, 16384 + 8192, 32768, 65536, 65536 + 8192, 131072, 262144, 262144 + 4096 + 16};
  for (unsigned i = 0; i < sizeof Ss / sizeof *Ss; i++) {
    memset(tA - 16, 0, 0x50000);
    blk_t A = place_call(tA, FA), B = Ss[i] ? place_call(tA + Ss[i], FA) : A;
    printf("E7a S=%7ld | %.3f %.3f %.3f %.3f | %.3f %.3f\n", Ss[i], trainprobe(A, B, 1, 1, 4), trainprobe(A, B, 1, 0, 4), trainprobe(A, B, 0, 0, 4),
           trainprobe(A, B, 0, 1, 4), trainprobe(A, B, 1, 0, 1), trainprobe(A, B, 0, 1, 1));
  }

  printf("\n## E7b path test: FILL_B = identical pattern copy at FA+off; B test at tA+64K (same PC index as A); loop{A(1);B(0)} misses/iter\n");
  long offs[] = {0x10000, 0x10010, 0x11000, 0x12000, 0x12010, 0x13330};
  for (unsigned i = 0; i < sizeof offs / sizeof *offs; i++) {
    build_fill(FA + offs[i], H, 0, 0);
    memset(tA - 16, 0, 0x50000);
    blk_t A = place_call(tA, FA), B = place_call(tA + 0x10000, FA + offs[i]);
    m_t s = pairm(A, B, 1, 1), o = pairm(A, B, 1, 0);
    printf("E7b FILL_B=FA+0x%lx same=%.4f opp=%.4f\n", offs[i], s.miss, o.miss);
  }

  printf("\n## E7c history x PC with non-aliasing filler copies: FILL_B at FA+0x12000 (fillers not index-aliased), j-th most recent filler inverted\n");
  uint8_t *FB = FA + 0x12000;
  int js[] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24};
  printf("E7c   j |  dPC=0   ");
  for (int k = 1; k <= 13; k++) printf(" 2^%-4d", k);
  printf("\n");
  for (unsigned ji = 0; ji < sizeof js / sizeof *js; ji++) {
    int j = js[ji];
    build_fill(FB, H, j, 0);
    printf("E7c %3d |", j);
    for (int k = 0; k <= 13; k++) {
      long d = k ? (1L << k) : 0;
      memset(tA - 16, 0, 0x30000);
      blk_t A = place_call(tA, FA), B = place_call(tA + 0x10000 + d, FB);
      m_t o = pairm(A, B, 1, 0);
      printf(" %6.3f", o.miss);
    }
    printf("\n");
  }

  printf("\n## E7d block-level train-then-probe (in-process, N=32 units H=40): trainer runs copy at offset X R=4 times with dir t, victim runs original once (v=1)\n");
  uint8_t *bb = m + 0x1000000;
  int N = 32;
  uint32_t *e = emit_block((uint32_t *)bb, N, H, 'P'); flush_ic(bb, e);
  long xo[] = {0, 16, 4096, 8192, 8192 + 16, 16384, 0x200000, 0x200000 + 8192, 0x200000 + 4096, 0x200000 + 16, 0x200000 + 1024};
  for (unsigned i = 0; i < sizeof xo / sizeof *xo; i++) {
    blk_t P = (blk_t)bb, Qb = P;
    if (xo[i]) { memset(bb + 0x100000, 0, 0x300000); e = emit_block((uint32_t *)(bb + 0x100000 + xo[i]), N, H, 'P'); flush_ic(bb + 0x100000 + xo[i], e); Qb = (blk_t)(bb + 0x100000 + xo[i]); }
    // note: copy placed at bb+1MB+X, i.e. relative offset 1MB+X (1MB is a multiple of 16K)
    printf("E7d X=1M+%-8ld trainer same: %.2f  opp: %.2f  (misses per victim call, N=%d)\n", xo[i], trainprobe(P, Qb, 1, 1, 4), trainprobe(P, Qb, 1, 0, 4), N);
  }
}

// ================= E8: is the train-then-probe interference in the direction table or the BTB? =================
static blk_t place_callj(uint8_t *t, uint8_t *fill) {
  uint32_t *p = tmpc; *p++ = enc_jal(T0, (int)(fill - (t - 4))); *p++ = enc_jal(0, 8); *p++ = NOP; *p++ = RET;
  put(t - 4, tmpc, p); return (blk_t)(t - 4);
}
static double probe2(blk_t A, blk_t B, long v, long tdir, int R, int T) {
  for (int i = 0; i < 200; i++) { for (int r = 0; r < R; r++) B(tdir); A(v); }
  uint64_t sum = 0;
  for (int i = 0; i < T; i++) {
    for (int r = 0; r < R; r++) B(tdir);
    uint64_t m0 = pmiss(); A(v); uint64_t m1 = pmiss();
    sum += m1 - m0;
  }
  return sum / (double)T;
}
static void e8(void) {
  int H = 40;
  uint8_t *m = map_rwx(64 << 20, 1 << 24);
  uint8_t *FA = m + 0x400000, *tA = m + 0x480000;
  build_fill(FA, H, 0, 0);
  printf("\n## E8 train-then-probe, only test PC differs (shared filler routine). A's misses per probe (5000 trials, R=4)\n");
  printf("# cols: S | v0 after B=T | v0 after B=jal(uncond) | v0 after B=NT (ctl) | v1 after B=NT | v1 after B=T (ctl) | steady alt A1B0 A0B1 (misses/iter)\n");
  long Ss[] = {0, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096, 8192, 16384, 16400, 16640, 16896, 24576, 73728, 262144 + 512};
  for (unsigned i = 0; i < sizeof Ss / sizeof *Ss; i++) {
    memset(tA - 16, 0, 0x50000);
    blk_t A = place_call(tA, FA), B = Ss[i] ? place_call(tA + Ss[i], FA) : A;
    double a = probe2(A, B, 0, 1, 4, 5000), c = probe2(A, B, 0, 0, 4, 5000), d = probe2(A, B, 1, 0, 4, 5000), e = probe2(A, B, 1, 1, 4, 5000);
    m_t s1 = pairm(A, B, 1, 0), s2 = pairm(A, B, 0, 1);
    double b = -1;
    if (Ss[i]) { memset(tA + Ss[i] - 16, 0, 64); blk_t Bj = place_callj(tA + Ss[i], FA); b = probe2(A, Bj, 0, 0, 4, 5000); }
    printf("E8 S=%7ld | %.3f | %.3f | %.3f | %.3f | %.3f | %.3f %.3f\n", Ss[i], a, b, c, d, e, s1.miss, s2.miss);
  }
}

int main(int argc, char **argv) {
  setvbuf(stdout, NULL, _IOLBF, 0);
  timer_init();
  pin(0);
  FILE *u = fopen("/dev/urandom", "rb");
  if (!u || fread(rbits, 1, sizeof rbits, u) != sizeof rbits) { perror("urandom"); return 1; }
  fclose(u);
  for (unsigned i = 0; i < sizeof rbits; i++) rbits[i] &= 1;
  perf_thread_init();
  if (fd_miss < 0) { perror("perf_event_open branch-misses"); }
  const char *which = argc > 1 ? argv[1] : "012345";
  if (argc > 2) { g_H = atoi(argv[2]); g_N = 8192 / (g_H + 1); if (g_N < 8) g_N = 8; if (g_N > 64) g_N = 64; }
  if (strchr(which, '0')) e0();
  if (fd_miss < 0) { printf("# no perf counter; abort\n"); return 0; }
  if (strchr(which, '1')) e1();
  if (argc > 2) { g_H = atoi(argv[2]); g_N = 32; }
  if (strchr(which, '5')) e5();
  if (strchr(which, '6')) e6();
  if (strchr(which, '7')) e7();
  if (strchr(which, '8')) e8();
  if (strchr(which, '4')) e4();
  if (strchr(which, '2')) e2();
  if (strchr(which, '3')) e3();
  return 0;
}
