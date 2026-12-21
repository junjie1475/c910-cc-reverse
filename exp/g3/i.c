#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
#include <pthread.h>
static uint64_t ns(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec*1000000000ull+t.tv_nsec;}
typedef void fn(void);
extern fn f8,f16,f24,f32,f48,f64,f96,f128,g16,g256;
static fn *F[]={f8,f16,f24,f32,f48,f64,f96,f128}; static int K[]={8,16,24,32,48,64,96,128};
static volatile int stop=0,ready=0; static volatile unsigned long hc=0; static int HK=0;
static void *helper(void*a){ fn*g = HK==256?g256: HK==16?g16:0; unsigned long it=0; volatile uint64_t x=1;
  if(g)g(); ready=1; while(!stop){ if(g)g(); else for(int i=0;i<1000;i++)x=x*3+1; it++; hc=it;} printf("helper iters %lu\n",it); return 0;}
int main(int argc,char**argv){ setvbuf(stdout,0,_IONBF,0);
  HK=atoi(argv[1]); pthread_t t; if(HK>=0){pthread_create(&t,0,helper,0); while(!ready);}
  for(int i=0;i<8;i++){ int reps = 4096/K[i]; if(reps<24)reps=24; F[i]();F[i]();
    unsigned long h0=hc; uint64_t a=ns(); for(int r=0;r<reps;r++)F[i](); uint64_t b=ns(); unsigned long h1=hc;
    double perkb=(double)(b-a)/reps/K[i];
    printf("helper %d KB code | main code %d KB : %.2f ns per KB of code (%.3f ns/instr) helper_iters %lu\n",HK,K[i],perkb,perkb/256.0,h1-h0);}
  if(HK>=0){stop=1; pthread_join(t,0);} return 0;}
