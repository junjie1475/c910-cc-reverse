#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned long u64; typedef unsigned char u8;
struct T{u64(*f)(u8*,u8*,u64);long N,M;}; extern struct T tab[];
#define W 1000
#define K 2000
static u8 R1[W+K+8],R2[W+K+8],Z[W+K+8],P[W+K+8];
static u64 s; static u64 rnd(void){s^=s<<13;s^=s>>7;s^=s<<17;return s*0x2545F4914F6CDD1DUL>>40;}
static double run(struct T*t,u8*a,u8*b,int w,int k){ if(w)t->f(a,b,w); return (double)t->f(a+w,b+w,k)/k;}
int main(int c,char**v){ s=atol(v[1])*7919+12345; int maxn=atoi(v[2]);
 for(int i=0;i<W+K;i++){R1[i]=rnd()&1;R2[i]=rnd()&1;}
 u64 c0,c1,t0,t1,i0,i1; asm volatile("rdcycle %0; rdtime %1; rdinstret %2":"=r"(c0),"=r"(t0),"=r"(i0));
 for(volatile int i=0;i<10000;i++); asm volatile("rdcycle %0; rdtime %1; rdinstret %2":"=r"(c1),"=r"(t1),"=r"(i1));
 printf("timers cyc %lu time %lu inst %lu\n",c1-c0,t1-t0,i1-i0);
 for(struct T*t=tab;t->f;t++){ if(t->N>maxn&&t->N>=0)continue; int w=W,k=K; if(t->N>100)w=600,k=600;
  double z=run(t,R1,Z,w,k),in=run(t,R1,R2,w,k),co=run(t,R1,R1,w,k);
  printf("N %ld M %ld const %.2f indep %.2f corr %.2f miss %.3f\n",t->N,t->M,z,in,co,.5*(co-z)/(in-z)); fflush(stdout);
  if(t->N==40||t->N==-1){ for(int p=2;p<=256;p+=(p<20?1:p)){ u8 pat[512]; for(int i=0;i<p;i++)pat[i]=rnd()&1; pat[0]=0;pat[p-1]=1;
     for(int i=0;i<W+K;i++)P[i]=pat[i%p]; double r=run(t,Z,P,W,K),z0=run(t,Z,Z,W,K),i0=run(t,Z,R2,W,K);
     printf("local N %ld period %d miss %.3f (z %.2f ind %.2f)\n",t->N,p,.5*(r-z0)/(i0-z0),z0,i0);fflush(stdout);} } }
}
