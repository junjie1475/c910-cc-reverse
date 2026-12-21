#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <pthread.h>
#include <sched.h>
#include <time.h>
#include <unistd.h>
#include <sys/mman.h>
#include <stdatomic.h>

#define LINE 64
static double now(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+t.tv_nsec*1e-9;}
static void pin(int c){cpu_set_t s;CPU_ZERO(&s);CPU_SET(c,&s);if(sched_setaffinity(0,sizeof s,&s)){perror("pin");exit(1);}}
static uint64_t rng=88172645463325252ULL;
static uint64_t xr(void){rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;return rng;}

static void *big_alloc(size_t sz){
  size_t al=2u<<20; size_t s=(sz+al-1)/al*al;
  void *p=mmap(0,s+al,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
  if(p==MAP_FAILED){perror("mmap");exit(1);}
  uintptr_t a=((uintptr_t)p+al-1)&~(al-1);
  madvise((void*)a,s,MADV_HUGEPAGE);
  memset((void*)a,0,s);
  return (void*)a;
}
/* cyclic chase over n lines. CHASE=page: random page order, random line order inside each 4K page
   (one TLB miss per 64 loads); default: fully random line order */
static int pagelocal=0;
static void shuf(size_t *a,size_t n){for(size_t i=n-1;i>0;i--){size_t j=xr()%(i+1);size_t t=a[i];a[i]=a[j];a[j]=t;}}
static void build(char *b,size_t bytes){
  size_t n=bytes/LINE; size_t *perm=malloc(n*sizeof(size_t));
  if(pagelocal && bytes>=4096){
    size_t np=bytes/4096, lp=4096/LINE; size_t *pg=malloc(np*sizeof(size_t)); size_t ln[64];
    for(size_t i=0;i<np;i++)pg[i]=i; shuf(pg,np);
    size_t k=0; for(size_t i=0;i<np;i++){for(size_t j=0;j<lp;j++)ln[j]=j; shuf(ln,lp); for(size_t j=0;j<lp;j++)perm[k++]=pg[i]*lp+ln[j];}
    free(pg);
  } else { for(size_t i=0;i<n;i++)perm[i]=i; shuf(perm,n); }
  for(size_t i=0;i<n;i++) *(char**)(b+perm[i]*LINE)=b+perm[(i+1)%n]*LINE;
  free(perm);
}
static void thpreport(void){FILE*f=fopen("/proc/self/smaps_rollup","r");char l[256];long hp=-1,rss=-1;
  if(f){while(fgets(l,sizeof l,f)){if(!strncmp(l,"AnonHugePages:",14))hp=atol(l+14);if(!strncmp(l,"Rss:",4))rss=atol(l+4);}fclose(f);}
  fprintf(stderr,"[thp] Rss=%ldkB AnonHugePages=%ldkB\n",rss,hp);}
static char *volatile sinkp; static volatile uint64_t sinku;
static inline char* chase(char *p,long steps){
  for(long i=0;i<steps;i+=16){
#define S p=*(char**)p;
    S S S S S S S S S S S S S S S S
  }
  return p;
}
/* ns per load, chasing for >= ~mint seconds */
static double lat(char *b,size_t bytes,double mint){
  long n=bytes/LINE; char*p=b;
  p=chase(p,(n<16?16:n)*2); /* warm */
  long steps=1<<16; double t,dt;
  for(;;){t=now();p=chase(p,steps);dt=now()-t;if(dt>mint)break;steps*=2;}
  sinkp=p; return dt*1e9/steps;
}
static double addchain_ghz(void){
  long it=20000000; double t=now();
  uint64_t x=1;
  for(long i=0;i<it;i++){ __asm__ volatile("add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n add %0,%0,%0\n":"+r"(x)); }
  double dt=now()-t; sinku=x; return it*10/dt/1e9; /* approx GHz assuming 1-cycle add; loop overhead small */
}

static char *scrub; static size_t scrubsz=64u<<20;
static void do_scrub(void){uint64_t s=0;for(size_t i=0;i<scrubsz;i+=LINE){s+=scrub[i];} sinku=s; for(size_t i=0;i<scrubsz;i+=LINE)scrub[i]=(char)i;}

/* ---------- thrasher thread ---------- */
static atomic_int stopflag, ready;
struct thr{int core; char *buf; size_t bytes; int write;};
static void *thrash(void *a){
  struct thr *t=a; pin(t->core); uint64_t s=0; atomic_fetch_add(&ready,1);
  while(!atomic_load_explicit(&stopflag,memory_order_relaxed)){
    if(t->write) for(size_t i=0;i<t->bytes;i+=LINE) t->buf[i]++;
    else for(size_t i=0;i<t->bytes;i+=LINE) s+=t->buf[i];
  }
  sinku=s; return 0;
}
/* ---------- parallel chasers ---------- */
struct ch{int core; char *buf; size_t bytes; double res; pthread_barrier_t *bar;};
static void *chaser(void *a){
  struct ch *c=a; pin(c->core); pthread_barrier_wait(c->bar);
  c->res=lat(c->buf,c->bytes,0.3); pthread_barrier_wait(c->bar); return 0;
}

static int cmpd(const void*a,const void*b){double x=*(double*)a,y=*(double*)b;return x<y?-1:x>y;}

int main(int argc,char**argv){
  const char *mode=argv[1]; pagelocal=getenv("CHASE")&&!strcmp(getenv("CHASE"),"page"); atexit(thpreport);
  scrub=big_alloc(scrubsz);
  if(!strcmp(mode,"ghz")){ for(int c=0;c<4;c++){pin(c);printf("core %d add-chain GHz %.3f\n",c,addchain_ghz());} return 0;}
  if(!strcmp(mode,"lat")){ /* lat core kb... */
    int core=atoi(argv[2]); pin(core);
    printf("core %d GHz~%.3f\n",core,addchain_ghz());
    for(int i=3;i<argc;i++){size_t kb=atol(argv[i]); size_t by=kb<<10; char*b=big_alloc(by); build(b,by);
      double r[3]; for(int k=0;k<3;k++)r[k]=lat(b,by,0.15); qsort(r,3,sizeof(double),cmpd);
      printf("LAT core=%d kb=%zu ns=%.2f (min %.2f max %.2f)\n",core,kb,r[1],r[0],r[2]); fflush(stdout);
      munmap(b,by);} /* note: munmap of aligned ptr ok-ish */
    return 0;}
  if(!strcmp(mode,"intf")){ /* intf victimcore victimkb thrashcore thrashkb write */
    int vc=atoi(argv[2]); size_t vkb=atol(argv[3]); int tc=atoi(argv[4]); size_t tkb=atol(argv[5]); int wr=atoi(argv[6]);
    char *v=big_alloc(vkb<<10); build(v,vkb<<10);
    pthread_t th; struct thr t={tc,0,tkb<<10,wr};
    if(tc>=0){t.buf=big_alloc(t.bytes); atomic_store(&stopflag,0); atomic_store(&ready,0); pthread_create(&th,0,thrash,&t); while(atomic_load(&ready)<1); usleep(20000);}
    pin(vc); double r[5]; for(int k=0;k<5;k++)r[k]=lat(v,vkb<<10,0.1); qsort(r,5,sizeof(double),cmpd);
    if(tc>=0){atomic_store(&stopflag,1); pthread_join(th,0);}
    printf("INTF victim=c%d vkb=%zu thrash=c%d tkb=%zu wr=%d ns=%.2f (min %.2f max %.2f)\n",vc,vkb,tc,tkb,wr,r[2],r[0],r[4]); return 0;}
  if(!strcmp(mode,"par")){ /* par totalkb core... : each core chases totalkb/ncores privately, concurrently */
    size_t tkb=atol(argv[2]); int nc=argc-3; pthread_barrier_t bar; pthread_barrier_init(&bar,0,nc);
    struct ch c[8]; pthread_t th[8];
    for(int i=0;i<nc;i++){c[i].core=atoi(argv[3+i]); c[i].bytes=(tkb<<10)/nc; c[i].buf=big_alloc(c[i].bytes); build(c[i].buf,c[i].bytes); c[i].bar=&bar;}
    for(int i=0;i<nc;i++)pthread_create(&th[i],0,chaser,&c[i]);
    for(int i=0;i<nc;i++)pthread_join(th[i],0);
    printf("PAR total_kb=%zu n=%d per_kb=%zu ns:",tkb,nc,(tkb/nc)); for(int i=0;i<nc;i++)printf(" c%d=%.2f",c[i].core,c[i].res); printf("\n"); return 0;}
  if(!strcmp(mode,"xfer")){ /* xfer kb warmcore(-1 none) readcore : first-pass latency on readcore after warmcore read */
    size_t kb=atol(argv[2]); int wc=atoi(argv[3]); int rc=atoi(argv[4]); size_t by=kb<<10; long n=by/LINE;
    char *b=big_alloc(by); build(b,by);
    double first[7],second[7];
    for(int k=0;k<7;k++){
      for(int c=0;c<4;c++){pin(c);do_scrub();}
      if(wc>=0){pin(wc); char*p=b; p=chase(p,n*4); sinkp=p;}
      pin(rc); char*p=b; double t=now(); p=chase(p,n); double d1=now()-t; t=now(); p=chase(p,n); double d2=now()-t; sinkp=p;
      first[k]=d1*1e9/n; second[k]=d2*1e9/n;
    }
    qsort(first,7,sizeof(double),cmpd); qsort(second,7,sizeof(double),cmpd);
    printf("XFER kb=%zu warm=c%d read=c%d first_ns=%.2f (min %.2f max %.2f) second_ns=%.2f\n",kb,wc,rc,first[3],first[0],first[6],second[3]); return 0;}
  return 1;
}
