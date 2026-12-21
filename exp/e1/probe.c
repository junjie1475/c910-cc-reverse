// probe <csr>: read one CSR by number, around several kinds of work. One CSR per process (a trap kills the run)
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#define R(n) static uint64_t r##n(void){uint64_t v;asm volatile("csrr %0," #n:"=r"(v));return v;}
#define L(X) X(0xC00)X(0xC01)X(0xC02)X(0xC03)X(0xC04)X(0xC05)X(0xC06)X(0xC07)X(0xC08)X(0xC09)X(0xC0A)X(0xC0B)X(0xC0C)X(0xC0D)X(0xC0E)X(0xC0F)\
X(0xC10)X(0xC11)X(0xC12)X(0xC13)X(0xC14)X(0xC15)X(0xC16)X(0xC17)X(0xC18)X(0xC19)X(0xC1A)X(0xC1B)X(0xC1C)X(0xC1D)X(0xC1E)X(0xC1F)\
X(0xC80)X(0x8FF)X(0xB00)X(0xB02)
L(R)
struct{int n;uint64_t(*f)(void);}T[]={
#define E(n) {n,r##n},
L(E)};
static char buf[8<<20];
int main(int c,char**v){
  int n=strtol(v[1],0,0);uint64_t(*f)(void)=0;
  for(unsigned i=0;i<sizeof T/sizeof*T;i++)if(T[i].n==n)f=T[i].f;
  printf("probe csr=0x%x about to read\n",n);fflush(stdout);
  uint64_t a=f();
  printf("first=%lu\n",a);fflush(stdout);
  uint64_t p[6];volatile uint64_t s=0;uint64_t x=88172645463325252ull;
  p[0]=f();
  for(int i=0;i<100000;i++)asm volatile("addi %0,%0,1":"+r"(x));
  p[1]=f();
  for(int i=0;i<(int)sizeof buf;i+=64)buf[i]++;          // store/load misses, 131072 lines
  p[2]=f();
  for(int i=0;i<50000;i++){x^=x<<13;x^=x>>7;x^=x<<17;if(x&1)asm volatile("nop;nop":::"memory");else asm volatile("nop":::"memory");} // unpredictable branches
  p[3]=f();
  for(int i=0;i<50000;i++){x^=x<<13;x^=x>>7;x^=x<<17;s+=buf[x&(sizeof buf-1)];}
  p[4]=f();
  for(int i=0;i<20;i++){printf(".");fflush(stdout);}
  p[5]=f();
  printf("\nraw %lu %lu %lu %lu %lu %lu\n",p[0],p[1],p[2],p[3],p[4],p[5]);
  printf("deltas alu=%ld stream=%ld brmiss=%ld randload=%ld syscalls=%ld\n",p[1]-p[0],p[2]-p[1],p[3]-p[2],p[4]-p[3],p[5]-p[4]);
  return 0;}
