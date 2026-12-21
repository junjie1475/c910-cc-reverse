#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
extern long probe_block(const uint8_t *c);
extern void *wait_chain(void *p);
extern char interf_base[];
#define NB 256
#define MAXM 16384
static inline uint64_t rdcyc(void){uint64_t x; asm volatile("rdcycle %0":"=r"(x)::"memory"); return x;}
static uint64_t rs=88172645463325252ull;
static uint64_t rnd(void){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return rs;}
static uint8_t pats[3][NB];
static uint8_t icond[MAXM+16];
volatile void *vsink; volatile long lsink;
static void *chains[3];
typedef long (*ifn)(const uint8_t*);

static void *mkchain(size_t bytes){
  size_t n=bytes/64; char *a=aligned_alloc(4096,bytes); size_t *perm=malloc(n*sizeof(size_t));
  for(size_t i=0;i<n;i++)perm[i]=i;
  for(size_t i=n-1;i>0;i--){size_t j=rnd()%(i+1);size_t t=perm[i];perm[i]=perm[j];perm[j]=t;}
  for(size_t i=0;i<n;i++) *(void**)(a+perm[i]*64)=(void*)(a+perm[(i+1)%n]*64);
  void *p=a+perm[0]*64; free(perm); return p;
}

static long __attribute__((noinline)) slot(void *p, long r, long M){
  vsink=wait_chain(p);
  ifn f=(ifn)(interf_base+16*(MAXM-M));
  long s=0;
  for(long k=0;k<r;k++) s+=f(icond);
  return s;
}

#define T 16
static uint64_t tim[T+1], slotc[T+1]; static long cnt[T+1];
/* one trial: T training iterations with P, slot params (w,r,M) before the final (measured) execution with pattern sel */
static void trial(int sel,int w,long r,long M,const char *tag){
  for(int t=0;t<=T;t++){
    long last=(t==T), pre=(t==T-1);
    const uint8_t *pat=pats[last*sel];
    uint64_t c0=rdcyc(); long n=probe_block(pat); uint64_t c1=rdcyc();
    tim[t]=c1-c0; cnt[t]=n;
    void *p=chains[pre*w]; long rr=pre*r; long MM=1+pre*(M-1);
    uint64_t c2=rdcyc(); lsink=slot(p,rr,MM); uint64_t c3=rdcyc();
    slotc[t]=c3-c2;
  }
  printf("%s sel=%d w=%d r=%ld M=%ld | t0=%llu t1=%llu t%d=%llu t%d=%llu MEAS=%llu nt=%ld | slot_pre=%llu slot_base=%llu\n",
    tag,sel,w,r,M,(unsigned long long)tim[0],(unsigned long long)tim[1],T-2,(unsigned long long)tim[T-2],T-1,(unsigned long long)tim[T-1],
    (unsigned long long)tim[T],cnt[T],(unsigned long long)slotc[T-1],(unsigned long long)slotc[T-2]);
}
int main(int argc,char**argv){
  int mode=argc>1?atoi(argv[1]):0;
  for(int i=0;i<NB;i++){pats[0][i]=rnd()&1; pats[1][i]=!pats[0][i]; pats[2][i]=rnd()&1;}
  for(int i=0;i<MAXM+16;i++) icond[i]=rnd()&1;
  static void *self; self=&self; chains[0]=&self;
  chains[1]=mkchain(1<<20);
  chains[2]=mkchain(32<<20);
  /* warm chains */
  for(int k=1;k<3;k++){ vsink=wait_chain(chains[k]); }
  int nP=0; for(int i=0;i<NB;i++) nP+=!pats[0][i];
  printf("pattern P not-taken count=%d\n",nP);
  if(mode==0){
    for(int rep=0;rep<3;rep++) for(int w=0;w<3;w++) for(int sel=0;sel<3;sel++) trial(sel,w,0,1,"WAIT");
  } else {
    long Ms[]={256,4096,16384,16384,1}; long Rs[]={1,1,1,4,20000};
    for(int rep=0;rep<2;rep++){
      for(int sel=0;sel<2;sel++) trial(sel,0,0,1,"INTF-none");
      for(int k=0;k<5;k++) for(int sel=0;sel<3;sel++) trial(sel,0,Rs[k],Ms[k],"INTF");
    }
  }
  return 0;
}
