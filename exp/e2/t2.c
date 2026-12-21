#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>
#include <errno.h>
#include <pthread.h>
#include <unistd.h>
#include <sys/times.h>
#include <sys/syscall.h>
typedef uint64_t u;
#define CY(x) asm volatile("rdcycle %0":"=r"(x)::"memory")
#define TI(x) asm volatile("rdtime %0":"=r"(x)::"memory")
#define IR(x) asm volatile("rdinstret %0":"=r"(x)::"memory")
static u ns(int id){struct timespec t;if(clock_gettime(id,&t))return 0;return t.tv_sec*1000000000ull+t.tv_nsec;}
static void spin(u n){asm volatile("1: .rept 16\naddi t1,t1,1\n.endr\naddi %0,%0,-1\nbnez %0,1b":"+r"(n)::"t1");}
static void*w(void*p){u c0,c1,i0,i1;u a=ns(3);CY(c0);IR(i0);spin((u)p);IR(i1);CY(c1);printf("  worker: start_cycle=%lu cyc=%lu instret=%lu(first %lu) threadcpu_ns=%lu\n",c0,c1-c0,i1-i0,i0,ns(3)-a);return 0;}
int main(int c,char**v){
  setvbuf(stdout,0,_IOLBF,0);char m=v[1][0];
  if(m=='b')for(int k=0;k<3;k++){ // main blocked in join while the worker runs 16*n cycles
    pthread_t t;u n=20000u<<k,c0,c1,t0,t1,i0,i1,m0,m1,h0,h1,p0,p1;
    int r=pthread_create(&t,0,w,(void*)n);if(r){printf("create %d\n",r);return 0;}
    m0=ns(1);h0=ns(3);p0=ns(2);CY(c0);TI(t0);IR(i0);pthread_join(t,0);IR(i1);TI(t1);CY(c1);p1=ns(2);h1=ns(3);m1=ns(1);
    printf("blocked main, worker %lu cyc: main dcycle=%lu dtime=%lu dinstret=%lu dmono=%lu dthreadcpu=%lu dproccpu=%lu\n",16*n,c1-c0,t1-t0,i1-i0,m1-m0,h1-h0,p1-p0);}
  if(m=='e'){ // rdtime edges in cycle units
    static u E[2000];u t,p,cy;int n=0;TI(p);while(n<2000){TI(t);CY(cy);if(t!=p){E[n++]=cy-200*t;p=t;}}
    u lo=~0ull,hi=0;for(int i=0;i<n;i++){if(E[i]<lo)lo=E[i];if(E[i]>hi)hi=E[i];}
    printf("2000 rdtime edges: cycle-200*time at first sight of new tick: min=%ld max=%ld (last time=%lu)\n",(long)lo,(long)hi,t);}
  if(m=='p'){ // phase sweep: do delays of 0..19 cycles before a fixed 1000-add block change results?
    for(int d=0;d<20;d++){u a,b,i0,i1,x=0,y=0;for(int q=0;q<d;q++)asm volatile("mul %0,%0,%0":"+r"(x));
      u m0=ns(1);CY(a);IR(i0);spin(63);IR(i1);CY(b);u m1=ns(1);printf("phase %d cyc=%lu instret=%lu mono=%lu\n",d,b-a,i1-i0,m1-m0);(void)y;}}
  if(m=='t'){struct tms x;long a=times(&x);long q=x.tms_utime;u m0=ns(1);spin(4000000);long b=times(&x);printf("times %ld -> %ld utime %ld -> %ld mono_ns=%lu tck=%ld\n",a,b,q,(long)x.tms_utime,ns(1)-m0,sysconf(_SC_CLK_TCK));}
  if(m=='n'){struct timespec q={0,1000000};u a,b,m0=ns(1);CY(a);long r=syscall(101,&q,0);CY(b);printf("raw nanosleep(1ms) ret=%ld errno=%d cyc=%lu mono=%lu\n",r,r?errno:0,b-a,ns(1)-m0);}
  if(m=='v'){for(int id=0;id<4;id++){struct timespec q;long r=syscall(113,id,&q);printf("raw sys113 id=%d ret=%ld %ld.%09ld\n",id,r,(long)q.tv_sec,q.tv_nsec);}struct timespec q;int r=clock_gettime(99,&q);printf("control: clock_gettime(99) ret=%d errno=%d t=%ld.%09ld\n",r,r?errno:0,(long)q.tv_sec,q.tv_nsec);}
  printf("done\n");return 0;}
