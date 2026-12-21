#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>

static int TM = 0;
static inline uint64_t T(void){
  uint64_t x;
  switch(TM){
   case 0: asm volatile("rdcycle %0":"=r"(x)::"memory"); break;
   case 1: asm volatile("rdtime %0":"=r"(x)::"memory"); break;
   case 2: asm volatile("rdinstret %0":"=r"(x)::"memory"); break;
   default: {struct timespec ts; clock_gettime(CLOCK_MONOTONIC,&ts); x=ts.tv_sec*1000000000ull+ts.tv_nsec;}
  }
  return x;
}
#define FENCE() asm volatile("fence rw,rw":::"memory")
static inline void cflush(void*p){asm volatile(".insn i 0x0F, 2, x0, %0, 2"::"r"(p):"memory");}
static inline void cclean(void*p){asm volatile(".insn i 0x0F, 2, x0, %0, 1"::"r"(p):"memory");}
static inline void cinval(void*p){asm volatile(".insn i 0x0F, 2, x0, %0, 0"::"r"(p):"memory");}
static inline void czero(void*p){asm volatile(".insn i 0x0F, 2, x0, %0, 4"::"r"(p):"memory");}
static inline void thciva(void*p){asm volatile(".insn r 0x0B, 0, 1, x0, %0, x7"::"r"(p):"memory");} /* th.dcache.civa: 0000001 00111 rs1 000 00000 0001011 */
static inline void pref_r(void*p){asm volatile("ori x0, %0, 1"::"r"(p):"memory");}
static inline void pref_w(void*p){asm volatile("ori x0, %0, 3"::"r"(p):"memory");}

static char *evbuf; static size_t EVSZ = 32u<<20;
static volatile uint64_t sink;
static void evict_all(void){ uint64_t s=0; for(size_t i=0;i<EVSZ;i+=64) s+=evbuf[i]; sink+=s; }

static int FO;
static void doflush(void*p, void*other){
  switch(FO){
   case 0: cflush(p); break; case 1: cclean(p); break; case 2: cinval(p); break;
   case 3: cflush(other); break; /* control: same insn, other line */
   case 4: thciva(p); break; case 5: evict_all(); break; case 6: break;
  }
}
static const char *FON[]={"cbo.flush","cbo.clean","cbo.inval","flush-other(ctrl)","th.dcache.civa","evict32MB","none"};

static int cmpu(const void*a,const void*b){uint64_t x=*(uint64_t*)a,y=*(uint64_t*)b;return x<y?-1:x>y;}
static void stats(const char*name,uint64_t*v,int n){
  qsort(v,n,8,cmpu);
  printf("%-28s n=%d min=%llu p10=%llu med=%llu p90=%llu max=%llu\n",name,n,
   (unsigned long long)v[0],(unsigned long long)v[n/10],(unsigned long long)v[n/2],(unsigned long long)v[n*9/10],(unsigned long long)v[n-1]);
}

static inline uint64_t time_load(volatile char*p){
  uint64_t t0,t1; char v;
  FENCE(); t0=T(); FENCE(); v=*p; FENCE(); t1=T(); FENCE();
  sink+=v; return t1-t0;
}

int main(int argc,char**argv){
  setvbuf(stdout,NULL,_IONBF,0);
  if(argc<2){printf("usage\n");return 1;}
  char *buf; if(posix_memalign((void**)&buf,4096,1<<22)) return 2; memset(buf,1,1<<22);
  const char *m=argv[1];
  if(!strncmp(m,"t",1)){ /* timer test: t <mode> */
    TM=atoi(argv[2]);
    printf("timer mode %d: reading...\n",TM);
    uint64_t a=T(),b=T(),c=T(),d=T();
    printf("back-to-back: %llu %llu %llu %llu deltas %llu %llu %llu\n",(unsigned long long)a,(unsigned long long)b,(unsigned long long)c,(unsigned long long)d,
      (unsigned long long)(b-a),(unsigned long long)(c-b),(unsigned long long)(d-c));
    for(int n=100000;n<=400000;n*=2){
      uint64_t t0=T(); long x=0;
      asm volatile("mv t0,%1\n1: addi %0,%0,1\n addi t0,t0,-1\n bnez t0,1b\n":"+r"(x):"r"((long)n):"t0");
      uint64_t t1=T();
      printf("loop n=%d (3n insns) delta=%llu per-iter=%.3f\n",n,(unsigned long long)(t1-t0),(double)(t1-t0)/n);
    }
    return 0;
  }
  if(!strncmp(m,"i",1)){ /* insn test: i <name> */
    char *p=buf+8192+64*3; const char *n=argv[2];
    printf("insn %s: before (p=%p)\n",n,p);
    memset(buf+8192,0xFF,512); p[0]=0x5A; FENCE();
    if(!strcmp(n,"cbo.flush")) cflush(p);
    else if(!strcmp(n,"cbo.clean")) cclean(p);
    else if(!strcmp(n,"cbo.inval")) cinval(p);
    else if(!strcmp(n,"cbo.zero")) czero(p+8);
    else if(!strcmp(n,"th.dcache.civa")) thciva(p);
    else if(!strcmp(n,"prefetch.r")) pref_r(p);
    else if(!strcmp(n,"prefetch.w")) pref_w(p);
    else if(!strcmp(n,"fence.i")) asm volatile("fence.i":::"memory");
    else if(!strcmp(n,"fence")) asm volatile("fence":::"memory");
    else if(!strcmp(n,"sfence.vma")) asm volatile("sfence.vma":::"memory");
    else if(!strcmp(n,"th.dcache.call")) asm volatile(".insn i 0x0B, 0, x0, x0, 1":::"memory");
    FENCE();
    printf("insn %s: after; p[0]=0x%02x\n",n,(unsigned char)p[0]);
    /* print which 8-byte chunks of the 512B region are zero (for cbo.zero) */
    printf("zero map (8B granules, region starts at p-192):");
    for(int i=0;i<512;i+=8){ uint64_t w; memcpy(&w,buf+8192+i,8); putchar(w==0?'0':(w==~0ull?'F':'x'));}
    putchar('\n');
    return 0;
  }
  if(!strncmp(m,"fr",2)){ /* fr <timer> <flushop> <trials> */
    TM=atoi(argv[2]); FO=atoi(argv[3]); int N=atoi(argv[4]);
    if(FO==5){ evbuf=malloc(EVSZ); memset(evbuf,2,EVSZ);} 
    volatile char *tgt=buf+65536; char *other=buf+131072+64;
    uint64_t *hit=malloc(8*N),*mis=malloc(8*N);
    for(int i=0;i<N;i++){
      (void)*tgt; FENCE(); hit[i]=time_load(tgt);
      (void)*tgt; FENCE(); doflush((void*)tgt,other); FENCE(); mis[i]=time_load(tgt);
    }
    printf("FR timer=%d op=%s\n",TM,FON[FO]);
    stats("cached",hit,N); stats(FON[FO],mis,N);
    /* pointer chase over 64 lines, 4160B apart, random order */
    enum{L=64}; int perm[L]; for(int i=0;i<L;i++)perm[i]=i;
    srand(1); for(int i=L-1;i>0;i--){int j=rand()%(i+1);int t=perm[i];perm[i]=perm[j];perm[j]=t;}
    char *base=buf+1048576;
    for(int i=0;i<L;i++) *(char**)(base+perm[i]*4160)=base+perm[(i+1)%L]*4160;
    int R=N/10; if(R<3)R=3; uint64_t *cw=malloc(8*R),*cf=malloc(8*R);
    for(int r=0;r<R;r++){
      char *q=base+perm[0]*4160; for(int i=0;i<L;i++) q=*(char**)q; sink+=(uint64_t)q;
      FENCE(); uint64_t t0=T(); q=base+perm[0]*4160; for(int i=0;i<L;i++) q=*(char**)q; sink+=(uint64_t)q; FENCE(); cw[r]=T()-t0;
      if(FO==5) evict_all(); else for(int i=0;i<L;i++) doflush(base+i*4160,other+i*4160);
      FENCE(); t0=T(); q=base+perm[0]*4160; for(int i=0;i<L;i++) q=*(char**)q; sink+=(uint64_t)q; FENCE(); cf[r]=T()-t0;
    }
    stats("chase64 warm (total)",cw,R); stats("chase64 after op (total)",cf,R);
    return 0;
  }
  return 1;
}
