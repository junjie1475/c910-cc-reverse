// S2 probe: user-mode legality of CSRs / T-Head custom instructions, perf events,
// and timing calibration of the JIT kernels.
#define _GNU_SOURCE
#include "jit.h"
#include <setjmp.h>
#include <errno.h>
#include <signal.h>
#include <unistd.h>
#ifdef __linux__
#include <linux/perf_event.h>
#include <sched.h>
#include <sys/syscall.h>
#endif

static sigjmp_buf jb;
static volatile int lastsig;
static void hnd(int s) { lastsig = s; siglongjmp(jb, 1); }

typedef uint64_t (*f1)(uint64_t);
static int try_word(uint32_t w, uint64_t arg, uint64_t *ret) {
  uint32_t *p = jit_alloc(16, 16);
  p[0] = w; p[1] = RET;
  __builtin___clear_cache((char *)p, (char *)(p + 2));
  __asm__ volatile("fence.i" ::: "memory");
  lastsig = 0;
  if (sigsetjmp(jb, 1) == 0) {
    uint64_t r = ((f1)p)(arg);
    if (ret) *ret = r;
    return 0;
  }
  return lastsig;
}

#ifdef __linux__
static int peo(uint32_t type, uint64_t cfg) {
  struct perf_event_attr a; memset(&a, 0, sizeof a);
  a.size = sizeof a; a.type = type; a.config = cfg; a.exclude_kernel = 1; a.exclude_hv = 1;
  return syscall(SYS_perf_event_open, &a, 0, -1, -1, 0);
}
static uint64_t rd(int fd) { uint64_t v = 0; if (read(fd, &v, 8) != 8) return ~0ull; return v; }
#endif

#define NDIR 1024
#define NIND 128
static uint8_t patD[NDIR];
static uint64_t tgI[2 * NIND], patI[NIND];
static kfn kd, ki, kcb, kcs, kempty;
static void fresh_dir(void) { for (int i = 0; i < NDIR; i++) patD[i] = rnd() & 1; }
static void fresh_ind(void) { for (int i = 0; i < NIND; i++) patI[i] = tgI[2 * i + (rnd() & 1)]; }
// kernel id: 0 DIRfresh 1 DIRfixed 2 INDfresh 3 INDfixed 4 CHAINbig 5 CHAINsmall 6 empty
static void prep(int k) { if (k == 0) fresh_dir(); if (k == 2) fresh_ind(); }
static void runk(int k) {
  switch (k) {
  case 0: case 1: kd(patD, 0); break;
  case 2: case 3: ki(0, patI); break;
  case 4: kcb(0, 0); break;
  case 5: kcs(0, 0); break;
  default: kempty(0, 0);
  }
}
static const char *kname[] = {"DIRfresh1024", "DIRfixed1024", "INDfresh128", "INDfixed128",
                              "CHAIN4096x16", "CHAIN16x16", "empty"};

int main(void) {
#ifdef __linux__
  cpu_set_t cs; CPU_ZERO(&cs); CPU_SET(1, &cs); sched_setaffinity(0, sizeof cs, &cs);
#endif
  jit_init(64 << 20);
  struct sigaction sa; memset(&sa, 0, sizeof sa); sa.sa_handler = hnd; sa.sa_flags = SA_NODEFER;
  sigaction(SIGILL, &sa, 0); sigaction(SIGSEGV, &sa, 0); sigaction(SIGBUS, &sa, 0);

  printf("== CSR read legality from U-mode (sig 0 = readable) ==\n");
  int csrs[] = {0xC00, 0xC01, 0xC02, 0xC03, 0xC04, 0xC05, 0xC06, 0xC07, 0xC08, 0xC1F,
                0x7C0, 0x7C1, 0x7C2, 0x7C3, 0x7C4, 0x7C5, 0x7C6, 0x7CC, 0x7CE,
                0x5C0, 0x5C1, 0x5C2, 0x5C3, 0x5C4, 0x5C5, 0x5C6, 0x5C7, 0x5C8, 0x5CC,
                0x9C0, 0x9C1, 0x9C2, 0x9C5, 0x800, 0x801, 0x802, 0x803, 0x804, 0x805,
                0xCC0, 0xCC1, 0xCC2, 0xCC5, 0x100, 0x106, 0x180, 0x300, 0xF11, 0x015};
  for (unsigned i = 0; i < sizeof csrs / sizeof *csrs; i++) {
    uint64_t v = 0;
    int s = try_word(encI(0x73, 10, 2, 0, csrs[i]), 0, &v);
    printf("csr 0x%03x: sig=%d val=0x%llx\n", csrs[i], s, s ? 0ull : (unsigned long long)v);
  }

  printf("== instruction legality from U-mode ==\n");
  static uint8_t dbuf[4096] __attribute__((aligned(64)));
  uint32_t *codeline = jit_alloc(256, 64);
  for (int i = 0; i < 64; i++) codeline[i] = NOP;
  struct { const char *n; uint32_t w; int argkind; } ins[] = {
      {"fence.i", 0x0000100f, 0},
      {"th.icache.iall", 0x0100000b, 0},
      {"th.icache.ialls", 0x0110000b, 0},
      {"th.icache.iva(a0=code)", 0x0300000b | (10 << 15), 1},
      {"th.icache.ipa(a0=code va)", 0x0380000b | (10 << 15), 1},
      {"th.dcache.call", 0x0010000b, 0},
      {"th.dcache.ciall", 0x0030000b, 0},
      {"th.dcache.cva(a0=data)", 0x0250000b | (10 << 15), 2},
      {"th.dcache.civa(a0=data)", 0x0270000b | (10 << 15), 2},
      {"th.dcache.cval1(a0=data)", 0x0240000b | (10 << 15), 2},
      {"th.l2cache.call", 0x0150000b, 0},
      {"th.l2cache.ciall", 0x0170000b, 0},
      {"th.sync", 0x0180000b, 0},
      {"th.sync.s", 0x0190000b, 0},
      {"th.sync.i", 0x01a0000b, 0},
      {"th.sync.is", 0x01b0000b, 0},
      {"sfence.vma", 0x12000073, 0},
      {"wfi", 0x10500073, 0},
      {"csrw shcr(0x5c1),x0 [write test]", encI(0x73, 0, 1, 0, 0x5C1), 0},
      {"csrw mhcr(0x7c1),x0 [write test]", encI(0x73, 0, 1, 0, 0x7C1), 0},
  };
  for (unsigned i = 0; i < sizeof ins / sizeof *ins; i++) {
    uint64_t arg = ins[i].argkind == 1 ? (uint64_t)(uintptr_t)codeline
                 : ins[i].argkind == 2 ? (uint64_t)(uintptr_t)dbuf : 0;
    int s = try_word(ins[i].w, arg, 0);
    printf("insn %-34s 0x%08x: sig=%d\n", ins[i].n, ins[i].w, s);
  }
  fflush(stdout);

  // kernels
  kd = gen_dir(NDIR);
  ki = gen_ind(NIND, tgI);
  uint32_t *b1 = gen_chain_buf(4096, 16); kcb = gen_chain_in(b1, 4096, 16, 0);
  uint32_t *b2 = gen_chain_buf(16, 16); kcs = gen_chain_in(b2, 16, 16, 0);
  uint32_t *b3 = jit_alloc(8, 8); b3[0] = RET; kempty = (kfn)b3;
  jit_sync();
  fresh_dir(); fresh_ind();

  printf("== cycles per pass (median of 50) ==\n");
  for (int k = 0; k < 7; k++) {
    uint64_t v[50];
    for (int w = 0; w < 5; w++) { prep(k); runk(k); }
    for (int r = 0; r < 50; r++) { prep(k); uint64_t c0 = rdcyc(); runk(k); v[r] = rdcyc() - c0; }
    printf("%-14s med=%llu p10=%llu p90=%llu\n", kname[k], (unsigned long long)median(v, 50),
           (unsigned long long)pct(v, 50, 10), (unsigned long long)pct(v, 50, 90));
  }
  fflush(stdout);

#ifdef __linux__
  printf("== perf events: per-pass user-mode counts (avg of 20) ==\n");
  struct { uint32_t t; uint64_t c; } evs[80]; int ne = 0;
  for (int c = 0; c < 10; c++) { evs[ne].t = PERF_TYPE_HARDWARE; evs[ne].c = c; ne++; }
  for (int c = 0; c <= 0x40; c++) { evs[ne].t = PERF_TYPE_RAW; evs[ne].c = c; ne++; }
  for (int e = 0; e < ne; e++) {
    int fd = peo(evs[e].t, evs[e].c);
    if (fd < 0) { printf("ev type=%u cfg=0x%llx: open failed errno=%d\n", evs[e].t, (unsigned long long)evs[e].c, errno); continue; }
    printf("ev type=%u cfg=0x%02llx:", evs[e].t, (unsigned long long)evs[e].c);
    for (int k = 0; k < 7; k++) {
      for (int w = 0; w < 3; w++) { prep(k); runk(k); }
      uint64_t tot = 0;
      for (int r = 0; r < 20; r++) { prep(k); uint64_t a = rd(fd); runk(k); uint64_t b = rd(fd); tot += b - a; }
      printf(" %s=%.1f", kname[k], tot / 20.0);
    }
    printf("\n");
    close(fd);
    fflush(stdout);
  }
#endif

  printf("== jump-chain cycles per jump vs K (warm, median of 30) ==\n");
  int Ks[] = {2, 4, 8, 12, 16, 24, 32, 48, 64, 96, 128, 192, 256, 384, 512, 768, 1024, 1536, 2048, 3072, 4096, 8192};
  int Ss[] = {4, 8, 16, 32, 64};
  for (unsigned si = 0; si < 5; si++) {
    int S = Ss[si];
    printf("S=%d:", S);
    for (unsigned ki2 = 0; ki2 < sizeof Ks / sizeof *Ks; ki2++) {
      int K = Ks[ki2];
      if ((long)K * S > (4 << 20)) continue;
      uint32_t *b = gen_chain_buf(K, S); kfn f = gen_chain_in(b, K, S, 0);
      __builtin___clear_cache((char *)b, (char *)b + (size_t)K * S + 64);
      __asm__ volatile("fence.i" ::: "memory");
      uint64_t v[30];
      for (int w = 0; w < 5; w++) f(0, 0);
      for (int r = 0; r < 30; r++) { uint64_t c0 = rdcyc(); f(0, 0); v[r] = rdcyc() - c0; }
      printf(" K%d=%.2f", K, (double)median(v, 30) / K);
    }
    printf("\n"); fflush(stdout);
  }
  return 0;
}
