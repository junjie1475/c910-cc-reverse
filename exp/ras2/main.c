#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <signal.h>
#include <setjmp.h>
#include <time.h>
#include <stdint.h>
#define M 40
extern void run_chain(void *entry, long iters);
extern void *tblA[], *tblB[], *tblP[], *tblF[];
static sigjmp_buf jb;
static void onill(int s){ (void)s; siglongjmp(jb,1); }
static inline uint64_t rdcyc(void){ uint64_t x; __asm__ volatile("rdcycle %0":"=r"(x)); return x; }
static int cmpd(const void*a,const void*b){ double x=*(double*)a,y=*(double*)b; return x<y?-1:x>y; }

#define HPM(n) static uint64_t rh##n(void){ uint64_t x; __asm__ volatile("csrr %0, %1":"=r"(x):"i"(0xC00+n)); return x; }
HPM(3) HPM(4) HPM(5) HPM(6) HPM(7) HPM(8) HPM(9) HPM(10) HPM(11) HPM(12) HPM(13) HPM(14) HPM(15) HPM(16)
HPM(17) HPM(18) HPM(19) HPM(20) HPM(21) HPM(22) HPM(23) HPM(24) HPM(25) HPM(26) HPM(27) HPM(28) HPM(29) HPM(30) HPM(31)
typedef uint64_t (*rdfn)(void);
static rdfn hf[32] = {0,0,0,rh3,rh4,rh5,rh6,rh7,rh8,rh9,rh10,rh11,rh12,rh13,rh14,rh15,rh16,rh17,rh18,rh19,rh20,rh21,rh22,rh23,rh24,rh25,rh26,rh27,rh28,rh29,rh30,rh31};
static int hok[32];

#define REPS 9
static void **tbls[4];
static double meas(int v, int D, long iters){
  double x[REPS]; int N=D-1;
  for(int r=0;r<REPS;r++){
    run_chain(tbls[v][M-N], iters/10+1);
    uint64_t c0=rdcyc(); run_chain(tbls[v][M-N], iters); uint64_t c1=rdcyc();
    x[r]=(double)(c1-c0)/iters;
  }
  qsort(x,REPS,sizeof(double),cmpd); return x[0];
}
int main(void){
  tbls[0]=tblA; tbls[1]=tblB; tbls[2]=tblP; tbls[3]=tblF;
  signal(SIGILL,onill);
  int nh=0;
  for(int n=3;n<32;n++){ if(!sigsetjmp(jb,1)){ uint64_t a=hf[n](); run_chain(tblA[M-5],1000); uint64_t b=hf[n](); hok[n]=1; nh++; printf("hpmcounter%d readable, delta over 1000 iters D=6: %lu\n",n,(unsigned long)(b-a)); } }
  printf("readable hpm counters: %d\n", nh);
  /* hpm deltas per iteration vs D, variant A */
  if(nh){
    printf("HPM per-iteration deltas, variant A (only counters that are nonzero shown)\n");
    for(int D=8; D<=18; D++){
      int N=D-1; long it=20000; uint64_t a[32],b[32];
      run_chain(tblA[M-N],2000);
      for(int n=3;n<32;n++) if(hok[n]) a[n]=hf[n]();
      run_chain(tblA[M-N],it);
      for(int n=3;n<32;n++) if(hok[n]) b[n]=hf[n]();
      printf("D=%2d:",D);
      for(int n=3;n<32;n++) if(hok[n] && b[n]!=a[n]) printf(" h%d=%.3f",n,(double)(b[n]-a[n])/it);
      printf("\n");
    }
  }
  printf("cycles/iter (min of %d)\n%4s %10s %10s %10s %10s   %8s %8s %8s %8s (first differences)\n",REPS,"D","A_base","B_muldelay","P_pad64","F_fencei","dA","dB","dP","dF");
  double prev[4]={0};
  for(int D=1; D<=26; D++){
    double t[4];
    for(int v=0;v<4;v++) t[v]=meas(v,D, v==3? 4000: 40000);
    printf("%4d %10.2f %10.2f %10.2f %10.2f   %8.2f %8.2f %8.2f %8.2f\n",D,t[0],t[1],t[2],t[3],t[0]-prev[0],t[1]-prev[1],t[2]-prev[2],t[3]-prev[3]);
    for(int v=0;v<4;v++) prev[v]=t[v];
    fflush(stdout);
  }
  return 0;
}
