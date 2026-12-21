#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
#include <unistd.h>
#include <pthread.h>
#include <sys/syscall.h>
typedef uint64_t u64;
#define CSRR(num) ({ u64 _v; __asm__ volatile("csrr %0, " #num : "=r"(_v) :: "memory"); _v; })
static inline u64 rcyc(void){ return CSRR(0xC00); }
static inline u64 rtim(void){ return CSRR(0xC01); }
static inline u64 rins(void){ return CSRR(0xC02); }
static void __attribute__((noinline)) addchain(long n){
  long x=1; if(n<=0) return;
  __asm__ volatile("1:\n add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n"
   " add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n addi %1,%1,-1\n bnez %1,1b\n" : "+r"(x), "+r"(n));
}
static long long tsns(struct timespec t){ return (long long)t.tv_sec*1000000000LL + t.tv_nsec; }
static long long gcdll(long long a,long long b){ if(a<0)a=-a; if(b<0)b=-b; while(b){long long t=a%b;a=b;b=t;} return a; }

/* 1: clock_gettime granularity with variable spin */
static void t_gran(void){
  long long g=0; int hist[64]={0}; long long mod0=-1; int modvar=0;
  for(int rep=0; rep<4; rep++) for(int n=0;n<200;n++){
    struct timespec a,b; clock_gettime(CLOCK_MONOTONIC,&a); addchain(n); clock_gettime(CLOCK_MONOTONIC,&b);
    long long d=tsns(b)-tsns(a); g=gcdll(g,d); long long q=d/128; if(q<63) hist[q]++; else hist[63]++;
    long long m = tsns(a)%128; if(mod0<0) mod0=m; else if(m!=mod0) modvar++;
  }
  printf("[gran] gcd of 800 MONOTONIC deltas = %lld ns; abs_ns mod128 first=%lld, #differing=%d\n", g, mod0, modvar);
  printf("[gran] hist delta/128:"); for(int i=0;i<64;i++) if(hist[i]) printf(" %d:%d", i, hist[i]); printf("\n");
  /* delta vs spin (8 cycles per n): show a few */
  for(int n=0;n<=192;n+=16){ struct timespec a,b; u64 c0,c1; clock_gettime(CLOCK_MONOTONIC,&a); c0=rcyc(); addchain(n); c1=rcyc(); clock_gettime(CLOCK_MONOTONIC,&b);
    printf("[gran] n=%d cyc=%llu dns=%lld\n", n,(unsigned long long)(c1-c0), tsns(b)-tsns(a)); }
  /* realtime too */
  g=0; for(int n=0;n<300;n++){ struct timespec a,b; clock_gettime(CLOCK_REALTIME,&a); addchain(n); clock_gettime(CLOCK_REALTIME,&b); g=gcdll(g,tsns(b)-tsns(a)); }
  printf("[gran] gcd REALTIME deltas = %lld ns\n", g);
  g=0; for(int n=0;n<300;n++){ struct timespec a,b; clock_gettime(CLOCK_PROCESS_CPUTIME_ID,&a); addchain(n); clock_gettime(CLOCK_PROCESS_CPUTIME_ID,&b); g=gcdll(g,tsns(b)-tsns(a)); }
  printf("[gran] gcd PROCESS_CPUTIME deltas = %lld ns\n", g);
  /* cost of a clock_gettime call, in cycles and instret */
  for(int r=0;r<3;r++){ struct timespec a; u64 c0=rcyc(), i0=rins(); for(int k=0;k<100;k++) clock_gettime(CLOCK_MONOTONIC,&a); u64 c1=rcyc(), i1=rins();
    printf("[gran] 100x clock_gettime: cyc=%llu inst=%llu\n",(unsigned long long)(c1-c0),(unsigned long long)(i1-i0)); }
  for(int r=0;r<3;r++){ u64 c0=rcyc(), i0=rins(), t0=rtim(); for(int k=0;k<100;k++) syscall(SYS_getpid); u64 c1=rcyc(), i1=rins(), t1=rtim();
    printf("[gran] 100x getpid: cyc=%llu inst=%llu time=%llu\n",(unsigned long long)(c1-c0),(unsigned long long)(i1-i0),(unsigned long long)(t1-t0)); }
}
/* 2: all clocks in one burst */
static void t_burst(void){
  clockid_t ids[]={CLOCK_REALTIME,CLOCK_MONOTONIC,CLOCK_MONOTONIC_RAW,CLOCK_PROCESS_CPUTIME_ID,CLOCK_THREAD_CPUTIME_ID,CLOCK_BOOTTIME,CLOCK_REALTIME_COARSE,CLOCK_MONOTONIC_COARSE};
  const char *nm[]={"RT","MONO","RAW","PCPU","TCPU","BOOT","RTC","MONC"};
  for(int r=0;r<3;r++){ struct timespec t[8]; u64 c=rcyc(), tm=rtim(); for(int i=0;i<8;i++) clock_gettime(ids[i],&t[i]);
    printf("[burst] cyc=%llu time=%llu", (unsigned long long)c,(unsigned long long)tm); for(int i=0;i<8;i++) printf(" %s=%lld", nm[i], tsns(t[i])); printf("\n"); addchain(100000); }
  /* invalid clock id: expect EINVAL */
  struct timespec t; int rc=clock_gettime((clockid_t)99,&t); printf("[burst] clock_gettime(99) rc=%d\n", rc);
}
/* 3: cycles per time tick, via edges */
static void t_edges(void){
  u64 ce[12], te[12];
  u64 t=rtim(); while(rtim()==t); /* align */
  for(int i=0;i<12;i++){ u64 t0=rtim(); u64 t1; while((t1=rtim())==t0); ce[i]=rcyc(); te[i]=t1; }
  printf("[edges] cyc between consecutive time edges:"); for(int i=1;i<12;i++) printf(" %llu/%llu",(unsigned long long)(ce[i]-ce[i-1]),(unsigned long long)(te[i]-te[i-1])); printf("\n");
  u64 c0=rcyc(), t0=rtim(); addchain(2000000); u64 c1=rcyc(), t1=rtim();
  printf("[edges] long: cyc=%llu time=%llu ratio=%.4f\n",(unsigned long long)(c1-c0),(unsigned long long)(t1-t0),(double)(c1-c0)/(t1-t0));
  printf("[edges] abs: cyc=%llu time=%llu abs_ratio=%.4f\n",(unsigned long long)c1,(unsigned long long)t1,(double)c1/t1);
}
/* 4: b2b rdcycle with prefaulted array (control for 124-cycle spikes) */
static u64 arr[256];
static void t_b2b(void){
  for(int pass=0;pass<3;pass++){
    if(pass==1) memset(arr,0,sizeof arr);
    u64 *v = pass==2 ? arr : arr; /* pass0: cold static array (bss), pass1/2: warmed */
    for(int i=0;i<64;i++) v[i]=rcyc();
    printf("[b2b pass%d] cyc deltas:", pass); for(int i=1;i<64;i++) printf(" %llu",(unsigned long long)(v[i]-v[i-1])); printf("\n");
  }
  /* register-only: two reads back to back */
  for(int r=0;r<5;r++){ u64 a,b,c; __asm__ volatile("csrr %0,0xC00\n csrr %1,0xC00\n csrr %2,0xC00\n":"=r"(a),"=r"(b),"=r"(c)); printf("[b2b reg] %llu %llu\n",(unsigned long long)(b-a),(unsigned long long)(c-b)); }
  for(int r=0;r<5;r++){ u64 a,b,c; __asm__ volatile("csrr %0,0xC02\n csrr %1,0xC02\n csrr %2,0xC02\n":"=r"(a),"=r"(b),"=r"(c)); printf("[b2b reg instret] %llu %llu\n",(unsigned long long)(b-a),(unsigned long long)(c-b)); }
  for(int r=0;r<5;r++){ u64 a,b; __asm__ volatile("csrr %0,0xC00\n nop\n nop\n nop\n nop\n nop\n nop\n nop\n nop\n csrr %1,0xC00\n":"=r"(a),"=r"(b)); printf("[b2b reg 8nop] %llu\n",(unsigned long long)(b-a)); }
}
/* 5: threads */
static volatile int go=0;
static void *thr(void *p){ (void)p; u64 c0=rcyc(), i0=rins(), t0=rtim(); addchain(1000000); u64 c1=rcyc(), i1=rins(), t1=rtim();
  printf("[thr] child: start cyc=%llu inst=%llu time=%llu | d cyc=%llu inst=%llu time=%llu\n",(unsigned long long)c0,(unsigned long long)i0,(unsigned long long)t0,(unsigned long long)(c1-c0),(unsigned long long)(i1-i0),(unsigned long long)(t1-t0)); return 0; }
static void t_thr(void){
  printf("[thr] nprocs_onln=%ld\n", sysconf(_SC_NPROCESSORS_ONLN)); fflush(stdout);
  u64 c0=rcyc(), i0=rins(), t0=rtim(); struct timespec p0,a0; clock_gettime(CLOCK_PROCESS_CPUTIME_ID,&p0); clock_gettime(CLOCK_MONOTONIC,&a0);
  printf("[thr] main before: cyc=%llu inst=%llu time=%llu\n",(unsigned long long)c0,(unsigned long long)i0,(unsigned long long)t0); fflush(stdout);
  pthread_t th; int rc=pthread_create(&th,0,thr,0); printf("[thr] create rc=%d\n",rc); fflush(stdout);
  pthread_join(th,0);
  u64 c1=rcyc(), i1=rins(), t1=rtim(); struct timespec p1,a1; clock_gettime(CLOCK_PROCESS_CPUTIME_ID,&p1); clock_gettime(CLOCK_MONOTONIC,&a1);
  printf("[thr] main after join: d cyc=%llu inst=%llu time=%llu pcpu_ns=%lld mono_ns=%lld\n",(unsigned long long)(c1-c0),(unsigned long long)(i1-i0),(unsigned long long)(t1-t0), tsns(p1)-tsns(p0), tsns(a1)-tsns(a0));
}
static void t_nanosleep(void){
  struct timespec a,b,s={0,1000000}; u64 c0=rcyc(); clock_gettime(CLOCK_MONOTONIC,&a); printf("[sleep] calling SYS_nanosleep\n"); fflush(stdout);
  long rc=syscall(SYS_nanosleep,&s,0); clock_gettime(CLOCK_MONOTONIC,&b); u64 c1=rcyc();
  printf("[sleep] rc=%ld dns=%lld dcyc=%llu\n", rc, tsns(b)-tsns(a),(unsigned long long)(c1-c0));
}
int main(int argc,char**argv){
  setvbuf(stdout,0,_IOLBF,0);
  const char *m=argc>1?argv[1]:"gran";
  if(!strcmp(m,"gran")) t_gran(); else if(!strcmp(m,"burst")) t_burst(); else if(!strcmp(m,"edges")) t_edges();
  else if(!strcmp(m,"b2b")) t_b2b(); else if(!strcmp(m,"thr")) t_thr(); else if(!strcmp(m,"sleep")) t_nanosleep();
  printf("DONE %s\n",m); fflush(stdout); return 0;
}
