#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <sched.h>
#include <sys/mman.h>
#include <time.h>

static inline uint64_t rdc(void){ uint64_t x; __asm__ volatile("rdcycle %0":"=r"(x)); return x; }
static uint32_t enc_jal(int32_t off){ uint32_t o=(uint32_t)off;
  return ((o>>20)&1)<<31 | ((o>>1)&0x3ff)<<21 | ((o>>11)&1)<<20 | ((o>>12)&0xff)<<12 | 0x6f; }
static uint32_t enc_beq_a0(int32_t off){ uint32_t o=(uint32_t)off;
  return ((o>>12)&1)<<31 | ((o>>5)&0x3f)<<25 | (10<<15) | ((o>>1)&0xf)<<8 | ((o>>11)&1)<<7 | 0x63; }
static uint32_t enc_bne_a0(int32_t off){ uint32_t o=(uint32_t)off;
  return ((o>>12)&1)<<31 | ((o>>5)&0x3f)<<25 | (10<<15) | (1<<12) | ((o>>1)&0xf)<<8 | ((o>>11)&1)<<7 | 0x63; }
static uint32_t enc_jalr_a1(int32_t imm){ return ((uint32_t)imm&0xfff)<<20 | (11<<15) | 0x67; }
static uint16_t enc_cj(int32_t off){ uint32_t o=(uint32_t)off;
  return 0xa001 | ((o>>11)&1)<<12 | ((o>>4)&1)<<11 | ((o>>8)&3)<<9 | ((o>>10)&1)<<8 | ((o>>6)&1)<<7 | ((o>>7)&1)<<6 | ((o>>1)&7)<<3 | ((o>>5)&1)<<2; }
#define NOP 0x00000013u
#define CNOP 0x0001u
#define ADDI_A0_M1 0xfff50513u
#define RET 0x00008067u

static uint8_t *buf; static size_t BUFSZ = 4u<<20;
typedef void (*fn_t)(long, void*);
static size_t g_used=0;

/* kinds: 0 jal(skip: target next branch) 1 jal exec (target p+4, nops run to next branch) 2 c.j skip 3 jalr skip (a1=base+2048) */
static fn_t build(const size_t *p, int N, int kind, size_t *a1off){
  size_t end = N? p[N-1]+64 : 64; end=(end+63)&~63ul;
  if (end+64 > BUFSZ) return 0;
  if (kind==2) for(size_t i=0;i<(g_used>end+64?g_used:end+64)/2;i++) ((uint16_t*)buf)[i]=CNOP;
  else for(size_t i=0;i<(g_used>end+64?g_used:end+64)/4;i++) ((uint32_t*)buf)[i]=NOP;
  g_used=end+64;
  size_t tail=end;
  for(int i=0;i<N;i++){
    size_t tgt = (kind==1) ? (i==N-1? tail : p[i]+4) : (i==N-1? tail : p[i+1]);
    int32_t off=(int32_t)((long)tgt-(long)p[i]);
    if(kind==2) *(uint16_t*)(buf+p[i])=enc_cj(off);
    else if(kind==3) *(uint32_t*)(buf+p[i])=enc_jalr_a1((int32_t)tgt-2048);
    else *(uint32_t*)(buf+p[i])=enc_jal(off);
  }
  uint32_t *t=(uint32_t*)(buf+tail); size_t entry = N? p[0]:tail;
  t[0]=ADDI_A0_M1; t[1]=enc_beq_a0(8); t[2]=enc_jal(-(int32_t)(tail+8-entry)); t[3]=RET;
  if(N==0){ t[0]=ADDI_A0_M1; t[1]=enc_bne_a0(-4); t[2]=RET; }
  __builtin___clear_cache((char*)buf,(char*)buf+g_used);
  *a1off=2048;
  return (fn_t)(buf+entry);
}
/* returns cycles per iteration (min of reps) */
static double meas_it(const size_t *p,int N,int kind){
  size_t a1; fn_t f=build(p,N,kind,&a1); if(!f) return -1;
  long it = 3000000L/(N+1); if(it<300) it=300;
  f(it,buf+a1); f(it,buf+a1);
  double best=1e30;
  for(int r=0;r<7;r++){ uint64_t a=rdc(); f(it,buf+a1); uint64_t b=rdc(); double v=(double)(b-a)/it; if(v<best)best=v; }
  return best;
}
static size_t P[20000];
static void strided(int N,size_t S,size_t base){ for(int i=0;i<N;i++) P[i]=base+(size_t)i*S; }
static uint32_t rng=12345; static uint32_t rnd(void){ rng=rng*1103515245u+12345u; return rng>>8; }
static void scattered(int N,int lo,int hi,uint32_t seed){ rng=seed; size_t a=64; for(int i=0;i<N;i++){ P[i]=a; a+= 4*(lo/4 + rnd()%((hi-lo)/4)); } }


/* loop-variant builder: emits raw words */
static uint32_t W[1<<16];
static double run_words(int nw, long it){
  for(int i=0;i<nw;i++) ((uint32_t*)buf)[i]=W[i];
  __builtin___clear_cache((char*)buf,(char*)buf+nw*4);
  fn_t f=(fn_t)buf; f(it,0); f(it,0);
  double best=1e30;
  for(int r=0;r<7;r++){ uint64_t a=rdc(); f(it,0); uint64_t b=rdc(); double v=(double)(b-a)/it; if(v<best)best=v; }
  return best;
}
int main(void){
  cpu_set_t cs; CPU_ZERO(&cs); CPU_SET(2,&cs); sched_setaffinity(0,sizeof cs,&cs);
  buf=mmap(0,BUFSZ,PROT_READ|PROT_WRITE|PROT_EXEC,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
  if(buf==MAP_FAILED){perror("mmap");return 1;}
  { volatile long s=0; for(long i=0;i<300000000;i++) s+=i; }

  printf("# T7 skip chains with strides whose PCs are distinct mod 8192 (S=4*odd) vs power-of-2 controls; cycles per taken branch\nN");
  int S7[]={260,516,1028,2052,512,1024}; int nS7=6;
  for(int s=0;s<nS7;s++) printf("\tS%d",S7[s]); printf("\n");
  int N7[]={4,8,12,16,20,24,32,40,48,64,80,96,128,160,192,256,320,384,512,640,768,1024};
  for(int k=0;k<22;k++){ int N=N7[k]; printf("%d",N);
    for(int s=0;s<nS7;s++){ if((size_t)N*S7[s]>1000000){printf("\t-");continue;} strided(N,S7[s],0); printf("\t%.3f",meas_it(P,N,0)/(N+1)); }
    printf("\n"); fflush(stdout); }

  printf("\n# T8a loop: k nops + addi a0,-1 + bnez a0,top. cycles/iter\nk\tcyc\n");
  for(int k=0;k<=40;k++){ int n=0; for(int i=0;i<k;i++) W[n++]=NOP; W[n++]=ADDI_A0_M1; W[n]=enc_bne_a0(-4*n); n++; W[n++]=RET;
    printf("%d\t%.3f\n",k,run_words(n,1000000)); }

  printf("\n# T8b loop with M forward taken bnez (a0!=0 always taken) at stride S, then addi+bnez back. cycles/iter (M+1 taken/iter)\nM\tS4\tS8\tS16\tS64\n");
  for(int M=0;M<=20;M++){ printf("%d",M); int Ss[]={4,8,16,64};
    for(int s=0;s<4;s++){ int S=Ss[s]/4; int n=0;
      for(int i=0;i<M;i++){ W[n]=enc_bne_a0(4*S); for(int j=1;j<S;j++) W[n+j]=NOP; n+=S; }
      W[n++]=ADDI_A0_M1; W[n]=enc_bne_a0(-4*n); n++; W[n++]=RET;
      printf("\t%.3f",run_words(n,1000000)); }
    printf("\n"); }

  printf("\n# T8c loop with M forward taken jal (stride 16) then addi+bnez back; cycles/iter\nM\tcyc\n");
  for(int M=0;M<=20;M++){ int n=0; for(int i=0;i<M;i++){ W[n]=enc_jal(16); W[n+1]=W[n+2]=W[n+3]=NOP; n+=4; }
      W[n++]=ADDI_A0_M1; W[n]=enc_bne_a0(-4*n); n++; W[n++]=RET; printf("%d\t%.3f\n",M,run_words(n,1000000)); }

  printf("\n# T8d backward chain: entry jumps to last block; blocks jump to lower addresses; M taken jal backward stride 16 + bnez loop. cycles/iter\nM\tcyc\n");
  /* layout: [0]: addi; [1]: bnez -> entry(top jump) ; [2]: ret ; block i at 16*(i+1): jal -> block i-1 (block 0 jal -> word 0) ; entry at 16*(M+1): jal -> block M-1 */
  for(int M=1;M<=20;M++){ int n=0;
      /* word0 = entry jump placed at start to keep fn entry at buf */
      int base=4; /* words */
      W[0]=enc_jal(4*(base+4*(M-1)));  /* entry -> block M-1 */
      W[1]=NOP; W[2]=NOP; W[3]=NOP;
      for(int i=0;i<M;i++){ int w=base+4*i; W[w]= i==0 ? enc_jal(4*(base+4*M - w)) : enc_jal(-16); W[w+1]=W[w+2]=W[w+3]=NOP; }
      n=base+4*M; W[n]=ADDI_A0_M1; W[n+1]=enc_bne_a0(-4*(n+1)); W[n+2]=RET; n+=3;
      printf("%d\t%.3f\n",M,run_words(n,1000000)); }

  printf("\n# T9 replicate main curve at base offset 1000*4, S=8,16,32 jal skip; cycles/branch\nN\tS8\tS16\tS32\n");
  int N9[]={128,192,256,320,384,448,512,640,768,1024,1280,1536,2048};
  for(int k=0;k<13;k++){ int N=N9[k]; printf("%d",N); int Ss[]={8,16,32};
    for(int s=0;s<3;s++){ strided(N,Ss[s],4000); printf("\t%.3f",meas_it(P,N,0)/(N+1)); } printf("\n"); fflush(stdout); }
  return 0;
}
