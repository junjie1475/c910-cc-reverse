#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <sched.h>
#include <signal.h>
#include <setjmp.h>
#include <sys/mman.h>
#include <time.h>

static sigjmp_buf jb;
static void onill(int s){ (void)s; siglongjmp(jb,1); }
static int use_cycle = 1;
static inline uint64_t rdc(void){
  uint64_t x;
  if (use_cycle) __asm__ volatile("rdcycle %0":"=r"(x));
  else { struct timespec t; clock_gettime(CLOCK_MONOTONIC,&t); x=t.tv_sec*1000000000ull+t.tv_nsec; }
  return x;
}
static uint32_t enc_jal(int32_t off){ // jal x0, off
  uint32_t o=(uint32_t)off;
  return ((o>>20)&1)<<31 | ((o>>1)&0x3ff)<<21 | ((o>>11)&1)<<20 | ((o>>12)&0xff)<<12 | 0x6f;
}
static uint32_t enc_beq0(int32_t off){ // beq x0,x0,off
  uint32_t o=(uint32_t)off;
  return ((o>>12)&1)<<31 | ((o>>5)&0x3f)<<25 | ((o>>1)&0xf)<<8 | ((o>>11)&1)<<7 | 0x63;
}
static uint32_t enc_bne_a0(int32_t off){ // bne a0,x0,off
  uint32_t o=(uint32_t)off;
  return ((o>>12)&1)<<31 | ((o>>5)&0x3f)<<25 | (10<<15) | (1<<12) | ((o>>1)&0xf)<<8 | ((o>>11)&1)<<7 | 0x63;
}
static uint32_t enc_beq_a0(int32_t off){ uint32_t o=(uint32_t)off;
  return ((o>>12)&1)<<31 | ((o>>5)&0x3f)<<25 | (10<<15) | ((o>>1)&0xf)<<8 | ((o>>11)&1)<<7 | 0x63; }
#define NOP 0x00000013u
#define ADDI_A0_M1 0xfff50513u
#define RET 0x00008067u

static uint8_t *buf; static size_t BUFSZ = 64u<<20;
typedef void (*fn_t)(long);

/* build: N branches at stride S starting at offset base; kind 0=jal 1=beq */
static fn_t build(int N, int S, int kind, size_t base){
  uint8_t *p = buf + base;
  size_t span = (size_t)N*S + 64;
  memset(p, 0, span); // zero = illegal; fill nops
  for (size_t i=0;i<span/4;i++) ((uint32_t*)p)[i]=NOP;
  for (int i=0;i<N;i++){
    uint32_t *ins=(uint32_t*)(p+(size_t)i*S);
    int32_t off = S;
    *ins = kind ? enc_beq0(off) : enc_jal(off);
  }
  uint32_t *t=(uint32_t*)(p+(size_t)N*S);
  t[0]=ADDI_A0_M1;
  t[1]=enc_beq_a0(8);
  t[2]=enc_jal(-(int32_t)((size_t)N*S+8));
  t[3]=RET;
  __builtin___clear_cache((char*)p,(char*)p+span);
  return (fn_t)p;
}

static double measure(int N,int S,int kind,size_t base,int reps){
  fn_t f=build(N,S,kind,base);
  long it = 2000000L / N; if (it<200) it=200;
  f(it); f(it);
  double best=1e30;
  for(int r=0;r<reps;r++){
    uint64_t a=rdc(); f(it); uint64_t b=rdc();
    double v=(double)(b-a)/((double)it*(N+1)); // N jumps + 1 loop branch
    if(v<best)best=v;
  }
  return best;
}

int main(int argc,char**argv){
  cpu_set_t cs; CPU_ZERO(&cs); CPU_SET(argc>1?atoi(argv[1]):2,&cs); sched_setaffinity(0,sizeof cs,&cs);
  signal(SIGILL,onill);
  if(sigsetjmp(jb,1)){ use_cycle=0; printf("rdcycle SIGILL -> using ns\n"); }
  else { volatile uint64_t x=rdc(); (void)x; printf("rdcycle ok\n"); }
  buf=mmap(0,BUFSZ,PROT_READ|PROT_WRITE|PROT_EXEC,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
  if(buf==MAP_FAILED){perror("mmap");return 1;}
  // frequency check
  { struct timespec t0,t1; clock_gettime(CLOCK_MONOTONIC,&t0); uint64_t a=rdc();
    volatile long s=0; for(long i=0;i<200000000;i++) s+=i;
    uint64_t b=rdc(); clock_gettime(CLOCK_MONOTONIC,&t1);
    double ns=(t1.tv_sec-t0.tv_sec)*1e9+(t1.tv_nsec-t0.tv_nsec);
    printf("freq_est %.3f GHz (cycles %llu in %.0f ns)\n",(b-a)/ns,(unsigned long long)(b-a),ns); }
  int Ns[]={1,2,4,6,8,10,12,14,16,18,20,24,28,32,40,48,56,64,80,96,112,128,160,192,224,256,320,384,448,512,640,768,896,1024,1152,1280,1536,1792,2048,2560,3072,4096,6144,8192};
  int nN=sizeof Ns/sizeof Ns[0];
  int Ss[]={4,8,16,32,64,128,256,512,1024,2048,4096};
  int nS=sizeof Ss/sizeof Ss[0];
  for(int kind=0;kind<2;kind++){
    printf("\n# kind=%s  cycles per branch (rows N, cols stride)\nN",kind?"beq":"jal");
    for(int s=0;s<nS;s++) printf("\tS%d",Ss[s]); printf("\n");
    for(int n=0;n<nN;n++){
      printf("%d",Ns[n]);
      for(int s=0;s<nS;s++){
        int S=Ss[s];
        if((size_t)Ns[n]*S+64 > BUFSZ-4096 || (kind==1 && S>2048) || (size_t)Ns[n]*S > (1000u<<10)){ printf("\t-"); continue; }
        printf("\t%.3f",measure(Ns[n],S,kind,0,5));
      }
      printf("\n"); fflush(stdout);
    }
  }
  return 0;
}
