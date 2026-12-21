#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "tabs.h"
static inline uint64_t cyc(void){uint64_t v;asm volatile("csrr %0, cycle":"=r"(v)::"memory");return v;}
static unsigned char arr[4096] __attribute__((aligned(64)));
static unsigned char zer[4096] __attribute__((aligned(64)));
static uint64_t seed=0x1234567;
static unsigned rnd(void){seed=seed*6364136223846793005ull+1442695040888963407ull;return seed>>33;}
int main(int argc,char**argv){
 const char*mode=argv[1];
 for(int i=0;i<4096;i++){arr[i]=rnd()&1;zer[i]=0;}
 if(!strcmp(mode,"dir")){
  for(int d=0;d<2;d++){ unsigned char*a=d?zer:arr;
   for(int b=0;b<NDB;b++){ fn f=dbs[b];
    printf("DIR data=%s N=%d learn(mask0):",d?"zero":"rand",dbn[b]);
    for(int k=0;k<8;k++){uint64_t t0=cyc(); f(a,0); uint64_t t1=cyc(); printf(" %llu",(unsigned long long)(t1-t0));}
    printf("\n");
    for(int r=0;r<3;r++) for(int tm=0;tm<2;tm++){ uint64_t res[2];
      for(int opp=0;opp<2;opp++){ for(int k=0;k<16;k++) f(a,tm);
        uint64_t t0=cyc(); f(a,tm^opp); uint64_t t1=cyc(); res[opp]=t1-t0;}
      printf("DIR data=%s N=%d r=%d tm=%d same=%llu opp=%llu\n",d?"zero":"rand",dbn[b],r,tm,(unsigned long long)res[0],(unsigned long long)res[1]);
    }
   }
  }
 } else {
  for(int b=0;b<NJC;b++){ jf f=jcs[b];
   printf("JC N=%d passes:",jcn[b]);
   for(int k=0;k<8;k++){uint64_t t0=cyc(); f(); uint64_t t1=cyc(); printf(" %llu",(unsigned long long)(t1-t0));}
   printf("\n");
  }
  /* revisit small chains after the large ones (capacity eviction check) */
  for(int b=0;b<NJC;b++){ jf f=jcs[b]; uint64_t t0=cyc(); f(); uint64_t t1=cyc(); printf("JC2 N=%d after-all: %llu\n",jcn[b],(unsigned long long)(t1-t0)); }
 }
 return 0;}
