// BTB capacity probe: JIT a chain of N taken unconditional direct jumps.
// usage: btb <timer:c|t> <isz:2|4> <stride> <G> <reps> N1 N2 ...
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>
#include <sys/mman.h>

static int timer = 'c';
static inline uint64_t rdcyc(void){ uint64_t x; asm volatile("rdcycle %0":"=r"(x)); return x; }
static inline uint64_t rdins(void){ uint64_t x; asm volatile("rdinstret %0":"=r"(x)); return x; }
static uint64_t nsnow(void){ struct timespec ts; clock_gettime(CLOCK_MONOTONIC,&ts); return ts.tv_sec*1000000000ull+ts.tv_nsec; }
static inline uint64_t now(void){ return timer=='c'? rdcyc(): nsnow(); }

static uint32_t enc_jal(int32_t off){ // rd=x0
  uint32_t i=(uint32_t)off;
  return (((i>>20)&1)<<31)|(((i>>1)&0x3ff)<<21)|(((i>>11)&1)<<20)|(((i>>12)&0xff)<<12)|0x6f;
}
static uint16_t enc_cj(int32_t off){
  uint32_t i=(uint32_t)off;
  uint16_t v=(5<<13)|1;
  v|=((i>>11)&1)<<12; v|=((i>>4)&1)<<11; v|=((i>>8)&3)<<9; v|=((i>>10)&1)<<8;
  v|=((i>>6)&1)<<7; v|=((i>>7)&1)<<6; v|=((i>>1)&7)<<3; v|=((i>>5)&1)<<2;
  return v;
}
static uint32_t enc_beq_a0_x0(int32_t off){ uint32_t i=(uint32_t)off;
  return (((i>>12)&1)<<31)|(((i>>5)&0x3f)<<25)|(0<<20)|(10<<15)|(0<<12)|(((i>>1)&0xf)<<8)|(((i>>11)&1)<<7)|0x63; }

typedef void (*chain_fn)(long iters, void *entry);

static int kind='j';
static void put(uint8_t *p, int isz, int32_t off){
  if(isz==4 && kind=='b'){ if(off< -4096||off>4094){fprintf(stderr,"beq range\n");exit(3);} uint32_t i=(uint32_t)off; uint32_t w=(((i>>12)&1)<<31)|(((i>>5)&0x3f)<<25)|(((i>>1)&0xf)<<8)|(((i>>11)&1)<<7)|0x63; memcpy(p,&w,4);} else
  if(isz==4){ if(off< -1048576||off>1048574){fprintf(stderr,"jal range\n");exit(3);} uint32_t w=enc_jal(off); memcpy(p,&w,4);} else { if(off< -2048||off>2046){fprintf(stderr,"cj range\n");exit(3);} uint16_t h=enc_cj(off); memcpy(p,&h,2);} }

static uint8_t *build(int N,int isz,int stride,int G,void **entry){
  size_t bytes=(size_t)N*stride+64; size_t pg=(bytes+4095)&~4095ul;
  uint8_t *b=mmap(0,pg,PROT_READ|PROT_WRITE|PROT_EXEC,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
  if(b==MAP_FAILED){perror("mmap");exit(2);}
  // fill with nops
  for(size_t o=0;o+1<pg;o+=2){ uint16_t n=0x0001; if(isz==4){ if(o%4==0){uint32_t w=0x13; memcpy(b+o,&w,4);} } else memcpy(b+o,&n,2); }
  if(isz==4) for(size_t o=0;o<pg;o+=4){uint32_t w=0x13; memcpy(b+o,&w,4);}
  int g=G<N?G:N; while(N%g) g/=2; if(g<2){fprintf(stderr,"N%%G\n");exit(4);}
  int *ord=malloc(sizeof(int)*N); int k=0;
  for(int base=0;base<N;base+=g){ for(int j=1;j<g;j+=2) ord[k++]=base+j; for(int j=0;j<g;j+=2) ord[k++]=base+j; }
  size_t tail=((size_t)N*stride+3)&~3ul;
  for(int i=0;i<N;i++){ size_t from=(size_t)ord[i]*stride; size_t to= i+1<N? (size_t)ord[i+1]*stride : tail;
    put(b+from,isz,(int32_t)((long)to-(long)from)); }
  uint32_t t[4]={0xfff50513u, enc_beq_a0_x0(8), 0x00058067u /*jalr x0,0(a1)*/, 0x00008067u};
  memcpy(b+tail,t,16);
  asm volatile("fence.i":::"memory");
  *entry=b+(size_t)ord[0]*stride; free(ord); return b;
}

static void calib(void){
  uint64_t c0=rdcyc(),i0=rdins(),t0=nsnow();
  long x=0; for(int r=0;r<1000;r++){ asm volatile(
    ".rept 100\n addi %0,%0,1\n .endr\n":"+r"(x)); }
  uint64_t c1=rdcyc(),i1=rdins(),t1=nsnow();
  printf("CALIB dep_adds=100000 cyc=%llu inst=%llu ns=%llu x=%ld\n",(unsigned long long)(c1-c0),(unsigned long long)(i1-i0),(unsigned long long)(t1-t0),x);
}

static int cmpd(const void*a,const void*b){double x=*(double*)a,y=*(double*)b;return x<y?-1:x>y;}

int main(int argc,char**argv){
  setvbuf(stdout,NULL,_IONBF,0);
  if(argc<7){fprintf(stderr,"usage\n");return 1;}
  timer=argv[1][0]; if(argv[1][1]) kind=argv[1][1]; int isz=atoi(argv[2]), stride=atoi(argv[3]), G=atoi(argv[4]), reps=atoi(argv[5]);
  if(timer=='c'){ calib(); calib(); }
  else { uint64_t t0=nsnow(); long x=0; for(int r=0;r<1000;r++) asm volatile(".rept 100\n addi %0,%0,1\n .endr\n":"+r"(x)); printf("CALIBT dep_adds=100000 ns=%llu\n",(unsigned long long)(nsnow()-t0)); }
  printf("CFG kind=%c timer=%c isz=%d stride=%d G=%d\n",kind,timer,isz,stride,G);
  for(int a=6;a<argc;a++){
    int N=atoi(argv[a]); void *entry; uint8_t *b=build(N,isz,stride,G,&entry);
    chain_fn f=(chain_fn)(void*)b; (void)f;
    long iters= 200000/N; if(iters<6) iters=6;
    double v[16]; if(reps>16)reps=16;
    // warmup 3 passes
    ((void(*)(long,void*))entry)(3,entry);
    for(int r=0;r<reps;r++){ uint64_t t0=now(); ((void(*)(long,void*))entry)(iters,entry); uint64_t t1=now(); v[r]=(double)(t1-t0)/((double)iters*N); }
    double s[16]; memcpy(s,v,sizeof(double)*reps); qsort(s,reps,sizeof(double),cmpd);
    printf("N=%d iters=%ld per_branch min=%.3f med=%.3f max=%.3f\n",N,iters,s[0],s[reps/2],s[reps-1]);
    fflush(stdout);
  }
  return 0;
}
