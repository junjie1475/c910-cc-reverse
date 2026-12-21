#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
#include <sys/time.h>
#include <unistd.h>
#include <sys/syscall.h>

typedef uint64_t u64;
#define CSRR(num) ({ u64 _v; __asm__ volatile("csrr %0, " #num : "=r"(_v) :: "memory"); _v; })
static inline u64 rcyc(void){ return CSRR(0xC00); }
static inline u64 rtim(void){ return CSRR(0xC01); }
static inline u64 rins(void){ return CSRR(0xC02); }

/* loop: n iterations of 8 dependent adds + addi + bnez = 10 insts/iter */
static void __attribute__((noinline)) addchain(long n){
  long x=1;
  __asm__ volatile(
   "1:\n add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n"
   " add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n"
   " addi %1,%1,-1\n bnez %1,1b\n" : "+r"(x), "+r"(n));
}
/* n iterations of 4 dependent divs + addi + bnez = 6 insts/iter */
static void __attribute__((noinline)) divchain(long n){
  long x=-1, d=3;
  __asm__ volatile(
   "1:\n div %0,%0,%2\n div %0,%0,%2\n div %0,%0,%2\n div %0,%0,%2\n"
   " addi %1,%1,-1\n bnez %1,1b\n" : "+r"(x), "+r"(n) : "r"(d));
}

static void flush(void){ fflush(stdout); }

static void test_one(const char *name, int which){
  u64 v[64];
  printf("[%s] about to read\n", name); flush();
  for(int i=0;i<64;i++){
    if(which==0) v[i]=rcyc(); else if(which==1) v[i]=rtim(); else v[i]=rins();
  }
  printf("[%s] first=%llu last=%llu\n", name,(unsigned long long)v[0],(unsigned long long)v[63]);
  printf("[%s] deltas:", name);
  int nonmono=0, zero=0;
  for(int i=1;i<64;i++){ long long d=(long long)(v[i]-v[i-1]); printf(" %lld", d); if(d<0) nonmono++; if(d==0) zero++; }
  printf("\n[%s] nonmono=%d zerodeltas=%d\n", name, nonmono, zero);
  /* long monotonic scan */
  u64 prev = which==0?rcyc():which==1?rtim():rins(); long nm=0, nz=0; u64 mind=~0ULL, maxd=0;
  for(int i=0;i<200000;i++){
    u64 c = which==0?rcyc():which==1?rtim():rins();
    if(c<prev) nm++; else { u64 d=c-prev; if(d==0) nz++; if(d<mind) mind=d; if(d>maxd) maxd=d; }
    prev=c;
  }
  printf("[%s] scan200k: nonmono=%ld zero=%ld mindelta=%llu maxdelta=%llu\n", name, nm, nz,(unsigned long long)mind,(unsigned long long)maxd);
  /* vs workloads */
  long ns[]={1000,10000,100000,1000000};
  for(int r=0;r<2;r++) for(int k=0;k<4;k++){
    u64 a = which==0?rcyc():which==1?rtim():rins();
    addchain(ns[k]);
    u64 b = which==0?rcyc():which==1?rtim():rins();
    printf("[%s] rep%d addchain n=%ld (insts~%ld) delta=%llu\n", name, r, ns[k], ns[k]*10,(unsigned long long)(b-a));
  }
  for(int r=0;r<2;r++) for(int k=0;k<3;k++){
    u64 a = which==0?rcyc():which==1?rtim():rins();
    divchain(ns[k]);
    u64 b = which==0?rcyc():which==1?rtim():rins();
    printf("[%s] rep%d divchain n=%ld (insts~%ld) delta=%llu\n", name, r, ns[k], ns[k]*6,(unsigned long long)(b-a));
  }
  flush();
}

#define HPMCASE(i) case i: return CSRR(0xC00+i);
static u64 rhpm(int i){
  switch(i){
  case 3: return CSRR(0xC03); case 4: return CSRR(0xC04); case 5: return CSRR(0xC05);
  case 6: return CSRR(0xC06); case 7: return CSRR(0xC07); case 8: return CSRR(0xC08);
  case 9: return CSRR(0xC09); case 10: return CSRR(0xC0A); case 11: return CSRR(0xC0B);
  case 12: return CSRR(0xC0C); case 13: return CSRR(0xC0D); case 14: return CSRR(0xC0E);
  case 15: return CSRR(0xC0F); case 16: return CSRR(0xC10); case 17: return CSRR(0xC11);
  case 18: return CSRR(0xC12); case 19: return CSRR(0xC13); case 20: return CSRR(0xC14);
  case 21: return CSRR(0xC15); case 22: return CSRR(0xC16); case 23: return CSRR(0xC17);
  case 24: return CSRR(0xC18); case 25: return CSRR(0xC19); case 26: return CSRR(0xC1A);
  case 27: return CSRR(0xC1B); case 28: return CSRR(0xC1C); case 29: return CSRR(0xC1D);
  case 30: return CSRR(0xC1E); case 31: return CSRR(0xC1F);
  }
  return 0;
}
static void test_hpm(int lo, int hi){
  for(int i=lo;i<=hi;i++){
    printf("[hpm%d] about to read\n", i); flush();
    u64 a=rhpm(i); addchain(10000); u64 b=rhpm(i); divchain(1000); u64 c=rhpm(i);
    printf("[hpm%d] v0=%llu after_add100k=%llu after_div6k=%llu d1=%lld d2=%lld\n", i,
      (unsigned long long)a,(unsigned long long)b,(unsigned long long)c,(long long)(b-a),(long long)(c-b)); flush();
  }
}

static double ts2ns(struct timespec t){ return t.tv_sec*1e9 + t.tv_nsec; }
static void test_clk(void){
  struct { clockid_t id; const char *n; } cl[] = {
    {CLOCK_REALTIME,"REALTIME"},{CLOCK_MONOTONIC,"MONOTONIC"},{CLOCK_MONOTONIC_RAW,"MONOTONIC_RAW"},
    {CLOCK_PROCESS_CPUTIME_ID,"PROCESS_CPUTIME"},{CLOCK_THREAD_CPUTIME_ID,"THREAD_CPUTIME"},
    {CLOCK_BOOTTIME,"BOOTTIME"},{CLOCK_REALTIME_COARSE,"REALTIME_COARSE"},{CLOCK_MONOTONIC_COARSE,"MONOTONIC_COARSE"} };
  for(unsigned c=0;c<sizeof cl/sizeof cl[0];c++){
    struct timespec r={0,0}, t[32]; int rr = clock_getres(cl[c].id,&r);
    int rc = clock_gettime(cl[c].id,&t[0]);
    printf("[clk %s] getres rc=%d res=%ld.%09ld gettime rc=%d val=%ld.%09ld\n", cl[c].n, rr,(long)r.tv_sec,r.tv_nsec, rc,(long)t[0].tv_sec,t[0].tv_nsec);
    if(rc) { flush(); continue; }
    for(int i=1;i<32;i++) clock_gettime(cl[c].id,&t[i]);
    printf("[clk %s] b2b deltas ns:", cl[c].n);
    for(int i=1;i<32;i++) printf(" %.0f", ts2ns(t[i])-ts2ns(t[i-1]));
    printf("\n");
    long nm=0,nz=0; double mind=1e30,maxd=0; struct timespec p,q; clock_gettime(cl[c].id,&p);
    for(int i=0;i<5000;i++){ clock_gettime(cl[c].id,&q); double d=ts2ns(q)-ts2ns(p); if(d<0)nm++; else { if(d==0)nz++; if(d<mind)mind=d; if(d>maxd)maxd=d;} p=q; }
    printf("[clk %s] scan5k: nonmono=%ld zero=%ld min=%.0f max=%.0f\n", cl[c].n,nm,nz,mind,maxd);
    long ns[]={1000,10000,100000,1000000};
    for(int k=0;k<4;k++){ struct timespec a,b; u64 ia=0; clock_gettime(cl[c].id,&a); addchain(ns[k]); clock_gettime(cl[c].id,&b);
      printf("[clk %s] addchain n=%ld dns=%.0f\n", cl[c].n, ns[k], ts2ns(b)-ts2ns(a)); (void)ia; }
    for(int k=0;k<3;k++){ struct timespec a,b; clock_gettime(cl[c].id,&a); divchain(ns[k]); clock_gettime(cl[c].id,&b);
      printf("[clk %s] divchain n=%ld dns=%.0f\n", cl[c].n, ns[k], ts2ns(b)-ts2ns(a)); }
    flush();
  }
  struct timeval tv0,tv1; gettimeofday(&tv0,0); addchain(1000000); gettimeofday(&tv1,0);
  printf("[gtod] t0=%ld.%06ld addchain1e6 dus=%ld\n",(long)tv0.tv_sec,(long)tv0.tv_usec,(tv1.tv_sec-tv0.tv_sec)*1000000L+(tv1.tv_usec-tv0.tv_usec));
  time_t tt=time(0); printf("[time] time()=%ld\n",(long)tt);
  /* raw syscall too, to bypass any vdso */
  struct timespec s; long rc=syscall(SYS_clock_gettime, CLOCK_MONOTONIC, &s);
  printf("[rawsys] rc=%ld mono=%ld.%09ld\n", rc,(long)s.tv_sec,s.tv_nsec);
  flush();
}

/* cross-calibration: all three CSRs + clock_gettime around the same region */
static void test_x(void){
  long ns[]={10000,100000,1000000};
  for(int r=0;r<3;r++){
    for(int k=0;k<3;k++){
      struct timespec ta,tb;
      clock_gettime(CLOCK_MONOTONIC,&ta); u64 c0=rcyc(), t0=rtim(), i0=rins();
      addchain(ns[k]);
      u64 c1=rcyc(), t1=rtim(), i1=rins(); clock_gettime(CLOCK_MONOTONIC,&tb);
      printf("[x] rep%d add n=%ld cyc=%llu time=%llu inst=%llu mono_ns=%.0f\n", r, ns[k],
        (unsigned long long)(c1-c0),(unsigned long long)(t1-t0),(unsigned long long)(i1-i0), ts2ns(tb)-ts2ns(ta));
      clock_gettime(CLOCK_MONOTONIC,&ta); c0=rcyc(); t0=rtim(); i0=rins();
      divchain(ns[k]/10);
      c1=rcyc(); t1=rtim(); i1=rins(); clock_gettime(CLOCK_MONOTONIC,&tb);
      printf("[x] rep%d div n=%ld cyc=%llu time=%llu inst=%llu mono_ns=%.0f\n", r, ns[k]/10,
        (unsigned long long)(c1-c0),(unsigned long long)(t1-t0),(unsigned long long)(i1-i0), ts2ns(tb)-ts2ns(ta));
    }
  }
  /* idle-ish: nanosleep in SE mode */
  struct timespec ta,tb,sl={0,1000000}; clock_gettime(CLOCK_MONOTONIC,&ta); u64 c0=rcyc(),t0=rtim();
  int rc=nanosleep(&sl,0);
  u64 c1=rcyc(),t1=rtim(); clock_gettime(CLOCK_MONOTONIC,&tb);
  printf("[x] nanosleep1ms rc=%d cyc=%llu time=%llu mono_ns=%.0f\n", rc,(unsigned long long)(c1-c0),(unsigned long long)(t1-t0), ts2ns(tb)-ts2ns(ta));
  flush();
}

int main(int argc, char **argv){
  setvbuf(stdout,0,_IOLBF,0);
  const char *m = argc>1?argv[1]:"cyc";
  if(!strcmp(m,"cyc")) test_one("cycle",0);
  else if(!strcmp(m,"tim")) test_one("time",1);
  else if(!strcmp(m,"ins")) test_one("instret",2);
  else if(!strcmp(m,"hpm")) test_hpm(atoi(argv[2]), atoi(argv[3]));
  else if(!strcmp(m,"clk")) test_clk();
  else if(!strcmp(m,"x")) test_x();
  else if(!strcmp(m,"ctl_mcycle")){ printf("[ctl] reading mcycle (M-mode CSR) from U-mode\n"); flush(); u64 v=CSRR(0xB00); printf("[ctl] mcycle=%llu (no trap!)\n",(unsigned long long)v); }
  else if(!strcmp(m,"ctl_none")){ printf("[ctl] no CSR access, addchain 1e5\n"); addchain(100000); }
  printf("DONE %s\n", m); flush();
  return 0;
}
