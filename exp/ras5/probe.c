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

/* ---------- speculation side channel ---------- */
static inline uint64_t lat(volatile char *p){
  uint64_t a,b;
  asm volatile("fence rw,rw\n\trdcycle %0\n\tld t0,0(%2)\n\tadd t0,t0,zero\n\tfence rw,rw\n\trdcycle %1"
               : "=&r"(a),"=&r"(b) : "r"(p) : "t0","memory");
  return b-a;
}
#define EVB (32u<<20)
static char *evb; static char *pages; static volatile uint64_t sink;
static void evict(void){ uint64_t s=0; for(size_t i=0;i<EVB;i+=64) s+=evb[i]; sink=s; }
static char *P_(int k){ return pages + (size_t)k*8192 + 64*(k%13); }
static int cmpu(const void*a,const void*b){ uint64_t x=*(uint64_t*)a,y=*(uint64_t*)b; return x<y?-1:x>y; }
static void summ(const char *tag, uint64_t *v, int n, uint64_t thr){
  int hot=0; for(int i=0;i<n;i++) if(v[i]<thr) hot++;
  qsort(v,n,sizeof *v,cmpu);
  printf("SPEC %-28s n=%d hot(<%llu)=%d (%.1f%%) p10=%llu p50=%llu p90=%llu\n",tag,n,(unsigned long long)thr,hot,100.0*hot/n,
    (unsigned long long)v[n/10],(unsigned long long)v[n/2],(unsigned long long)v[9*n/10]); fflush(stdout);
}
static void spec_tests(void){
  if(!evb){ evb=malloc(EVB); memset(evb,1,EVB); pages=aligned_alloc(4096, 64*8192); memset(pages,2,64*8192); }
  char *dummy=P_(40);
  enum{NT=500}; static uint64_t v[8][NT];
  for(int t=0;t<NT;t++){ evict(); v[0][t]=lat(P_(1)); v[1][t]=lat(P_(1)); }
  uint64_t thr=150;
  summ("calib_cold",v[0],NT,thr); summ("calib_hot",v[1],NT,thr);
  for(int sel=1;sel>=0;sel--){
    for(int t2=0;t2<NT;t2++){
      for(int r=0;r<20;r++) spec_pop(0,dummy,dummy,dummy,dummy,dummy);
      evict();
      spec_pop(0,dummy,dummy,dummy,dummy,dummy);
      int b0=2+sel*8;
      spec_pop(sel,P_(b0),P_(b0+1),P_(b0+2),P_(b0+3),dummy);
      v[0][t2]=lat(P_(b0)); v[1][t2]=lat(P_(b0+1)); v[2][t2]=lat(P_(b0+2)); v[3][t2]=lat(P_(b0+3)); v[4][t2]=lat(P_(b0+5));
    }
    char t[64];
    const char *nm[5]={"FT","A_trained","Y_lastpopped","X_popped2","untouched"};
    for(int i=0;i<5;i++){ snprintf(t,64,"pop/sel%d/%s",sel,nm[i]); summ(t,v[i],NT,thr); }
  }
}

int main(void){
  cpu_set_t cs; CPU_ZERO(&cs); CPU_SET(2,&cs);
  if(sched_setaffinity(0,sizeof cs,&cs)) perror("affinity");
  setup();
  spec_tests();
  long IT=3000;
  for(unsigned p=0;p<sizeof RT/sizeof RT[0];p++){ g_ring=RT[p].f; g_nest=0;
    char t[48]; snprintf(t,48,"RG %s%d_s%d",RT[p].k,RT[p].nop,RT[p].s);
    int P=RT[p].P, s=RT[p].s;
    if(RT[p].k[0]=='R') for(int D=1;D<=80;D++){ g_depth=D; pr(t,P,D,run(a_ring,0,IT)); }
    else for(int Lp=0;;Lp++){ int D=(s==0)?1+P*Lp:(P+1-s)+P*Lp; if(D>80) break; g_depth=Lp; pr(t,P,D,run(a_ring,0,IT)); } }
  for(int nest=2;nest<=7;nest+=5)
  for(unsigned p=0;p<sizeof RT/sizeof RT[0];p++){ if(RT[p].k[0]!='R'||RT[p].nop!=8) continue;
    g_ring=RT[p].f; g_nest=nest; char t[48]; snprintf(t,48,"RG N%dR1%d_s0",nest,RT[p].nop);
    for(int D=1;D<=80;D++){ g_depth=D; pr(t,1,D,run(a_ring,0,IT)); } }
  return 0;
}
