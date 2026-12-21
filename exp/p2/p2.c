/* P1 confirmatory: randomized-interleaved barrier sweep in a fault-triggered
 * transient window. Each round runs ONE trial of every barrier in random order,
 * so warmup/ordering bias is averaged out and every barrier sees the same
 * distribution of system conditions. Two sweeps: warm=0 and warm=1 (warm = touch
 * a DIFFERENT 64B line on the target's page after flush, to keep the page's TLB
 * entry resident; tests the "transient load needs a TLB hit" hypothesis).
 */
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <signal.h>
#include <setjmp.h>
#include <sys/mman.h>
#include <unistd.h>
#include <stdint.h>
#define ull unsigned long long

#define STRIDE 4096
#define NIDX   64
#define KNOWN  23
#define CTRL   47

static unsigned char *probe;
static volatile unsigned char sink;
static char *badpage, *valid;
static long thrash_n;
static volatile unsigned char *thrash;
static int warm_flag;

static sigjmp_buf jb;
static void segv(int s){(void)s;siglongjmp(jb,1);}
static inline uint64_t rdc(void){uint64_t c;asm volatile("rdcycle %0":"=r"(c));return c;}

static void flush_all(void){
  for(int p=0;p<2;p++) for(long i=0;i<thrash_n;i+=64) sink+=thrash[i];
}
static inline uint64_t tload(volatile unsigned char*a){
  uint64_t t0,t1; unsigned char v;
  asm volatile("fence rw,rw"); t0=rdc(); asm volatile("fence rw,rw");
  v=*a; asm volatile("mv %0,%0; fence rw,rw":"+r"(v)); t1=rdc(); sink+=v; return t1-t0;
}
#define TX_BODY(TRIG,BAR) \
  asm volatile(TRIG "\n\t" BAR "\n\t" "ld t1, 0(%[enc])\n\t" "mv %[o], t1\n\t" \
    : [o]"=&r"(trash) : [bad]"r"(bad),[enc]"r"(enc),[vld]"r"(valid):"t0","t1","t2","memory")

enum{B_NONE,B_RWRW,B_RR,B_RW,B_WR,B_WW,B_TSO,B_FI,B_LR,B_RDC,B_RDT,NB};
static const char*bname[NB]={"none","fence.rw.rw","fence.r.r","fence.r.w","fence.w.r",
  "fence.w.w","fence.tso","fence.i","lr.d","rdcycle","rdtime"};

static void transient(int bar){
  volatile unsigned char*bad=(volatile unsigned char*)badpage;
  volatile unsigned char*enc=probe+(size_t)KNOWN*STRIDE;
  register long trash;
  if(sigsetjmp(jb,1)==0){
    switch(bar){
      case B_NONE: TX_BODY("ld t0,0(%[bad])",""); break;
      case B_RWRW: TX_BODY("ld t0,0(%[bad])","fence rw,rw"); break;
      case B_RR:   TX_BODY("ld t0,0(%[bad])","fence r,r"); break;
      case B_RW:   TX_BODY("ld t0,0(%[bad])","fence r,w"); break;
      case B_WR:   TX_BODY("ld t0,0(%[bad])","fence w,r"); break;
      case B_WW:   TX_BODY("ld t0,0(%[bad])","fence w,w"); break;
      case B_TSO:  TX_BODY("ld t0,0(%[bad])","fence.tso"); break;
      case B_FI:   TX_BODY("ld t0,0(%[bad])","fence.i"); break;
      case B_LR:   TX_BODY("ld t0,0(%[bad])","lr.d t2,(%[vld])"); break;
      case B_RDC:  TX_BODY("ld t0,0(%[bad])","rdcycle t2"); break;
      case B_RDT:  TX_BODY("ld t0,0(%[bad])","rdtime t2"); break;
    }
  }
  (void)trash;
}

/* mode:0 transient(bar), 1 arch pos, 2 neg */
static void do_prep(int bar,int mode){
  flush_all();
  if(warm_flag) sink+=probe[(size_t)KNOWN*STRIDE+2048]; /* same page, line 32 away */
  if(mode==0) transient(bar);
  else if(mode==1) sink+=probe[(size_t)KNOWN*STRIDE];
}

static int cmpu(const void*a,const void*b){uint64_t x=*(const uint64_t*)a,y=*(const uint64_t*)b;return x<y?-1:x>y;}
static uint64_t med(uint64_t*v,int n){qsort(v,n,sizeof(uint64_t),cmpu);return v[n/2];}

static unsigned long rng=88172645463325252UL;
static int rnd(int n){rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;return (int)(rng%n);}

int main(int argc,char**argv){
  int M=(argc>1)?atoi(argv[1]):2500;
  thrash_n=(argc>2)?atol(argv[2]):(4L<<20);
  probe=mmap(NULL,(size_t)NIDX*STRIDE,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
  memset(probe,1,(size_t)NIDX*STRIDE);
  thrash=mmap(NULL,thrash_n,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
  memset((void*)thrash,2,thrash_n);
  badpage=mmap(NULL,4096,PROT_NONE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
  static long lrword __attribute__((aligned(16)))=0; valid=(char*)&lrword;

  struct sigaction sa; memset(&sa,0,sizeof sa); sa.sa_handler=segv;
  sigemptyset(&sa.sa_mask); sa.sa_flags=SA_NODEFER;
  sigaction(SIGSEGV,&sa,NULL); sigaction(SIGBUS,&sa,NULL);
  printf("config M=%d thrash=%ldKiB KNOWN=%d CTRL=%d\n",M,thrash_n>>10,KNOWN,CTRL);

  /* calibration */
  int Nc=2000; uint64_t *bc=malloc(Nc*8),*be=malloc(Nc*8);
  for(int i=0;i<Nc;i++){sink+=probe[(size_t)KNOWN*STRIDE];bc[i]=tload(probe+(size_t)KNOWN*STRIDE);}
  for(int i=0;i<Nc;i++){flush_all();be[i]=tload(probe+(size_t)KNOWN*STRIDE);}
  uint64_t mc=med(bc,Nc),me=med(be,Nc),thr=mc+(me-mc)/2;
  printf("CALIB cached_med=%llu evicted_med=%llu threshold=%llu\n",(ull)mc,(ull)me,(ull)thr);
  free(bc);free(be);

  for(warm_flag=0;warm_flag<2;warm_flag++){
    /* controls under this warm setting */
    int pk=0,nk=0,nc_=0;
    for(int i=0;i<Nc;i++){uint64_t tk; do_prep(0,1); tk=tload(probe+(size_t)KNOWN*STRIDE); if(tk<thr)pk++;}
    for(int i=0;i<Nc;i++){uint64_t tk,tc; do_prep(0,2); tk=tload(probe+(size_t)KNOWN*STRIDE); tc=tload(probe+(size_t)CTRL*STRIDE); if(tk<thr)nk++; if(tc<thr)nc_++;}
    printf("=== warm=%d ===\n",warm_flag);
    printf("CTRL POS hit_known=%.3f | NEG hit_known=%.3f hit_ctrl=%.3f\n",
           (double)pk/Nc,(double)nk/Nc,(double)nc_/Nc);

    /* interleaved randomized sweep */
    long hk[NB]={0},hc[NB]={0}; uint64_t *km[NB];
    for(int b=0;b<NB;b++) km[b]=malloc((size_t)M*8);
    int perm[NB];
    for(int r=0;r<M;r++){
      for(int b=0;b<NB;b++) perm[b]=b;
      for(int b=NB-1;b>0;b--){int j=rnd(b+1);int t=perm[b];perm[b]=perm[j];perm[j]=t;}
      for(int s=0;s<NB;s++){
        int b=perm[s]; uint64_t tk,tc;
        do_prep(b,0);
        tk=tload(probe+(size_t)KNOWN*STRIDE); tc=tload(probe+(size_t)CTRL*STRIDE);
        if(tk<thr)hk[b]++; if(tc<thr)hc[b]++; km[b][r]=tk;
      }
    }
    for(int b=0;b<NB;b++){
      printf("BAR warm=%d %-12s hit_known=%.3f hit_ctrl=%.3f med_known_cyc=%llu\n",
        warm_flag,bname[b],(double)hk[b]/M,(double)hc[b]/M,(ull)med(km[b],M));
      free(km[b]);
    }
  }
  printf("DONE\n");
  return 0;
}
