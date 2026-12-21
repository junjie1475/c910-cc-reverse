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

int main(void){
  cpu_set_t cs; CPU_ZERO(&cs); CPU_SET(2,&cs); sched_setaffinity(0,sizeof cs,&cs);
  buf=mmap(0,BUFSZ,PROT_READ|PROT_WRITE|PROT_EXEC,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
  if(buf==MAP_FAILED){perror("mmap");return 1;}
  { volatile long s=0; for(long i=0;i<300000000;i++) s+=i; } // warm up clocks

  printf("# T1 small-N chains (cycles/iter; iter has N+1 taken branches). N=0: 2-instr loop addi+bnez\n");
  printf("N\tS4\tS8\tS16\tS32\tS64\n");
  for(int N=0;N<=24;N++){ printf("%d",N); int Ss[]={4,8,16,32,64};
    for(int s=0;s<5;s++){ strided(N,Ss[s],0); printf("\t%.3f",meas_it(P,N,0)); } printf("\n"); }

  printf("\n# T2 same-set conflicts: cycles per taken branch, jal skip, stride S, N=1..10\nN");
  size_t S2[]={1024,2048,4096,8192,16384,32768,65536,131072}; int nS2=8;
  for(int s=0;s<nS2;s++) printf("\tS%zu",S2[s]); printf("\n");
  for(int N=1;N<=10;N++){ printf("%d",N);
    for(int s=0;s<nS2;s++){ if((size_t)N*S2[s]>1000000){printf("\t-");continue;} strided(N,S2[s],0); printf("\t%.3f",meas_it(P,N,0)/(N+1)); } printf("\n"); }
  printf("# T2b offset base 2048+4 (same strides) to vary low bits\nN");
  for(int s=0;s<nS2;s++) printf("\tS%zu",S2[s]); printf("\n");
  for(int N=1;N<=10;N++){ printf("%d",N);
    for(int s=0;s<nS2;s++){ if((size_t)N*S2[s]>1000000){printf("\t-");continue;} strided(N,S2[s],2052); printf("\t%.3f",meas_it(P,N,0)/(N+1)); } printf("\n"); }

  printf("\n# T3 decoupling: same branch PCs, skip (only branches run) vs exec (nops between run). cycles/iter and per-branch\n");
  int N3[]={8,16,32,48,64,80,96,128,160,192,256,320,384,448,512,640,768,1024,1280,1536,2048};
  struct { const char*nm; int lo,hi; int strided; } L[]={{"gap64-192",64,192,0},{"gap16-48",16,48,0},{"gap4-12",4,12,0},{"stride128",128,128,1}};
  for(int l=0;l<4;l++){
    printf("## layout %s\nN\tfootprintB\tskip_cyc/br\texec_cyc/iter\texec_cyc/iter_minus_nopcost\n",L[l].nm);
    for(int k=0;k<(int)(sizeof N3/sizeof N3[0]);k++){ int N=N3[k];
      if(L[l].strided) strided(N,128,64); else scattered(N,L[l].lo,L[l].hi,777+l);
      size_t fp=P[N-1]-P[0]; if(fp>900000) break;
      double sk=meas_it(P,N,0); double ex=meas_it(P,N,1);
      printf("%d\t%zu\t%.3f\t%.1f\t%.3f\n",N,fp,sk/(N+1),ex,ex/(N+1)); fflush(stdout);
    }
  }

  printf("\n# T4 compressed c.j chains, skip, cycles per taken branch\nN\tS2\tS4\tS8\tS16(jal ref S16)\n");
  int N4[]={512,1024,1536,2048,2560,3072,3584,4096,4608,5120,6144,8192,12288,16384};
  for(int k=0;k<14;k++){ int N=N4[k]; printf("%d",N); int Ss[]={2,4,8};
    for(int s=0;s<3;s++){ strided(N,Ss[s],64); if((size_t)N*Ss[s]>2000) ; double v=meas_it(P,N,2); printf("\t%.3f",v/(N+1)); }
    strided(N,16,64); printf("\t%.3f\n",meas_it(P,N,0)/(N+1)); fflush(stdout); }

  printf("\n# T5 jalr (indirect, fixed target) chains inside 4KB vs jal same layout, cycles per taken branch\nN\tS\tjalr\tjal\n");
  int S5[]={4,8,16,32,64,128,256};
  for(int s=0;s<7;s++) for(int N=1;N*S5[s]<=3968;N=(N<16?N+1:N*5/4+1)){
    strided(N,S5[s],0); double a=meas_it(P,N,3); double b=meas_it(P,N,0);
    printf("%d\t%d\t%.3f\t%.3f\n",N,S5[s],a/(N+1),b/(N+1)); fflush(stdout); }

  printf("\n# T6 fine capacity sweep jal skip S8 and S16, cycles per branch, and estimated misses=(c-2)/2*(N+1)\nN\tS8\tmissS8\tS16\tmissS16\n");
  for(int N=960;N<=1120;N+=8){ strided(N,8,0); double a=meas_it(P,N,0)/(N+1); int n2=N/2; strided(n2,16,0); double b=meas_it(P,n2,0)/(n2+1);
    printf("%d\t%.4f\t%.1f\t%d:%.4f\t%.1f\n",N,a,(a-2)/2*(N+1),n2,b,(b-2)/2*(n2+1)); fflush(stdout);}
  return 0;
}
