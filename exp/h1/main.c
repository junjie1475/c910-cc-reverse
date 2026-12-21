#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include "table.h"
static inline unsigned long rdcyc(void){unsigned long x; asm volatile("rdcycle %0":"=r"(x)); return x;}
static inline unsigned long rdins(void){unsigned long x; asm volatile("rdinstret %0":"=r"(x)); return x;}
static inline unsigned long rdtim(void){unsigned long x; asm volatile("rdtime %0":"=r"(x)); return x;}
static double now(void){struct timespec t; clock_gettime(CLOCK_MONOTONIC,&t); return t.tv_sec*1e9+t.tv_nsec;}
int main(int argc, char **argv){
  if (!strcmp(argv[1],"timer")) {
    for (int rep=0; rep<3; rep++){
      unsigned long n = 100000UL*(rep+1);
      unsigned long c0=rdcyc(), i0=rdins(), t0=rdtim(); double g0=now();
      asm volatile("mv t0,%0\n1: addi t0,t0,-1\n bnez t0,1b"::"r"(n):"t0");
      unsigned long c1=rdcyc(), i1=rdins(), t1=rdtim(); double g1=now();
      printf("timer n=%lu cyc=%lu inst=%lu time=%lu ns=%.0f\n", n, c1-c0, i1-i0, t1-t0, g1-g0);
    }
    return 0;
  }
  const char *kind = argv[1];
  unsigned long warm = atol(argv[2]), meas = atol(argv[3]);
  int nmin = argc>4? atoi(argv[4]):0, nmax = argc>5? atoi(argv[5]):1<<30;
  unsigned long seed = 0x9E3779B97F4A7C15UL;
  for (unsigned i=0;i<sizeof(tab)/sizeof(tab[0]);i++){
    struct ent *e=&tab[i];
    if (strcmp(e->k,kind) || e->n<nmin || e->n>nmax) continue;
    e->f(warm, seed+i);
    unsigned long c = e->f(meas, seed*3+i);
    printf("R %s %s %d %.3f\n", e->k, e->v, e->n, (double)c/meas);
  }
  return 0;
}
