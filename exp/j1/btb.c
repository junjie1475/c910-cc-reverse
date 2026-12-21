#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <sys/mman.h>
#include <time.h>

static inline uint64_t rdcyc(void){ uint64_t x; asm volatile("rdcycle %0":"=r"(x)::"memory"); return x; }
static inline uint64_t rdins(void){ uint64_t x; asm volatile("rdinstret %0":"=r"(x)::"memory"); return x; }
static inline uint64_t rdtim(void){ uint64_t x; asm volatile("rdtime %0":"=r"(x)::"memory"); return x; }

/* ---------- encoders ---------- */
static uint32_t enc_jal(int rd, long off){
  return (((off>>20)&1)<<31)|(((off>>1)&0x3ff)<<21)|(((off>>11)&1)<<20)|(((off>>12)&0xff)<<12)|(rd<<7)|0x6f; }
static uint32_t enc_b(int f3, int rs1, int rs2, long off){
  return (((off>>12)&1)<<31)|(((off>>5)&0x3f)<<25)|(rs2<<20)|(rs1<<15)|(f3<<12)|(((off>>1)&0xf)<<8)|(((off>>11)&1)<<7)|0x63; }
static uint16_t enc_cj(long off){
  uint16_t c=0xA001;
  c|=((off>>11)&1)<<12; c|=((off>>4)&1)<<11; c|=((off>>8)&3)<<9; c|=((off>>10)&1)<<8;
  c|=((off>>6)&1)<<7; c|=((off>>7)&1)<<6; c|=((off>>1)&7)<<3; c|=((off>>5)&1)<<2; return c; }

static uint8_t *R0; static size_t RSZ = (size_t)24<<20; /* region, aligned to 4MB */
static inline void p16(long o, uint16_t v){ *(uint16_t*)(R0+o)=v; }
static inline void p32(long o, uint32_t v){ p16(o, v&0xffff); p16(o+2, v>>16); }

#define MAXS 40000
static long offs[MAXS]; static char kinds[MAXS];
static long used_lo=-1, used_hi=-1;
static long stub_off;

static void clear_used(void){ if(used_lo>=0){ memset(R0+used_lo,0,used_hi-used_lo); } used_lo=used_hi=-1; }
static void mark(long a,long b){ if(used_lo<0||a<used_lo)used_lo=a; if(b>used_hi)used_hi=b; }


/* build chain offs[0..n-1] -> stub -> offs[0] */
static int build(int n){
  clear_used();
  long mx=0; for(int i=0;i<n;i++) if(offs[i]>mx) mx=offs[i];
  stub_off = (mx+64+15)&~15L;
  /* nop fill */
  for(int i=0;i<n;i++){ for(long a=offs[i]; a<offs[i]+32; a+=2) p16(a,0x0001); mark(offs[i],offs[i]+32); }
  for(int i=0;i<n;i++){
    long tgt = (i<n-1)?offs[i+1]:stub_off; long d=tgt-offs[i];
    switch(kinds[i]){
      case 'J': if(d< -(1L<<20)||d>=(1L<<20)) return -1; p32(offs[i],enc_jal(0,d)); break;
      case 'C': if(d< -2048||d>=2048) return -1; p16(offs[i],enc_cj(d)); break;
      case 'B': if(d< -4096||d>=4096) return -1; p32(offs[i],enc_b(0,0,0,d)); break; /* beq x0,x0 */
      default: return -1;
    }
  }
  long s=stub_off;
  p32(s,0xfff50513); /* addi a0,a0,-1 */
  p32(s+4,enc_b(0,10,0,8)); /* beqz a0,+8 -> ret */
  long d=offs[0]-(s+8);
  if(d>=-(1L<<20)&&d<(1L<<20)) p32(s+8,enc_jal(0,d)); else p32(s+8,0x00058067); /* jalr x0,0(a1) */
  p32(s+12,0x00008067); /* ret */
  mark(s,s+64);
  __builtin___clear_cache((char*)R0+used_lo,(char*)R0+used_hi);
  asm volatile("fence.i":::"memory");
  return 0;
}

typedef long (*fn_t)(long, void*);
static int cmpd(const void*a,const void*b){ double x=*(double*)a,y=*(double*)b; return x<y?-1:x>y; }

/* returns cycles per taken branch; prints line */
static double measure(const char *tag, int n, long target_br){
  if(build(n)){ printf("%s n=%d BUILD-FAIL\n",tag,n); return -1; }
  fn_t f=(fn_t)(void*)(R0+offs[0]);
  long br_per_it=n+1;
  long it = target_br/br_per_it; if(it<3) it=3;
  f(it>8?it/4+2:3, R0+offs[0]); /* warmup */
  double c[5], ins[5];
  for(int r=0;r<5;r++){
    uint64_t c0=rdcyc(), i0=rdins();
    f(it, R0+offs[0]);
    uint64_t c1=rdcyc(), i1=rdins();
    c[r]=(double)(c1-c0)/(it*br_per_it); ins[r]=(double)(i1-i0)/(it*br_per_it);
  }
  double cs[5]; memcpy(cs,c,sizeof c); qsort(cs,5,sizeof(double),cmpd);
  printf("%s n=%d it=%ld cyc/br min=%.3f med=%.3f max=%.3f ins/br=%.3f\n",tag,n,it,cs[0],cs[2],cs[4],ins[2]);
  fflush(stdout);
  return cs[2];
}

static void set_stride(int n, long S, char k, long base){ for(int i=0;i<n;i++){ offs[i]=base+i*S; kinds[i]=k; } }

static void cal(void){
  /* dependent add chain: 100 adds x 2000 */
  uint64_t c0=rdcyc(),i0=rdins(),t0=rdtim(); struct timespec ts0,ts1; clock_gettime(CLOCK_MONOTONIC,&ts0);
  long x=0;
  for(int i=0;i<2000;i++){ asm volatile(".rept 100\n addi %0,%0,1\n .endr":"+r"(x)); }
  uint64_t c1=rdcyc(),i1=rdins(),t1=rdtim(); clock_gettime(CLOCK_MONOTONIC,&ts1);
  printf("cal addchain x=%ld cyc=%lu ins=%lu time=%lu ns=%ld\n",x,c1-c0,i1-i0,t1-t0,(ts1.tv_sec-ts0.tv_sec)*1000000000L+(ts1.tv_nsec-ts0.tv_nsec));
  /* independent adds: 4 chains */
  long a=0,b=0,cc=0,d=0; c0=rdcyc(); i0=rdins();
  for(int i=0;i<2000;i++){ asm volatile(".rept 25\n addi %0,%0,1\n addi %1,%1,1\n addi %2,%2,1\n addi %3,%3,1\n .endr":"+r"(a),"+r"(b),"+r"(cc),"+r"(d)); }
  c1=rdcyc(); i1=rdins();
  printf("cal indep4 cyc=%lu ins=%lu\n",c1-c0,i1-i0);
}

static long Ns[]={1,2,3,4,6,8,12,16,24,32,48,64,96,128,192,256,384,512,768,1024,1536,2048,3072,4096,5120,6144,8192,12288,16384,24576,32768,0};

int main(int argc,char**argv){
  uint8_t *m=mmap(0,RSZ+(4<<20),PROT_READ|PROT_WRITE|PROT_EXEC,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
  if(m==MAP_FAILED){ perror("mmap"); return 1; }
  R0=(uint8_t*)(((uintptr_t)m+(4<<20)-1)&~(uintptr_t)((4<<20)-1));
  printf("region %p\n",R0);
  const char *suite=argc>1?argv[1]:"cal";
  long TB=20000;
  if(!strcmp(suite,"cal")){
    cal();
    for(int k=0;k<3;k++){ set_stride(1,16,'J',0); measure("calJ1",1,TB); }
    set_stride(4,16,'J',0); measure("calJ4",4,TB);
    set_stride(4,16,'J',0); measure("calJ4",4,TB*5);
  } else if(!strcmp(suite,"cap")){ /* argv[2]=kind argv[3]=stride argv[4]=maxN */
    char k=argv[2][0]; long S=atol(argv[3]); long mx=atol(argv[4]);
    char tag[64]; snprintf(tag,64,"cap %c S=%ld",k,S);
    for(int j=0;Ns[j]&&Ns[j]<=mx;j++){ set_stride(Ns[j],S,k,0); measure(tag,Ns[j],TB); }
    set_stride(8,S,k,0); measure(tag,8,TB); /* control: repeat */
  } else if(!strcmp(suite,"str")){ /* argv[2]=kind, argv[3..] = list of N */
    char k=argv[2][0];
    for(int a=3;a<argc;a++){ int n=atoi(argv[a]);
      for(long S=8;S<=(1<<20);S*=2){ if(n*S>(long)RSZ-4096) break; if(k=='B'&&S>=4096) break; if(k=='C'&&S>=2048) break;
        char tag[64]; snprintf(tag,64,"str %c S=%ld",k,S); set_stride(n,S,k,0); measure(tag,n,TB); }
    }
  }
  return 0;
}
