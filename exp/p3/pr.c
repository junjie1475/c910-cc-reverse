#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>

static inline uint64_t rdcyc(void){uint64_t x; asm volatile("rdcycle %0":"=r"(x)::"memory"); return x;}
static inline uint64_t now(void){ asm volatile("fence":::"memory"); uint64_t c=rdcyc(); asm volatile("fence":::"memory"); return c;}
static uint64_t rs=88172645463325252ull;
static inline uint64_t rnd(void){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return rs;}

#define ARENA (136ull<<20)
#define SWEEP (32ull<<20)
static char *arena, *sweepbuf;
static volatile uint64_t sink;
static void sweep(void){ uint64_t s=0; for(uint64_t i=0;i<SWEEP;i+=64) s+=*(volatile uint64_t*)(sweepbuf+i); sink+=s; }
static void delay(long k){ uint64_t x=1; for(long i=0;i<k;i++){ asm volatile("mul %0,%0,%0\n addi %0,%0,1":"+r"(x)); } sink+=x; }

#define NREG 128
#define RSP (1<<20)
static int rord[NREG];

// probe experiment. tm: 0 = independent-load training, 1 = dependent chase training
// returns average cycles per probe
static double probe(int tm, long s, int dir, int T, int d){
  // d >= 0 : probe at index T-1+d (d=0 => last trained line, positive control)
  // d < 0  : probe behind start, index d (i.e. -1,-2..) relative to first trained line
  for(int i=0;i<NREG;i++) rord[i]=i;
  for(int i=NREG-1;i>0;i--){int j=rnd()%(i+1);int t=rord[i];rord[i]=rord[j];rord[j]=t;}
  char *P[NREG];
  for(int r=0;r<NREG;r++){
    char *B = arena + (long)r*RSP + (256<<10) + (long)r*4160;
    for(int i=0;i<T;i++){ char *a=B+(long)dir*i*s; *(void**)a = (i+1<T)? (void*)(B+(long)dir*(i+1)*s) : (void*)a; }
    long pi = d>=0 ? (T-1+d) : d;
    if(T==0 && d>=0) pi = d;
    P[r] = B + (long)dir*pi*s;
  }
  for(int k=0;k<NREG;k++){ *(void**)P[rord[k]] = P[rord[(k+1)%NREG]]; }
  sweep();
  // train regions in a different random order
  int tord[NREG]; for(int i=0;i<NREG;i++) tord[i]=i;
  for(int i=NREG-1;i>0;i--){int j=rnd()%(i+1);int t=tord[i];tord[i]=tord[j];tord[j]=t;}
  uint64_t acc=0;
  for(int k=0;k<NREG;k++){
    char *B = arena + (long)tord[k]*RSP + (256<<10) + (long)tord[k]*4160;
    if(tm==0){ for(int i=0;i<T;i++) acc += *(volatile uint64_t*)(B+(long)dir*i*s+8); }
    else if(T>0){ void *p=B; for(int i=0;i<T;i++) p=*(void**)p; acc+=(uint64_t)p; }
    asm volatile("fence":::"memory");
    delay(600);
  }
  sink+=acc;
  void *p = P[rord[0]];
  uint64_t t0=now();
  for(int k=0;k<NREG;k++) p=*(void**)p;
  uint64_t t1=now();
  sink+=(uint64_t)p;
  return (double)(t1-t0)/NREG;
}

// streaming independent loads through index array
static double stream(long s, int order, long n, uint64_t *idx){
  char *B = arena + (32<<20);
  for(long k=0;k<n;k++) idx[k]=k;
  if(order==1) for(long k=n-1;k>0;k--){long j=rnd()%(k+1);uint64_t t=idx[k];idx[k]=idx[j];idx[j]=t;}
  if(order==2){ for(long k=0;k<n;k++) idx[k]=n-1-k; }
  for(long k=0;k<n;k++) idx[k] = (uint64_t)(B + idx[k]*s);
  sweep();
  uint64_t acc=0;
  uint64_t t0=now();
  for(long k=0;k<n;k++) acc += *(volatile uint64_t*)idx[k];
  uint64_t t1=now();
  sink+=acc;
  return (double)(t1-t0)/n;
}

int main(int argc,char**argv){
  setvbuf(stdout,0,_IONBF,0);
  const char *mode=argv[1];
  if(argc>3) rs ^= strtoull(argv[3],0,0)*0x9E3779B97F4A7C15ull;
  arena = aligned_alloc(1<<20, ARENA); sweepbuf = aligned_alloc(1<<20, SWEEP);
  if(!arena||!sweepbuf){printf("alloc fail\n");return 1;}
  for(uint64_t i=0;i<ARENA;i+=4096) arena[i]=1;
  for(uint64_t i=0;i<SWEEP;i+=4096) sweepbuf[i]=1;
  if(!strcmp(mode,"probe")){
    int tm = atoi(argv[2]);
    long ss[] = {64,128,256,1024,4096};
    int ds[] = {0,1,4,8,-2}; int dsel=atoi(argv[4]);
    for(int dir=dsel; dir==dsel; dir-=2)
    for(int si=0; si<5; si++){
      printf("probe tm=%d dir=%+d stride=%ld T=16 :", tm, dir, ss[si]);
      for(int di=0; di<5; di++){
        double a=probe(tm, ss[si], dir, 16, ds[di]);
        double b=probe(tm, ss[si], dir, 16, ds[di]);
        printf(" d%+d=%.1f/%.1f", ds[di], a, b);
      }
      printf("\n");
    }
    // training-length sweep at stride 64 (and control T=0,1)
    int Ts[] = {0,1,32};
    for(int dir=dsel; dir==dsel; dir-=2)
    for(int ti=0; ti<3; ti++){
      printf("probeT tm=%d dir=%+d stride=64 T=%d :", tm, dir, Ts[ti]);
      for(int di=0; di<4; di++){
        if(Ts[ti]==0 && ds[di]==0) { printf(" d+0=NA"); continue; }
        double a=probe(tm, 64, dir, Ts[ti], ds[di]);
        double b=probe(tm, 64, dir, Ts[ti], ds[di]);
        printf(" d%+d=%.1f/%.1f", ds[di], a, b);
      }
      printf("\n");
    }
    return 0;
  }
  if(!strcmp(mode,"stream")){
    long n=8192;
    uint64_t *idx = malloc(n*8);
    long ss[]={64,128,256,512,1024,2048,4096};
    for(int rep=0;rep<2;rep++)
    for(int si=0;si<7;si++){
      double a=stream(ss[si],0,n,idx), c=stream(ss[si],2,n,idx), b=stream(ss[si],1,n,idx);
      printf("stream rep=%d stride=%ld asc=%.2f desc=%.2f random=%.2f\n", rep, ss[si], a, c, b);
    }
    // footprint check for L1-resident reference
    return 0;
  }
  return 0;
}
