#include <stdio.h>
#include <stdint.h>
#include <time.h>
static inline uint64_t cyc(void){uint64_t x; asm volatile("rdcycle %0":"=r"(x)); return x;}
static inline uint64_t ins(void){uint64_t x; asm volatile("rdinstret %0":"=r"(x)); return x;}
static inline uint64_t tim(void){uint64_t x; asm volatile("rdtime %0":"=r"(x)); return x;}
int main(void){
  for (long n=1000;n<=100000;n*=10){
    struct timespec a,b; clock_gettime(CLOCK_MONOTONIC,&a);
    uint64_t c0=cyc(), i0=ins(), t0=tim();
    long x=0; for(long k=0;k<n;k++){ asm volatile("add %0,%0,%1":"+r"(x):"r"(k)); }
    uint64_t c1=cyc(), i1=ins(), t1=tim();
    clock_gettime(CLOCK_MONOTONIC,&b);
    printf("n=%ld cyc=%lu instret=%lu time=%lu ns=%ld\n", n, c1-c0, i1-i0, t1-t0,
      (b.tv_sec-a.tv_sec)*1000000000L+(b.tv_nsec-a.tv_nsec));
  }
  return 0;
}
