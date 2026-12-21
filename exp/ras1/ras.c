#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>
extern void chain_entry(long n);
extern void same_entry(long n);
static int timer;
static inline uint64_t now(void){
  uint64_t v;
  switch(timer){
  case 1: asm volatile("rdcycle %0":"=r"(v)); return v;
  case 2: asm volatile("rdtime %0":"=r"(v)); return v;
  case 3: asm volatile("rdinstret %0":"=r"(v)); return v;
  default: { struct timespec t; clock_gettime(CLOCK_MONOTONIC,&t); return (uint64_t)t.tv_sec*1000000000ull+t.tv_nsec; }
  }
}
static int cmp(const void*a,const void*b){uint64_t x=*(uint64_t*)a,y=*(uint64_t*)b;return x<y?-1:x>y;}
int main(int argc,char**argv){
  timer=atoi(argv[1]);
  const char*mode=argv[2];          /* "probe", "dist", "same" */
  int maxN=argc>3?atoi(argv[3]):128, R=argc>4?atoi(argv[4]):100, P=argc>5?atoi(argv[5]):5;
  if(!strcmp(mode,"probe")){
    for(int k=0;k<4;k++){
      long iters=1000L<<(2*k);
      uint64_t t0=now(); uint64_t i0; asm volatile("rdinstret %0":"=r"(i0));
      for(volatile long i=0;i<iters;i++);
      uint64_t t1=now();
      printf("probe timer=%d iters=%ld dt=%llu\n",timer,iters,(unsigned long long)(t1-t0));
    }
    return 0;
  }
  void (*f)(long)= !strcmp(mode,"same")? same_entry : chain_entry;
  uint64_t *res=malloc(sizeof(uint64_t)*(maxN+1)*P);
  for(int p=0;p<P;p++)
    for(int n=0;n<=maxN;n++){
      for(int w=0;w<3;w++) f(n);
      uint64_t t0=now();
      for(int r=0;r<R;r++) f(n);
      uint64_t t1=now();
      res[n*P+p]=t1-t0;
    }
  printf("# timer=%d mode=%s R=%d P=%d ; D = outstanding returns = n+1 ; per-iteration time x100\n",timer,mode,R,P);
  printf("# n D min med max  (units*100/R)  dmin(vs n-1)\n");
  double prev=0;
  for(int n=0;n<=maxN;n++){
    uint64_t*v=&res[n*P]; qsort(v,P,sizeof(uint64_t),cmp);
    double mn=v[0]*100.0/R, md=v[P/2]*100.0/R, mx=v[P-1]*100.0/R;
    printf("%d %d %.0f %.0f %.0f %+.0f\n",n,n+1,mn,md,mx,n?mn-prev:0);
    prev=mn;
  }
  return 0;
}
