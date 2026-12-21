#include "common.h"
#include <unistd.h>
int main(){
  printf("nprocs_onln=%ld conf=%ld\n", sysconf(_SC_NPROCESSORS_ONLN), sysconf(_SC_NPROCESSORS_CONF)); fflush(stdout);
  uint64_t n0=nsnow(); printf("ns ok %llu\n",(unsigned long long)n0); fflush(stdout);
  uint64_t i0=rdins(); printf("instret ok %llu\n",(unsigned long long)i0); fflush(stdout);
  uint64_t c0=rdcyc(); printf("cycle ok %llu\n",(unsigned long long)c0); fflush(stdout);
  for(int rep=0;rep<3;rep++){
    long N=200000; uint64_t a=rdcyc(), b=rdins(), c=nsnow();
    long x=0; for(long i=0;i<N;i++){ __asm__ volatile("addi %0,%0,1\n addi %0,%0,1\n addi %0,%0,1\n addi %0,%0,1":"+r"(x)); }
    uint64_t a2=rdcyc(), b2=rdins(), c2=nsnow();
    printf("rep%d N=%ld 4-dep-add loop: cyc=%llu inst=%llu ns=%llu  cyc/iter=%.3f inst/iter=%.3f ns/cyc=%.4f\n",rep,N,
      (unsigned long long)(a2-a),(unsigned long long)(b2-b),(unsigned long long)(c2-c),(double)(a2-a)/N,(double)(b2-b)/N,(double)(c2-c)/(a2-a));
  }
  return 0;
}
