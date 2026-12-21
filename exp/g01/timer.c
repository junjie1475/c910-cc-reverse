#include <stdio.h>
#include <stdint.h>
#include <time.h>
#include <sched.h>
static inline uint64_t rdcyc(void){uint64_t x; asm volatile("rdcycle %0":"=r"(x)); return x;}
static inline uint64_t rdtim(void){uint64_t x; asm volatile("rdtime %0":"=r"(x)); return x;}
static inline uint64_t rdins(void){uint64_t x; asm volatile("rdinstret %0":"=r"(x)); return x;}
static uint64_t ns(void){struct timespec t; clock_gettime(CLOCK_MONOTONIC,&t); return t.tv_sec*1000000000ull+t.tv_nsec;}
volatile long sink;
int main(void){
  for(int rep=0;rep<3;rep++){
    uint64_t c0=rdcyc(),t0=rdtim(),i0=rdins(),n0=ns();
    long s=0; for(long i=0;i<100000;i++){ s+=i*i; asm volatile(""::"r"(s)); } sink=s;
    uint64_t c1=rdcyc(),t1=rdtim(),i1=rdins(),n1=ns();
    printf("loop100k: dcyc=%llu dtime=%llu dinst=%llu dns=%llu\n",(unsigned long long)(c1-c0),(unsigned long long)(t1-t0),(unsigned long long)(i1-i0),(unsigned long long)(n1-n0));
    struct timespec req={0,10000000};
    c0=rdcyc();t0=rdtim();i0=rdins();n0=ns();
    int r=nanosleep(&req,0);
    c1=rdcyc();t1=rdtim();i1=rdins();n1=ns();
    printf("nanosleep10ms(r=%d): dcyc=%llu dtime=%llu dinst=%llu dns=%llu\n",r,(unsigned long long)(c1-c0),(unsigned long long)(t1-t0),(unsigned long long)(i1-i0),(unsigned long long)(n1-n0));
    c0=rdcyc();n0=ns(); sched_yield(); c1=rdcyc();n1=ns();
    printf("sched_yield: dcyc=%llu dns=%llu\n",(unsigned long long)(c1-c0),(unsigned long long)(n1-n0));
  }
  return 0;
}
