#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sched.h>
#include <sys/syscall.h>
typedef void (*fn_t)(void);
extern fn_t ftab[]; extern void act(void);
long g_par[16]; void *g_action; volatile long g_tmid;
static inline long rdc(void){ long x; asm volatile("rdcycle %0":"=r"(x)::"memory"); return x; }
static inline long h14(void){ long x; asm volatile("csrr %0,hpmcounter14":"=r"(x)::"memory"); return x; }
static int cmpl(const void*a,const void*b){ long x=*(long*)a,y=*(long*)b; return x<y?-1:x>y; }
#define R 1001
int main(){ cpu_set_t s; CPU_ZERO(&s); CPU_SET(1,&s); sched_setaffinity(0,sizeof s,&s);
  g_action=(void*)act; static long v[R];
  struct { const char*n; long p[12]; } C[32]; int nc=0;
  #define ADD(nm,deep,dosys,nr) do{ C[nc].n=nm; long q[12]={0,0,deep,0,dosys,nr,0,0,0,0,0,0}; memcpy(C[nc].p,q,sizeof q); nc++; }while(0)
  ADD("none",-1,0,0); ADD("udeep1",1,0,0); ADD("udeep2",2,0,0); ADD("udeep3",3,0,0); ADD("udeep4",4,0,0); ADD("udeep5",5,0,0); ADD("udeep6",6,0,0); ADD("udeep7",7,0,0); ADD("udeep8",8,0,0); ADD("udeep10",10,0,0);
  ADD("getpid",-1,1,SYS_getpid); ADD("getppid",-1,1,SYS_getppid); ADD("enosys",-1,1,1000); ADD("getuid",-1,1,SYS_getuid);
  printf("cascade cycles (median of %d); columns n=1..12\n",R);
  for(int c=0;c<nc;c++){ printf("%-10s",C[c].n); memcpy(g_par,C[c].p,sizeof C[c].p);
    for(int n=1;n<=12;n++){ for(int r=-100;r<R;r++){ ftab[n](); long t=rdc(); if(r>=0) v[r]=t-g_tmid; } qsort(v,R,8,cmpl); printf(" %5ld",v[R/2]); }
    printf("\n"); }
  return 0; }
