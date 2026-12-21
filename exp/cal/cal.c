#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

static inline uint64_t rdcycle(void){ uint64_t x; asm volatile("rdcycle %0":"=r"(x)); return x; }
static inline uint64_t rdinstret(void){ uint64_t x; asm volatile("rdinstret %0":"=r"(x)); return x; }

#define STRIDE 4096
#define NLINE  256
static uint8_t probe[NLINE*STRIDE];
#define FLUSHSZ (4*1024*1024)
static uint8_t flushbuf[FLUSHSZ];

volatile uint8_t sink;

static void flush(void){
  volatile uint8_t s=0;
  for(int i=0;i<FLUSHSZ;i+=64) s+=flushbuf[i];
  sink=s;
}

static inline uint64_t timed_load(volatile uint8_t *p){
  uint64_t t0,t1; uint8_t v;
  asm volatile("fence");
  t0=rdcycle();
  v=*p;
  asm volatile("fence");
  t1=rdcycle();
  sink+=v;
  return t1-t0;
}

int main(int argc,char**argv){
  memset(flushbuf,1,sizeof flushbuf);
  memset(probe,1,sizeof probe);

  // 1. does rdcycle advance?
  uint64_t c0=rdcycle(); for(volatile int i=0;i<1000;i++); uint64_t c1=rdcycle();
  uint64_t i0=rdinstret(); for(volatile int i=0;i<1000;i++); uint64_t i1=rdinstret();
  printf("rdcycle_delta=%llu rdinstret_delta=%llu\n",(unsigned long long)(c1-c0),(unsigned long long)(i1-i0));

  // 2. hit latency: touch then time
  uint64_t hitsum=0, misssum=0; int N=64;
  for(int k=0;k<N;k++){
    volatile uint8_t *p=&probe[(k%NLINE)*STRIDE];
    sink+=*p;                 // bring in
    hitsum+=timed_load(p);
  }
  for(int k=0;k<N;k++){
    flush();
    volatile uint8_t *p=&probe[(k%NLINE)*STRIDE];
    misssum+=timed_load(p);
  }
  printf("hit_avg=%llu miss_avg=%llu (N=%d)\n",(unsigned long long)(hitsum/N),(unsigned long long)(misssum/N),N);

  // 3. per-line latency histogram after flush then touching one line V=42
  int V=42;
  uint64_t lat[NLINE];
  for(int rep=0;rep<16;rep++){
    flush();
    sink+=probe[V*STRIDE];   // architectural footprint at V
    for(int i=0;i<NLINE;i++){ int idx=(i*167+13)&(NLINE-1); lat[idx]=timed_load(&probe[idx*STRIDE]); }
  }
  // print lat for a few lines around V (last rep)
  printf("arch_footprint V=%d: lat[%d]=%llu lat[%d]=%llu lat[%d]=%llu lat[%d]=%llu\n",
         V, V,(unsigned long long)lat[V], V+1,(unsigned long long)lat[V+1],
         100,(unsigned long long)lat[100], 200,(unsigned long long)lat[200]);
  return 0;
}
