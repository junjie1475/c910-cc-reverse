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
#define N 65536
static unsigned char A[N+64], B[N+64];
#define LOOPHEAD "li t2,1\n .p2align 6\n1:\n lbu t0,0(%[a])\n lbu t1,0(%[b])\n"
#define LOOPTAIL " beqz t1,3f\n addi %[acc],%[acc],3\n3:\n addi %[a],%[a],1\n addi %[b],%[b],1\n addi %[n],%[n],-1\n bnez %[n],1b\n"
#define OPS : [a]"+r"(a),[b]"+r"(b),[n]"+r"(n),[acc]"+r"(acc) :: "t0","t1","t2","t3","t4","t5","t6","memory"
#define KERNEL(name, BODY) static long __attribute__((noinline)) name(const unsigned char*a,const unsigned char*b,long n){ long acc=0; asm volatile(LOOPHEAD BODY LOOPTAIL OPS); return acc; }
/* base: A conditional branch skipping an instruction (replication of hist1 K0) */
KERNEL(kbase, " beqz t0,2f\n addi %[acc],%[acc],1\n2:\n")
/* A conditional branch whose taken target == fall-through address: fetch path identical, only direction differs */
KERNEL(knext, " beqz t0,2f\n2:\n")
/* no A branch at all: B has nothing to correlate with except data -> control */
KERNEL(knone, " add %[acc],%[acc],t0\n")
/* indirect jump selects path X or Y by t0 (branchless select); each path has one always-taken conditional branch at a distinct PC, then a jal to the join. Conditional outcomes are identical on both paths; only PCs/targets differ. */
KERNEL(kpathc,
 " lla t4,10f\n lla t5,20f\n neg t6,t0\n xor t3,t4,t5\n and t3,t3,t6\n xor t3,t3,t5\n jr t3\n"
 " .p2align 4\n10:\n bnez t2,11f\n nop\n11:\n j 30f\n"
 " .p2align 4\n20:\n bnez t2,21f\n nop\n21:\n j 30f\n"
 " .p2align 4\n30:\n")
/* same, but no conditional branch on either path: only indirect target + jal PCs differ */
KERNEL(kpathu,
 " lla t4,10f\n lla t5,20f\n neg t6,t0\n xor t3,t4,t5\n and t3,t3,t6\n xor t3,t3,t5\n jr t3\n"
 " .p2align 4\n10:\n nop\n j 30f\n"
 " .p2align 4\n20:\n nop\n j 30f\n"
 " .p2align 4\n30:\n")
/* indirect select, but only the indirect target differs, then both paths fall straight into the join (no jal on path Y) */
KERNEL(kpathi,
 " lla t4,10f\n lla t5,20f\n neg t6,t0\n xor t3,t4,t5\n and t3,t3,t6\n xor t3,t3,t5\n jr t3\n"
 " .p2align 4\n10:\n nop\n nop\n nop\n nop\n20:\n nop\n")
/* control for indirect kernels: same code but jr always to path Y regardless of t0 */
KERNEL(kpathc_const,
 " lla t4,20f\n lla t5,20f\n neg t6,t0\n xor t3,t4,t5\n and t3,t3,t6\n xor t3,t3,t5\n jr t3\n"
 " .p2align 4\n10:\n bnez t2,11f\n nop\n11:\n j 30f\n"
 " .p2align 4\n20:\n bnez t2,21f\n nop\n21:\n j 30f\n"
 " .p2align 4\n30:\n")

typedef long (*kfn)(const unsigned char*,const unsigned char*,long);
static int pfd[2]; static int have_perf=0;
static double nsnow(void){ struct timespec t; clock_gettime(CLOCK_MONOTONIC_RAW,&t); return t.tv_sec*1e9+t.tv_nsec; }
static uint64_t rng=88172645463325252ull;
static unsigned rbit(void){ rng^=rng<<13; rng^=rng>>7; rng^=rng<<17; return (rng>>33)&1; }
volatile long sink;
static int cmpd(const void*a,const void*b){ double x=*(double*)a,y=*(double*)b; return x<y?-1:x>y; }
static void measure(kfn f,int passes,double out[3]){
  enum{R=7}; double c[R],bm[R],ns[R];
  sink+=f(A,B,N);
  for(int r=0;r<R;r++){
    ioctl(pfd[0],PERF_EVENT_IOC_RESET,PERF_IOC_FLAG_GROUP); ioctl(pfd[0],PERF_EVENT_IOC_ENABLE,PERF_IOC_FLAG_GROUP);
    double t0=nsnow(); for(int p=0;p<passes;p++) sink+=f(A,B,N); double t1=nsnow();
    ioctl(pfd[0],PERF_EVENT_IOC_DISABLE,PERF_IOC_FLAG_GROUP);
    uint64_t buf[4]={0}; if(read(pfd[0],buf,sizeof buf)<0) buf[1]=buf[2]=0;
    double it=(double)passes*N; c[r]=buf[1]/it; bm[r]=buf[2]/it; ns[r]=(t1-t0)/it;
  }
  qsort(c,R,8,cmpd); qsort(bm,R,8,cmpd); qsort(ns,R,8,cmpd);
  out[0]=c[R/2]; out[1]=bm[R/2]; out[2]=ns[R/2];
  printf("   bmiss min..max %.4f..%.4f |", bm[0], bm[R-1]);
}
int main(int argc,char**argv){
  if(argc>1) rng ^= strtoull(argv[1],0,0)*0x9E3779B97F4A7C15ull;
  struct perf_event_attr pe; memset(&pe,0,sizeof pe); pe.size=sizeof pe; pe.type=PERF_TYPE_HARDWARE;
  pe.disabled=1; pe.exclude_kernel=1; pe.exclude_hv=1; pe.read_format=PERF_FORMAT_GROUP;
  pe.config=PERF_COUNT_HW_CPU_CYCLES; pfd[0]=syscall(__NR_perf_event_open,&pe,0,-1,-1,0);
  pe.disabled=0; pe.config=PERF_COUNT_HW_BRANCH_MISSES; pfd[1]=syscall(__NR_perf_event_open,&pe,0,-1,pfd[0],0);
  have_perf = pfd[0]>=0 && pfd[1]>=0; printf("# perf: %d\n",have_perf); if(!have_perf) return 1;
  static unsigned char RA[N+64],RB[N+64]; for(int i=0;i<N+64;i++){RA[i]=rbit();RB[i]=rbit();}
  struct { const char*n; kfn f; } K[]={{"base",kbase},{"next",knext},{"none",knone},{"pathc",kpathc},{"pathu",kpathu},{"pathi",kpathi},{"pathc_const",kpathc_const}};
  const char*vn[]={"const","indep","same","inv"};
  printf("# per-iteration medians of 7 runs x 16 passes x 65536 iters: perf cycles, perf branch-misses, ns\n");
  for(unsigned k=0;k<sizeof K/sizeof K[0];k++){
    double r[4][3];
    for(int v=0;v<4;v++){
      memcpy(A,RA,sizeof A);
      for(int i=0;i<N+64;i++) B[i]= v==0?0 : v==1?RB[i] : v==2?RA[i] : !RA[i];
      printf("%-12s %-6s",K[k].n,vn[v]); measure(K[k].f,16,r[v]);
      printf(" cyc %8.3f bmiss %7.4f ns %7.3f\n",r[v][0],r[v][1],r[v][2]);
    }
    printf("%-12s SUMMARY extra B-misses vs const: indep=%.4f same=%.4f inv=%.4f\n",K[k].n,r[1][1]-r[0][1],r[2][1]-r[0][1],r[3][1]-r[0][1]);
    fflush(stdout);
  }
  return 0;
}
