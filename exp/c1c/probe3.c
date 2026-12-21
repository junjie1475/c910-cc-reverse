#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
#include <pthread.h>
typedef uint64_t u64;
#define CSRR(num) ({ u64 _v; __asm__ volatile("csrr %0, " #num : "=r"(_v) :: "memory"); _v; })
static void __attribute__((noinline)) addchain(long n){
  long x=1; if(n<=0) return;
  __asm__ volatile("1:\n add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n"
   " add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n addi %1,%1,-1\n bnez %1,1b\n" : "+r"(x), "+r"(n));
}
static long long tsns(struct timespec t){ return (long long)t.tv_sec*1000000000LL + t.tv_nsec; }
static void *thr(void *p){ (void)p; addchain(1000000); return 0; }
int main(int argc,char**argv){
  setvbuf(stdout,0,_IOLBF,0);
  clockid_t ids[]={CLOCK_REALTIME,CLOCK_MONOTONIC,CLOCK_MONOTONIC_RAW,CLOCK_PROCESS_CPUTIME_ID,CLOCK_THREAD_CPUTIME_ID,CLOCK_BOOTTIME,CLOCK_REALTIME_COARSE,CLOCK_MONOTONIC_COARSE};
  const char *nm[]={"REALTIME","MONOTONIC","MONOTONIC_RAW","PROCESS_CPUTIME","THREAD_CPUTIME","BOOTTIME","REALTIME_COARSE","MONOTONIC_COARSE"};
  if(argc>1 && !strcmp(argv[1],"thr")){
    struct timespec a[8],b[8]; for(int i=0;i<8;i++) clock_gettime(ids[i],&a[i]);
    u64 c0=CSRR(0xC00);
    pthread_t th; pthread_create(&th,0,thr,0); pthread_join(th,0);
    u64 c1=CSRR(0xC00);
    for(int i=0;i<8;i++) clock_gettime(ids[i],&b[i]);
    printf("[thrclk] main blocked in join while child ran 1e6 addchain: main dcyc=%llu\n",(unsigned long long)(c1-c0));
    for(int i=0;i<8;i++) printf("[thrclk] %s d=%lld ns\n", nm[i], tsns(b[i])-tsns(a[i]));
    printf("DONE thr\n"); return 0;
  }
  for(int c=0;c<8;c++){
    long long g=0, mn=1LL<<60, mx=0; long nm0=0, nz=0; struct timespec p,q; clock_gettime(ids[c],&p);
    for(int i=0;i<3000;i++){ clock_gettime(ids[c],&q); long long d=tsns(q)-tsns(p); if(d<0) nm0++; else { if(!d) nz++; if(d<mn) mn=d; if(d>mx) mx=d; }
      long long gg=d; long long a=g<0?-g:g, b=gg<0?-gg:gg; while(b){long long t=a%b;a=b;b=t;} g=a; p=q; if(i%7==0) addchain(i%13); }
    printf("[clk %s] scan3000: nonmono=%ld zero=%ld min=%lld max=%lld gcd=%lld\n", nm[c], nm0, nz, mn, mx, g);
    printf("[clk %s] b2b:", nm[c]); struct timespec t[16]; for(int i=0;i<16;i++) clock_gettime(ids[c],&t[i]); for(int i=1;i<16;i++) printf(" %lld", tsns(t[i])-tsns(t[i-1])); printf("\n");
    long ns[]={1000,10000,100000,1000000};
    for(int k=0;k<4;k++){ struct timespec a,b; u64 c0,c1; clock_gettime(ids[c],&a); c0=CSRR(0xC00); addchain(ns[k]); c1=CSRR(0xC00); clock_gettime(ids[c],&b);
      printf("[clk %s] addchain n=%ld dns=%lld dcyc=%llu\n", nm[c], ns[k], tsns(b)-tsns(a),(unsigned long long)(c1-c0)); }
  }
  printf("DONE clk\n"); return 0;
}
