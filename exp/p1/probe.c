#include "common.h"

enum { A_NONE, A_VA, A_PA, A_SW };
struct opd { const char *name; void (*f)(uintptr_t); int arg; int danger; int line; };
static struct opd ops[] = {
  {"rdcycle", op_rdcycle, A_NONE, 0, 0},
  {"rdtime", op_rdtime, A_NONE, 0, 0},
  {"rdinstret", op_rdinstret, A_NONE, 0, 0},
  {"hpmcounter3", op_hpm3, A_NONE, 0, 0},
  {"hpmcounter4", op_hpm4, A_NONE, 0, 0},
  {"fence", op_fence, A_NONE, 0, 0},
  {"fence.tso", op_fence_tso, A_NONE, 0, 0},
  {"pause", op_pause, A_NONE, 0, 0},
  {"fence.i", op_fence_i, A_NONE, 0, 0},
  {"sfence.vma", op_sfence_vma, A_NONE, 0, 0},
  {"prefetch.r(Zicbop)", op_prefetch_r, A_VA, 0, 1},
  {"prefetch.w(Zicbop)", op_prefetch_w, A_VA, 0, 1},
  {"prefetch.i(Zicbop)", op_prefetch_i, A_VA, 0, 0},
  {"cbo.clean", op_cbo_clean, A_VA, 0, 1},
  {"cbo.flush", op_cbo_flush, A_VA, 0, 1},
  {"cbo.inval", op_cbo_inval, A_VA, 0, 1},
  {"cbo.zero", op_cbo_zero, A_VA, 0, 1},
  {"th.sync", op_sync, A_NONE, 0, 0},
  {"th.sync.s", op_sync_s, A_NONE, 0, 0},
  {"th.sync.i", op_sync_i, A_NONE, 0, 0},
  {"th.sync.is", op_sync_is, A_NONE, 0, 0},
  {"th.dcache.cva", op_dcache_cva, A_VA, 0, 1},
  {"th.dcache.civa", op_dcache_civa, A_VA, 0, 1},
  {"th.dcache.iva", op_dcache_iva, A_VA, 0, 1},
  {"th.dcache.cval1", op_dcache_cval1, A_VA, 0, 1},
  {"th.dcache.cpa", op_dcache_cpa, A_PA, 0, 1},
  {"th.dcache.cipa", op_dcache_cipa, A_PA, 0, 1},
  {"th.dcache.ipa", op_dcache_ipa, A_PA, 2, 1},   /* only with real PA */
  {"th.dcache.cpal1", op_dcache_cpal1, A_PA, 0, 1},
  {"th.dcache.csw", op_dcache_csw, A_SW, 0, 0},
  {"th.dcache.cisw", op_dcache_cisw, A_SW, 0, 0},
  {"th.dcache.isw", op_dcache_isw, A_SW, 1, 0},
  {"th.dcache.call", op_dcache_call, A_NONE, 0, 2},
  {"th.dcache.ciall", op_dcache_ciall, A_NONE, 0, 2},
  {"th.dcache.iall", op_dcache_iall, A_NONE, 1, 0},
  {"th.icache.iall", op_icache_iall, A_NONE, 0, 0},
  {"th.icache.ialls", op_icache_ialls, A_NONE, 0, 0},
  {"th.icache.iva", op_icache_iva, A_VA, 0, 0},
  {"th.icache.ipa", op_icache_ipa, A_PA, 0, 0},
  {"th.l2cache.call", op_l2cache_call, A_NONE, 0, 2},
  {"th.l2cache.ciall", op_l2cache_ciall, A_NONE, 0, 2},
  {"th.l2cache.iall", op_l2cache_iall, A_NONE, 1, 0},
};
#define NOPS (int)(sizeof ops / sizeof ops[0])
static int ok[64];

static char *big; static size_t bigsz = 32u << 20;
static void walk(size_t sz) { for (size_t i = 0; i < sz; i += 64) ld(big + i); fence(); }

static volatile char *tl;  /* target line buffer */
static uint64_t tl_pa;
static uintptr_t argfor(int k, uintptr_t va, uint64_t pa) {
  switch (ops[k].arg) { case A_VA: return va; case A_PA: return pa ? pa : va; default: return 0; }
}

#define NT 400
static uint64_t v[20000];

int main(int argc, char **argv) {
  setvbuf(stdout, 0, _IONBF, 0);
  pin(0); sig_init(); ts_init();
  printf("uid=%d euid=%d\n", getuid(), geteuid());
  big = mmap(0, bigsz, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
  memset(big, 1, bigsz);
  tl = mmap(0, 1 << 16, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
  memset((void *)tl, 2, 1 << 16);
  mlock((void *)tl, 1 << 16);
  volatile char *t = tl + 4096 + 64 * 5;
  tl_pa = va2pa((void *)t);
  printf("target va=%p pa=0x%lx\n", (void *)t, tl_pa);

  /* ---- 1. trap table ---- */
  printf("\n=== 1. TRAP TABLE (0 = executed, else signal) ===\n");
  for (int k = 0; k < NOPS; k++) {
    if (ops[k].danger == 1 || (ops[k].danger == 2 && !tl_pa)) { printf("%-22s SKIPPED(dangerous%s)\n", ops[k].name, ops[k].danger == 2 ? ", no PA" : ""); ok[k] = -1; continue; }
    uintptr_t a = argfor(k, (uintptr_t)t, tl_pa);
    int r = try_op(ops[k].f, a);
    ok[k] = (r == 0);
    if (r) { printf("%-22s TRAP sig=%d (%s) si_code=%d\n", ops[k].name, r, strsignal(r), g_code); continue; }
    /* time execution */
    int reps = (ops[k].line == 2) ? 5 : 51; uint64_t tt[64];
    for (int i = 0; i < reps; i++) { ld(t); fence(); uint64_t a0 = ts(); ops[k].f(a); fence(); tt[i] = ts() - a0; }
    qsort(tt, reps, 8, cmpu);
    printf("%-22s OK   exec-time(med)=%lu cyc (min %lu max %lu)\n", ops[k].name, tt[reps / 2], tt[0], tt[reps - 1]);
  }

  /* ---- timer sanity ---- */
  printf("\n=== TIMER ===\n");
  { struct timespec a, b; uint64_t c0 = ts(); uint64_t r0; asm volatile("rdtime %0" : "=r"(r0));
    clock_gettime(CLOCK_MONOTONIC, &a);
    do clock_gettime(CLOCK_MONOTONIC, &b); while ((b.tv_sec - a.tv_sec) * 1e9 + (b.tv_nsec - a.tv_nsec) < 2e8);
    uint64_t c1 = ts(); uint64_t r1; asm volatile("rdtime %0" : "=r"(r1));
    double ns = (b.tv_sec - a.tv_sec) * 1e9 + (b.tv_nsec - a.tv_nsec);
    printf("ts ticks/ns = %.4f  rdtime ticks/ns=%.5f\n", (c1 - c0) / ns, (r1 - r0) / ns);
    for (int i = 0; i < 2000; i++) { uint64_t a0 = ts(); fence(); v[i] = ts() - a0; }
    stats("empty fenced ts pair", v, 2000);
  }

  /* ---- 2. effect of each line/all op on a following load ---- */
  printf("\n=== 2. LOAD LATENCY AFTER OPERATION (clean line / dirty line) ===\n");
  for (int dirty = 0; dirty < 2; dirty++) {
    printf("-- line state before op: %s --\n", dirty ? "DIRTY (stored)" : "CLEAN (loaded)");
    /* controls */
    for (int i = 0; i < NT; i++) { if (dirty) *(volatile uint64_t *)t = i; ld(t); ld(t); fence(); v[i] = tload(t); }
    stats("control: no op (hit)", v, NT);
    size_t ws[] = {48u << 10, 96u << 10, 192u << 10, 384u << 10, 768u << 10, 1536u << 10, 3u << 20, 24u << 20};
    for (int w = 0; w < 8; w++) {
      int n = ws[w] > (4u << 20) ? 100 : NT;
      for (int i = 0; i < n; i++) { if (dirty) *(volatile uint64_t *)t = i; ld(t); fence(); walk(ws[w]); v[i] = tload(t); }
      char b[64]; snprintf(b, 64, "control: walk %zuKB then load", ws[w] >> 10); stats(b, v, n);
    }
    for (int k = 0; k < NOPS; k++) {
      if (ok[k] != 1 || !ops[k].line) continue;
      uintptr_t a = argfor(k, (uintptr_t)t, tl_pa);
      int n = ops[k].line == 2 ? 40 : NT;
      for (int i = 0; i < n; i++) {
        if (dirty) *(volatile uint64_t *)t = i;
        ld(t); ld(t); fence(); ops[k].f(a); fence(); v[i] = tload(t);
      }
      char b[64]; snprintf(b, 64, "after %s", ops[k].name); stats(b, v, n);
      /* also with th.sync after op, if available */
      int ks = -1; for (int j = 0; j < NOPS; j++) if (!strcmp(ops[j].name, "th.sync.s")) ks = j;
      if (ks >= 0 && ok[ks] == 1) {
        for (int i = 0; i < n; i++) { if (dirty) *(volatile uint64_t *)t = i; ld(t); ld(t); fence(); ops[k].f(a); op_sync_s(0); v[i] = tload(t); }
        snprintf(b, 64, "after %s + th.sync.s", ops[k].name); stats(b, v, n);
      }
    }
    /* data integrity check after cbo.inval / dcache.iva on dirty line */
  }
  /* integrity: does iva/inval drop a dirty store? */
  printf("\n-- data integrity after invalidate-without-clean on dirty line --\n");
  { const char *nm[] = {"th.dcache.iva", "cbo.inval", "th.dcache.ipa", "th.dcache.civa", "th.dcache.cva", "cbo.flush", "cbo.zero"};
    for (int q = 0; q < 7; q++) for (int k = 0; k < NOPS; k++) if (!strcmp(ops[k].name, nm[q]) && ok[k] == 1) {
      volatile uint64_t *p = (volatile uint64_t *)(tl + 8192 + 64 * q * 2);
      *p = 0x1111; fence(); /* push 0x1111 to memory with a clean op if one works */
      for (int jj = 0; jj < NOPS; jj++) if ((!strcmp(ops[jj].name, "th.dcache.civa") || !strcmp(ops[jj].name, "cbo.flush")) && ok[jj] == 1) ops[jj].f((uintptr_t)p);
      fence();
      *p = 0x2222; fence();
      ops[k].f(argfor(k, (uintptr_t)p, va2pa((void *)p))); fence();
      printf("%-18s wrote 0x2222 then op -> read back 0x%lx\n", nm[q], *p);
    }
  }

  /* ---- 3. Flush+Reload histograms (same core) ---- */
  printf("\n=== 3. FLUSH+RELOAD HISTOGRAMS (same core, N=5000) ===\n");
  int N = 5000;
  for (int i = 0; i < N; i++) { ld(t); fence(); v[i] = tload(t); }
  hist("hit", v, N, 5, 400); stats("hit", v, N);
  const char *fl[] = {"th.dcache.civa", "th.dcache.cipa", "th.dcache.iva", "cbo.flush", "th.dcache.cva", "fence.i"};
  for (int q = 0; q < 6; q++) for (int k = 0; k < NOPS; k++) if (!strcmp(ops[k].name, fl[q]) && ok[k] == 1) {
    uintptr_t a = argfor(k, (uintptr_t)t, tl_pa);
    for (int i = 0; i < N; i++) { ld(t); fence(); ops[k].f(a); fence(); v[i] = tload(t); }
    char b[64]; snprintf(b, 64, "flushed by %s", fl[q]); hist(b, v, N, 5, 400); stats(b, v, N);
  }
  for (int i = 0; i < 300; i++) { ld(t); fence(); walk(24u << 20); v[i] = tload(t); }
  hist("evicted by 24MB walk", v, 300, 5, 400); stats("evicted by 24MB walk", v, 300);

  /* ---- 4. Flush+Flush: time of the flush instruction itself ---- */
  printf("\n=== 4. FLUSH TIMING (Flush+Flush) ===\n");
  const char *ff[] = {"th.dcache.civa", "th.dcache.cva", "th.dcache.cipa", "th.dcache.iva", "cbo.flush"};
  for (int q = 0; q < 5; q++) for (int k = 0; k < NOPS; k++) if (!strcmp(ops[k].name, ff[q]) && ok[k] == 1) {
    uintptr_t a = argfor(k, (uintptr_t)t, tl_pa);
    for (int st = 0; st < 3; st++) {
      for (int i = 0; i < N; i++) {
        if (st == 0) { ld(t); }
        else if (st == 1) { *(volatile uint64_t *)t = i; }
        else { ld(t); fence(); ops[k].f(a); }
        fence(); uint64_t a0 = ts(); ops[k].f(a); fence(); v[i] = ts() - a0;
      }
      char b[64]; snprintf(b, 64, "%s on %s line", ff[q], st == 0 ? "cached-clean" : st == 1 ? "cached-dirty" : "uncached");
      hist(b, v, N, 5, 400); stats(b, v, N);
    }
  }
  return 0;
}
