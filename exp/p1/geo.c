/* eviction-set geometry scan: target + N conflicting lines at stride S */
#include "common.h"

static uint64_t v[1000];
static void scan(char *buf, size_t sz, const char *tag) {
  size_t strides[] = {2048, 4096, 8192, 16384, 32768, 65536, 131072, 262144};
  printf("\n-- %s: median reload latency of target after touching N lines at stride S (3 passes) --\n", tag);
  printf("%8s", "S\\N");
  for (int n = 0; n <= 24; n++) printf("%5d", n);
  printf("\n");
  for (int si = 0; si < 8; si++) {
    size_t S = strides[si];
    if (S * 25 + 4096 > sz) continue;
    printf("%8zu", S);
    volatile char *t = buf + 64 * 3;
    for (int n = 0; n <= 24; n++) {
      int R = 201;
      for (int r = 0; r < R; r++) {
        ld(t); fence();
        for (int p = 0; p < 3; p++) for (int k = 1; k <= n; k++) ld(t + k * S);
        fence();
        v[r] = tload(t);
      }
      qsort(v, R, 8, cmpu);
      printf("%5lu", v[R / 2]);
    }
    printf("\n");
  }
}

int main(void) {
  setvbuf(stdout, 0, _IONBF, 0);
  pin(0); ts_init();
  size_t sz = 64u << 20;
  char *a = mmap(0, sz, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
  madvise(a, sz, MADV_NOHUGEPAGE);
  memset(a, 1, sz);
  scan(a, sz, "4KB pages (MADV_NOHUGEPAGE)");
  char *b0 = mmap(0, sz + (2u << 20), PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
  char *b = (char *)(((uintptr_t)b0 + (2u << 20) - 1) & ~((uintptr_t)(2u << 20) - 1));
  int r = madvise(b, sz, MADV_HUGEPAGE);
  memset(b, 1, sz);
  /* report THP backing */
  FILE *f = fopen("/proc/self/smaps", "r"); char line[256]; long ahp = 0;
  while (f && fgets(line, sizeof line, f)) { long x; if (sscanf(line, "AnonHugePages: %ld kB", &x) == 1) ahp += x; }
  if (f) fclose(f);
  printf("\nmadvise(MADV_HUGEPAGE)=%d, AnonHugePages total=%ld kB\n", r, ahp);
  /* check physical contiguity if pagemap available */
  uint64_t p0 = va2pa(b), p1 = va2pa(b + (1u << 20) + 4096 * 7);
  printf("pa(b)=0x%lx pa(b+1M+28K)=0x%lx diff=0x%lx\n", p0, p1, p1 - p0);
  scan(b, sz, "THP buffer (MADV_HUGEPAGE)");
  return 0;
}
