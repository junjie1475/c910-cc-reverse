#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
long cond_loop(const uint8_t *a, long n);
long cond_alu(long n, long mask);
long site8_R(const uint8_t *a, long n, long inner);
long site8_J(const uint8_t *a, long n, long inner);
long rasdepth(const uint8_t *a, long n, long D);
void chain_0(void);
#include "chains.h"
static inline uint64_t rdcyc(void){ uint64_t x; asm volatile("rdcycle %0":"=r"(x)::"memory"); return x; }
static inline uint64_t rdins(void){ uint64_t x; asm volatile("rdinstret %0":"=r"(x)::"memory"); return x; }
static uint64_t rs = 88172645463325252ULL;
static uint64_t rnd(void){ rs ^= rs<<13; rs ^= rs>>7; rs ^= rs<<17; return rs; }
static uint8_t a[65536];
/* pattern string: chars T (beqz taken -> byte 0) / N (byte 1), repeated */
static void fillpat(long n, const char *p){ long L=strlen(p); for(long i=0;i<n;i++) a[i]= p[i%L]=='T'?0:1; }
static void fillrand(long n, int k){ for(long i=0;i<n;i++) a[i]=rnd()%k; }
typedef long (*rf)(const uint8_t*, long, long);
static void meas_r(const char *tag, rf f, long n, long x){
  f(a,n,x); f(a,n,x);
  printf("%-30s", tag);
  for(int r=0;r<3;r++){ uint64_t c0=rdcyc(), i0=rdins(); f(a,n,x); uint64_t c1=rdcyc(), i1=rdins();
    printf(" cyc/it=%8.3f ins/it=%8.3f |", (double)(c1-c0)/n, (double)(i1-i0)/n); }
  printf("\n"); fflush(stdout);
}
static long cl(const uint8_t *p, long n, long x){ (void)x; return cond_loop(p,n); }
static long ca(const uint8_t *p, long n, long x){ (void)p; return cond_alu(n,x); }
typedef void (*vf)(void);
static double run_chain(vf f, long R){ uint64_t c0=rdcyc(); for(long r=0;r<R;r++) f(); return (double)(rdcyc()-c0); }
int main(int argc, char **argv){
  const char *m=argv[1];
  if(!strcmp(m,"cond")){
    long n=32768;
    const char *P[]={"T","N","TN","TTTN","NNNT","TTNN","TTTTNNNN","TTN","NNT","TTTTTTTN","NNNNNNNT"};
    for(unsigned i=0;i<sizeof P/sizeof*P;i++){ char t[64]; fillpat(n,P[i]); snprintf(t,64,"cond pat=%s",P[i]); meas_r(t,cl,n,0); }
    fillrand(n,2); meas_r("cond rand",cl,n,0);
    /* ALU-computed outcome: taken when (i&mask)==0 */
    long masks[]={0x10000000,1,3,7}; /* never-taken-ish, alt, 1in4 T, 1in8 T */
    for(int i=0;i<4;i++){ char t[64]; snprintf(t,64,"cond_alu mask=%ld",masks[i]); meas_r(t,ca,n,masks[i]); }
  } else if(!strcmp(m,"site8")){
    long inners[]={0,300};
    for(int L=0;L<2;L++){ long n=L?1024:16384;
      for(int k=0;k<3;k++){ for(int v=0;v<2;v++){ char t[64];
        if(k==0) memset(a,0,n); else if(k==1) for(long i=0;i<n;i++) a[i]=i%8; else fillrand(n,8);
        snprintf(t,64,"site8%c inner=%ld %s",v?'J':'R',inners[L],k==0?"const":k==1?"seq8":"rand8");
        meas_r(t,v?site8_J:site8_R,n,inners[L]); } } }
  } else if(!strcmp(m,"ras")){
    long n=2048; int Ds[]={1,2,3,4,6,8,10,12,14,15,16,17,18,20,24,28,32,33,40,48,64};
    for(int k=0;k<2;k++){ if(k==0) memset(a,0,n); else fillrand(n,2);
      for(unsigned i=0;i<sizeof Ds/sizeof*Ds;i++){ char t[64]; snprintf(t,64,"ras %s D=%d",k?"rand2":"const",Ds[i]); meas_r(t,rasdepth,n,Ds[i]); } }
  } else if(!strcmp(m,"btb")){
    for(unsigned k=0;k<sizeof CH/sizeof*CH;k++){
      long R=131072/CH[k].n;
      run_chain(chain_0,R); double ov=run_chain(chain_0,R);
      run_chain(CH[k].f,R);
      printf("stride=%2d N=%4d R=%5ld ovh/call=%.2f", CH[k].s, CH[k].n, R, ov/R);
      for(int r=0;r<3;r++){ double c=run_chain(CH[k].f,R); printf(" | cyc/jump=%.3f",(c-ov)/((double)R*CH[k].n)); }
      printf("\n"); fflush(stdout);
    }
  }
  return 0;
}
