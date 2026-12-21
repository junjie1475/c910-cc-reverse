#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
#include <unistd.h>
#include <sys/syscall.h>
#include <sys/ioctl.h>
#include <linux/perf_event.h>
#include <signal.h>
#include <setjmp.h>
static int no_csr=0; static sigjmp_buf jb; static void onill(int s){(void)s; siglongjmp(jb,1);}

#define N 65536
static unsigned char A[N+64], B[N+64];

/* Kernel: per iteration load a[i], b[i]; branch A on a; K filler branches; branch B on b. */
#define STR_(x) #x
#define STR(x) STR_(x)
#define FILL_T(K)  ".rept " STR(K) "\n bnez t2,4f\n addi t3,t3,1\n4:\n .endr\n"
#define FILL_N(K)  ".rept " STR(K) "\n beqz t2,4f\n addi t3,t3,1\n4:\n .endr\n"
#define KERNEL(name, FILL) \
static long __attribute__((noinline,aligned(64))) name(const unsigned char*a,const unsigned char*b,long n){ long acc=0; \
 asm volatile( "li t2,1\n li t3,0\n .p2align 6\n" \
 "1:\n lbu t0,0(%[a])\n lbu t1,0(%[b])\n" \
 " beqz t0,2f\n addi %[acc],%[acc],1\n2:\n" \
 FILL \
 " beqz t1,3f\n addi %[acc],%[acc],3\n3:\n" \
 " addi %[a],%[a],1\n addi %[b],%[b],1\n addi %[n],%[n],-1\n bnez %[n],1b\n add %[acc],%[acc],t3\n" \
 : [a]"+r"(a),[b]"+r"(b),[n]"+r"(n),[acc]"+r"(acc) :: "t0","t1","t2","t3","memory"); return acc;}

KERNEL(k0, "")
KERNEL(kT1, FILL_T(1)) KERNEL(kT2, FILL_T(2)) KERNEL(kT4, FILL_T(4)) KERNEL(kT8, FILL_T(8))
KERNEL(kT16, FILL_T(16)) KERNEL(kT32, FILL_T(32)) KERNEL(kT64, FILL_T(64)) KERNEL(kT128, FILL_T(128)) KERNEL(kT256, FILL_T(256))
KERNEL(kN1, FILL_N(1)) KERNEL(kN2, FILL_N(2)) KERNEL(kN4, FILL_N(4)) KERNEL(kN8, FILL_N(8))
KERNEL(kN16, FILL_N(16)) KERNEL(kN32, FILL_N(32)) KERNEL(kN64, FILL_N(64)) KERNEL(kN128, FILL_N(128)) KERNEL(kN256, FILL_N(256))

typedef long (*kfn)(const unsigned char*,const unsigned char*,long);
struct kd { const char*name; kfn f; int k; };
static struct kd KS[] = {
 {"K0",k0,0},
 {"T1",kT1,1},{"T2",kT2,2},{"T4",kT4,4},{"T8",kT8,8},{"T16",kT16,16},{"T32",kT32,32},{"T64",kT64,64},{"T128",kT128,128},{"T256",kT256,256},
 {"N1",kN1,1},{"N2",kN2,2},{"N4",kN4,4},{"N8",kN8,8},{"N16",kN16,16},{"N32",kN32,32},{"N64",kN64,64},{"N128",kN128,128},{"N256",kN256,256},
};

static int pfd[3]; static int have_perf=0;
static int popen_ev(uint32_t type, uint64_t cfg, int grp){
  struct perf_event_attr pe; memset(&pe,0,sizeof pe); pe.size=sizeof pe; pe.type=type; pe.config=cfg;
  pe.disabled=(grp==-1); pe.exclude_kernel=1; pe.exclude_hv=1;
  return syscall(__NR_perf_event_open,&pe,0,-1,grp,0);
}
static uint64_t rdcyc(void){ uint64_t c; if(no_csr) return 0; asm volatile("rdcycle %0":"=r"(c)); return c; }
static uint64_t rdins(void){ uint64_t c; if(no_csr) return 0; asm volatile("rdinstret %0":"=r"(c)); return c; }
static double nsnow(void){ struct timespec t; clock_gettime(CLOCK_MONOTONIC_RAW,&t); return t.tv_sec*1e9+t.tv_nsec; }

static uint64_t rng=88172645463325252ull;
static unsigned rbit(void){ rng^=rng<<13; rng^=rng>>7; rng^=rng<<17; return (rng>>33)&1; }

volatile long sink;
/* returns per-iteration: cycles, instr, branch-misses (or -1) ; median of reps */
static int cmpd(const void*a,const void*b){ double x=*(double*)a,y=*(double*)b; return x<y?-1:x>y; }
static void measure(kfn f, int passes, double out[4]){
  enum{R=5}; double c[R],in[R],bm[R],ns[R];
  sink+=f(A,B,N); /* warm */
  for(int r=0;r<R;r++){
    uint64_t v0[4]={0},v1[4]={0};
    if(have_perf){ ioctl(pfd[0],PERF_EVENT_IOC_RESET,PERF_IOC_FLAG_GROUP); ioctl(pfd[0],PERF_EVENT_IOC_ENABLE,PERF_IOC_FLAG_GROUP);}
    double t0=nsnow(); uint64_t c0=rdcyc(), i0=rdins();
    for(int p=0;p<passes;p++) sink+=f(A,B,N);
    uint64_t c1=rdcyc(), i1=rdins(); double t1=nsnow();
    if(have_perf){ ioctl(pfd[0],PERF_EVENT_IOC_DISABLE,PERF_IOC_FLAG_GROUP);
      uint64_t buf[8]; if(read(pfd[0],buf,sizeof buf)>0){ v1[0]=buf[1]; v1[1]=buf[2]; v1[2]=buf[3]; } }
    double it=(double)passes*N;
    c[r]=(c1-c0)/it; in[r]=(i1-i0)/it; ns[r]=(t1-t0)/it;
    bm[r]= have_perf ? v1[2]/it : -1;
    (void)v0;
  }
  qsort(c,R,sizeof(double),cmpd); qsort(in,R,sizeof(double),cmpd); qsort(bm,R,sizeof(double),cmpd); qsort(ns,R,sizeof(double),cmpd);
  out[0]=c[R/2]; out[1]=in[R/2]; out[2]=bm[R/2]; out[3]=ns[R/2];
}

static void fill_random(unsigned char*x){ for(int i=0;i<N+64;i++) x[i]=rbit(); }

int main(int argc,char**argv){
  signal(SIGILL,onill); if(sigsetjmp(jb,1)==0){ volatile uint64_t x=rdcyc(); x+=rdins(); (void)x; } else no_csr=1;
  signal(SIGILL,SIG_DFL); printf("# rdcycle/rdinstret usable: %s\n", no_csr?"no":"yes");
  if(argc>1) rng ^= strtoull(argv[1],0,0)*0x9E3779B97F4A7C15ull;
  pfd[0]=popen_ev(PERF_TYPE_HARDWARE,PERF_COUNT_HW_CPU_CYCLES,-1);
  if(pfd[0]>=0){ pfd[1]=popen_ev(PERF_TYPE_HARDWARE,PERF_COUNT_HW_INSTRUCTIONS,pfd[0]);
    pfd[2]=popen_ev(PERF_TYPE_HARDWARE,PERF_COUNT_HW_BRANCH_MISSES,pfd[0]);
    if(pfd[1]>=0&&pfd[2]>=0){ struct perf_event_attr dummy; (void)dummy; have_perf=1; } }
  printf("# perf_event group: %s (fds %d %d %d)\n", have_perf?"yes":"no", pfd[0],pfd[1],pfd[2]);
  if(have_perf){ /* need read_format group */ close(pfd[0]); close(pfd[1]); close(pfd[2]);
    struct perf_event_attr pe; memset(&pe,0,sizeof pe); pe.size=sizeof pe; pe.type=PERF_TYPE_HARDWARE; pe.config=PERF_COUNT_HW_CPU_CYCLES;
    pe.disabled=1; pe.exclude_kernel=1; pe.exclude_hv=1; pe.read_format=PERF_FORMAT_GROUP;
    pfd[0]=syscall(__NR_perf_event_open,&pe,0,-1,-1,0);
    pe.disabled=0; pe.config=PERF_COUNT_HW_INSTRUCTIONS; pfd[1]=syscall(__NR_perf_event_open,&pe,0,-1,pfd[0],0);
    pe.config=PERF_COUNT_HW_BRANCH_MISSES; pfd[2]=syscall(__NR_perf_event_open,&pe,0,-1,pfd[0],0);
    if(pfd[0]<0||pfd[1]<0||pfd[2]<0){ have_perf=0; printf("# group reopen failed\n"); }
  }
  static unsigned char RA[N+64], RB[N+64];
  fill_random(RA); fill_random(RB);
  double o[4];
  printf("\n# TEST1 correlation: A random; B = {const0, indep random, same as A, inverse A, A of prev iter}; K filler branches (T=taken, N=not-taken) between A and B\n");
  printf("# per-iteration medians of 5: cyc instr bmiss ns. derived mB = estimated B mispredict rate = 0.5*(X-const)/(indep-const) using cycles, and bmiss-based (bm-bm_const)\n");
  printf("%-5s %-6s %9s %9s %9s %9s\n","fill","bdata","cyc","instr","bmiss","ns");
  for(unsigned ki=0;ki<sizeof KS/sizeof KS[0];ki++){
    int passes = KS[ki].k>=64 ? 4 : 16;
    double res[5][4];
    for(int v=0;v<5;v++){
      memcpy(A,RA,sizeof A);
      for(int i=0;i<N+64;i++){
        unsigned char bb;
        switch(v){case 0: bb=0; break; case 1: bb=RB[i]; break; case 2: bb=RA[i]; break; case 3: bb=!RA[i]; break; default: bb= i? RA[i-1] : 0; }
        B[i]=bb;
      }
      measure(KS[ki].f,passes,res[v]);
      static const char*vn[]={"const","indep","same","inv","lag1"};
      printf("%-5s %-6s %9.3f %9.3f %9.4f %9.3f\n",KS[ki].name,vn[v],res[v][0],res[v][1],res[v][2],res[v][3]);
    }
    double d=res[1][0]-res[0][0];
    printf("%-5s SUMMARY cyc-based mB: same=%.3f inv=%.3f lag1=%.3f | bmiss-based (minus const): indep=%.4f same=%.4f inv=%.4f lag1=%.4f\n",KS[ki].name,
      0.5*(res[2][0]-res[0][0])/d,0.5*(res[3][0]-res[0][0])/d,0.5*(res[4][0]-res[0][0])/d,
      res[1][2]-res[0][2],res[2][2]-res[0][2],res[3][2]-res[0][2],res[4][2]-res[0][2]);
    fflush(stdout);
  }
  printf("\n# TEST2 single-branch periodic random pattern: A const 0, K=0, B = random pattern of period P\n");
  printf("%-6s %9s %9s %9s %9s %8s\n","P","cyc","instr","bmiss","ns","mB_cyc");
  memset(A,0,sizeof A);
  double c0[4], ci[4];
  memset(B,0,sizeof B); measure(k0,16,c0);
  fill_random(B); measure(k0,16,ci);
  printf("%-6s %9.3f %9.3f %9.4f %9.3f\n","const",c0[0],c0[1],c0[2],c0[3]);
  printf("%-6s %9.3f %9.3f %9.4f %9.3f\n","rand",ci[0],ci[1],ci[2],ci[3]);
  int Ps[]={2,3,4,5,6,8,10,12,16,20,24,32,48,64,96,128,256,512,1024,2048,4096,8192};
  for(unsigned pi=0;pi<sizeof Ps/sizeof Ps[0];pi++){
    int P=Ps[pi]; unsigned char pat[8192]; int ones;
    do{ ones=0; for(int j=0;j<P;j++){ pat[j]=rbit(); ones+=pat[j]; } } while(P>=2 && (ones==0||ones==P));
    for(int i=0;i<N+64;i++) B[i]=pat[i%P];
    measure(k0,16,o);
    printf("%-6d %9.3f %9.3f %9.4f %9.3f %8.3f\n",P,o[0],o[1],o[2],o[3],0.5*(o[0]-c0[0])/(ci[0]-c0[0]));
    fflush(stdout);
  }
  return 0;
}
