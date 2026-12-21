#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <stdint.h>
static inline uint64_t rd(int w){uint64_t v=0;
 if(w==0) asm volatile("csrr %0, cycle":"=r"(v));
 else if(w==1) asm volatile("csrr %0, instret":"=r"(v));
 else if(w==2) asm volatile("csrr %0, time":"=r"(v));
 else {struct timespec ts; clock_gettime(CLOCK_MONOTONIC,&ts); v=ts.tv_sec*1000000000ull+ts.tv_nsec;}
 return v;}
static void chain(long n){ long x=1; for(long i=0;i<n;i++){ asm volatile("add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0":"+r"(x)); } asm volatile(""::"r"(x)); }
int main(int c,char**v){int w=atoi(v[1]);
 for(int r=0;r<2;r++) for(long n=25000;n<=100000;n*=2){uint64_t a=rd(w); chain(n); uint64_t b=rd(w);
  printf("timer%d n=%ld (4n dep adds=%ld) delta=%llu\n",w,n,4*n,(unsigned long long)(b-a));}
 return 0;}
