/* P1: fault-triggered transient window; does a barrier placed between the
 * faulting access and a transient encoding load suppress the cache footprint?
 *
 * Flush+Reload with a single KNOWN encoding index.
 *  - flush = traverse a thrash buffer bigger than LLC (eviction-based flush)
 *  - transient block (inline asm): faulting access -> [BARRIER] -> encoding load
 *    guarded by sigsetjmp/siglongjmp (SIGSEGV/SIGBUS handler longjmps back)
 *  - reload: time access to the encoding line (hit = fast) vs a control line.
 *
 * All reasoning is from measured hit rates. A control line (never addressed)
 * plus architectural pos/neg controls validate the channel independently.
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

#define STRIDE 4096          /* one page per index: avoids same-line + spatial prefetch */
#define NIDX   64            /* probe slots (we only use a few) */
#define KNOWN  23            /* the known value the transient load encodes */
#define CTRL   47            /* a slot that is never addressed (noise control) */

static unsigned char *probe;
static volatile unsigned char sink;
static char *badpage;            /* PROT_NONE page -> faults on access */
static char *valid;              /* valid aligned word for lr.d / store-fault dummy */
static long  thrash_n;
static volatile unsigned char *thrash;

static sigjmp_buf jb;
static void segv(int s){ (void)s; siglongjmp(jb, 1); }

static inline uint64_t rdc(void){ uint64_t c; asm volatile("rdcycle %0":"=r"(c)); return c; }

static void flush_all(void){
  for(int pass=0; pass<2; pass++)
    for(long i=0;i<thrash_n;i+=64) sink += thrash[i];
}

static inline uint64_t tload(volatile unsigned char *addr){
  uint64_t t0,t1; unsigned char v;
  asm volatile("fence rw,rw");
  t0 = rdc();
  asm volatile("fence rw,rw");
  v = *addr;
  asm volatile("mv %0,%0; fence rw,rw":"+r"(v));
  t1 = rdc();
  sink += v;
  return t1 - t0;
}

/* trig: "ld t0,0(%[bad])" (load-fault) or "sd t0,0(%[bad])" (store-fault) */
#define TX_BODY(TRIG,BAR) \
  asm volatile( \
    TRIG "\n\t"                 /* faulting access; opens transient window */ \
    BAR "\n\t"                  /* tested instruction (may be empty) */ \
    "ld t1, 0(%[enc])\n\t"      /* transient encoding load */ \
    "mv %[o], t1\n\t" \
    : [o]"=&r"(trash) \
    : [bad]"r"(bad), [enc]"r"(enc), [vld]"r"(valid) \
    : "t0","t1","t2","memory")

enum { B_NONE, B_RWRW, B_RR, B_RW, B_WR, B_WW, B_TSO, B_FI, B_LR, B_RDC, B_RDT, NB };
static const char *bname[NB] = {
  "none","fence.rw.rw","fence.r.r","fence.r.w","fence.w.r","fence.w.w",
  "fence.tso","fence.i","lr.d","rdcycle","rdtime"
};

/* trig=0 load-fault, trig=1 store-fault */
static void transient(int bar,int trig){
  volatile unsigned char *bad = (volatile unsigned char*)badpage;
  volatile unsigned char *enc = probe + (size_t)KNOWN*STRIDE;
  register long trash;
  if(sigsetjmp(jb,1)==0){
    if(trig==0){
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
    } else {
      switch(bar){
        case B_NONE: TX_BODY("sd t0,0(%[bad])",""); break;
        case B_RWRW: TX_BODY("sd t0,0(%[bad])","fence rw,rw"); break;
        case B_RR:   TX_BODY("sd t0,0(%[bad])","fence r,r"); break;
        case B_RW:   TX_BODY("sd t0,0(%[bad])","fence r,w"); break;
        case B_WR:   TX_BODY("sd t0,0(%[bad])","fence w,r"); break;
        case B_WW:   TX_BODY("sd t0,0(%[bad])","fence w,w"); break;
        case B_TSO:  TX_BODY("sd t0,0(%[bad])","fence.tso"); break;
        case B_FI:   TX_BODY("sd t0,0(%[bad])","fence.i"); break;
        case B_LR:   TX_BODY("sd t0,0(%[bad])","lr.d t2,(%[vld])"); break;
        case B_RDC:  TX_BODY("sd t0,0(%[bad])","rdcycle t2"); break;
        case B_RDT:  TX_BODY("sd t0,0(%[bad])","rdtime t2"); break;
      }
    }
  }
  (void)trash;
}

/* mode: 0=transient, 1=arch pos (real encoding load), 2=neg (nothing) */
static void trial(int bar,int trig,int mode, uint64_t *tk, uint64_t *tc){
  flush_all();
  if(mode==0) transient(bar,trig);
  else if(mode==1){ sink += probe[(size_t)KNOWN*STRIDE]; }
  *tk = tload(probe + (size_t)KNOWN*STRIDE);
  *tc = tload(probe + (size_t)CTRL*STRIDE);
}

static int cmpu(const void*a,const void*b){ uint64_t x=*(const uint64_t*)a,y=*(const uint64_t*)b; return x<y?-1:x>y; }
static uint64_t med(uint64_t *v,int n){ qsort(v,n,sizeof(uint64_t),cmpu); return v[n/2]; }

/* legality probe: run instruction standalone under SIGILL guard */
static sigjmp_buf ib; static void ill(int s){(void)s;siglongjmp(ib,1);}
static int legal(int which){
  long tmp; volatile long *vp=(volatile long*)valid; (void)vp;(void)tmp;
  if(sigsetjmp(ib,1)!=0) return 0;
  switch(which){
    case B_TSO: asm volatile("fence.tso"); break;
    case B_FI:  asm volatile("fence.i"::: "memory"); break;
    case B_LR:  asm volatile("lr.d %0,(%1)":"=r"(tmp):"r"(valid)); break;
    case B_RDC: asm volatile("rdcycle %0":"=r"(tmp)); break;
    case B_RDT: asm volatile("rdtime %0":"=r"(tmp)); break;
    default: return 1;
  }
  return 1;
}

int main(int argc, char**argv){
  int N = (argc>1)? atoi(argv[1]) : 2000;
  thrash_n = (argc>2)? atol(argv[2]) : (4L<<20);

  probe = mmap(NULL,(size_t)NIDX*STRIDE,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
  memset(probe,1,(size_t)NIDX*STRIDE);
  thrash = mmap(NULL,thrash_n,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
  memset((void*)thrash,2,thrash_n);
  badpage = mmap(NULL,4096,PROT_NONE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
  static long lrword __attribute__((aligned(16))) = 0;
  valid = (char*)&lrword;

  printf("config N=%d thrash=%ld KiB KNOWN=%d CTRL=%d STRIDE=%d\n",N,thrash_n>>10,KNOWN,CTRL,STRIDE);

  struct sigaction sa; memset(&sa,0,sizeof sa);
  sa.sa_handler=ill; sigemptyset(&sa.sa_mask); sa.sa_flags=SA_NODEFER;
  sigaction(SIGILL,&sa,NULL);
  printf("legal: fence.tso=%d fence.i=%d lr.d=%d rdcycle=%d rdtime=%d\n",
         legal(B_TSO),legal(B_FI),legal(B_LR),legal(B_RDC),legal(B_RDT));

  memset(&sa,0,sizeof sa); sa.sa_handler=segv; sigemptyset(&sa.sa_mask); sa.sa_flags=SA_NODEFER;
  sigaction(SIGSEGV,&sa,NULL); sigaction(SIGBUS,&sa,NULL);

  /* calibration */
  uint64_t *bc=malloc(N*sizeof(uint64_t)), *be=malloc(N*sizeof(uint64_t));
  for(int i=0;i<N;i++){ sink+=probe[(size_t)KNOWN*STRIDE]; bc[i]=tload(probe+(size_t)KNOWN*STRIDE); }
  for(int i=0;i<N;i++){ flush_all(); be[i]=tload(probe+(size_t)KNOWN*STRIDE); }
  uint64_t mc=med(bc,N), me=med(be,N);
  uint64_t thr = mc + (me-mc)/2;
  printf("CALIB cached_med=%llu evicted_med=%llu threshold=%llu\n",(ull)mc,(ull)me,(ull)thr);
  printf("CALIB cached[p10,p50,p90]=%llu,%llu,%llu evicted[p10,p50,p90]=%llu,%llu,%llu\n",
         (ull)bc[N/10],(ull)bc[N/2],(ull)bc[9*N/10],(ull)be[N/10],(ull)be[N/2],(ull)be[9*N/10]);
  free(bc);free(be);

  /* controls */
  struct { const char*name; int mode; } ctl[]={{"POS_arch_load",1},{"NEG_nothing",2}};
  for(int c=0;c<2;c++){
    int hk=0,hc=0; uint64_t sk=0;
    for(int i=0;i<N;i++){ uint64_t tk,tc; trial(0,0,ctl[c].mode,&tk,&tc); if(tk<thr)hk++; if(tc<thr)hc++; sk+=tk; }
    printf("CTRL %-14s hit_known=%.3f hit_ctrl=%.3f avg_known_cyc=%.1f\n",
           ctl[c].name,(double)hk/N,(double)hc/N,(double)sk/N);
  }

  /* baselines under both triggers, then all barriers under load-fault */
  const char *trn[2]={"loadfault","storefault"};
  for(int trig=0;trig<2;trig++){
    int hk=0,hc=0; uint64_t *km=malloc(N*sizeof(uint64_t));
    for(int i=0;i<N;i++){ uint64_t tk,tc; trial(B_NONE,trig,0,&tk,&tc); if(tk<thr)hk++; if(tc<thr)hc++; km[i]=tk; }
    printf("BASE %-10s none hit_known=%.3f hit_ctrl=%.3f med_known_cyc=%llu\n",
           trn[trig],(double)hk/N,(double)hc/N,(ull)med(km,N)); free(km);
  }

  printf("--- barriers (load-fault trigger) ---\n");
  for(int bar=0;bar<NB;bar++){
    int hk=0,hc=0; uint64_t *km=malloc(N*sizeof(uint64_t));
    for(int i=0;i<N;i++){ uint64_t tk,tc; trial(bar,0,0,&tk,&tc); if(tk<thr)hk++; if(tc<thr)hc++; km[i]=tk; }
    printf("BAR %-12s hit_known=%.3f hit_ctrl=%.3f med_known_cyc=%llu N=%d\n",
           bname[bar],(double)hk/N,(double)hc/N,(ull)med(km,N),N); free(km);
  }
  return 0;
}
