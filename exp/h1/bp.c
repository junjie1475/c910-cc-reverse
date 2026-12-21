#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>

static inline uint64_t rdcyc(void){uint64_t v; asm volatile("rdcycle %0":"=r"(v)); return v;}
static inline uint64_t rdins(void){uint64_t v; asm volatile("rdinstret %0":"=r"(v)); return v;}
static inline uint64_t nsnow(void){struct timespec t; clock_gettime(CLOCK_MONOTONIC,&t); return (uint64_t)t.tv_sec*1000000000ull+t.tv_nsec;}

#define XS(x) do{ x ^= x<<13; x ^= x>>7; x ^= x<<17; }while(0)

/* Two branches A then B (with K filler branches between). FT=1: fillers taken, 0: not taken */
#define BR2(a,b,c1,c2,K,FT) asm volatile( \
  "beqz %[ra], 1f\n\taddi %[x1],%[x1],1\n1:\n\t" \
  ".rept " #K "\n\t" \
  ".if " #FT "\n\tbeq x0,x0,3f\n3:\n\t.else\n\tbne x0,x0,3f\n3:\n\t.endif\n\t" \
  ".endr\n\t" \
  "beqz %[rb], 2f\n\taddi %[x2],%[x2],1\n2:\n" \
  : [x1]"+r"(c1), [x2]"+r"(c2) : [ra]"r"(a), [rb]"r"(b) : "memory")

typedef uint64_t (*kfn)(long n, uint64_t seed);

/* mode: 0 a=0,b=0 ; 1 a=rnd,b=0 ; 2 a=rnd,b=indep rnd ; 3 b=a ; 4 b=!a ; 5 a=0,b=rnd */
#define DEFK(name,K,FT,MODE) \
static uint64_t name(long n, uint64_t x){ uint64_t c1=0,c2=0; \
  for(long i=0;i<n;i++){ XS(x); uint64_t r=x>>11; uint64_t a,b; \
    if(MODE==0){a=0;b=0;} else if(MODE==1){a=r&1;b=0;} else if(MODE==2){a=r&1;b=(r>>9)&1;} \
    else if(MODE==3){a=r&1;b=r&1;} else if(MODE==4){a=r&1;b=(r&1)^1;} else {a=0;b=(r>>9)&1;} \
    BR2(a,b,c1,c2,K,FT);} return c1*3+c2+x; }

DEFK(m0,0,1,0) DEFK(m1,0,1,1) DEFK(m2,0,1,2) DEFK(m3,0,1,3) DEFK(m4,0,1,4) DEFK(m5,0,1,5)
/* distance tests: correlated (3) and independent (2) with K fillers, taken or not-taken */
DEFK(t2_3,2,1,3) DEFK(t4_3,4,1,3) DEFK(t8_3,8,1,3) DEFK(t16_3,16,1,3) DEFK(t32_3,32,1,3) DEFK(t64_3,64,1,3) DEFK(t128_3,128,1,3)
DEFK(t2_2,2,1,2) DEFK(t8_2,8,1,2) DEFK(t32_2,32,1,2) DEFK(t128_2,128,1,2)
DEFK(n2_3,2,0,3) DEFK(n4_3,4,0,3) DEFK(n8_3,8,0,3) DEFK(n16_3,16,0,3) DEFK(n32_3,32,0,3) DEFK(n64_3,64,0,3) DEFK(n128_3,128,0,3)
DEFK(n2_2,2,0,2) DEFK(n8_2,8,0,2) DEFK(n32_2,32,0,2) DEFK(n128_2,128,0,2)
/* fillers-only baselines with no random branch (mode 0) */
DEFK(t8_0,8,1,0) DEFK(t32_0,32,1,0) DEFK(t128_0,128,1,0) DEFK(n8_0,8,0,0) DEFK(n32_0,32,0,0) DEFK(n128_0,128,0,0)

/* periodic pattern on a single branch: outcome = bit (i mod P) of a fixed random 64-bit word */
#define DEFP(name,P) \
static uint64_t name(long n, uint64_t x){ uint64_t c1=0,c2=0; const uint64_t W=0xB4F18D2C3A65E19Dull; \
  for(long i=0;i<n;i++){ uint64_t a=(W>>(i&(P-1)))&1; uint64_t b=0; BR2(a,b,c1,c2,0,1);} return c1*3+c2+x; }
DEFP(p2,2) DEFP(p4,4) DEFP(p8,8) DEFP(p16,16) DEFP(p32,32) DEFP(p64,64)
/* random single branch with same loop structure as DEFP (control for DEFP) */
static uint64_t prnd(long n, uint64_t x){ uint64_t c1=0,c2=0;
  for(long i=0;i<n;i++){ XS(x); uint64_t a=(x>>11)&1; uint64_t b=0; BR2(a,b,c1,c2,0,1);} return c1*3+c2+x; }
static uint64_t pconst(long n, uint64_t x){ uint64_t c1=0,c2=0; volatile uint64_t one=1; uint64_t o=one;
  for(long i=0;i<n;i++){ uint64_t a=o; uint64_t b=0; BR2(a,b,c1,c2,0,1);} return c1*3+c2+x; }

struct { const char*nm; kfn f; } T[] = {
#define E(x) {#x,x},
 E(m0)E(m1)E(m2)E(m3)E(m4)E(m5)
 E(t2_3)E(t4_3)E(t8_3)E(t16_3)E(t32_3)E(t64_3)E(t128_3)E(t2_2)E(t8_2)E(t32_2)E(t128_2)
 E(n2_3)E(n4_3)E(n8_3)E(n16_3)E(n32_3)E(n64_3)E(n128_3)E(n2_2)E(n8_2)E(n32_2)E(n128_2)
 E(t8_0)E(t32_0)E(t128_0)E(n8_0)E(n32_0)E(n128_0)
 E(p2)E(p4)E(p8)E(p16)E(p32)E(p64)E(prnd)E(pconst)
};

int main(int argc,char**argv){
  long n = atol(argv[1]); int reps = atoi(argv[2]);
  uint64_t sink=0;
  for(int ai=3; ai<argc; ai++){
    for(unsigned k=0;k<sizeof T/sizeof T[0];k++) if(!strcmp(T[k].nm,argv[ai])){
      sink += T[k].f(n/4, 12345+k); /* warmup */
      for(int r=0;r<reps;r++){
        uint64_t c0=rdcyc(), i0=rdins(), t0=nsnow();
        sink += T[k].f(n, 0x1234567ull*(r+1)+k);
        uint64_t c1=rdcyc(), i1=rdins(), t1=nsnow();
        printf("%-8s rep%d n=%ld cyc/it=%.3f ins/it=%.3f ns/it=%.3f\n", T[k].nm, r, n,
          (double)(c1-c0)/n, (double)(i1-i0)/n, (double)(t1-t0)/n);
      }
    }
  }
  printf("sink %llu\n",(unsigned long long)sink);
  return 0;
}
