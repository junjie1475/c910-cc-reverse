#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <pthread.h>
#include <sched.h>
#include <time.h>
#include <signal.h>
#include <setjmp.h>
#include <stdatomic.h>
#include <unistd.h>

static int have_cycle = 1;
static sigjmp_buf jb;
static void sigill(int s){ (void)s; siglongjmp(jb,1); }
static inline uint64_t rdcyc(void){ uint64_t c; if(!have_cycle) return 0; __asm__ volatile("rdcycle %0":"=r"(c)); return c; }
static inline uint64_t rdinst(void){ uint64_t c; __asm__ volatile("rdinstret %0":"=r"(c)); return c; }
static inline double now(void){ struct timespec t; clock_gettime(CLOCK_MONOTONIC,&t); return t.tv_sec*1e9+t.tv_nsec; }

static void pin(int cpu){ cpu_set_t s; CPU_ZERO(&s); CPU_SET(cpu,&s); if(sched_setaffinity(0,sizeof s,&s)){perror("affinity");exit(1);} }

/* ---- kernels ---- */
#define N_ALU 20000000L
static uint64_t k_alu(void){ /* 8 independent add chains, 16 adds per iter: throughput bound */
  uint64_t a=1,b=2,c=3,d=4,e=5,f=6,g=7,h=8;
  for(long i=0;i<N_ALU;i++){
    __asm__ volatile(
      "add %0,%0,%8\n add %1,%1,%8\n add %2,%2,%8\n add %3,%3,%8\n"
      "add %4,%4,%8\n add %5,%5,%8\n add %6,%6,%8\n add %7,%7,%8\n"
      "add %0,%0,%8\n add %1,%1,%8\n add %2,%2,%8\n add %3,%3,%8\n"
      "add %4,%4,%8\n add %5,%5,%8\n add %6,%6,%8\n add %7,%7,%8\n"
      :"+r"(a),"+r"(b),"+r"(c),"+r"(d),"+r"(e),"+r"(f),"+r"(g),"+r"(h):"r"(i));
  }
  return a+b+c+d+e+f+g+h;
}
#define N_DEP 20000000L
static uint64_t k_dep(void){ /* single dependent add chain: latency bound */
  uint64_t a=1;
  for(long i=0;i<N_DEP;i++){
    __asm__ volatile("add %0,%0,%1\n add %0,%0,%1\n add %0,%0,%1\n add %0,%0,%1\n"
                     "add %0,%0,%1\n add %0,%0,%1\n add %0,%0,%1\n add %0,%0,%1\n":"+r"(a):"r"(i));
  }
  return a;
}
#define N_MUL 10000000L
static uint64_t k_mul(void){ /* 8 independent mul chains: multiplier throughput */
  uint64_t a=1,b=2,c=3,d=4,e=5,f=6,g=7,h=8, m=3;
  for(long i=0;i<N_MUL;i++){
    __asm__ volatile(
      "mul %0,%0,%8\n mul %1,%1,%8\n mul %2,%2,%8\n mul %3,%3,%8\n"
      "mul %4,%4,%8\n mul %5,%5,%8\n mul %6,%6,%8\n mul %7,%7,%8\n"
      :"+r"(a),"+r"(b),"+r"(c),"+r"(d),"+r"(e),"+r"(f),"+r"(g),"+r"(h):"r"(m));
  }
  return a+b+c+d+e+f+g+h;
}
#define N_FP 10000000L
static uint64_t k_fma(void){ /* 8 independent fmadd chains: FPU throughput */
  double a=1,b=2,c=3,d=4,e=5,f=6,g=7,h=8, x=0.999999, y=1e-9;
  for(long i=0;i<N_FP;i++){
    __asm__ volatile(
      "fmadd.d %0,%0,%8,%9\n fmadd.d %1,%1,%8,%9\n fmadd.d %2,%2,%8,%9\n fmadd.d %3,%3,%8,%9\n"
      "fmadd.d %4,%4,%8,%9\n fmadd.d %5,%5,%8,%9\n fmadd.d %6,%6,%8,%9\n fmadd.d %7,%7,%8,%9\n"
      :"+f"(a),"+f"(b),"+f"(c),"+f"(d),"+f"(e),"+f"(f),"+f"(g),"+f"(h):"f"(x),"f"(y));
  }
  return (uint64_t)(a+b+c+d+e+f+g+h);
}
/* pointer chase over per-thread buffer of size chase_bytes (random cycle, 64B lines) */
static size_t chase_bytes = 40*1024;
#define N_CH 20000000L
static __thread void **chbuf;
static void chase_init(void){
  size_t n = chase_bytes/64; char *m = aligned_alloc(4096, chase_bytes); memset(m,0,chase_bytes);
  size_t *perm = malloc(n*sizeof *perm); for(size_t i=0;i<n;i++) perm[i]=i;
  unsigned s = 12345u ^ (unsigned)(uintptr_t)m;
  for(size_t i=n-1;i>0;i--){ s=s*1103515245u+12345u; size_t j=(s>>8)%(i+1); size_t t=perm[i];perm[i]=perm[j];perm[j]=t; }
  for(size_t i=0;i<n;i++) *(void**)(m+perm[i]*64) = m+perm[(i+1)%n]*64;
  free(perm); chbuf = (void**)m;
  void **p=chbuf; for(size_t i=0;i<4*n;i++) p=(void**)*p; /* warm */
}
static uint64_t k_chase(void){ void **p=chbuf; for(long i=0;i<N_CH;i++) p=(void**)*p; return (uint64_t)(uintptr_t)p; }

typedef uint64_t (*kfn)(void);
struct kern { const char *name; kfn f; double ops; int chase; };
static struct kern K[] = {
  {"alu8x", k_alu, 16.0*N_ALU, 0},
  {"dep",   k_dep, 8.0*N_DEP, 0},
  {"mul8x", k_mul, 8.0*N_MUL, 0},
  {"fma8x", k_fma, 8.0*N_FP, 0},
  {"chase40K", k_chase, 1.0*N_CH, 1},
  {"chase24K", k_chase, 1.0*N_CH, 2},
};

/* ---- co-run harness ---- */
static atomic_int go, ready;
struct targ { int cpu; struct kern *k; double ns; uint64_t cyc, inst; uint64_t sink; };
static void *worker(void *v){
  struct targ *t=v; pin(t->cpu);
  if(t->k->chase){ chase_bytes = t->k->chase==1 ? 40*1024 : 24*1024; chase_init(); }
  t->k->f(); /* warm-up run to raise freq / caches */
  atomic_fetch_add(&ready,1); while(!atomic_load(&go));
  double t0=now(); uint64_t c0=rdcyc(), i0=rdinst();
  t->sink = t->k->f();
  t->cyc=rdcyc()-c0; t->inst=rdinst()-i0; t->ns=now()-t0;
  if(t->k->chase) free(chbuf);
  return 0;
}
static void corun(struct kern *k, int *cpus, int n, struct targ *out){
  pthread_t th[8]; atomic_store(&go,0); atomic_store(&ready,0);
  for(int i=0;i<n;i++){ out[i].cpu=cpus[i]; out[i].k=k; pthread_create(&th[i],0,worker,&out[i]); }
  while(atomic_load(&ready)<n); atomic_store(&go,1);
  for(int i=0;i<n;i++) pthread_join(th[i],0);
}
static int cmpd(const void*a,const void*b){ double x=*(double*)a,y=*(double*)b; return x<y?-1:x>y; }

#define REP 5
static void config(struct kern *k, int *cpus, int n){
  double ns[8][REP], cyc[8][REP];
  for(int r=0;r<REP;r++){ struct targ o[8]; memset(o,0,sizeof o); corun(k,cpus,n,o);
    for(int i=0;i<n;i++){ ns[i][r]=o[i].ns/k->ops; cyc[i][r]=(double)o[i].cyc/k->ops; } }
  printf("%-9s cpus=", k->name); for(int i=0;i<n;i++) printf("%d%s",cpus[i],i<n-1?",":""); printf("%*s", 2*(4-n), "");
  for(int i=0;i<n;i++){ qsort(ns[i],REP,sizeof(double),cmpd); qsort(cyc[i],REP,sizeof(double),cmpd);
    printf(" | cpu%d ns/op med %.4f [min %.4f max %.4f] cyc/op med %.4f GHz %.3f", cpus[i], ns[i][REP/2], ns[i][0], ns[i][REP-1], cyc[i][REP/2], cyc[i][REP/2]/ns[i][REP/2]); }
  printf("\n"); fflush(stdout);
}

/* ---- ping-pong ---- */
static _Alignas(64) atomic_long flag;
#define NPP 200000
struct pp { int cpu, role; };
static void *ppw(void *v){ struct pp *p=v; pin(p->cpu);
  atomic_fetch_add(&ready,1); while(atomic_load(&ready)<2);
  if(p->role==0){ for(long i=0;i<NPP;i++){ atomic_store_explicit(&flag,2*i+1,memory_order_release); while(atomic_load_explicit(&flag,memory_order_acquire)!=2*i+2); } }
  else { for(long i=0;i<NPP;i++){ while(atomic_load_explicit(&flag,memory_order_acquire)!=2*i+1); atomic_store_explicit(&flag,2*i+2,memory_order_release); } }
  return 0; }
static double pingpong(int a, int b){
  pthread_t t1,t2; struct pp p1={a,0},p2={b,1}; atomic_store(&flag,0); atomic_store(&ready,0);
  pthread_create(&t2,0,ppw,&p2); double t0; 
  pthread_create(&t1,0,ppw,&p1); while(atomic_load(&ready)<2); t0=now();
  pthread_join(t1,0); pthread_join(t2,0); return (now()-t0)/NPP; }

int main(void){
  signal(SIGILL,sigill);
  if(sigsetjmp(jb,1)){ have_cycle=0; printf("rdcycle traps -> cycles unavailable\n"); }
  else { uint64_t c; __asm__ volatile("rdcycle %0":"=r"(c)); printf("rdcycle ok\n"); }
  signal(SIGILL,SIG_DFL);
  int ncpu = sysconf(_SC_NPROCESSORS_ONLN); printf("online cpus %d\n", ncpu);
  int pairs[6][2]={{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}}; int all[4]={0,1,2,3};
  for(int round=0; round<2; round++){
    printf("=== round %d ===\n", round);
    for(size_t ki=0; ki<sizeof K/sizeof K[0]; ki++){
      for(int c=0;c<4;c++){ int one[1]={c}; config(&K[ki],one,1); }
      for(int p=0;p<6;p++) config(&K[ki],pairs[p],2);
      config(&K[ki],all,4);
    }
  }
  printf("=== ping-pong round-trip ns (median of 5) ===\n");
  for(int a=0;a<4;a++) for(int b=0;b<4;b++){ if(a==b) continue; double v[5]; for(int r=0;r<5;r++) v[r]=pingpong(a,b); qsort(v,5,sizeof(double),cmpd);
    printf("pp %d<->%d med %.1f min %.1f max %.1f\n",a,b,v[2],v[0],v[4]); fflush(stdout); }
  return 0;
}
