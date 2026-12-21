#include <pthread.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>
static inline uint64_t rdcycle(void){uint64_t v;__asm__ volatile("rdcycle %0":"=r"(v));return v;}
static inline uint64_t rdinstret(void){uint64_t v;__asm__ volatile("rdinstret %0":"=r"(v));return v;}
static inline uint64_t rdtime(void){uint64_t v;__asm__ volatile("rdtime %0":"=r"(v));return v;}
static void *worker(void *p){volatile long s=0;for(long i=0;i<100000;i++)s+=i;*(long*)p=s;return 0;}
int main(int argc,char**argv){
  long n = argc>1 ? atol(argv[1]) : 1000000;
  struct timespec a,b; clock_gettime(CLOCK_MONOTONIC,&a);
  uint64_t c0=rdcycle(), i0=rdinstret(), t0=rdtime();
  volatile long s=0; for(long i=0;i<n;i++) s+=i;
  uint64_t c1=rdcycle(), i1=rdinstret(), t1=rdtime();
  clock_gettime(CLOCK_MONOTONIC,&b);
  printf("loop n=%ld cycles=%llu instret=%llu time=%llu ns=%lld\n",n,(unsigned long long)(c1-c0),(unsigned long long)(i1-i0),(unsigned long long)(t1-t0),(long long)((b.tv_sec-a.tv_sec)*1000000000LL+(b.tv_nsec-a.tv_nsec)));
  pthread_t th; long r=0; int e=pthread_create(&th,0,worker,&r); if(!e) pthread_join(th,0);
  printf("pthread_create=%d result=%ld\n",e,r);
  return 0;
}
