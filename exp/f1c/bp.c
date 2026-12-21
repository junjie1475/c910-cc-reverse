#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
long ind_loop(const uint8_t *a, long n);
long ret_loop_R(const uint8_t *a, long n, long inner);
long ret_loop_J(const uint8_t *a, long n, long inner);
long rasnest(const uint8_t *a, long n, long D);
#include "seq.h"
static inline uint64_t rdcyc(void){ uint64_t x; asm volatile("rdcycle %0":"=r"(x)::"memory"); return x; }
static inline uint64_t rdins(void){ uint64_t x; asm volatile("rdinstret %0":"=r"(x)::"memory"); return x; }
static uint64_t rs = 0x9E3779B97F4A7C15ULL; /* different seed from f1a/f1b */
static uint64_t rnd(void){ rs ^= rs<<13; rs ^= rs>>7; rs ^= rs<<17; return rs; }
static uint8_t a[65536];
typedef long (*rf)(const uint8_t*, long, long);
static void meas_r(const char *tag, rf f, long n, long x){
  f(a,n,x); f(a,n,x);
  printf("%-30s", tag);
  for(int r=0;r<3;r++){ uint64_t c0=rdcyc(), i0=rdins(); f(a,n,x); uint64_t c1=rdcyc(), i1=rdins();
    printf(" cyc/it=%8.3f ins/it=%8.3f |", (double)(c1-c0)/n, (double)(i1-i0)/n); }
  printf("\n"); fflush(stdout);
}
static long il(const uint8_t *p, long n, long x){ (void)x; return ind_loop(p,n); }
int main(int argc, char **argv){
  const char *m=argv[1];
  if(!strcmp(m,"ras")){
    long n=2048;
    memset(a,0,n);
    for(int D=1; D<=12; D++){ char t[64]; snprintf(t,64,"nest const D=%d",D); meas_r(t,rasnest,n,D); }
    for(unsigned i=0;i<sizeof SEQ/sizeof*SEQ;i++){ char t[64]; snprintf(t,64,"seq(depth1) calls=%d",SEQ[i].d); meas_r(t,SEQ[i].f,n,0); }
  } else if(!strcmp(m,"ret")){
    long inners[]={0,20,50,300};
    for(int L=0;L<4;L++) for(int k=0;k<3;k++) for(int v=0;v<2;v++){
      long n = inners[L]>=50? 1024 : 8192; char t[64];
      if(k==0) memset(a,0,n); else if(k==1) for(long i=0;i<n;i++) a[i]=i&1; else for(long i=0;i<n;i++) a[i]=rnd()&1;
      snprintf(t,64,"ret%c inner=%ld %s", v?'J':'R', inners[L], k==0?"const":k==1?"alt":"rand2");
      meas_r(t, v?ret_loop_J:ret_loop_R, n, inners[L]); }
  } else if(!strcmp(m,"ind")){
    long n=16384; int Ps[]={2,8,16,32,64,128,256,1024};
    for(long i=0;i<n;i++) a[i]=0; meas_r("ind const",il,n,0);
    for(unsigned j=0;j<sizeof Ps/sizeof*Ps;j++){ uint8_t p[1024]; for(int q=0;q<Ps[j];q++) p[q]=rnd()%4;
      for(long i=0;i<n;i++) a[i]=p[i%Ps[j]]; char t[64]; snprintf(t,64,"ind rper4 period=%d",Ps[j]); meas_r(t,il,n,0); }
    for(long i=0;i<n;i++) a[i]=rnd()%4; meas_r("ind rand4",il,n,0);
  }
  return 0;
}
