// S2 probe2: map user-readable hpmcounters to events; indirect/RAS/loop microbenchmarks.
#define _GNU_SOURCE
#include "jit.h"
#include <errno.h>
#include <unistd.h>
#include <linux/perf_event.h>
#include <sched.h>
#include <sys/syscall.h>

static int peo(uint64_t cfg) {
  struct perf_event_attr a; memset(&a, 0, sizeof a);
  a.size = sizeof a; a.type = PERF_TYPE_RAW; a.config = cfg; a.exclude_kernel = 1; a.exclude_hv = 1;
  return syscall(SYS_perf_event_open, &a, 0, -1, -1, 0);
}
static uint64_t rd(int fd) { uint64_t v = 0; if (read(fd, &v, 8) != 8) return ~0ull; return v; }

#define NDIR 1024
#define NIND 128
static uint8_t patD[NDIR];
static uint64_t tgI[2 * NIND], patI[NIND];
static kfn kd, ki, kcb, kc256, kich, kempty;
static ctrfn ctr;
static void fresh_dir(void) { for (int i = 0; i < NDIR; i++) patD[i] = rnd() & 1; }
static void fresh_ind(void) { for (int i = 0; i < NIND; i++) patI[i] = tgI[2 * i + (rnd() & 1)]; }
#define NKER 7
static const char *kname[NKER] = {"DIRfresh1024", "DIRfixed1024", "INDfresh128", "CHAIN4096x16", "CHAIN256x64", "ICHAIN64", "empty"};
static void runk(int k) {
  switch (k) {
  case 0: fresh_dir(); kd(patD, 0); break;
  case 1: kd(patD, 0); break;
  case 2: fresh_ind(); ki(0, patI); break;
  case 3: kcb(0, 0); break;
  case 4: kc256(0, 0); break;
  case 5: kich(0, 0); break;
  default: kempty(0, 0);
  }
}
static void ctr_table(const char *title) {
  printf("== %s: per-pass median delta of counters (cols: 0=cycle 2=instret 3..31=hpmcounterN) ==\n", title);
  for (int k = 0; k < NKER; k++) {
    static uint64_t a[32], b[32], d[32][40];
    for (int w = 0; w < 3; w++) runk(k);
    for (int r = 0; r < 40; r++) {
      if (k == 0) fresh_dir();
      if (k == 2) fresh_ind();
      ctr(a);
      switch (k) { case 0: case 1: kd(patD, 0); break; case 2: ki(0, patI); break; case 3: kcb(0, 0); break; case 4: kc256(0, 0); break; case 5: kich(0, 0); break; default: kempty(0, 0); }
      ctr(b);
      for (int n = 0; n < 32; n++) d[n][r] = b[n] - a[n];
    }
    printf("%-13s", kname[k]);
    for (int n = 0; n < 32; n++) { if (n == 1) continue; printf(" %d:%llu", n, (unsigned long long)median(d[n], 40)); }
    printf("\n");
  }
  fflush(stdout);
}

typedef uint64_t (*f3)(uint64_t, uint64_t, uint64_t);

int main(void) {
  cpu_set_t cs; CPU_ZERO(&cs); CPU_SET(1, &cs); sched_setaffinity(0, sizeof cs, &cs);
  jit_init(64 << 20);
  ctr = gen_ctr();
  kd = gen_dir(NDIR); ki = gen_ind(NIND, tgI);
  uint32_t *b1 = gen_chain_buf(4096, 16); kcb = gen_chain_in(b1, 4096, 16, 0);
  uint32_t *b2 = gen_chain_buf(256, 64); kc256 = gen_chain_in(b2, 256, 64, 0);
  uint32_t *b4 = gen_chain_buf(64, 64); kich = gen_ichain_in(b4, 64, 0);
  uint32_t *b3 = jit_alloc(8, 8); b3[0] = RET; kempty = (kfn)b3;

  // ---- Part C kernels ----
  // C1 loops with n nops
  int nops[] = {0, 1, 2, 3, 4, 6, 8, 14};
  f3 loops[8];
  for (int i = 0; i < 8; i++) {
    uint32_t *p = jit_alloc(128, 64), *q = p;
    for (int j = 0; j < nops[i]; j++) *q++ = NOP;
    *q++ = encI(0x13, 10, 0, 10, -1);
    *q = encB(1, 10, 0, -(int)((q - p) * 4)); q++;
    *q++ = RET;
    loops[i] = (f3)p;
  }
  // C2 call/ret loop
  f3 callret; {
    uint32_t *p = jit_alloc(64, 64);
    p[0] = encI(0x13, 7, 0, 1, 0);  // mv t2,ra
    p[1] = encJ(1, 5 * 4);           // L: jal ra, F (p+6)
    p[2] = encI(0x13, 10, 0, 10, -1);
    p[3] = encB(1, 10, 0, -8);       // bne a0,x0,L
    p[4] = encI(0x67, 0, 0, 7, 0);   // jr t2
    p[5] = NOP;
    p[6] = RET;                       // F
    callret = (f3)p;
  }
  // C3 indirect jump via a1 to constant target T: L: jalr x0,0(a1) ; T: addi; bne L; ret
  f3 indreg; uint64_t indreg_t; {
    uint32_t *p = jit_alloc(64, 64);
    p[0] = encI(0x67, 0, 0, 11, 0);
    p[1] = NOP;  // fallthrough (not target)
    p[2] = encI(0x13, 10, 0, 10, -1);  // T
    p[3] = encB(1, 10, 0, -12);
    p[4] = RET;
    indreg = (f3)p; indreg_t = (uint64_t)(uintptr_t)(p + 2);
  }
  // C3b via t0 (x5, a link register per RISC-V hint)
  f3 indt0; uint64_t indt0_t; {
    uint32_t *p = jit_alloc(64, 64);
    p[0] = encI(0x13, 5, 0, 11, 0);    // mv t0,a1
    p[1] = encI(0x67, 0, 0, 5, 0);     // L: jr t0
    p[2] = NOP;
    p[3] = encI(0x13, 10, 0, 10, -1);  // T
    p[4] = encB(1, 10, 0, -12);
    p[5] = RET;
    indt0 = (f3)p; indt0_t = (uint64_t)(uintptr_t)(p + 3);
  }
  // C4 indirect call via a1 to F: ret
  f3 indcall; uint64_t indcall_t; {
    uint32_t *p = jit_alloc(64, 64);
    p[0] = encI(0x13, 7, 0, 1, 0);     // mv t2,ra
    p[1] = encI(0x67, 1, 0, 11, 0);    // L: jalr ra,0(a1)
    p[2] = encI(0x13, 10, 0, 10, -1);
    p[3] = encB(1, 10, 0, -8);
    p[4] = encI(0x67, 0, 0, 7, 0);     // jr t2
    p[5] = NOP;
    p[6] = RET;                         // F
    indcall = (f3)p; indcall_t = (uint64_t)(uintptr_t)(p + 6);
  }
  // C5 loaded indirect with target array (a2): L: ld t1,0(a2); addi a2,a2,8; jalr x0,0(t1); nop; T0: addi;bne L;ret; T1: addi;bne L;ret
  f3 indld; uint64_t ld_t0, ld_t1; {
    uint32_t *p = jit_alloc(64, 64);
    p[0] = encI(0x03, 6, 3, 12, 0);
    p[1] = encI(0x13, 12, 0, 12, 8);
    p[2] = JALR_T1;
    p[3] = NOP;
    p[4] = encI(0x13, 10, 0, 10, -1); p[5] = encB(1, 10, 0, -20); p[6] = RET;  // T0
    p[7] = encI(0x13, 10, 0, 10, -1); p[8] = encB(1, 10, 0, -32); p[9] = RET;  // T1
    indld = (f3)p; ld_t0 = (uint64_t)(uintptr_t)(p + 4); ld_t1 = (uint64_t)(uintptr_t)(p + 7);
  }
  jit_sync();
  fresh_dir(); fresh_ind();

  ctr_table("A: no perf events open");

  // ---- Part B: with perf raw events open ----
  uint64_t evs[] = {0x4, 0x5, 0x8, 0xa, 0xb, 0x12, 0x3, 0x9, 0x13, 0x14};
  int ne = sizeof evs / sizeof *evs, fds[16];
  for (int e = 0; e < ne; e++) { fds[e] = peo(evs[e]); if (fds[e] < 0) printf("open 0x%llx failed %d\n", (unsigned long long)evs[e], errno); }
  ctr_table("B: perf raw events {4,5,8,a,b,12,3,9,13,14} open");
  printf("== B: perf deltas per pass (median of 40) per kernel ==\n");
  for (int k = 0; k < NKER; k++) {
    printf("%-13s", kname[k]);
    for (int e = 0; e < ne; e++) {
      uint64_t d[40];
      for (int r = 0; r < 40; r++) {
        if (k == 0) fresh_dir();
        if (k == 2) fresh_ind();
        uint64_t a = rd(fds[e]);
        switch (k) { case 0: case 1: kd(patD, 0); break; case 2: ki(0, patI); break; case 3: kcb(0, 0); break; case 4: kc256(0, 0); break; case 5: kich(0, 0); break; default: kempty(0, 0); }
        d[r] = rd(fds[e]) - a;
      }
      printf(" r%llx:%llu", (unsigned long long)evs[e], (unsigned long long)median(d, 40));
    }
    printf("\n");
  }
  fflush(stdout);

  // ---- Part C: microbenchmarks; cycles/iter and perf 0x8,0xa,0xb per iter ----
  printf("== C: microbenchmarks (cycles/iter, r8/ra/rb per iter) ==\n");
  static uint64_t arr[4096];
  struct { const char *n; f3 f; uint64_t a1; int arrmode; uint64_t iters; } mb[] = {
      {"loop nop0", loops[0], 0, -1, 100000}, {"loop nop1", loops[1], 0, -1, 100000},
      {"loop nop2", loops[2], 0, -1, 100000}, {"loop nop3", loops[3], 0, -1, 100000},
      {"loop nop4", loops[4], 0, -1, 100000}, {"loop nop6", loops[5], 0, -1, 100000},
      {"loop nop8", loops[6], 0, -1, 100000}, {"loop nop14", loops[7], 0, -1, 100000},
      {"call/ret loop", callret, 0, -1, 100000},
      {"jr a1 const", indreg, indreg_t, -1, 100000},
      {"jr t0 const", indt0, indt0_t, -1, 100000},
      {"jalr ra,a1 call const", indcall, indcall_t, -1, 100000},
      {"ld+jr t1 const", indld, 0, 0, 4096},
      {"ld+jr t1 alternate", indld, 0, 1, 4096},
      {"ld+jr t1 period4", indld, 0, 2, 4096},
      {"ld+jr t1 random", indld, 0, 3, 4096},
  };
  int ix[3] = {2, 3, 4};  // evs index of 0x8,0xa,0xb
  for (unsigned m = 0; m < sizeof mb / sizeof *mb; m++) {
    if (mb[m].arrmode >= 0)
      for (int i = 0; i < 4096; i++) {
        int s = mb[m].arrmode == 0 ? 0 : mb[m].arrmode == 1 ? (i & 1) : mb[m].arrmode == 2 ? ((i >> 1) & 1) : (int)(rnd() & 1);
        arr[i] = s ? ld_t1 : ld_t0;
      }
    uint64_t cyc[7], cnt[3][7];
    for (int r = 0; r < 7; r++) {
      uint64_t a[3], b[3];
      for (int e = 0; e < 3; e++) a[e] = rd(fds[ix[e]]);
      uint64_t c0 = rdcyc();
      mb[m].f(mb[m].iters, mb[m].a1, (uint64_t)(uintptr_t)arr);
      uint64_t c1 = rdcyc();
      for (int e = 0; e < 3; e++) { b[e] = rd(fds[ix[e]]); cnt[e][r] = b[e] - a[e]; }
      cyc[r] = c1 - c0;
    }
    printf("%-24s cyc/it=%.3f r8/it=%.4f ra/it=%.4f rb/it=%.4f\n", mb[m].n, (double)median(cyc, 7) / mb[m].iters,
           (double)median(cnt[0], 7) / mb[m].iters, (double)median(cnt[1], 7) / mb[m].iters, (double)median(cnt[2], 7) / mb[m].iters);
  }
  fflush(stdout);
  return 0;
}
