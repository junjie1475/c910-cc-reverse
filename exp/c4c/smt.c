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

static inline uint64_t rdcycle(void){uint64_t x;asm volatile("rdcycle %0":"=r"(x)::"memory");return x;}
static inline uint64_t rdinstret(void){uint64_t x;asm volatile("rdinstret %0":"=r"(x)::"memory");return x;}
static inline uint64_t rdtime(void){uint64_t x;asm volatile("rdtime %0":"=r"(x)::"memory");return x;}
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
static void setup_chase(char*b,long sz,unsigned seed){
  long nl=sz/64; long *perm=malloc(nl*sizeof(long));
  for(long i=0;i<nl;i++)perm[i]=i;
  for(long i=nl-1;i>0;i--){seed=seed*1103515245u+12345u;long j=(seed>>8)%(i+1);long x=perm[i];perm[i]=perm[j];perm[j]=x;}
  for(long i=0;i<nl;i++) *(char**)(b+perm[i]*64)=b+perm[(i+1)%nl]*64;
  free(perm);
}
static volatile void *sink;
static void w_mem(long n,int t){ /* n = number of dependent loads */
  void *p=bufs[t];
  for(long i=0;i<n;i++) asm volatile("ld %0,0(%0)":"+r"(p)::"memory");
  sink=p;
}

typedef struct { int idx; } targ;
static int NT; static const char*kind; static long iters;
static pthread_barrier_t bar;
static volatile int sel[64];
static volatile uint64_t r_ns[64], r_cy[64], r_s[64], r_e[64], r_c0[64]; static volatile int r_cpu[64];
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
      if(!strcmp(kind,"mem")) w_mem(2*bufsz/64,t); /* warm */
      uint64_t c0=rdcycle(),n0=nsnow();
      dowork(t);
      uint64_t n1=nsnow(),c1=rdcycle();
      r_ns[t]=n1-n0; r_cy[t]=c1-c0; r_c0[t]=c0; r_s[t]=n0; r_e[t]=n1; r_cpu[t]=getcpu_();
    }
    pthread_barrier_wait(&bar);
    if(t==0){
      int a=rsel[r][0],b=rsel[r][1];
      if(b<0) printf("R solo t%d cpu%d ns=%llu cy=%llu\n",a,r_cpu[a],(unsigned long long)r_ns[a],(unsigned long long)r_cy[a]);
      else {
        uint64_t os = r_s[a]>r_s[b]?r_s[a]:r_s[b], oe=r_e[a]<r_e[b]?r_e[a]:r_e[b];
        long long ov=(long long)oe-(long long)os;
        printf("R pair t%d,t%d cpu%d,%d ns=%llu,%llu cy=%llu,%llu overlap_ns=%lld | abs: c0=%llu,%llu s_ns=%llu,%llu (c0-2*s_ns)=%lld,%lld\n",a,b,r_cpu[a],r_cpu[b],
          (unsigned long long)r_ns[a],(unsigned long long)r_ns[b],(unsigned long long)r_cy[a],(unsigned long long)r_cy[b],ov,
          (unsigned long long)r_c0[a],(unsigned long long)r_c0[b],(unsigned long long)r_s[a],(unsigned long long)r_s[b],
          (long long)(r_c0[a]-2*r_s[a]),(long long)(r_c0[b]-2*r_s[b]));
      }
      fflush(stdout);
    }
  }
  return 0;
}

static volatile long flag __attribute__((aligned(64)))=0; static long ppN;
static void *pong(void*a){ (void)a; for(long i=0;i<ppN;i++){ while(flag!=2*i+1); flag=2*i+2; } return 0; }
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
  if(!strcmp(mode,"sweep")){ /* single thread pointer chase sweep, KB list */
    for(int k=2;k<argc;k++){
      bufsz=atol(argv[k])*1024; bufs[0]=aligned_alloc(4096,bufsz); setup_chase(bufs[0],bufsz,999);
      w_mem(2*bufsz/64,0);
      for(int rep=0;rep<2;rep++){ long n=100000; uint64_t c0=rdcycle(); w_mem(n,0); uint64_t c1=rdcycle();
        printf("sweep %ldKB rep%d cyc/load=%.2f\n",bufsz/1024,rep,(double)(c1-c0)/n);}
      free(bufs[0]);
    }
    return 0;
  }
  if(!strcmp(mode,"solo2x")){ /* single-thread control: work k and 2k */
    kind=argv[2]; iters=atol(argv[3]);
    if(argc>4){ bufsz=atol(argv[4])*1024; for(int i=0;i<2;i++){bufs[i]=aligned_alloc(4096,bufsz); setup_chase(bufs[i],bufsz,1234+i*77);} }
    for(int rep=0;rep<2;rep++){
      if(bufsz) w_mem(2*bufsz/64,0);
      uint64_t c0=rdcycle(); dowork(0); uint64_t c1=rdcycle();
      printf("solo2x %s 1x cy=%llu\n",kind,(unsigned long long)(c1-c0));
    }
    if(!strcmp(kind,"mem")){ /* interleave two chases in one thread: combined footprint 2*bufsz */
      void **p=(void**)bufs[0],**q=(void**)bufs[1];
      for(long i=0;i<4*bufsz/64;i++){asm volatile("ld %0,0(%0)\n ld %1,0(%1)":"+r"(p),"+r"(q)::"memory");}
      for(int rep=0;rep<2;rep++){
        uint64_t c0=rdcycle(); for(long i=0;i<iters;i++){asm volatile("ld %0,0(%0)\n ld %1,0(%1)":"+r"(p),"+r"(q)::"memory");} uint64_t c1=rdcycle();
        printf("solo2x mem two-chains-in-one-thread (footprint %ldKB) cy=%llu (each chain %ld loads)\n",2*bufsz/1024,(unsigned long long)(c1-c0),iters);
      }
      sink=p; sink=q;
    } else {
      long it=iters; iters=2*it;
      for(int rep=0;rep<2;rep++){ uint64_t c0=rdcycle(); dowork(0); uint64_t c1=rdcycle();
        printf("solo2x %s 2x cy=%llu\n",kind,(unsigned long long)(c1-c0)); }
    }
    return 0;
  }
  if(!strcmp(mode,"pp")){ /* ping-pong on a shared line: two threads */
    ppN=atol(argv[2]); long N=ppN;
    pthread_t th; pthread_create(&th,NULL,pong,NULL);
    for(int w=0;w<1;w++){}
    uint64_t n0=nsnow(),c0=rdcycle();
    for(long i=0;i<N;i++){ flag=2*i+1; while(flag!=2*i+2); }
    uint64_t c1=rdcycle(),n1=nsnow();
    pthread_join(th,NULL);
    printf("pp N=%ld round-trip: %.1f ns = %.1f cyc(by ns*2) rdcycle/rt=%.1f\n",N,(double)(n1-n0)/N,2.0*(n1-n0)/N,(double)(c1-c0)/N);
    /* control: same loop single-threaded (self ping) */
    flag=0; n0=nsnow();
    for(long i=0;i<N;i++){ flag=2*i+1; while(flag!=2*i+1); flag=2*i+2; while(flag!=2*i+2); }
    n1=nsnow(); printf("pp-selfcontrol N=%ld per-iter: %.1f ns\n",N,(double)(n1-n0)/N);
    return 0;
  }
  if(!strcmp(mode,"rdtime")){
    uint64_t a=rdtime(); w_lat(100000); uint64_t b=rdtime();
    printf("rdtime delta=%llu\n",(unsigned long long)(b-a)); return 0;
  }
  if(!strcmp(mode,"alive2")){ /* small stacks; then create/join reuse */
    int max=atoi(argv[2]); static volatile int stop2=0; pthread_t th[64]; int ok=0; pthread_attr_t at; pthread_attr_init(&at); pthread_attr_setstacksize(&at,65536);
    void *idle2(void*a){ (void)a; while(!stop2) futex(&stop2,FUTEX_WAIT,0); return 0; }
    void *quick(void*a){ return a; }
    for(int i=0;i<max;i++){ int e=pthread_create(&th[i],&at,idle2,NULL); if(e){printf("alive2: create #%d failed: %s\n",i+1,strerror(e));break;} ok++; }
    printf("alive2: %d extra threads concurrently alive (64KB stacks)\n",ok);
    stop2=1; futex(&stop2,FUTEX_WAKE,1000); for(int i=0;i<ok;i++) pthread_join(th[i],NULL);
    int seq=0; for(int i=0;i<10;i++){ pthread_t q; if(pthread_create(&q,&at,quick,NULL)==0){pthread_join(q,NULL);seq++;} }
    printf("alive2: sequential create+join succeeded %d/10\n",seq);
    return 0;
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
    if(argc>5){ bufsz=atol(argv[5])*1024; for(int i=0;i<NT;i++){ bufs[i]=aligned_alloc(4096,bufsz); memset(bufs[i],1,bufsz); setup_chase(bufs[i],bufsz,1234+i*77);} }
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
