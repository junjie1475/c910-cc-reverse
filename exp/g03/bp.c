#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
extern long probe_block(const uint8_t *c);
extern void *wait_chain(void *p);
extern void rewarm(void);
extern char interf_base[];
#define NB 256
#define MAXM 16384
#define NPAT 8
static inline uint64_t rdcyc(void){uint64_t x; asm volatile("rdcycle %0":"=r"(x)::"memory"); return x;}
static uint64_t rs=88172645463325252ull;
static uint64_t rnd(void){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return rs;}
uint8_t pats[NPAT][NB] __attribute__((aligned(64)));
static uint8_t icond[3][MAXM+16];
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
/* entry offset: interf_base + 4 (li) + 16*(MAXM-M); cond pointer offset (MAXM-M) */
static long __attribute__((noinline)) slot(void *p, long r, long M, const uint8_t *ic){
  vsink=wait_chain(p);
#ifdef REWARM
  rewarm();
#endif
  ifn f=(ifn)(interf_base+4+16*(MAXM-M));
  const uint8_t *c=ic+(MAXM-M);
  long s=0;
  for(long k=0;k<r;k++) s+=f(c);
  return s;
}
#define T 16
static uint64_t tim[T+1], slotc[T+1]; static long cnt[T+1];
static void trial(int sel,int w,long r,long M,int ds,const char *tag){
  for(int t=0;t<=T;t++){
    long last=(t==T), pre=(t==T-1);
    const uint8_t *pat=pats[last*sel];
    uint64_t c0=rdcyc(); long n=probe_block(pat); uint64_t c1=rdcyc();
    tim[t]=c1-c0; cnt[t]=n;
    void *p=chains[pre*w]; long rr=pre*r; long MM=1+pre*(M-1);
    uint64_t c2=rdcyc(); lsink=slot(p,rr,MM,icond[ds]); uint64_t c3=rdcyc();
    slotc[t]=c3-c2;
  }
  printf("%s sel=%d w=%d r=%ld M=%ld ds=%d | t0=%llu t1=%llu t14=%llu t15=%llu MEAS=%llu nt=%ld | slot_pre=%llu slot_base=%llu\n",
    tag,sel,w,r,M,ds,(unsigned long long)tim[0],(unsigned long long)tim[1],(unsigned long long)tim[T-2],(unsigned long long)tim[T-1],
    (unsigned long long)tim[T],cnt[T],(unsigned long long)slotc[T-1],(unsigned long long)slotc[T-2]);
  fflush(stdout);
}
static void flip(uint8_t *dst,const uint8_t *src,int k){
  memcpy(dst,src,NB); int done=0;
  uint8_t used[NB]={0};
  while(done<k){int i=rnd()%NB; if(!used[i]){used[i]=1;dst[i]^=1;done++;}}
}
int main(int argc,char**argv){
  int mode=argc>1?atoi(argv[1]):0;
  for(int i=0;i<NB;i++){pats[0][i]=rnd()&1; pats[1][i]=!pats[0][i]; pats[2][i]=rnd()&1;}
  flip(pats[3],pats[0],16); flip(pats[4],pats[0],64); flip(pats[5],pats[0],128); flip(pats[6],pats[0],32);
  for(int i=0;i<MAXM+16;i++){ icond[0][i]=rnd()&1; icond[1][i]=0; icond[2][i]=1; }
  static void *self; self=&self; chains[0]=&self;
  chains[1]=mkchain(1<<20);
  chains[2]=mkchain(32<<20);
  vsink=wait_chain(chains[1]); vsink=wait_chain(chains[2]);
  printf("WAITN=%d mode=%d\n",WAITN,mode);
  if(mode==0||mode==1){ /* wait experiment */
    int ws[]={0,1,2};
    for(int i=0;i<3;i++){ int w=(mode==0)?ws[i]:ws[2-i];
      for(int sel=0;sel<3;sel++) trial(sel,w,0,1,0,"WAIT");
      trial(0,w,0,1,0,"WAIT");
    }
    for(int sel=3;sel<7;sel++) trial(sel,0,0,1,0,"CAL");
  } else if(mode==4){
    for(int rep=0;rep<2;rep++){ for(int sel=0;sel<7;sel++) trial(sel,0,0,1,0,"DIAG"); trial(0,1,0,1,0,"DIAG"); trial(1,1,0,1,0,"DIAG"); }
  } else if(mode==2){ /* interference: random directions, varying count */
    long Ms[]={16,64,256,1024,4096,16384,16384}; long Rs[]={1,1,1,1,1,1,8};
    for(int rep=0;rep<2;rep++){
      trial(0,0,0,1,0,"INTF-none"); trial(1,0,0,1,0,"INTF-none");
      for(int k=0;k<7;k++) for(int sel=0;sel<2;sel++) trial(sel,0,Rs[k],Ms[k],0,"INTF");
    }
  } else if(mode==3){ /* interference: biased directions, and single-branch loops */
    long Ms[]={256,4096,16384,1,1}; long Rs[]={1,1,1,1000,30000};
    for(int ds=1;ds<3;ds++) for(int k=0;k<5;k++) for(int sel=0;sel<2;sel++) trial(sel,0,Rs[k],Ms[k],ds,"INTF");
    for(int k=3;k<5;k++) for(int sel=0;sel<2;sel++) trial(sel,0,Rs[k],Ms[k],0,"INTF");
    trial(0,0,0,1,0,"INTF-none"); trial(1,0,0,1,0,"INTF-none");
  }
  return 0;
}
