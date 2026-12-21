#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
extern long probe_block(const uint8_t *c, long unused, uint64_t *seg);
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
static long __attribute__((noinline)) slot(void *p, long r, long M, const uint8_t *ic){
  vsink=wait_chain(p);
  rewarm();
  ifn f=(ifn)(interf_base+4+ISTRIDE*(MAXM-M));
  const uint8_t *c=ic+(MAXM-M);
  long s=0;
  for(long k=0;k<r;k++) s+=f(c);
  return s;
}
#define T 16
static uint64_t tim[T+2], slotc[T+2], seg[T+2][8]; static long cnt[T+2];
/* T training iterations of P; slot(w,r,M,ds) before iteration T; iteration T runs pattern s1, iteration T+1 runs s2 */
static void trial(int s1,int s2,int w,long r,long M,int ds,const char *tag){
  for(int t=0;t<=T+1;t++){
    long a=(t==T), b=(t==T+1), pre=(t==T-1);
    const uint8_t *pat=pats[a*s1+b*s2];
    uint64_t c0=rdcyc(); long n=probe_block(pat,0,seg[t]); uint64_t c1=rdcyc();
    tim[t]=c1-c0; cnt[t]=n;
    void *p=chains[pre*w]; long rr=pre*r; long MM=1+pre*(M-1);
    uint64_t c2=rdcyc(); lsink=slot(p,rr,MM,icond[ds]); uint64_t c3=rdcyc();
    slotc[t]=c3-c2;
  }
  #define SG(t) (unsigned long long)(seg[t][1]-seg[t][0]),(unsigned long long)(seg[t][2]-seg[t][1]),(unsigned long long)(seg[t][3]-seg[t][2]),(unsigned long long)(seg[t][4]-seg[t][3])
  printf("%s s1=%d s2=%d w=%d r=%ld M=%ld ds=%d | t15=%llu A=%llu B=%llu | segs15=%llu,%llu,%llu,%llu segsA=%llu,%llu,%llu,%llu segsB=%llu,%llu,%llu,%llu | nt=%ld,%ld slot_pre=%llu\n",
    tag,s1,s2,w,r,M,ds,(unsigned long long)tim[T-1],(unsigned long long)tim[T],(unsigned long long)tim[T+1],
    SG(T-1),SG(T),SG(T+1),cnt[T],cnt[T+1],(unsigned long long)slotc[T-1]);
  fflush(stdout);
}
int main(int argc,char**argv){
  int mode=argc>1?atoi(argv[1]):0;
  for(int i=0;i<NB;i++){pats[0][i]=rnd()&1; pats[1][i]=!pats[0][i]; pats[2][i]=rnd()&1;}
  for(int i=0;i<MAXM+16;i++){ icond[0][i]=rnd()&1; icond[1][i]=0; icond[2][i]=1; }
  static void *self; self=&self; chains[0]=&self;
  chains[1]=mkchain(1<<20);
  chains[2]=mkchain(32<<20);
  vsink=wait_chain(chains[1]); vsink=wait_chain(chains[2]);
  printf("WAITN=%d mode=%d ISTRIDE=%d\n",WAITN,mode,ISTRIDE);
  int combos[4][2]={{0,0},{1,1},{0,1},{1,0}};
  if(mode==0||mode==1){
    int w=(mode==0)?0:2;
    for(int rep=0;rep<2;rep++) for(int c=0;c<4;c++) trial(combos[c][0],combos[c][1],w,0,1,0,"WAIT");
    trial(2,2,w,0,1,0,"WAIT");
  } else if(mode==3){
    long Ms[]={1,64,256,1024,4096,16384,16384}; long Rs[]={0,1,1,1,1,1,4};
    for(int rep=0;rep<2;rep++) for(int k=0;k<7;k++) for(int c=0;c<2;c++) trial(combos[c][0],combos[c][1],0,Rs[k],Ms[k],0,"INTF");
  } else if(mode==2){
    long Ms[]={1,16,64,256,1024,16384,16384,1}; long Rs[]={0,1,1,1,1,1,8,30000};
    for(int rep=0;rep<2;rep++) for(int k=0;k<8;k++) for(int c=0;c<2;c++) trial(combos[c][0],combos[c][1],0,Rs[k],Ms[k],0,"INTF");
  }
  return 0;
}
