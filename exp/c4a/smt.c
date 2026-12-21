#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <pthread.h>
#include <time.h>
#include <unistd.h>
#include <errno.h>
#include <sys/syscall.h>
#include <linux/futex.h>

static inline uint64_t rdcycle(void){uint64_t x;asm volatile("rdcycle %0":"=r"(x));return x;}
static inline uint64_t rdinstret(void){uint64_t x;asm volatile("rdinstret %0":"=r"(x));return x;}
static inline uint64_t rdtime(void){uint64_t x;asm volatile("rdtime %0":"=r"(x));return x;}
static inline uint64_t nsnow(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return (uint64_t)t.tv_sec*1000000000ull+t.tv_nsec;}
static int getcpu_(void){unsigned c=999,n=999;long r=syscall(SYS_getcpu,&c,&n,NULL);return r==0?(int)c:-1000+(int)r;}
static long futex(volatile int*a,int op,int v){return syscall(SYS_futex,a,op,v,NULL,NULL,0);}

/* workloads */
static void w_ilp(long n){ /* 16 independent adds per iter */
  asm volatile(
  "mv t0,%0\n li t1,0\n li t2,0\n li t3,0\n li t4,0\n li t5,0\n li t6,0\n li a6,0\n li a7,0\n"
  "1:\n"
  "addi t1,t1,1\n addi t2,t2,1\n addi t3,t3,1\n addi t4,t4,1\n addi t5,t5,1\n addi t6,t6,1\n addi a6,a6,1\n addi a7,a7,1\n"
  "addi t1,t1,1\n addi t2,t2,1\n addi t3,t3,1\n addi t4,t4,1\n addi t5,t5,1\n addi t6,t6,1\n addi a6,a6,1\n addi a7,a7,1\n"
  "addi t0,t0,-1\n bnez t0,1b\n"
  ::"r"(n):"t0","t1","t2","t3","t4","t5","t6","a6","a7","memory");
}
static void w_lat(long n){ /* 16 dependent adds per iter */
  asm volatile(
  "mv t0,%0\n li t1,0\n"
  "1:\n"
  "addi t1,t1,1\n addi t1,t1,1\n addi t1,t1,1\n addi t1,t1,1\n addi t1,t1,1\n addi t1,t1,1\n addi t1,t1,1\n addi t1,t1,1\n"
  "addi t1,t1,1\n addi t1,t1,1\n addi t1,t1,1\n addi t1,t1,1\n addi t1,t1,1\n addi t1,t1,1\n addi t1,t1,1\n addi t1,t1,1\n"
  "addi t0,t0,-1\n bnez t0,1b\n"
  ::"r"(n):"t0","t1","memory");
}
static void w_div(long n){ /* 4 independent int divides per iter */
  asm volatile(
  "mv t0,%0\n li t1,1000000007\n li t2,1000000009\n li t3,1000000021\n li t4,1000000033\n li t5,3\n"
  "1:\n"
  "div a2,t1,t5\n div a3,t2,t5\n div a4,t3,t5\n div a5,t4,t5\n"
  "addi t0,t0,-1\n bnez t0,1b\n"
  ::"r"(n):"t0","t1","t2","t3","t4","t5","a2","a3","a4","a5","memory");
}
static void w_fdiv(long n){ /* 4 independent fdiv.d per iter */
  asm volatile(
  "mv t0,%0\n li t1,7\n fcvt.d.l ft0,t1\n li t1,3\n fcvt.d.l ft1,t1\n"
  "1:\n"
  "fdiv.d ft2,ft0,ft1\n fdiv.d ft3,ft0,ft1\n fdiv.d ft4,ft0,ft1\n fdiv.d ft5,ft0,ft1\n"
  "addi t0,t0,-1\n bnez t0,1b\n"
  ::"r"(n):"t0","t1","ft0","ft1","ft2","ft3","ft4","ft5","memory");
}
/* L1 footprint: pointer chase-free streaming loads over private buffer of SZ bytes, stride 64 */
static char *bufs[64]; static long bufsz=0;
static void w_mem(long n,int t){
  volatile char *b=bufs[t]; long s=0;
  for(long r=0;r<n;r++) for(long i=0;i<bufsz;i+=64) s+=b[i];
  if(s==12345) printf("x");
}

typedef struct { int idx; } targ;
static int NT; static const char*kind; static long iters;
static pthread_barrier_t bar;
static volatile int sel[64];
static volatile uint64_t r_ns[64], r_cy[64], r_s[64], r_e[64]; static volatile int r_cpu[64];
static int nrounds; static int rsel[2048][2];

static void dowork(int t){
  if(!strcmp(kind,"ilp")) w_ilp(iters);
  else if(!strcmp(kind,"lat")) w_lat(iters);
  else if(!strcmp(kind,"div")) w_div(iters);
  else if(!strcmp(kind,"fdiv")) w_fdiv(iters);
  else if(!strcmp(kind,"mem")) w_mem(iters,t);
}
static void *worker(void*a){
  int t=((targ*)a)->idx;
  for(int r=0;r<nrounds;r++){
    pthread_barrier_wait(&bar);
    if(rsel[r][0]==t||rsel[r][1]==t){
      if(!strcmp(kind,"mem")) w_mem(1,t); /* warm */
      uint64_t c0=rdcycle(),n0=nsnow();
      dowork(t);
      uint64_t n1=nsnow(),c1=rdcycle();
      r_ns[t]=n1-n0; r_cy[t]=c1-c0; r_s[t]=n0; r_e[t]=n1; r_cpu[t]=getcpu_();
    }
    pthread_barrier_wait(&bar);
    if(t==0){
      int a=rsel[r][0],b=rsel[r][1];
      if(b<0) printf("R solo t%d cpu%d ns=%llu cy=%llu\n",a,r_cpu[a],(unsigned long long)r_ns[a],(unsigned long long)r_cy[a]);
      else {
        uint64_t os = r_s[a]>r_s[b]?r_s[a]:r_s[b], oe=r_e[a]<r_e[b]?r_e[a]:r_e[b];
        long long ov=(long long)oe-(long long)os;
        printf("R pair t%d,t%d cpu%d,%d ns=%llu,%llu cy=%llu,%llu overlap_ns=%lld\n",a,b,r_cpu[a],r_cpu[b],
          (unsigned long long)r_ns[a],(unsigned long long)r_ns[b],(unsigned long long)r_cy[a],(unsigned long long)r_cy[b],ov);
      }
      fflush(stdout);
    }
  }
  return 0;
}

int main(int argc,char**argv){
  setvbuf(stdout,NULL,_IOLBF,0);
  const char*mode=argv[1];
  if(!strcmp(mode,"info")){
    unsigned char m[128]; memset(m,0,sizeof m);
    long r=syscall(SYS_sched_getaffinity,0,sizeof m,m);
    printf("affinity ret=%ld mask:",r); for(int i=0;i<16;i++)printf(" %02x",m[i]); printf("\n");
    printf("getcpu main=%d\n",getcpu_());
    for(int rep=0;rep<3;rep++){
      long n=100000;
      uint64_t c0=rdcycle(),i0=rdinstret(),n0=nsnow();
      w_lat(n);
      uint64_t n1=nsnow(),i1=rdinstret(),c1=rdcycle();
      printf("lat n=%ld: cy=%llu instret=%llu ns=%llu\n",n,(unsigned long long)(c1-c0),(unsigned long long)(i1-i0),(unsigned long long)(n1-n0));
      c0=rdcycle();i0=rdinstret();n0=nsnow();
      w_ilp(n);
      n1=nsnow();i1=rdinstret();c1=rdcycle();
      printf("ilp n=%ld: cy=%llu instret=%llu ns=%llu\n",n,(unsigned long long)(c1-c0),(unsigned long long)(i1-i0),(unsigned long long)(n1-n0));
    }
    return 0;
  }
  if(!strcmp(mode,"rdtime")){
    uint64_t a=rdtime(); w_lat(100000); uint64_t b=rdtime();
    printf("rdtime delta=%llu\n",(unsigned long long)(b-a)); return 0;
  }
  if(!strcmp(mode,"alive")){
    int max=atoi(argv[2]); static volatile int stop=0; pthread_t th[64]; int ok=0;
    void *idle(void*a){ (void)a; while(!stop) futex(&stop,FUTEX_WAIT,0); return 0; }
    for(int i=0;i<max;i++){
      printf("creating thread %d (total threads would be %d)\n",i+1,i+2); fflush(stdout);
      int e=pthread_create(&th[i],NULL,idle,NULL);
      if(e){ printf("pthread_create failed at %d: %s\n",i+1,strerror(e)); break; }
      ok++;
    }
    printf("alive: created %d extra threads (%d total)\n",ok,ok+1);
    stop=1; futex(&stop,FUTEX_WAKE,1000);
    for(int i=0;i<ok;i++) pthread_join(th[i],NULL);
    printf("joined\n"); return 0;
  }
  if(!strcmp(mode,"matrix")){
    /* matrix NT kind iters [memKB] */
    NT=atoi(argv[2]); kind=argv[3]; iters=atol(argv[4]);
    if(argc>5){ bufsz=atol(argv[5])*1024; for(int i=0;i<NT;i++){ bufs[i]=aligned_alloc(4096,bufsz); memset(bufs[i],1,bufsz);} }
    nrounds=0;
    for(int i=0;i<NT;i++){rsel[nrounds][0]=i;rsel[nrounds][1]=-1;nrounds++;}
    for(int i=0;i<NT;i++)for(int j=i+1;j<NT;j++){rsel[nrounds][0]=i;rsel[nrounds][1]=j;nrounds++;}
    for(int i=0;i<NT;i++){rsel[nrounds][0]=i;rsel[nrounds][1]=-1;nrounds++;} /* repeat solos */
    pthread_barrier_init(&bar,NULL,NT);
    pthread_t th[64]; static targ ta[64];
    for(int i=1;i<NT;i++){ ta[i].idx=i; if(pthread_create(&th[i],NULL,worker,&ta[i])){printf("create fail %d\n",i);return 1;} }
    ta[0].idx=0; worker(&ta[0]);
    for(int i=1;i<NT;i++) pthread_join(th[i],NULL);
    printf("done\n"); return 0;
  }
  return 1;
}
