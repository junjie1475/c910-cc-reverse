#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
#include <sched.h>
#include <signal.h>
#include <setjmp.h>
#include <unistd.h>
#include <errno.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#include <linux/perf_event.h>
#include "variants.h"

#define LBYTES (1u<<19)
static unsigned char *drand_, *dzero;
static int fd_miss=-1, fd_br=-1, fd_cyc=-1, have_rdcycle=0;
static sigjmp_buf jb;
static void onill(int s){(void)s; siglongjmp(jb,1);}
static inline uint64_t rdcyc(void){uint64_t c; __asm__ volatile("rdcycle %0":"=r"(c)); return c;}
static uint64_t nsnow(void){struct timespec t; clock_gettime(CLOCK_MONOTONIC,&t); return t.tv_sec*1000000000ull+t.tv_nsec;}
static int popen_ev(uint32_t type, uint64_t cfg){
  struct perf_event_attr a; memset(&a,0,sizeof a); a.size=sizeof a; a.type=type; a.config=cfg;
  a.disabled=1; a.exclude_kernel=1; a.exclude_hv=1;
  int fd=syscall(SYS_perf_event_open,&a,0,-1,-1,0);
  if(fd<0) printf("# perf_event_open type=%u cfg=%lu failed errno=%d (%s)\n",type,(unsigned long)cfg,errno,strerror(errno));
  return fd;
}
static uint64_t rd(int fd){uint64_t v=0; if(fd>=0 && read(fd,&v,8)!=8) v=0; return v;}
typedef struct {double cyc, ns, miss, br;} meas;
static meas run1(kfn f, const unsigned char *d, unsigned long it){
  meas m; uint64_t m0=rd(fd_miss), b0=rd(fd_br), c0=rd(fd_cyc), t0=nsnow();
  volatile unsigned long r=f(d,it,LBYTES-1); (void)r;
  uint64_t t1=nsnow(), c1=rd(fd_cyc), m1=rd(fd_miss), b1=rd(fd_br);
  m.cyc=(double)(c1-c0)/it; m.ns=(double)(t1-t0)/it; m.miss=(double)(m1-m0)/it; m.br=(double)(b1-b0)/it; return m;
}
static meas best(kfn f, const unsigned char *d, unsigned long it, int rep){
  meas b={1e30,1e30,1e30,1e30}; run1(f,d,it/4);
  for(int i=0;i<rep;i++){meas m=run1(f,d,it); if(m.ns<b.ns){b.ns=m.ns;b.cyc=m.cyc;} if(m.miss<b.miss)b.miss=m.miss; if(m.br<b.br) b.br=m.br;}
  return b;
}
int main(int argc,char**argv){
  unsigned long it = argc>1? strtoul(argv[1],0,0):1000000; int rep=argc>2?atoi(argv[2]):3;
  cpu_set_t cs; CPU_ZERO(&cs); CPU_SET(2,&cs); if(sched_setaffinity(0,sizeof cs,&cs)) perror("affinity");
  signal(SIGILL,onill);
  if(!sigsetjmp(jb,1)){ (void)rdcyc(); have_rdcycle=1; }
  printf("# rdcycle user: %s\n", have_rdcycle?"yes":"no");
  fd_miss=popen_ev(PERF_TYPE_HARDWARE,PERF_COUNT_HW_BRANCH_MISSES);
  fd_br=popen_ev(PERF_TYPE_HARDWARE,PERF_COUNT_HW_BRANCH_INSTRUCTIONS);
  fd_cyc=popen_ev(PERF_TYPE_HARDWARE,PERF_COUNT_HW_CPU_CYCLES);
  int fds[3]={fd_miss,fd_br,fd_cyc}; for(int i=0;i<3;i++) if(fds[i]>=0){ioctl(fds[i],PERF_EVENT_IOC_RESET,0); ioctl(fds[i],PERF_EVENT_IOC_ENABLE,0);}
  drand_=aligned_alloc(4096,LBYTES); dzero=aligned_alloc(4096,LBYTES);
  uint64_t s=0x9E3779B97F4A7C15ull;
  for(unsigned i=0;i<LBYTES;i++){ s^=s<<13; s^=s>>7; s^=s<<17; drand_[i]=(s>>32)&1; dzero[i]=0; }
  /* frequency estimate */
  if(have_rdcycle){uint64_t c0=rdcyc(),t0=nsnow(); while(nsnow()-t0<200000000ull); uint64_t c1=rdcyc(),t1=nsnow(); printf("# rdcycle GHz: %.4f\n",(double)(c1-c0)/(t1-t0));}
  printf("%-4s %-40s %9s %9s %9s %9s | %9s %9s %9s\n","idx","name","cyc_r","ns_r","miss_r","br_r","cyc_z","ns_z","miss_z");
  for(int v=0;v<NVAR;v++){
    meas r=best(kf[v],drand_,it,rep), z={0,0,0,0}; if(kname[v][0]!='G') z=best(kf[v],dzero,it,rep);
    printf("%-4d %-40s %9.3f %9.3f %9.4f %9.3f | %9.3f %9.3f %9.4f\n",v,kname[v],r.cyc,r.ns,r.miss,r.br,z.cyc,z.ns,z.miss);
    fflush(stdout);
  }
  return 0;
}
