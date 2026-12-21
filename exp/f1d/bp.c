#include <stdio.h>
#include <string.h>
#include <stdint.h>
long nestR(const uint8_t *a, long n, long D);
long nestJ(const uint8_t *a, long n, long D);
static inline uint64_t rdcyc(void){ uint64_t x; asm volatile("rdcycle %0":"=r"(x)::"memory"); return x; }
static inline uint64_t rdins(void){ uint64_t x; asm volatile("rdinstret %0":"=r"(x)::"memory"); return x; }
static uint64_t rs = 0x2545F4914F6CDD1DULL;
static uint64_t rnd(void){ rs ^= rs<<13; rs ^= rs>>7; rs ^= rs<<17; return rs; }
static uint8_t a[65536];
typedef long (*rf)(const uint8_t*, long, long);
static void meas_r(const char *tag, rf f, long n, long x){
  f(a,n,x); f(a,n,x);
  printf("%-26s", tag);
  for(int r=0;r<3;r++){ uint64_t c0=rdcyc(), i0=rdins(); f(a,n,x); uint64_t c1=rdcyc(), i1=rdins();
    printf(" cyc/it=%8.3f ins/it=%7.3f |", (double)(c1-c0)/n, (double)(i1-i0)/n); }
  printf("\n"); fflush(stdout);
}
int main(int argc, char **argv){
  long n=2048; int rand = argc>1 && !strcmp(argv[1],"rand");
  if(rand) for(long i=0;i<n;i++) a[i]=rnd()&1; else memset(a,0,n);
  int Ds[]={1,2,3,4,5,6,7,8,9,10,11,12,14,16,20,24};
  for(unsigned i=0;i<sizeof Ds/sizeof*Ds;i++) for(int v=0;v<2;v++){
    if(rand && Ds[i]>12) continue;
    char t[64]; snprintf(t,64,"nest%c %s D=%d", v?'J':'R', rand?"rand2":"const", Ds[i]);
    meas_r(t, v?nestJ:nestR, n, Ds[i]); }
  return 0;
}
