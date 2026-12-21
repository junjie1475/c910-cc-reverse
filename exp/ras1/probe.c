#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <unistd.h>
#include <sched.h>
#include <signal.h>
#include <setjmp.h>
#include <time.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#include <linux/perf_event.h>

extern void *chain_tab[128], *hchain_tab[128];
extern void chain_run(void*, long), dc_run(void*, long);
#define RD(P) extern void ring##P##_run(long,long);
RD(1) RD(2) RD(3) RD(4) RD(5) RD(6) RD(7) RD(8) RD(10) RD(12) RD(16) RD(20) RD(24) RD(32)
typedef void (*rf)(long,long);
static rf rings[] = {ring1_run,ring2_run,ring3_run,ring4_run,ring5_run,ring6_run,ring7_run,ring8_run,ring10_run,ring12_run,ring16_run,ring20_run,ring24_run,ring32_run};
static int ringP[] = {1,2,3,4,5,6,7,8,10,12,16,20,24,32};
#define UK(n) extern void n(long);
UK(U1_ret) UK(U1_j) UK(U1_jr) UK(U2_ret) UK(U2_j) UK(U2_jr) UK(U3_ret) UK(U3_jr) UK(U3_const)
UK(U4_ret) UK(U4_jr) UK(U5m_ret) UK(U5m_j) UK(U5x_ret) UK(U5x_j) UK(V1) UK(V2ret) UK(V2j) UK(CAL_rand) UK(CAL_const)

static int fds[4] = {-1,-1,-1,-1};
static const char *evn[4] = {"cycles","instr","brmiss","branch"};
static int have_rdcycle = 0;
static sigjmp_buf jb;
static void sigill(int s){ (void)s; siglongjmp(jb,1); }
static inline uint64_t rdcyc(void){ uint64_t x; asm volatile("rdcycle %0":"=r"(x)); return x; }
static uint64_t nsnow(void){ struct timespec t; clock_gettime(CLOCK_MONOTONIC,&t); return t.tv_sec*1000000000ull+t.tv_nsec; }

static int popen_ev(uint64_t cfg){
  struct perf_event_attr a; memset(&a,0,sizeof a);
  a.type=PERF_TYPE_HARDWARE; a.size=sizeof a; a.config=cfg; a.disabled=1; a.exclude_kernel=1; a.exclude_hv=1;
  int fd=syscall(__NR_perf_event_open,&a,0,-1,-1,0);
  return fd;
}
static void setup(void){
  uint64_t cf[4]={PERF_COUNT_HW_CPU_CYCLES,PERF_COUNT_HW_INSTRUCTIONS,PERF_COUNT_HW_BRANCH_MISSES,PERF_COUNT_HW_BRANCH_INSTRUCTIONS};
  for(int i=0;i<4;i++){ fds[i]=popen_ev(cf[i]); if(fds[i]<0) perror(evn[i]); else printf("# perf %s ok fd=%d\n",evn[i],fds[i]); }
  signal(SIGILL,sigill);
  if(!sigsetjmp(jb,1)){ uint64_t a=rdcyc(); uint64_t b=rdcyc(); have_rdcycle=1; printf("# rdcycle ok (%llu)\n",(unsigned long long)(b-a)); }
  else printf("# rdcycle traps\n");
}
typedef struct { double v[6]; } M; // cyc,instr,brmiss,branch,rdcycle,ns  (per iteration)
static int cmpd(const void*a,const void*b){ double x=*(double*)a,y=*(double*)b; return x<y?-1:x>y; }
#define REPS 9
static M run(void (*f)(void*,long), void *arg, long iters){
  double s[6][REPS];
  f(arg, iters/4+1); // warm
  for(int r=0;r<REPS;r++){
    uint64_t c[4]={0};
    for(int i=0;i<4;i++) if(fds[i]>=0){ ioctl(fds[i],PERF_EVENT_IOC_RESET,0); ioctl(fds[i],PERF_EVENT_IOC_ENABLE,0);}
    uint64_t t0=nsnow(), r0=have_rdcycle?rdcyc():0;
    f(arg, iters);
    uint64_t r1=have_rdcycle?rdcyc():0, t1=nsnow();
    for(int i=0;i<4;i++) if(fds[i]>=0){ ioctl(fds[i],PERF_EVENT_IOC_DISABLE,0); if(read(fds[i],&c[i],8)!=8) c[i]=0; }
    for(int i=0;i<4;i++) s[i][r]=(double)c[i]/iters;
    s[4][r]=(double)(r1-r0)/iters; s[5][r]=(double)(t1-t0)/iters;
  }
  M m; for(int i=0;i<6;i++){ qsort(s[i],REPS,sizeof(double),cmpd); m.v[i]=s[i][REPS/2]; }
  return m;
}
static void pr(const char *tag, int a, int b, M m){
  printf("%s %d %d cyc=%.2f ins=%.2f miss=%.3f br=%.2f rdc=%.2f ns=%.2f\n",tag,a,b,m.v[0],m.v[1],m.v[2],m.v[3],m.v[4],m.v[5]);
  fflush(stdout);
}
// adapters
static void a_chain(void *e, long n){ chain_run(e,n); }
static void a_dc(void *e, long n){ dc_run(e,n); }
static long g_depth; static rf g_ring;
static void a_ring(void *e, long n){ (void)e; g_ring(g_depth,n); }
static void (*g_u)(long);
static void a_u(void *e, long n){ (void)e; g_u(n); }

int main(int argc,char**argv){
  cpu_set_t cs; CPU_ZERO(&cs); CPU_SET(2,&cs);
  if(sched_setaffinity(0,sizeof cs,&cs)) perror("affinity");
  setup();
  long IT=4000;
  // U kernels: per iteration = 16 blocks
  struct { const char*n; void(*f)(long); } uk[] = {
    {"CAL_rand",CAL_rand},{"CAL_const",CAL_const},
    {"U1_ret",U1_ret},{"U1_j",U1_j},{"U1_jr",U1_jr},
    {"U2_ret",U2_ret},{"U2_j",U2_j},{"U2_jr",U2_jr},
    {"U3_ret",U3_ret},{"U3_jr",U3_jr},{"U3_const",U3_const},
    {"U4_ret",U4_ret},{"U4_jr",U4_jr},
    {"U5m_ret",U5m_ret},{"U5m_j",U5m_j},{"U5x_ret",U5x_ret},{"U5x_j",U5x_j},
    {"V1",V1},{"V2ret",V2ret},{"V2j",V2j} };
  for(int pass=0;pass<2;pass++)
  for(unsigned i=0;i<sizeof uk/sizeof uk[0];i++){ g_u=uk[i].f; char t[64]; snprintf(t,64,"U %s",uk[i].n); pr(t,pass,16,run(a_u,0,IT)); }
  // distinct chain
  for(int pass=0;pass<2;pass++)
  for(int D=1;D<=80;D++) pr("CHAIN",D,pass,run(a_chain,chain_tab[128-D],IT));
  // drain-after-chain
  for(int M=0;M<=48;M++){ if(M==0) continue; pr("DC",M,64,run(a_dc,hchain_tab[128-M],IT)); }
  // rings
  for(unsigned p=0;p<sizeof ringP/sizeof ringP[0];p++){ g_ring=rings[p];
    for(int D=1;D<=72;D++){ g_depth=D; pr("RING",ringP[p],D,run(a_ring,0,IT)); } }
  return 0;
}
