#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <sched.h>
extern void ij_a5(void), ij_cjr(void), ij_cjalr(void), ij_dcall(void), ij_imm(void), ij_8(void), ij_8d(void);
extern void ij_direct(void), ij_const(void);
static int cmpl(const void*a,const void*b){ long x=*(long*)a,y=*(long*)b; return x<y?-1:x>y; }
static inline long rdc(void){ long x; asm volatile("rdcycle %0":"=r"(x)::"memory"); return x; }
#define RUN(nm,stmt) do{ long d[41]; for(int r=0;r<41;r++){ long a=rdc(); stmt; d[r]=rdc()-a; } qsort(d,41,8,cmpl); printf("%-12s cycles/1000iter med %ld\n",nm,d[20]); }while(0)
int main(){ cpu_set_t s; CPU_ZERO(&s); CPU_SET(1,&s); sched_setaffinity(0,sizeof s,&s);
  for(int p=0;p<2;p++){ RUN("direct",ij_direct()); RUN("const_t1",ij_const()); RUN("const_a5",ij_a5()); RUN("c.jr",ij_cjr()); RUN("c.jalr",ij_cjalr()); RUN("dcall",ij_dcall()); RUN("jalr_imm",ij_imm()); RUN("4xjr(x250)",ij_8()); RUN("4xj(x250)",ij_8d()); }
  return 0; }
