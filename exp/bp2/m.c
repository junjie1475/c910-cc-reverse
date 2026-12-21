#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include "t.h"
typedef uint64_t u; typedef void (*F)(u*,u,u,u,u);
#define DD(n) void n(u*,u,u,u,u);
#define S(L) DD(s_ret_##L)DD(s_jr_##L)DD(s_retmis_##L)
#define N(D) DD(n_ret_##D)DD(n_jr_##D)
#define J(s,n) DD(j_##s##_##n)
SS NN JJ
#undef S
#undef N
#undef J
static u d[2048*8] __attribute__((aligned(64))); static u s;
static inline u cy(void){u x;__asm__ volatile("fence\n rdcycle %0\n fence":"=r"(x)::"memory");return x;}
static u rnd(void){s^=s<<13;s^=s>>7;s^=s<<17;return (s*0x2545F4914F6CDD1DULL)>>20;}
static void go(const char*nm,int k,F f,int rn,u cnt,double per){
  printf("%-12s %-3d rnd=%d cyc/it:",nm,k,rn);
  for(int r=0;r<7;r++){for(int i=0;i<2048*8;i++)d[i]=rn?rnd()%16:3;
    u c0=cy();f(d,cnt,0,1,0);u c1=cy();if(r>1)printf(" %.2f",(c1-c0)/per);}
  printf("\n");fflush(stdout);}
int main(int c,char**v){s=0x9E3779B97F4A7C15ULL*(u)(atoi(v[2])+1);
 if(!strcmp(v[1],"scrub")){
#define S(L) for(int r=0;r<2;r++){go("ret",L,s_ret_##L,r,2048,2048);go("jr_nohint",L,s_jr_##L,r,2048,2048);go("ret_mismatch",L,s_retmis_##L,r,2048,2048);}
 SS }
 if(!strcmp(v[1],"nest")){
#define N(D) go("nest_ret",D,n_ret_##D,0,200,200);go("nest_jr",D,n_jr_##D,0,200,200);
 NN }
 if(!strcmp(v[1],"btb")){
#define J(st,n) go("j_stride" #st,n,j_##st##_##n,0,100,100.0*n);
 JJ }
 return 0;}
