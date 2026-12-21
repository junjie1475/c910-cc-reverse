#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>

static int use_gt = 0;
static inline uint64_t rdcyc(void){uint64_t x; asm volatile("rdcycle %0":"=r"(x)::"memory"); return x;}
static inline uint64_t rdtim(void){uint64_t x; asm volatile("rdtime %0":"=r"(x)::"memory"); return x;}
static inline uint64_t rdins(void){uint64_t x; asm volatile("rdinstret %0":"=r"(x)::"memory"); return x;}
static inline uint64_t gtns(void){struct timespec t; clock_gettime(CLOCK_MONOTONIC,&t); return t.tv_sec*1000000000ull+t.tv_nsec;}
static inline uint64_t now(void){ if(use_gt) return gtns(); asm volatile("fence":::"memory"); uint64_t c=rdcyc(); asm volatile("fence":::"memory"); return c;}

static uint64_t rs=88172645463325252ull;
static inline uint64_t rnd(void){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return rs;}

#define ARENA (176ull<<20)
#define SWEEP (32ull<<20)
static char *arena, *sweepbuf;
static uint64_t arena_off = 0;
static volatile uint64_t sink;

static void sweep(void){
  uint64_t s=0;
  for(uint64_t i=0;i<SWEEP;i+=64) s+=*(volatile uint64_t*)(sweepbuf+i);
  sink+=s;
}
static char *getregion(uint64_t bytes){
  bytes = (bytes + (256<<10) + 4095) & ~4095ull; // padding/gap
  if(arena_off + bytes > ARENA){ printf("arena overflow\n"); exit(1);} 
  char *r = arena + arena_off;
  arena_off += bytes;
  return r;
}
static void *chase(void *p, long n){
  for(long i=0;i<n;i++){ p=*(void**)p; }
  return p;
}
// build chain over addresses base + idx[k]*stride  (stride signed)
static double run_chain(char *base, long n, long stride, int order, long *perm){
  // order 0 = in order k=0..n-1 ; 1 = random permutation; 2 = page-local random (pages in order)
  for(long k=0;k<n;k++) perm[k]=k;
  if(order==1){ for(long k=n-1;k>0;k--){long j=rnd()%(k+1); long t=perm[k];perm[k]=perm[j];perm[j]=t;} }
  if(order==2){ long per = 4096/ (stride<0?-stride:stride); if(per<1)per=1;
    for(long b=0;b<n;b+=per){ long e=b+per<n?b+per:n; for(long k=e-1;k>b;k--){long j=b+rnd()%(k-b+1); long t=perm[k];perm[k]=perm[j];perm[j]=t;} } }
  for(long k=0;k<n;k++){
    char *a = base + perm[k]*stride;
    char *b = base + perm[(k+1)%n]*stride;
    *(void**)a = (k+1<n)? (void*)b : (void*)a;
  }
  return 0;
}
static double time_chain(char *start, long n){
  void *p = start;
  uint64_t t0=now();
  p = chase(p, n);
  uint64_t t1=now();
  sink += (uint64_t)p;
  return (double)(t1-t0)/n;
}

int main(int argc,char**argv){
  const char *mode = argc>1?argv[1]:"timer";
  if(argc>2 && argv[2][0]=='g') use_gt=1;
  if(argc>3) rs ^= strtoull(argv[3],0,0)*0x9E3779B97F4A7C15ull;
  setvbuf(stdout,0,_IONBF,0);
  if(!strcmp(mode,"timer")){
    uint64_t c0=rdcyc(), t0=rdtim(), i0=rdins(), g0=gtns();
    volatile uint64_t x=0; for(int i=0;i<1000000;i++) x+=i;
    uint64_t c1=rdcyc(), t1=rdtim(), i1=rdins(), g1=gtns();
    printf("timer: cyc %lu tim %lu ins %lu gtns %lu\n", c1-c0,t1-t0,i1-i0,g1-g0);
    c0=rdcyc(); t0=rdtim(); i0=rdins(); g0=gtns();
    for(int i=0;i<4000000;i++) x+=i;
    c1=rdcyc(); t1=rdtim(); i1=rdins(); g1=gtns();
    printf("timer4x: cyc %lu tim %lu ins %lu gtns %lu\n", c1-c0,t1-t0,i1-i0,g1-g0);
    return 0;
  }
  arena = aligned_alloc(1<<20, ARENA);
  sweepbuf = aligned_alloc(1<<20, SWEEP);
  if(!arena||!sweepbuf){printf("alloc fail\n");return 1;}
  for(uint64_t i=0;i<ARENA;i+=4096) arena[i]=1;
  for(uint64_t i=0;i<SWEEP;i+=4096) sweepbuf[i]=1;
  long *perm = malloc(sizeof(long)*(1<<21));
  if(!strcmp(mode,"lat")){
    // random chase latency vs footprint, stride 64
    long fps[] = {8<<10,16<<10,32<<10,64<<10,128<<10,256<<10,512<<10,1<<20,2<<20,4<<20,8<<20,16<<20,32<<20,64<<20};
    for(int f=0; f<14; f++){
      long n = fps[f]/64;
      char *base = getregion(fps[f]);
      // build random chain once, warm it with 2 passes, then time pass
      for(long k=0;k<n;k++) perm[k]=k;
      for(long k=n-1;k>0;k--){long j=rnd()%(k+1); long t=perm[k];perm[k]=perm[j];perm[j]=t;}
      for(long k=0;k<n;k++) *(void**)(base+perm[k]*64) = base+perm[(k+1)%n]*64;
      void *p=base+perm[0]*64;
      long steps = n<65536? 65536 : n;
      p=chase(p,n);
      uint64_t t0=now(); p=chase(p,steps); uint64_t t1=now();
      sink+=(uint64_t)p;
      printf("lat fp=%ldKB cyc/acc=%.2f\n", fps[f]>>10, (double)(t1-t0)/steps);
    }
    return 0;
  }
  if(!strcmp(mode,"pat")){
    long strides[32] = {64,-64,128,-128,256,-256,512,-512,1024,-1024,2048,-2048,4096,-4096};
    int ns = 14;
    if(argc>4){ ns=0; for(int i=4;i<argc;i++) strides[ns++]=strtol(argv[i],0,0); }
    long n = 2048;
    char *starts[32][3]; double res[32][3];
    for(int rep=0; rep<3; rep++){
      arena_off = 0;
      for(int s=0;s<ns;s++) for(int o=0;o<3;o++){
        long st = strides[s]; long as = st<0?-st:st;
        starts[s][o]=0;
        if(o==2 && as>=4096) continue;
        long fp = n*as;
        char *r = getregion(fp);
        char *base = st>0 ? r : r + fp - as;
        run_chain(base, n, st, o, perm);
        starts[s][o] = base + perm[0]*st;
      }
      sweep();
      for(int s=0;s<ns;s++) for(int o=0;o<3;o++) res[s][o] = starts[s][o]? time_chain(starts[s][o], n) : -1;
      for(int s=0;s<ns;s++) printf("pat rep=%d stride=%ld ordered=%.2f random=%.2f pagelocalrand=%.2f\n", rep, strides[s], res[s][0], res[s][1], res[s][2]);
    }
    return 0;
  }
  if(!strcmp(mode,"pair")){
    long deltas[] = {0, 8, 32, 64, -64, 128, -128, 192, 256, 512, 4096};
    int nd = 11; long n = 1024;
    long nslots = (128<<20)/8192;
    for(int rep=0;rep<2;rep++){
      arena_off = 0;
      char *base = getregion(128<<20);
      for(long k=0;k<nslots;k++) perm[k]=k;
      for(long k=nslots-1;k>0;k--){long j=rnd()%(k+1); long t=perm[k];perm[k]=perm[j];perm[j]=t;}
      for(int d=0; d<nd; d++){
        long dl = deltas[d]; long *sl = perm + d*n;
        for(long k=0;k<n;k++){
          char *a = base + sl[k]*8192 + 2048;
          char *nx = base + sl[(k+1)%n]*8192 + 2048;
          if(dl==0){ *(void**)a = nx; }
          else { *(void**)a = a+dl; *(void**)(a+dl) = nx; }
        }
      }
      sweep();
      for(int d=0; d<nd; d++){
        long dl = deltas[d]; long *sl = perm + d*n;
        void *p = base + sl[0]*8192 + 2048;
        uint64_t t0=now(); p=chase(p, dl? 2*n : n); uint64_t t1=now();
        sink+=(uint64_t)p;
        printf("pair rep=%d delta=%ld cyc/pair=%.2f\n", rep, dl, (double)(t1-t0)/n);
      }
    }
    return 0;
  }
  return 0;
}
