#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <pthread.h>
#include <sched.h>
#include <time.h>
#include <unistd.h>
#include <sys/mman.h>

static inline uint64_t rdcyc(void){ uint64_t c; __asm__ volatile("rdcycle %0":"=r"(c)); return c; }
static void pin(int cpu){ cpu_set_t s; CPU_ZERO(&s); CPU_SET(cpu,&s); if(sched_setaffinity(0,sizeof s,&s)){perror("affinity");exit(1);} }
static int cmpd(const void*a,const void*b){ double x=*(double*)a,y=*(double*)b; return x<y?-1:x>y; }
static void **build(size_t bytes, unsigned seed){
  char *m = mmap(0,bytes,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS|MAP_POPULATE,-1,0); if(m==MAP_FAILED){perror("mmap");exit(1);}
  memset(m,0,bytes);
  size_t n=bytes/64; size_t *perm=malloc(n*sizeof *perm); for(size_t i=0;i<n;i++) perm[i]=i;
  unsigned s=seed; for(size_t i=n-1;i>0;i--){ s=s*1103515245u+12345u; size_t j=(s>>8)%(i+1); size_t t=perm[i];perm[i]=perm[j];perm[j]=t; }
  for(size_t i=0;i<n;i++) *(void**)(m+perm[i]*64)=m+perm[(i+1)%n]*64;
  free(perm); return (void**)m;
}
#define NCH 4000000L
static double chase(void **p0){ void **p=p0; for(long i=0;i<NCH/4;i++) p=(void**)*p;
  uint64_t c0=rdcyc(); for(long i=0;i<NCH;i++) p=(void**)*p; uint64_t c1=rdcyc(); __asm__ volatile(""::"r"(p)); return (double)(c1-c0)/NCH; }

static pthread_barrier_t bar;
struct targ { int cpu, idx; size_t bytes; int tries; double alone, co[5], alone_after; };
#define REP 5
static void *worker(void *v){
  struct targ *t=v; pin(t->cpu); void **p=0;
  for(int ph=0; ph<2; ph++){
    if(ph==t->idx){ /* the other thread is blocked in the barrier (futex sleep) */
      for(t->tries=1;t->tries<=40;t->tries++){ p=build(t->bytes, 0x1234567u*t->tries + 77u*t->cpu); t->alone=chase(p); if(t->alone<4.0) break; /* keep bad mapping to force fresh pages */ }
    }
    pthread_barrier_wait(&bar);
  }
  for(int r=0;r<REP;r++){ pthread_barrier_wait(&bar); t->co[r]=chase(p); }
  pthread_barrier_wait(&bar);
  for(int ph=0; ph<2; ph++){ if(ph==t->idx) t->alone_after=chase(p); pthread_barrier_wait(&bar); }
  return 0;
}
static void pairrun(int a, int b, size_t bytes){
  pthread_t th[2]; struct targ o[2]; memset(o,0,sizeof o); pthread_barrier_init(&bar,0,2);
  o[0].cpu=a; o[0].idx=0; o[1].cpu=b; o[1].idx=1; o[0].bytes=o[1].bytes=bytes;
  for(int i=0;i<2;i++) pthread_create(&th[i],0,worker,&o[i]);
  for(int i=0;i<2;i++) pthread_join(th[i],0);
  pthread_barrier_destroy(&bar);
  printf("S=%2zuK pair %d,%d :", bytes/1024, a, b);
  for(int i=0;i<2;i++){ double c[REP]; memcpy(c,o[i].co,sizeof c); qsort(c,REP,sizeof(double),cmpd);
    printf("  cpu%d alone %.2f (tries %d) co-run med %.2f [%.2f..%.2f] alone-after %.2f |", o[i].cpu, o[i].alone, o[i].tries, c[REP/2], c[0], c[REP-1], o[i].alone_after); }
  printf("\n"); fflush(stdout);
}
int main(void){
  int pairs[6][2]={{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}};
  printf("== control: single-thread latency at combined size 2S, 12 fresh allocations each (cpu0, cpu2) ==\n");
  size_t cs[]={48,64,80};
  for(int c=0;c<=2;c+=2){ pin(c); for(int k=0;k<3;k++){ double v[12]; for(int i=0;i<12;i++){ void **p=build(cs[k]*1024, 999u*i+c); v[i]=chase(p); } qsort(v,12,sizeof(double),cmpd);
    printf("cpu%d %zuK alone: min %.2f med %.2f max %.2f\n", c, cs[k], v[0], v[6], v[11]); fflush(stdout);} }
  printf("== pairs with verified-L1-resident private buffers ==\n");
  size_t sz[]={24*1024,32*1024,40*1024};
  for(int rep=0;rep<2;rep++) for(int s=0;s<3;s++) for(int p=0;p<6;p++) pairrun(pairs[p][0],pairs[p][1],sz[s]);
  return 0;
}
