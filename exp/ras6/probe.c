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

#include "ktab.h"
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
static long g_depth; static void (*g_ring)(long,long); static long g_nest=0;
static void a_ring(void *e, long n){ (void)e; if(g_nest) nest_call(g_nest,g_depth,n,(void*)g_ring); else g_ring(g_depth,n); }

static void (*g_u)(long);
static void a_u(void *e, long n){ (void)e; g_u(n); }
int main(void){
  cpu_set_t cs; CPU_ZERO(&cs); CPU_SET(2,&cs);
  if(sched_setaffinity(0,sizeof cs,&cs)) perror("affinity");
  setup();
  long IT=4000;
  for(int pass=0;pass<3;pass++)
  for(unsigned i=0;i<sizeof KT/sizeof KT[0];i++){ g_u=KT[i].f; char t[80]; snprintf(t,80,"K %s",KT[i].n); pr(t,pass,0,run(a_u,0,IT)); }
  IT=3000;
  for(int nest=0;nest<=5;nest+=5)
  for(unsigned p=0;p<sizeof RT/sizeof RT[0];p++){ g_ring=RT[p].f; g_nest=nest;
    char t[48]; snprintf(t,48,"RG N%d_s%d",nest,RT[p].s);
    int P=RT[p].P, s=RT[p].s;
    for(int Lp=0;;Lp++){ int D=(s==0)?1+P*Lp:(P+1-s)+P*Lp; if(D>70) break; g_depth=Lp; pr(t,P,D,run(a_ring,0,IT)); } }
  return 0;
}
