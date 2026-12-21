/* Physically-balanced page sets via /proc/self/pagemap (needs root to see PFNs).
   A "region" of n pages takes pages whose PFN residues mod R are consecutive (cursor k -> residue k%R),
   so it maps onto cache sets like a physically contiguous buffer for any cache with way size <= R*4KB. */
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <pthread.h>
#include <sched.h>
#include <time.h>
#include <unistd.h>
#include <fcntl.h>
#include <sys/mman.h>
#include <stdatomic.h>
#define LINE 64
#define PG 4096
#define R 1024
static double now(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+t.tv_nsec*1e-9;}
static void pin(int c){cpu_set_t s;CPU_ZERO(&s);CPU_SET(c,&s);if(sched_setaffinity(0,sizeof s,&s)){perror("pin");exit(1);}}
static uint64_t rng=88172645463325252ULL;
static uint64_t xr(void){rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;return rng;}
static void shuf(size_t *a,size_t n){if(n<2)return;for(size_t i=n-1;i>0;i--){size_t j=xr()%(i+1);size_t t=a[i];a[i]=a[j];a[j]=t;}}
static int cmpd(const void*a,const void*b){double x=*(double*)a,y=*(double*)b;return x<y?-1:x>y;}

static char **byres[R]; static int nres[R]; static long cursor=0;
static char **allpages; static long npool;
static void pool_init(size_t mb){
  size_t sz=mb<<20; char *p=mmap(0,sz,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS|MAP_POPULATE,-1,0);
  if(p==MAP_FAILED){perror("mmap");exit(1);} memset(p,1,sz);
  npool=sz/PG; allpages=malloc(npool*sizeof(char*));
  int fd=open("/proc/self/pagemap",O_RDONLY); if(fd<0){perror("pagemap");exit(1);}
  uint64_t *pm=malloc(npool*8); if(pread(fd,pm,npool*8,((uintptr_t)p/PG)*8)!=(ssize_t)(npool*8)){perror("pread");exit(1);} close(fd);
  for(int r=0;r<R;r++){byres[r]=malloc(npool/R*4*sizeof(char*)+64*sizeof(char*));nres[r]=0;}
  long zero=0; for(long i=0;i<npool;i++){uint64_t e=pm[i]; uint64_t pfn=e&((1ULL<<55)-1); if(!(e>>63)||pfn==0){zero++;continue;}
    int r=pfn%R; byres[r][nres[r]++]=p+i*PG; allpages[i]=p+i*PG;}
  int mn=1<<30,mx=0; for(int r=0;r<R;r++){if(nres[r]<mn)mn=nres[r];if(nres[r]>mx)mx=nres[r];}
  fprintf(stderr,"[pool] %zuMB pages=%ld unknownPFN=%ld per-residue min=%d max=%d\n",mb,npool,zero,mn,mx);
  if(zero>npool/2){fprintf(stderr,"PFNs unavailable (not root?)\n");exit(2);}
  free(pm);
}
/* balanced region of n pages (disjoint from previous regions) */
static char **region(long n){char **v=malloc(n*sizeof(char*));
  for(long i=0;i<n;i++){long k=cursor+i; int r=k%R; long o=k/R; if(o>=nres[r]){fprintf(stderr,"pool exhausted\n");exit(3);} v[i]=byres[r][o];}
  cursor+=n; return v;}
/* unbalanced control: random pages from pool (may collide with balanced ones; only used alone) */
static char **randregion(long n){char **v=malloc(n*sizeof(char*)); for(long i=0;i<n;i++)v[i]=allpages[xr()%npool]; return v;}
/* chase over pages: random page order, random line order within page; lines limited to bytes */
static char *build(char **pages,size_t bytes){
  long np=(bytes+PG-1)/PG; size_t *po=malloc(np*sizeof(size_t)); for(long i=0;i<np;i++)po[i]=i; shuf(po,np);
  long nl=bytes/LINE; char **seq=malloc(nl*sizeof(char*)); long k=0; size_t ln[64];
  for(long i=0;i<np;i++){long lim=(long)(bytes/LINE)-(long)po[i]*64; if(lim>64)lim=64; for(long j=0;j<lim;j++)ln[j]=j; shuf(ln,lim);
    for(long j=0;j<lim;j++)seq[k++]=pages[po[i]]+ln[j]*LINE;}
  for(long i=0;i<k;i++)*(char**)seq[i]=seq[(i+1)%k];
  char *h=seq[0]; free(seq); free(po); return h;}
static char *volatile sinkp;
static inline char* chase(char *p,long steps){for(long i=0;i<steps;i+=16){
#define S p=*(char**)p;
  S S S S S S S S S S S S S S S S } return p;}
static double lat(char *p,size_t bytes,double mint){long n=bytes/LINE; p=chase(p,(n<16?16:n)*2);
  long steps=1<<16; double t,dt; for(;;){t=now();p=chase(p,steps);dt=now()-t;if(dt>mint)break;steps*=2;} sinkp=p; return dt*1e9/steps;}
static double lat3(char*p,size_t by){double r[3];for(int k=0;k<3;k++)r[k]=lat(p,by,0.1);qsort(r,3,sizeof(double),cmpd);return r[1];}

static atomic_int stopflag,ready;
struct thr{int core; char *p;};
static void *thrash(void *a){struct thr*t=a;pin(t->core);char*p=t->p;atomic_fetch_add(&ready,1);
  while(!atomic_load_explicit(&stopflag,memory_order_relaxed))p=chase(p,4096); sinkp=p; return 0;}
struct ch{int core; char *p; size_t by; double res; pthread_barrier_t *bar;};
static void *chaser(void*a){struct ch*c=a;pin(c->core);pthread_barrier_wait(c->bar);c->res=lat(c->p,c->by,0.3);pthread_barrier_wait(c->bar);return 0;}

int main(int argc,char**argv){
  const char*mode=argv[1];
  pool_init(atoi(argv[2]));
  if(!strcmp(mode,"lat")||!strcmp(mode,"latrand")){ int core=atoi(argv[3]); pin(core); int bal=!strcmp(mode,"lat");
    for(int i=4;i<argc;i++){size_t kb=atol(argv[i]),by=kb<<10; long np=(by+PG-1)/PG; char**pg=bal?region(np):randregion(np);
      char*h=build(pg,by); printf("%s core=%d kb=%zu ns=%.2f\n",bal?"BAL":"RND",core,kb,lat3(h,by)); fflush(stdout); free(pg);}
    return 0;}
  if(!strcmp(mode,"par")){ size_t tkb=atol(argv[3]); int nc=argc-4; pthread_barrier_t bar; pthread_barrier_init(&bar,0,nc); struct ch c[8]; pthread_t th[8];
    for(int i=0;i<nc;i++){c[i].core=atoi(argv[4+i]); c[i].by=(tkb<<10)/nc; char**pg=region((c[i].by+PG-1)/PG); c[i].p=build(pg,c[i].by); c[i].bar=&bar;}
    for(int i=0;i<nc;i++)pthread_create(&th[i],0,chaser,&c[i]); for(int i=0;i<nc;i++)pthread_join(th[i],0);
    printf("PAR total_kb=%zu n=%d ns:",tkb,nc); double s=0; for(int i=0;i<nc;i++){printf(" c%d=%.2f",c[i].core,c[i].res);s+=c[i].res;} printf("  mean=%.2f\n",s/nc); return 0;}
  if(!strcmp(mode,"intf")){ /* intf pool vcore vkb tkb tcore... (each thrasher gets its own tkb region, chased) */
    int vc=atoi(argv[3]); size_t vkb=atol(argv[4]), tkb=atol(argv[5]); int nt=argc-6;
    char**vp=region((vkb<<10)/PG); char*vh=build(vp,vkb<<10);
    struct thr t[4]; pthread_t th[4]; atomic_store(&stopflag,0); atomic_store(&ready,0);
    for(int i=0;i<nt;i++){t[i].core=atoi(argv[6+i]); char**tp=region((tkb<<10)/PG); t[i].p=build(tp,tkb<<10); pthread_create(&th[i],0,thrash,&t[i]);}
    while(atomic_load(&ready)<nt); usleep(50000);
    pin(vc); double r[5]; for(int k=0;k<5;k++)r[k]=lat(vh,vkb<<10,0.1); qsort(r,5,sizeof(double),cmpd);
    atomic_store(&stopflag,1); for(int i=0;i<nt;i++)pthread_join(th[i],0);
    printf("INTF victim=c%d vkb=%zu thrashers=",vc,vkb); for(int i=0;i<nt;i++)printf("c%d,",t[i].core); printf(" tkb_each=%zu ns=%.2f (min %.2f max %.2f)\n",tkb,r[2],r[0],r[4]); return 0;}
  return 1;
}
