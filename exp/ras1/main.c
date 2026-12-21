#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <signal.h>
#include <setjmp.h>
#include <time.h>
#include <stdint.h>

#define M 96
extern void run_chain(void *entry, long iters);
extern void run_rec(long n, long iters);
extern void *tblC[], *tblU[];

static sigjmp_buf jb;
static void onill(int s){ (void)s; siglongjmp(jb,1); }
static int have_cycle = 0;
static inline uint64_t rdcyc(void){ uint64_t x; __asm__ volatile("rdcycle %0":"=r"(x)); return x; }
static inline uint64_t rdins(void){ uint64_t x; __asm__ volatile("rdinstret %0":"=r"(x)); return x; }
static double nsnow(void){ struct timespec t; clock_gettime(CLOCK_MONOTONIC,&t); return t.tv_sec*1e9+t.tv_nsec; }

static int cmpd(const void*a,const void*b){ double x=*(double*)a,y=*(double*)b; return x<y?-1:x>y; }

#define REPS 7
static long ITERS = 50000;

/* returns min and median cycles (or ns) per iteration */
static void measure(int var, int D, double *mn, double *md, double *mnns){
  double v[REPS], vn[REPS];
  int N = D-1;
  for (int r=0;r<REPS;r++){
    /* warmup */
    if (var==0) run_chain(tblC[M-N], 2000);
    else if (var==1) run_chain(tblU[M-N], 2000);
    else run_rec(N, 2000);
    double t0=nsnow(); uint64_t c0 = have_cycle? rdcyc():0;
    if (var==0) run_chain(tblC[M-N], ITERS);
    else if (var==1) run_chain(tblU[M-N], ITERS);
    else run_rec(N, ITERS);
    uint64_t c1 = have_cycle? rdcyc():0; double t1=nsnow();
    vn[r]=(t1-t0)/ITERS;
    v[r]= have_cycle ? (double)(c1-c0)/ITERS : vn[r];
  }
  qsort(v,REPS,sizeof(double),cmpd); qsort(vn,REPS,sizeof(double),cmpd);
  *mn=v[0]; *md=v[REPS/2]; *mnns=vn[0];
}

int main(int argc,char**argv){
  int desc = argc>1 && !strcmp(argv[1],"desc");
  signal(SIGILL,onill);
  if (!sigsetjmp(jb,1)){ uint64_t a=rdcyc(); double t0=nsnow(); while(nsnow()-t0<2e7); uint64_t b=rdcyc(); double t1=nsnow();
    have_cycle=1; printf("rdcycle OK: %.3f cycles/ns\n",(b-a)/(t1-t0)); }
  else printf("rdcycle traps; using ns\n");
  if (!sigsetjmp(jb,1)){ uint64_t a=rdins(); uint64_t b=rdins(); printf("rdinstret OK (delta %lu)\n",(unsigned long)(b-a)); }
  else printf("rdinstret traps\n");
  /* instret sanity for one config */
  const char *nm[3]={"C_sharedret","U_uniqueret","S_samesite"};
  printf("unit=%s per iteration; D = live return addresses at deepest point\n", have_cycle?"cycles":"ns");
  printf("%4s", "D");
  for(int v=0;v<3;v++) printf(" %12s_min %8s_med", nm[v], "");
  printf("\n");
  for (int k=0;k<=M-6;k++){
    int D = desc ? (M-5-k) : (k+1);
    printf("%4d", D);
    for (int v=0; v<3; v++){
      double mn,md,ns; measure(v,D,&mn,&md,&ns);
      printf(" %16.2f %16.2f", mn, md);
    }
    printf("\n"); fflush(stdout);
  }
  return 0;
}
