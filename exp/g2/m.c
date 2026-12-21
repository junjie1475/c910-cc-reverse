#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
#include <unistd.h>
#include <pthread.h>
#include <sched.h>
#include <errno.h>

static inline uint64_t rdcyc(void){uint64_t x;asm volatile("rdcycle %0":"=r"(x));return x;}
static inline uint64_t rdtim(void){uint64_t x;asm volatile("rdtime %0":"=r"(x));return x;}
static inline uint64_t rdins(void){uint64_t x;asm volatile("rdinstret %0":"=r"(x));return x;}
static uint64_t ns(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec*1000000000ull+t.tv_nsec;}
static int TM=0; /* 0=clock_gettime ns, 1=rdcycle */
static uint64_t now(void){return TM?rdcyc():ns();}

static uint64_t rs=88172645463325252ull;
static uint64_t rnd(void){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return rs;}

#define LINE 64
/* build random cyclic chase over n lines of buf; order: page-grouped random */
static void **build(size_t bytes,int seed){
  size_t n=bytes/LINE; char *b; if(posix_memalign((void**)&b,4096,bytes))exit(9);
  memset(b,0,bytes);
  size_t *p=malloc(n*sizeof(size_t)); for(size_t i=0;i<n;i++)p[i]=i;
  rs=88172645463325252ull+seed*7919;
  for(size_t i=n-1;i>0;i--){size_t j=rnd()%i; size_t t=p[i];p[i]=p[j];p[j]=t;} /* Sattolo-ish */
  for(size_t i=0;i<n;i++){ *(void**)(b+p[i]*LINE)=(void*)(b+p[(i+1)%n]*LINE);} 
  void **s=(void**)(b+p[0]*LINE); free(p); return s;
}
static void * volatile sink;
static void **chase(void **p,size_t k){for(size_t i=0;i<k;i++)p=(void**)*p;return p;}

static double lat(size_t bytes,int seed,size_t minacc){
  void **p=build(bytes,seed); size_t n=bytes/LINE; size_t k=n*2; if(k<minacc)k=minacc;
  p=chase(p,n*2>20000?n*2:20000);
  uint64_t t0=now(); p=chase(p,k); uint64_t t1=now(); sink=p;
  return (double)(t1-t0)/k;
}

/* helper thread */
static volatile int stop=0, ready=0; static size_t HB=0; static volatile unsigned long hcnt=0;
static void *helper(void*a){
  void **p = HB? build(HB,99):0; if(p)p=chase(p,HB/LINE);
  __sync_fetch_and_add(&ready,1);
  uint64_t x=1; unsigned long it=0;
  while(!stop){ if(p)p=chase(p,256); else {for(int i=0;i<256;i++)x=x*3+1;} it++; hcnt=it; }
  sink=p; sink=(void*)x; printf("helper iters %lu\n",it); return 0;
}
static volatile long spinres;
static void *spin(void*a){uint64_t x=(uint64_t)a; for(long i=0;i<300000;i++)x=x*3+1; spinres+=x; return 0;}


static void pairlat(size_t s,int seed){
  void **p=build(s,seed); size_t n=s/LINE; size_t k=n*4; if(k<200000)k=200000;
  p=chase(p,n*3);
  unsigned long h0=hcnt; uint64_t t0=ns(); p=chase(p,k); uint64_t t1=ns(); unsigned long h1=hcnt; sink=p;
  double hl = (h1>h0)? (double)(t1-t0)/((h1-h0)*256.0) : -1;
  printf("helper %zu KB  main %zu KB  main_lat %.2f ns  helper_lat %.2f ns  (helper loads %lu)\n",HB>>10,s>>10,(double)(t1-t0)/k,hl,(h1-h0)*256);
}
static void mix(size_t s,size_t h){
  void **p=build(s,1), **q=h?build(h,2):0; size_t n=s/LINE+h/LINE; size_t k=n*4; if(k<200000)k=200000;
  for(size_t i=0;i<n*3;i++){p=(void**)*p; if(q)q=(void**)*(void**)((uintptr_t)q|((uintptr_t)p&0));}
  uint64_t t0=ns();
  for(size_t i=0;i<k;i++){p=(void**)*p; if(q)q=(void**)*(void**)((uintptr_t)q+((uintptr_t)p&0));}
  uint64_t t1=ns(); sink=p; sink=q;
  printf("mix single-thread S %zu KB + H %zu KB : ns per step %.2f\n",s>>10,h>>10,(double)(t1-t0)/k);
}
int main(int argc,char**argv){
  setvbuf(stdout,0,_IONBF,0);
  const char*m=argv[1];
  if(!strcmp(m,"probe")){
    printf("nproc_onln %ld conf %ld\n",sysconf(_SC_NPROCESSORS_ONLN),sysconf(_SC_NPROCESSORS_CONF));
    cpu_set_t cs; CPU_ZERO(&cs); int r=sched_getaffinity(0,sizeof cs,&cs); printf("getaffinity r=%d cnt=%d\n",r,CPU_COUNT(&cs));
    uint64_t a=ns(); for(volatile int i=0;i<100000;i++); uint64_t b=ns(); printf("clock_gettime delta %lu ns\n",b-a);
    a=rdtim(); for(volatile int i=0;i<100000;i++); b=rdtim(); printf("rdtime delta %lu\n",b-a);
    a=rdins(); for(volatile int i=0;i<100000;i++); b=rdins(); printf("rdinstret delta %lu\n",b-a);
    a=rdcyc(); uint64_t c=ns(); for(volatile int i=0;i<100000;i++); b=rdcyc(); uint64_t d=ns(); printf("rdcycle delta %lu ; ns %lu ; ratio cyc/ns %.4f\n",b-a,d-c,(double)(b-a)/(d-c));
    return 0;
  }
  if(!strcmp(m,"threads")){
    int K=atoi(argv[2]); pthread_t t[64]; int ok=0;
    uint64_t a=ns(); spin((void*)1); uint64_t b=ns(); printf("single spin %lu ns\n",b-a);
    a=ns();
    for(int i=0;i<K;i++){int r=pthread_create(&t[i],0,spin,(void*)(long)(i+2)); if(r){printf("create %d failed: %d %s\n",i,r,strerror(r));break;} ok++;}
    spin((void*)1);
    for(int i=0;i<ok;i++)pthread_join(t[i],0);
    b=ns(); printf("K=%d created=%d total(main+K spins) %lu ns  \n",K,ok,b-a);
    return 0;
  }
  if(!strcmp(m,"sweep")){
    TM=atoi(argv[2]);
    size_t sz[]={4<<10,8<<10,16<<10,24<<10,32<<10,48<<10,64<<10,96<<10,128<<10,192<<10,256<<10,384<<10,512<<10,768<<10,1<<20,1536<<10,2<<20,3<<20,4<<20,6<<20,8<<20,12<<20,16<<20};
    int lo=atoi(argv[3]),hi=atoi(argv[4]);
    for(int i=lo;i<=hi&&i<(int)(sizeof sz/sizeof*sz);i++) printf("size %zu KB lat %.2f\n",sz[i]>>10,lat(sz[i],i,100000));
    return 0;
  }
  if(!strcmp(m,"inter")){ /* inter TM HBkb S1kb S2kb ... */
    TM=atoi(argv[2]); HB=(size_t)atol(argv[3])<<10; pthread_t t;
    pthread_create(&t,0,helper,0); while(!ready);
    for(int i=4;i<argc;i++){size_t s=(size_t)atol(argv[i])<<10; printf("helper %zu KB  size %zu KB lat %.2f\n",HB>>10,s>>10,lat(s,i,100000));}
    stop=1; pthread_join(t,0); return 0;
  }
  if(!strcmp(m,"list")){TM=atoi(argv[2]); for(int i=3;i<argc;i++){size_t s=(size_t)atol(argv[i])<<10; printf("size %zu KB lat %.2f\n",s>>10,lat(s,i,200000));} return 0;}
  if(!strcmp(m,"pair")){HB=(size_t)atol(argv[2])<<10; pthread_t t; pthread_create(&t,0,helper,0); while(!ready);
    for(int i=3;i<argc;i++)pairlat((size_t)atol(argv[i])<<10,i); stop=1; pthread_join(t,0); return 0;}
  if(!strcmp(m,"mix")){mix((size_t)atol(argv[2])<<10,(size_t)atol(argv[3])<<10); return 0;}
  return 1;
}
