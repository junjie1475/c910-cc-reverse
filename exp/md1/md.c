#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <stdint.h>

static int use_ns = 0;
static inline uint64_t rdcyc(void){ uint64_t c; asm volatile("rdcycle %0":"=r"(c)); return c; }
static inline uint64_t rdins(void){ uint64_t c; asm volatile("rdinstret %0":"=r"(c)); return c; }
static inline uint64_t rdtim(void){ uint64_t c; asm volatile("rdtime %0":"=r"(c)); return c; }
static inline uint64_t nsnow(void){ struct timespec t; clock_gettime(CLOCK_MONOTONIC,&t); return (uint64_t)t.tv_sec*1000000000ull+t.tv_nsec; }
static inline uint64_t now(void){ return use_ns ? nsnow() : rdcyc(); }

volatile long g_one = 1;

#define STR_(x) #x
#define STR(x) STR_(x)

/* kind A: load addr = base + x (fast); store addr = base + off[i] + slow(x)
   kind B: load addr = base + slow(x) (data-dependent wait, control)
   kind C: no store (baseline)                                          */
#define KERN(NAME, M, LOADADDR, STORE) \
static long NAME(long *base, long *tab, long i, long n, long x, long mask, long one){ \
  asm volatile( \
  "1:\n" \
  " and t5, %[i], %[mask]\n slli t5, t5, 3\n add t5, t5, %[tab]\n ld t0, 0(t5)\n" \
  " mv t1, %[x]\n" \
  " .rept " STR(M) "\n mul t1, t1, %[one]\n .endr\n" \
  " mv t6, t1\n add t1, t1, t0\n add t1, t1, %[base]\n" \
  " andi t2, %[x], 8\n xori t2, t2, 8\n slli t3, %[i], 4\n or t2, t2, t3\n" \
  STORE \
  LOADADDR \
  " ld %[x], 0(t4)\n andi %[x], %[x], 8\n" \
  " addi %[i], %[i], 1\n bne %[i], %[n], 1b\n" \
  : [x]"+r"(x), [i]"+r"(i) \
  : [base]"r"(base), [tab]"r"(tab), [n]"r"(n), [mask]"r"(mask), [one]"r"(one) \
  : "t0","t1","t2","t3","t4","t5","t6","memory"); \
  return x; }

#define LA " add t4, %[base], %[x]\n"
#define LB " add t4, %[base], t6\n"
#define ST " sd t2, 0(t1)\n"
#define NOST ""

KERN(kA0, 0, LA, ST)  KERN(kA8, 8, LA, ST)  KERN(kA32, 32, LA, ST)
KERN(kB0, 0, LB, ST)  KERN(kB8, 8, LB, ST)  KERN(kB32, 32, LB, ST)
KERN(kC0, 0, LA, NOST) KERN(kC8, 8, LA, NOST) KERN(kC32, 32, LA, NOST)

typedef long (*kfn)(long*,long*,long,long,long,long,long);

static void timer_probe(void){
  long one = g_one;
  for (int r=0;r<3;r++){
    uint64_t c0=rdcyc(), i0=rdins(), t0=rdtim(), n0=nsnow();
    long x = 0;
    for (int k=0;k<2000;k++){
      asm volatile(".rept 100\n add %0, %0, %1\n .endr\n" : "+r"(x) : "r"(one));
    }
    uint64_t c1=rdcyc(), i1=rdins(), t1=rdtim(), n1=nsnow();
    printf("probe add-chain 200000 dep adds: cyc=%llu inst=%llu time=%llu ns=%llu x=%ld\n",
      (unsigned long long)(c1-c0),(unsigned long long)(i1-i0),(unsigned long long)(t1-t0),(unsigned long long)(n1-n0), x);
    c0=rdcyc(); i0=rdins(); n0=nsnow();
    x = 1;
    for (int k=0;k<2000;k++){
      asm volatile(".rept 100\n mul %0, %0, %1\n .endr\n" : "+r"(x) : "r"(one));
    }
    c1=rdcyc(); i1=rdins(); n1=nsnow();
    printf("probe mul-chain 200000 dep muls: cyc=%llu inst=%llu ns=%llu x=%ld\n",
      (unsigned long long)(c1-c0),(unsigned long long)(i1-i0),(unsigned long long)(n1-n0), x);
  }
}

static int cmpu(const void*a,const void*b){ uint64_t x=*(const uint64_t*)a,y=*(const uint64_t*)b; return x<y?-1:x>y; }

int main(int argc, char **argv){
  if (argc>1 && !strcmp(argv[1],"probe")){ timer_probe(); return 0; }
  if (argc<7){ fprintf(stderr,"usage: kind M aliasN iters chunk timer\n"); return 1; }
  char kind = argv[1][0]; int M = atoi(argv[2]); long aliasN = atol(argv[3]);
  long iters = atol(argv[4]); long chunk = atol(argv[5]); use_ns = !strcmp(argv[6],"ns");
  kfn f = 0;
  if (kind=='A') f = M==0?kA0:M==8?kA8:kA32;
  if (kind=='B') f = M==0?kB0:M==8?kB8:kB32;
  if (kind=='C') f = M==0?kC0:M==8?kC8:kC32;
  const long T = 8192;
  long *tab = aligned_alloc(64, T*8);
  for (long j=0;j<T;j++) tab[j] = (aliasN>0 && (j%aliasN)==aliasN-1) ? 0 : 256;
  long *base = aligned_alloc(4096, 8192);
  memset(base,0,8192); base[0]=8; base[1]=0;
  long nch = iters/chunk;
  uint64_t *ts = malloc((nch+1)*8);
  long one = g_one;
  printf("cfg kind=%c M=%d aliasN=%ld iters=%ld chunk=%ld timer=%s\n",kind,M,aliasN,iters,chunk,use_ns?"ns":"cyc");
  for (int round=0; round<3; round++){
    long x = 0, i = 0;
    uint64_t in0 = rdins();
    ts[0] = now();
    for (long c=0;c<nch;c++){ x = f(base,tab,i,i+chunk,x,T-1,one); i+=chunk; ts[c+1]=now(); }
    uint64_t in1 = rdins();
    uint64_t tot = ts[nch]-ts[0];
    printf("round %d: total=%llu per_iter=%.3f inst_per_iter=%.2f x=%ld\n", round,(unsigned long long)tot,(double)tot/(nch*chunk),(double)(in1-in0)/(nch*chunk),x);
    printf("  first chunks per_iter:");
    for (long c=0;c<16 && c<nch;c++) printf(" %.2f",(double)(ts[c+1]-ts[c])/chunk);
    printf("\n");
    uint64_t *d = malloc(nch*8);
    for (long c=0;c<nch;c++) d[c]=ts[c+1]-ts[c];
    uint64_t *s = malloc(nch*8); memcpy(s,d,nch*8); qsort(s,nch,8,cmpu);
    uint64_t med = s[nch/2];
    printf("  chunk per_iter min=%.2f p10=%.2f med=%.2f p90=%.2f max=%.2f\n",(double)s[0]/chunk,(double)s[nch/10]/chunk,(double)med/chunk,(double)s[nch*9/10]/chunk,(double)s[nch-1]/chunk);
    printf("  spikes(>1.5x med):");
    int ns=0; for (long c=0;c<nch;c++) if (d[c]*2>med*3){ if(ns<40) printf(" %ld:%.1f",c,(double)d[c]/chunk); ns++; }
    printf(" (n=%d)\n",ns);
    /* coarse timeline: 32 bins */
    printf("  timeline32:");
    long b = nch/32; if(b<1)b=1;
    for (long c=0;c+b<=nch;c+=b) printf(" %.2f",(double)(ts[c+b]-ts[c])/(b*chunk));
    printf("\n");
    free(d); free(s);
  }
  return 0;
}
