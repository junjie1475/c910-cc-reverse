#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <pthread.h>
#include <sched.h>
#include <time.h>
#include <stdatomic.h>
#include <unistd.h>
#include <sys/mman.h>

static inline uint64_t rdcyc(void){ uint64_t c; __asm__ volatile("rdcycle %0":"=r"(c)); return c; }
static inline double now(void){ struct timespec t; clock_gettime(CLOCK_MONOTONIC,&t); return t.tv_sec*1e9+t.tv_nsec; }
static void pin(int cpu){ cpu_set_t s; CPU_ZERO(&s); CPU_SET(cpu,&s); if(sched_setaffinity(0,sizeof s,&s)){perror("affinity");exit(1);} }
static int cmpd(const void*a,const void*b){ double x=*(double*)a,y=*(double*)b; return x<y?-1:x>y; }

/* build random cyclic chase over `bytes` with 64B lines; mode 0 = mmap(populate), 1 = malloc */
static void **build(size_t bytes, int mode, unsigned seed){
  char *m;
  if(mode==0){ m = mmap(0,bytes,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS|MAP_POPULATE,-1,0); if(m==MAP_FAILED){perror("mmap");exit(1);} }
  else { m = aligned_alloc(4096,bytes); }
  memset(m,0,bytes);
  size_t n=bytes/64; size_t *perm=malloc(n*sizeof *perm); for(size_t i=0;i<n;i++) perm[i]=i;
  unsigned s=seed;
  for(size_t i=n-1;i>0;i--){ s=s*1103515245u+12345u; size_t j=(s>>8)%(i+1); size_t t=perm[i];perm[i]=perm[j];perm[j]=t; }
  for(size_t i=0;i<n;i++) *(void**)(m+perm[i]*64)=m+perm[(i+1)%n]*64;
  free(perm); return (void**)m;
}
static void unbuild(void **p, size_t bytes, int mode){ if(mode==0) munmap(p,bytes); else free(p); }
static double chase(void **p0, long n, uint64_t *cyc){ void **p=p0; for(long i=0;i<n/4;i++) p=(void**)*p; /* warm */
  uint64_t c0=rdcyc(); for(long i=0;i<n;i++) p=(void**)*p; uint64_t c1=rdcyc();
  __asm__ volatile(""::"r"(p)); *cyc=c1-c0; return (double)(c1-c0)/n; }

#define N_ALU 20000000L
static uint64_t k_alu(void){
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
/* mixed: int adds + fp fmadd + L1 loads, all independent: front-end/issue bound */
static double *ldbuf;
#define N_MIX 10000000L
static uint64_t k_mix(void){
  uint64_t a=1,b=2,c=3,d=4; double x=1,y=2,z=3,w=4,m=0.9999,k=1e-9; double *q=ldbuf; double s0=0,s1=0;
  for(long i=0;i<N_MIX;i++){
    __asm__ volatile(
      "add %0,%0,%10\n fmadd.d %4,%4,%12,%13\n ld t0,0(%14)\n add %1,%1,%10\n fmadd.d %5,%5,%12,%13\n ld t1,8(%14)\n"
      "add %2,%2,%10\n fmadd.d %6,%6,%12,%13\n fld %8,16(%14)\n add %3,%3,%10\n fmadd.d %7,%7,%12,%13\n fld %9,24(%14)\n"
      :"+r"(a),"+r"(b),"+r"(c),"+r"(d),"+f"(x),"+f"(y),"+f"(z),"+f"(w),"=f"(s0),"=f"(s1):"r"(i),"r"(0),"f"(m),"f"(k),"r"(q):"t0","t1");
  }
  return a+b+c+d+(uint64_t)(x+y+z+w+s0+s1);
}

static atomic_int go, ready;
struct targ { int cpu; int kind; size_t bytes; double cpo; double ns; uint64_t sink; };
#define NCH 4000000L
static void *worker(void *v){
  struct targ *t=v; pin(t->cpu); void **p=0;
  if(t->kind==2) p=build(t->bytes,0,0x9e3779b9u*(unsigned)(t->cpu+1));
  if(t->kind==1){ ldbuf=aligned_alloc(64,4096); memset(ldbuf,0,4096); }
  if(t->kind==0) k_alu(); if(t->kind==1) k_mix();
  atomic_fetch_add(&ready,1); while(!atomic_load(&go));
  double t0=now(); uint64_t c0=rdcyc();
  if(t->kind==0){ t->sink=k_alu(); t->cpo=(double)(rdcyc()-c0)/(16.0*N_ALU); }
  else if(t->kind==1){ t->sink=k_mix(); t->cpo=(double)(rdcyc()-c0)/(12.0*N_MIX); }
  else { uint64_t cy; t->cpo=chase(p,NCH,&cy); unbuild(p,t->bytes,0); }
  t->ns=now()-t0;
  return 0;
}
static const char *kn[]={"alu16","mix12","chase"};
static void config(int kind, size_t bytes, int *cpus, int n){
  enum{REP=5}; double cpo[8][REP], ns[8][REP];
  for(int r=0;r<REP;r++){
    pthread_t th[8]; struct targ o[8]; memset(o,0,sizeof o); atomic_store(&go,0); atomic_store(&ready,0);
    for(int i=0;i<n;i++){ o[i].cpu=cpus[i]; o[i].kind=kind; o[i].bytes=bytes; pthread_create(&th[i],0,worker,&o[i]); }
    while(atomic_load(&ready)<n); atomic_store(&go,1);
    for(int i=0;i<n;i++){ pthread_join(th[i],0); cpo[i][r]=o[i].cpo; ns[i][r]=o[i].ns/1e6; }
  }
  printf("%-6s %4zuK cpus=",kn[kind],bytes/1024); for(int i=0;i<n;i++) printf("%d%s",cpus[i],i<n-1?",":""); printf("%*s",2*(4-n),"");
  for(int i=0;i<n;i++){ qsort(cpo[i],REP,sizeof(double),cmpd); qsort(ns[i],REP,sizeof(double),cmpd);
    printf(" | c%d cyc/op %.3f [%.3f..%.3f] wall %.1fms", cpus[i], cpo[i][REP/2], cpo[i][0], cpo[i][REP-1], ns[i][REP/2]); }
  printf("\n"); fflush(stdout);
}

int main(void){
  pin(0);
  printf("== A. chase size sweep alone on cpu0 & cpu3, mmap vs malloc (cyc/load, median of 5; 3 seeds) ==\n");
  size_t sz[]={4,8,16,24,32,40,48,56,64,80,96,128,256,512};
  for(int cpu=0;cpu<4;cpu+=3){ pin(cpu);
    for(size_t si=0;si<sizeof sz/sizeof sz[0];si++){
      printf("cpu%d %4zuK", cpu, sz[si]);
      for(int mode=0;mode<2;mode++){ printf("  %s:", mode?"malloc":"mmap");
        for(int seed=1;seed<=3;seed++){ double v[5]; for(int r=0;r<5;r++){ void **p=build(sz[si]*1024,mode,seed*7919u+r); uint64_t c; v[r]=chase(p,NCH,&c); unbuild(p,sz[si]*1024,mode);} qsort(v,5,sizeof(double),cmpd); printf(" %.2f",v[2]); } }
      printf("\n"); fflush(stdout);
    }
  }
  int pairs[6][2]={{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}}; int all[4]={0,1,2,3};
  printf("== B. positive control: 2 threads on SAME cpu (time-sliced) ==\n");
  { int s[2]={0,0}; config(0,0,s,2); int s1[1]={0}; config(0,0,s1,1); }
  printf("== C. co-run: alu16 and mix12 ==\n");
  for(int k=0;k<2;k++){ for(int c=0;c<4;c++){int one[1]={c}; config(k,0,one,1);} for(int p=0;p<6;p++) config(k,0,pairs[p],2); config(k,0,all,4); }
  printf("== D. co-run chase (mmap), per-thread private buffers ==\n");
  size_t csz[]={16*1024,24*1024,32*1024,48*1024};
  for(size_t si=0;si<4;si++){ for(int c=0;c<4;c++){int one[1]={c}; config(2,csz[si],one,1);} for(int p=0;p<6;p++) config(2,csz[si],pairs[p],2); config(2,csz[si],all,4); }
  return 0;
}
