#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>
#include <errno.h>
#include <pthread.h>
#include <sched.h>
#include <unistd.h>
#include <sys/time.h>
#include <sys/times.h>
#include <sys/resource.h>
#include <sys/syscall.h>
typedef uint64_t u;
#define CY(x) asm volatile("rdcycle %0":"=r"(x)::"memory")
#define TI(x) asm volatile("rdtime %0":"=r"(x)::"memory")
#define IR(x) asm volatile("rdinstret %0":"=r"(x)::"memory")
#define FE asm volatile("fence":::"memory")
static u ns(int id){struct timespec t;if(clock_gettime(id,&t))return 0;return t.tv_sec*1000000000ull+t.tv_nsec;}
static int cmp(const void*a,const void*b){u x=*(u*)a,y=*(u*)b;return x<y?-1:x>y;}
static void hist(const char*n,u*a,int c){ // distribution of successive deltas
  static u d[200000];int back=0,zero=0;u mnz=~0ull;
  for(int i=1;i<c;i++){int64_t e=a[i]-a[i-1];if(e<0)back++;if(e==0)zero++;if(e>0&&(u)e<mnz)mnz=e;d[i-1]=e;}
  c--;qsort(d,c,8,cmp);
  printf("%s n=%d backwards=%d zero=%d min_nonzero=%lu min=%lu p50=%lu p99=%lu max=%lu | top:",n,c,back,zero,mnz,d[0],d[c/2],d[c*99L/100],d[c-1]);
  int k=0;for(int i=0;i<c&&k<8;){int j=i;while(j<c&&d[j]==d[i])j++;if(j-i>=c/500){printf(" %lux%d",d[i],j-i);k++;}i=j;}
  printf("\n");}
static u A[100001];
#define N1 100000
static void b2b(void){
  for(int r=0;r<3;r++){
    for(int i=0;i<N1;i++)CY(A[i]);hist("b2b cycle",A,N1);
    for(int i=0;i<N1;i++)TI(A[i]);hist("b2b time",A,N1);
    for(int i=0;i<N1;i++)IR(A[i]);hist("b2b instret",A,N1);
    for(int i=0;i<5000;i++)A[i]=ns(CLOCK_MONOTONIC);hist("b2b clock_gettime(MONO)",A,5000);
    for(int i=0;i<5000;i++)A[i]=ns(CLOCK_REALTIME);hist("b2b clock_gettime(REAL)",A,5000);
  }
  // straight-line pairs, no loop code between
  for(int k=0;k<5;k++){u a,b,c,d;
   CY(a);CY(b);CY(c);CY(d);printf("pair cycle %lu %lu %lu",b-a,c-b,d-c);
   IR(a);IR(b);IR(c);IR(d);printf("  instret %lu %lu %lu",b-a,c-b,d-c);
   TI(a);TI(b);TI(c);TI(d);printf("  time %lu %lu %lu\n",b-a,c-b,d-c);}
}
#define LOOP(body,n) {u _n=n;asm volatile("1:\n" body "\naddi %0,%0,-1\nbnez %0,1b":"+r"(_n)::"t1","t2","memory");}
#define A16 ".rept 16\naddi t1,t1,1\n.endr"
#define M16 "li t2,3\n.rept 16\nmul t1,t1,t2\n.endr"
#define NOP16 ".rept 16\nnop\n.endr"
#define ND16 ".option push\n.option norvc\n.rept 16\nnop\n.endr\n.option pop"
static void rates(void){
  // known instruction counts; loops of 16 dependent adds +2 / 16 muls +3
  for(int rep=0;rep<3;rep++)for(u n=1000;n<=1000000;n*=10){
    u c0,c1,t0,t1,i0,i1,m0,m1,q0,q1;
    m0=ns(1);q0=ns(0);FE;CY(c0);TI(t0);IR(i0);LOOP(A16,n);IR(i1);TI(t1);CY(c1);FE;q1=ns(0);m1=ns(1);
    printf("add16 n=%lu cyc=%lu cyc/add=%.4f instret=%lu expect=%lu time=%lu mono_ns=%lu real_ns=%lu cyc/time=%.4f time/ns=%.6f cyc/ns=%.5f\n",
     n,c1-c0,(c1-c0)/16.0/n,i1-i0,18*n,t1-t0,m1-m0,q1-q0,(double)(c1-c0)/(t1-t0),(double)(t1-t0)/(m1-m0),(double)(c1-c0)/(m1-m0));
  }
  for(int rep=0;rep<3;rep++){u c0,c1,i0,i1;
    IR(i0);CY(c0);LOOP(M16,20000);CY(c1);IR(i1);printf("mul16 n=20000 cyc/mul=%.4f instret=%lu expect=%d\n",(c1-c0)/320000.0,i1-i0,19*20000);
    IR(i0);CY(c0);LOOP(NOP16,20000);CY(c1);IR(i1);printf("cnop16 n=20000 cyc=%lu instret=%lu expect=%d ipc=%.3f\n",c1-c0,i1-i0,18*20000,(double)(i1-i0)/(c1-c0));
    IR(i0);CY(c0);LOOP(ND16,20000);CY(c1);IR(i1);printf("nop16 n=20000 cyc=%lu instret=%lu expect=%d ipc=%.3f\n",c1-c0,i1-i0,18*20000,(double)(i1-i0)/(c1-c0));
  }
}
// small-interval sensitivity: k instructions strictly between the two reads
#define SM(k,ins,rd) ({u a,b,best=~0ull,mx=0;for(int r=0;r<200;r++){asm volatile("fence\n" rd " %0\n.rept " #k "\n" ins "\n.endr\n" rd " %1\n fence":"=&r"(a),"=&r"(b)::"t1","t2","memory");if(r>=20){if(b-a<best)best=b-a;if(b-a>mx)mx=b-a;}}printf(" %s:%lu/%lu",#k,best,mx);})
#define SW(ins,rd) do{printf("small %s | %s | min/max:",rd,ins);SM(0,ins,rd);SM(1,ins,rd);SM(2,ins,rd);SM(3,ins,rd);SM(4,ins,rd);SM(8,ins,rd);SM(16,ins,rd);SM(32,ins,rd);SM(64,ins,rd);SM(128,ins,rd);SM(256,ins,rd);printf("\n");}while(0)
static void small(void){
  asm volatile("li t1,1;li t2,3":::"t1","t2");
  SW("addi t1,t1,1","rdcycle");SW("mul t1,t1,t1","rdcycle");SW("nop","rdcycle");
  SW("addi t1,t1,1","rdinstret");SW("nop","rdinstret");SW("mul t1,t1,t1","rdinstret");
  SW("addi t1,t1,1","rdtime");SW("mul t1,t1,t1","rdtime");
  SW("fence","rdcycle");SW("rdcycle t1","rdcycle");SW("rdcycle t1","rdinstret");
}
static void clocks(void){
  static const char*nm[]={"REALTIME","MONOTONIC","PROCESS_CPU","THREAD_CPU","MONO_RAW","REAL_COARSE","MONO_COARSE","BOOTTIME","REAL_ALARM","BOOT_ALARM","SGI","TAI"};
  for(int id=0;id<12;id++){struct timespec r={-1,-1},a={-1,-1},b={-1,-1};
    errno=0;int g=clock_getres(id,&r);int e1=errno;
    errno=0;int x=clock_gettime(id,&a);int e2=errno;u c0,c1;CY(c0);LOOP(A16,100000);clock_gettime(id,&b);CY(c1);
    printf("clock %d %s getres=%d err=%d res=%ld.%09ld gettime=%d err=%d t=%ld.%09ld delta_ns=%ld cyc=%lu\n",id,nm[id],g,e1,(long)r.tv_sec,r.tv_nsec,x,e2,(long)a.tv_sec,a.tv_nsec,(b.tv_sec-a.tv_sec)*1000000000L+b.tv_nsec-a.tv_nsec,c1-c0);fflush(stdout);}
  // granularity: distribution of the ns value modulo 1000
  u g=0;for(int i=0;i<3000;i++){u v=ns(1);u b=v%1000000;u aa=g;while(b){u t=aa%b;aa=b;b=t;}g=aa;}
  printf("gcd of MONOTONIC ns mod 1e6 over 3000 samples = %lu\n",g);
  u c0,c1,i0,i1;for(int k=0;k<4;k++){struct timespec t;IR(i0);CY(c0);for(int i=0;i<1000;i++)clock_gettime(1,&t);CY(c1);IR(i1);printf("clock_gettime cost cyc=%.1f instret=%.1f\n",(c1-c0)/1000.0,(i1-i0)/1000.0);}
  struct timeval v0,v1;u m0=ns(1);int r=gettimeofday(&v0,0);LOOP(A16,100000);gettimeofday(&v1,0);u m1=ns(1);
  printf("gettimeofday ret=%d t=%ld.%06ld delta_us=%ld mono_ns=%lu time()=%ld\n",r,(long)v0.tv_sec,(long)v0.tv_usec,(v1.tv_sec-v0.tv_sec)*1000000L+v1.tv_usec-v0.tv_usec,m1-m0,(long)time(0));fflush(stdout);
  u t;TI(t);CY(c0);IR(i0);printf("absolute: time=%lu cycle=%lu instret=%lu mono=%lu real=%lu\n",t,c0,i0,ns(1),ns(0));fflush(stdout);
}
static void misc(int w){
  if(w==0){clock_t a=clock();LOOP(A16,100000);clock_t b=clock();printf("clock() %ld -> %ld\n",(long)a,(long)b);}
  if(w==1){struct tms x;clock_t a=times(&x);long u0=x.tms_utime;LOOP(A16,1000000);clock_t b=times(&x);printf("times() %ld -> %ld utime %ld -> %ld tck=%ld\n",(long)a,(long)b,u0,(long)x.tms_utime,sysconf(_SC_CLK_TCK));}
  if(w==2){struct rusage x={0},y={0};int r=getrusage(RUSAGE_SELF,&x);LOOP(A16,1000000);getrusage(RUSAGE_SELF,&y);printf("getrusage ret=%d %ld.%06ld -> %ld.%06ld\n",r,(long)x.ru_utime.tv_sec,(long)x.ru_utime.tv_usec,(long)y.ru_utime.tv_sec,(long)y.ru_utime.tv_usec);}
  if(w==3)for(int k=0;k<3;k++){struct timespec q={0,1000000};u c0,c1,t0,t1,i0,i1,m0=ns(1);CY(c0);TI(t0);IR(i0);int r=nanosleep(&q,0);int e=errno;IR(i1);TI(t1);CY(c1);printf("nanosleep(1ms) ret=%d errno=%d mono=%lu cyc=%lu time=%lu instret=%lu\n",r,r?e:0,ns(1)-m0,c1-c0,t1-t0,i1-i0);}
  if(w==4){struct{unsigned type,size;u cfg;u z[14];}p;memset(&p,0,sizeof p);p.size=112;p.type=0;long r=syscall(SYS_perf_event_open,&p,0,-1,-1,0);printf("perf_event_open ret=%ld errno=%d\n",r,errno);}
}
// ordering: does the second read wait for an older independent div chain / store of result?
#define DIV8 "li t1,-1\nli t2,3\n.rept 8\ndiv t1,t1,t2\nori t1,t1,1024\n.endr\n"
static void order(void){
  for(int k=0;k<6;k++){u a,b,c,d,e;
    asm volatile("fence\nrdcycle %0\n" DIV8 "rdcycle %1\nadd t1,t1,x0\nfence\nrdcycle %2\n":"=&r"(a),"=&r"(b),"=&r"(c)::"t1","t2","memory");
    asm volatile("fence\nrdinstret %0\n" DIV8 "rdinstret %1\n":"=&r"(d),"=&r"(e)::"t1","t2","memory");
    u f,g;asm volatile("fence\nrdtime %0\n" DIV8 "rdtime %1\n":"=&r"(f),"=&r"(g)::"t1","t2","memory");
    printf("order div8: rdcycle after chain=%lu  after chain+fence=%lu | instret=%lu (18+1 expected) | time=%lu\n",b-a,c-a,e-d,g-f);}
}
// cross-thread
static volatile u turn;static volatile u S[3];
static int NT;static pthread_barrier_t B;static u res[8][5];
static void*th(void*p){long id=(long)p;
  u c0,t0,i0;CY(c0);TI(t0);IR(i0);u m=ns(1);
  res[id][0]=c0;res[id][1]=t0;res[id][2]=i0;res[id][3]=m;res[id][4]=sched_getcpu();
  if(id<2){ // ping-pong with timestamps to compare harts
    for(int k=0;k<200;k++){while(turn!=(u)(2*k+id))__sync_synchronize();
      u c,t,i;CY(c);TI(t);IR(i);
      static u last[3];
      if(k||id){int64_t dc=c-S[0],dt=t-S[1],di=i-S[2];if(k>=196)printf("handoff ->%ld dcycle=%ld dtime=%ld dinstret=%ld\n",id,dc,dt,di);
        static int neg[3];if(dc<0)neg[0]++;if(dt<0)neg[1]++;if(di<0)neg[2]++;if(k==199)printf("negatives by hart %ld: cyc=%d time=%d instret=%d of ~%d\n",id,neg[0],neg[1],neg[2],2*k);}
      (void)last;CY(c);TI(t);IR(i);S[0]=c;S[1]=t;S[2]=i;__sync_synchronize();turn=2*k+id+1;}
  }
  return 0;}
static void thr(void){pthread_t t;
  LOOP(A16,100000);
  int r=pthread_create(&t,0,th,(void*)1);printf("pthread_create=%d\n",r);fflush(stdout);if(r)return;
  th((void*)0);pthread_join(t,0);
  for(int i=0;i<2;i++)printf("thread %d start: cycle=%lu time=%lu instret=%lu mono=%lu cpu=%ld\n",i,res[i][0],res[i][1],res[i][2],res[i][3],(long)res[i][4]);}
int main(int c,char**v){
  setvbuf(stdout,0,_IOLBF,0);
  if(!strcmp(v[1],"b2b"))b2b();if(!strcmp(v[1],"rates"))rates();if(!strcmp(v[1],"small"))small();if(!strcmp(v[1],"clocks"))clocks();
  if(!strcmp(v[1],"misc"))misc(atoi(v[2]));if(!strcmp(v[1],"order"))order();if(!strcmp(v[1],"thr"))thr();
  printf("done %s\n",v[1]);return 0;}
