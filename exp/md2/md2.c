#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

static inline uint64_t rdcyc(void){ uint64_t c; asm volatile("rdcycle %0":"=r"(c)); return c; }
volatile long g_one = 1;
#define STR_(x) #x
#define STR(x) STR_(x)

/* single-store kernel (as md1 kind A); EXTRA lets us make a PC-distinct copy */
#define KERN1(NAME, M, EXTRA) \
__attribute__((noinline,aligned(64))) static long NAME(long *base, long *tab, long i, long n, long x, long mask, long one){ \
  asm volatile( \
  "1:\n" EXTRA \
  " and t5, %[i], %[mask]\n slli t5, t5, 3\n add t5, t5, %[tab]\n ld t0, 0(t5)\n" \
  " mv t1, %[x]\n" \
  " .rept " STR(M) "\n mul t1, t1, %[one]\n .endr\n" \
  " add t1, t1, t0\n add t1, t1, %[base]\n" \
  " andi t2, %[x], 8\n xori t2, t2, 8\n slli t3, %[i], 4\n or t2, t2, t3\n" \
  " sd t2, 0(t1)\n" \
  " add t4, %[base], %[x]\n ld %[x], 0(t4)\n andi %[x], %[x], 8\n" \
  " addi %[i], %[i], 1\n bne %[i], %[n], 1b\n" \
  : [x]"+r"(x), [i]"+r"(i) \
  : [base]"r"(base), [tab]"r"(tab), [n]"r"(n), [mask]"r"(mask), [one]"r"(one) \
  : "t0","t1","t2","t3","t4","t5","t6","memory"); \
  return x; }

KERN1(kA8, 8, "")
KERN1(kA8b, 8, " nop\n")

/* two-store kernel: S2 (older, addr via 32 muls, off = tab>>16), S1 (younger, addr via 4 muls, off = tab&0xffff), then load base+x */
__attribute__((noinline,aligned(64))) static long k2S(long *base, long *tab, long i, long n, long x, long mask, long one){
  asm volatile(
  "1:\n"
  " and t5, %[i], %[mask]\n slli t5, t5, 3\n add t5, t5, %[tab]\n ld t0, 0(t5)\n"
  " andi t2, %[x], 8\n xori t2, t2, 8\n slli t3, %[i], 4\n or t2, t2, t3\n"
  " mv t1, %[x]\n .rept 32\n mul t1, t1, %[one]\n .endr\n"
  " srli t6, t0, 16\n add t1, t1, t6\n add t1, t1, %[base]\n sd t2, 0(t1)\n"
  " mv t1, %[x]\n .rept 4\n mul t1, t1, %[one]\n .endr\n"
  " slli t6, t0, 48\n srli t6, t6, 48\n add t1, t1, t6\n add t1, t1, %[base]\n sd t2, 0(t1)\n"
  " add t4, %[base], %[x]\n ld %[x], 0(t4)\n andi %[x], %[x], 8\n"
  " addi %[i], %[i], 1\n bne %[i], %[n], 1b\n"
  : [x]"+r"(x), [i]"+r"(i)
  : [base]"r"(base), [tab]"r"(tab), [n]"r"(n), [mask]"r"(mask), [one]"r"(one)
  : "t0","t1","t2","t3","t4","t5","t6","memory");
  return x;
}

typedef long (*kfn)(long*,long*,long,long,long,long,long);
#define T 1024
static long tabN[T], tabA[T], tab2N[T], tab2A1[T], tab2A2[T];
static long *base; static long one; static long gi = 0;

static double phase(const char *name, kfn f, long *tab, long iters, long chunk){
  long x = 0; uint64_t t0 = rdcyc(), tp = t0;
  double first = -1, last = 0;
  for (long c = 0; c < iters/chunk; c++){
    x = f(base, tab, gi, gi+chunk, x, T-1, one); gi += chunk;
    uint64_t t = rdcyc(); double pi = (double)(t-tp)/chunk;
    if (c==0) first = pi; last = pi; tp = t;
  }
  uint64_t t1 = rdcyc();
  double avg = (double)(t1-t0)/iters;
  printf("phase %-28s iters=%-7ld per_iter avg=%.2f firstchunk=%.2f lastchunk=%.2f\n", name, iters, avg, first, last);
  return avg;
}

int main(int argc, char **argv){
  one = g_one;
  base = aligned_alloc(4096, 8192); memset(base,0,8192); base[0]=8; base[1]=0;
  for (int j=0;j<T;j++){ tabN[j]=256; tabA[j]=0;
    tab2N[j]=(512L<<16)|256; tab2A1[j]=(512L<<16)|0; tab2A2[j]=(0L<<16)|256; }
  const char *mode = argc>1 ? argv[1] : "pc";
  if (!strcmp(mode,"pc")){
    for (int r=0;r<2;r++){
      printf("-- rep %d\n", r);
      phase("kA8 noalias (pre)", kA8, tabN, 4096, 64);
      phase("kA8b noalias (pre)", kA8b, tabN, 4096, 64);
      phase("kA8 alias (train)", kA8, tabA, 64, 64);
      phase("kA8b noalias (other PC)", kA8b, tabN, 4096, 64);
      phase("kA8 noalias (trained PC)", kA8, tabN, 4096, 64);
      phase("kA8b alias (train b)", kA8b, tabA, 64, 64);
      phase("kA8b noalias (after b train)", kA8b, tabN, 4096, 64);
    }
  } else if (!strcmp(mode,"pair1") || !strcmp(mode,"pair2")){
    long *tr = mode[4]=='1' ? tab2A1 : tab2A2;
    phase("k2S noalias (pre)", k2S, tab2N, 8192, 64);
    phase("k2S noalias (pre, again)", k2S, tab2N, 8192, 64);
    phase(mode[4]=='1' ? "k2S alias S1 (train)" : "k2S alias S2 (train)", k2S, tr, 64, 64);
    phase("k2S noalias (post)", k2S, tab2N, 8192, 64);
    phase("k2S noalias (post, again)", k2S, tab2N, 8192, 64);
    if (mode[4]=='1'){
      phase("k2S alias S2 (train 2nd)", k2S, tab2A2, 64, 64);
      phase("k2S noalias (post both)", k2S, tab2N, 8192, 64);
    }
  } else if (!strcmp(mode,"long")){
    long iters = argc>2 ? atol(argv[2]) : 1000000;
    phase("kA8 noalias (pre)", kA8, tabN, 4096, 64);
    phase("kA8 alias (train)", kA8, tabA, 64, 64);
    long chunk = 4096, nch = iters/chunk; long x=0;
    uint64_t tp = rdcyc(); int fastcount=0; long firstfast=-1;
    double binsum=0; int binn=0; printf("long timeline (per_iter, bins of 16 chunks of 4096):");
    for (long c=0;c<nch;c++){
      x = kA8(base, tabN, gi, gi+chunk, x, T-1, one); gi+=chunk;
      uint64_t t = rdcyc(); double pi=(double)(t-tp)/chunk; tp=t;
      if (pi < 15){ fastcount++; if(firstfast<0) firstfast=c; }
      binsum+=pi; binn++; if (binn==16){ printf(" %.2f", binsum/16); binsum=0; binn=0; }
    }
    printf("\nlong: chunks=%ld fast_chunks(<15 cyc/iter)=%d first_fast_chunk=%ld (iters after train=%ld)\n", nch, fastcount, firstfast, firstfast<0?-1:firstfast*chunk);
  }
  return 0;
}
