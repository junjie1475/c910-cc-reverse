#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
#include "chains.h"
typedef uint64_t u; typedef void (*F)(u*,u,u,u,u);
#define D(n) void n(u*,u,u,u,u);
D(cond6)D(cond0)D(nobr6)D(nobr0)D(ind)D(dir)D(ras_ok)D(ras_nohint)D(ras_mis)D(ras_nohint_const)D(rec_ra)D(rec_t4)
#define X(N) D(jd##N)D(nd##N)
ALLN
#undef X
#define X(N) D(cb##N)
CBN
#undef X
#define NI 4096
#define REP 5
static u d[NI+64] __attribute__((aligned(64))); static u s;
static inline u cy(void){u x;__asm__ volatile("fence\n rdcycle %0\n fence":"=r"(x)::"memory");return x;}
static inline u ir(void){u x;__asm__ volatile("fence\n rdinstret %0\n fence":"=r"(x)::"memory");return x;}
static u rnd(void){s^=s<<13;s^=s>>7;s^=s<<17;return (s*0x2545F4914F6CDD1DULL)>>20;}
/* pattern: c<v> const; p<P> periodic with values i%P (mod m); q<P> random-content period P; r random; b<k> blocks of k; e 1/16 minority */
static u pat[256];
static void fill(const char*p,int m){int k=atoi(p+1);
  if(*p=='q')for(int i=0;i<k;i++)pat[i]=rnd()%m;
  for(int i=0;i<NI+64;i++)switch(*p){case 'c':d[i]=k;break;case 'p':d[i]=(i%k)%m;break;case 'q':d[i]=pat[i%k];break;
   case 'r':d[i]=rnd()%m;break;case 'b':d[i]=(i/k)%m;break;case 'e':d[i]=rnd()%16!=0;break;}}
static void go(const char*nm,F f,const char*p,int m,u cnt,u a2,double per){
  char pp[8];strcpy(pp,p);
  printf("%-16s %-5s m=%-2d a2=%-3lu cyc/it:",nm,p,m,(unsigned long)a2);
  u ii=0;
  if(*p=='q')fill(p,m);
  for(int r=0;r<REP+2;r++){ if(*p!='q')fill(p,m);
    u i0=ir(),c0=cy(); f(d,cnt,a2,1,0); u c1=cy(),i1=ir(); ii=i1-i0;
    if(r==0)printf(" [first %.2f]",(c1-c0)/per); else if(r>1)printf(" %.2f",(c1-c0)/per);}
  printf("  inst/it %.2f\n",ii/per);fflush(stdout);}
static void ch(const char*nm,int N,F f,u a4){ u p=65536/N; if(p<4)p=4; if(p>1024)p=1024;
  u c0=cy();f(d,1,0,1,a4);u c1=cy();f(d,6,0,1,a4);
  printf("%-10s N=%-5d taken=%lu cyc/blk: first %.2f warm",nm,N,(unsigned long)a4,(double)(c1-c0)/N);
  u q=0;for(int r=0;r<3;r++){u i0=ir();c0=cy();f(d,p,0,1,a4);c1=cy();q=ir()-i0;printf(" %.3f",(double)(c1-c0)/N/p);}
  printf("  inst/blk %.2f\n",(double)q/N/p);fflush(stdout);}
int main(int c,char**v){ s=0x9E3779B97F4A7C15ULL*(u)(atoi(v[2])+1); const char*t=v[1];
 if(!strcmp(t,"timer")){for(int r=0;r<3;r++){struct timespec a,b;u t0,t1;clock_gettime(CLOCK_MONOTONIC,&a);__asm__ volatile("rdtime %0":"=r"(t0));
   u i0=ir(),c0=cy();for(int i=0;i<1000;i++)__asm__ volatile(".rept 100\n addi t0,t0,1\n .endr":::"t0");
   u c1=cy(),i1=ir();__asm__ volatile("rdtime %0":"=r"(t1));clock_gettime(CLOCK_MONOTONIC,&b);
   printf("100000 dep adds: cycles %lu instret %lu rdtime %lu ns %ld\n",c1-c0,i1-i0,t1-t0,(b.tv_sec-a.tv_sec)*1000000000L+b.tv_nsec-a.tv_nsec);}}
 if(!strcmp(t,"cond")){const char*P[]={"c0","c1","p2","p3","q8","q16","q32","q64","b64","e","r","c0","c1"};
  for(int k=0;k<13;k++)go("cond_slow",cond6,P[k],2,NI,0,NI);
  for(int k=0;k<13;k++)go("cond_fast",cond0,P[k],2,NI,0,NI);
  const char*Q[]={"c0","c1","r"};for(int k=0;k<3;k++){go("nobranch_slow",nobr6,Q[k],2,NI,0,NI);go("nobranch_fast",nobr0,Q[k],2,NI,0,NI);}}
 if(!strcmp(t,"ind")){const char*P[]={"c0","c5","b256","b64","p2","p4","p8","p16","q8","q16","q32"};
  for(int k=0;k<11;k++){go("indirect",ind,P[k],16,NI,0,NI);}
  int M[]={2,4,16};for(int k=0;k<3;k++)go("indirect",ind,"r",M[k],NI,0,NI);
  go("direct_ctl",dir,"c0",16,NI,0,NI);go("direct_ctl",dir,"p4",16,NI,0,NI);go("direct_ctl",dir,"r",16,NI,0,NI);}
 if(!strcmp(t,"ras")){const char*P[]={"c3","p2","p16","r"};
  for(int k=0;k<4;k++){go("ret_match",ras_ok,P[k],16,NI,0,NI);go("jr_nohint",ras_nohint,P[k],16,NI,0,NI);
   go("ret_mismatch",ras_mis,P[k],16,NI,0,NI);go("jr_nohint_const",ras_nohint_const,P[k],16,NI,0,NI);}}
 if(!strcmp(t,"rec")){int S[]={1,2,4,6,8,10,12,14,15,16,17,18,20,24,32,33,34,40,48,64,66,72,96};
  for(int k=0;k<23;k++){u n=NI/S[k];double per=(double)n*S[k];go("rec_ret",rec_ra,"r",2,n,S[k],per);go("rec_jr_nohint",rec_t4,"r",2,n,S[k],per);}}
 if(!strcmp(t,"chain")){
#define X(N) ch("j_dense",N,jd##N,1);ch("nop_dense",N,nd##N,0);
 ALLN
#undef X
#define X(N) ch("cond_chain",N,cb##N,0);ch("cond_chain",N,cb##N,1);
 CBN
#undef X
 }
 return 0;}
