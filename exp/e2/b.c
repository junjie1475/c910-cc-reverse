// usage: b mode S jit warm reps N...
// mode c: c.j   j: jal x0   b: beq x0,x0 (always taken)  n: straight nops (footprint control; S bytes per slot)
// i: jalr via auipc-free register t1 not used
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <sys/mman.h>
static inline uint64_t cyc(void){uint64_t x;asm volatile("fence\nrdcycle %0":"=r"(x)::"memory");return x;}
static inline uint64_t ins(void){uint64_t x;asm volatile("rdinstret %0":"=r"(x)::"memory");return x;}
static uint8_t*pool,*cur;
static void w16(uint8_t*p,uint16_t v){*(uint16_t*)p=v;}
static void w32(uint8_t*p,uint32_t v){w16(p,v);w16(p+2,v>>16);}
static uint32_t jal(int32_t o){uint32_t u=o;return 0x6f|(u&0xff000)|((u>>11&1)<<20)|((u>>1&0x3ff)<<21)|((u>>20&1)<<31);}
static uint32_t beq(int32_t o){uint32_t u=o;return 0x63|((u>>11&1)<<7)|((u>>1&15)<<8)|((u>>5&63)<<25)|((u>>12&1)<<31);}
static uint16_t cj(int32_t o){uint32_t u=o;return 0xa001|((u>>5&1)<<2)|((u>>1&7)<<3)|((u>>7&1)<<6)|((u>>6&1)<<7)|((u>>10&1)<<8)|((u>>8&3)<<9)|((u>>4&1)<<11)|((u>>11&1)<<12);}
static void __attribute__((noinline)) call(void*f){asm volatile("jalr ra,%0":: "r"(f):"ra","memory");}
int main(int c,char**v){
  setvbuf(stdout,0,_IONBF,0);
  char m=v[1][0]; long S=atol(v[2]); int jit=atoi(v[3]),warm=atoi(v[4]),reps=atoi(v[5]);
  int isz=m=='c'?2:m=='r'?8:4;
  size_t psz=1ul<<29;
  pool=mmap(0,psz,7,MAP_PRIVATE|MAP_ANONYMOUS|MAP_NORESERVE,-1,0);
  if(pool==MAP_FAILED){puts("mmap fail");return 1;}
  cur=(uint8_t*)(((uintptr_t)pool+0xfffff)&~0xffffful);
  uint32_t*ord=malloc(sizeof(uint32_t)*200000);
  for(int a=6;a<c;a++){
    long N=atol(v[a]); uint8_t*b=cur;
    // traversal order: natural, or evens-then-odds in blocks of 256 slots if slots are back to back
    long n=0;
    if(S==isz&&m!='n'){for(long k=0;k<N;k+=256){for(long i=k;i<k+256&&i<N;i+=2)ord[n++]=i;for(long i=k+1;i<k+256&&i<N;i+=2)ord[n++]=i;}}
    else for(;n<N;n++)ord[n]=n;
    #define AD(i) (b+(long)(i)*S+(jit==1?((i)*4)%64:jit))
    uint8_t*end=b+N*S+128+(jit>1?jit:0); 
    if(m=='n'){for(uint8_t*p=b;p<b+N*S;p+=4)w32(p,0x13);end=b+N*S;}
    else for(long i=0;i<N;i++){
      uint8_t*p=AD(ord[i]),*t=i+1<N?AD(ord[i+1]):end; long o=t-p;
      if(m=='c'){ if(i+1==N&&o>2046){t=b+(jit>1?jit:0)+N*S;o=t-p;end=t;} w16(p,cj(o)); }
      else if(m=='b')w32(p,beq(o)); else if(m=='r'){w32(p,0x317|((uint32_t)(o+0x800)&0xfffff000));w32(p+4,0x30067|((uint32_t)o&0xfff)<<20);} else w32(p,jal(o));
    }
    w16(end,0x8082);
    asm volatile("fence\nfence.i":::"memory");
    uint64_t t0=cyc();call(b+(jit>1?jit:0));uint64_t cold=cyc()-t0;
    for(int i=1;i<warm;i++)call(b+(jit>1?jit:0));
    uint64_t mn=~0ull,mx=0,sum=0;uint64_t i0=ins();call(b+(jit>1?jit:0));uint64_t di=ins()-i0;
    for(int r=0;r<reps;r++){t0=cyc();call(b+(jit>1?jit:0));uint64_t d=cyc()-t0;sum+=d;if(d<mn)mn=d;if(d>mx)mx=d;}
    printf("%c S=%ld jit=%d N=%ld foot=%ld cold=%lu min=%lu max=%lu mean=%.1f cyc/slot=%.3f inst=%lu\n",m,S,jit,N,N*S,cold,mn,mx,(double)sum/reps,(double)sum/reps/N,di);
    cur=(uint8_t*)(((uintptr_t)(end+0x100000))&~0xffffful);
  }
}
