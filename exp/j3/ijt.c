#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <sched.h>
extern void ij_direct(void), ij_const(void), ij_call(void), ij_alt(void), ij_ldconst(long*), ij_alt4(void);
static inline long rd(int n){ long x=0; switch(n){case 0: asm volatile("rdcycle %0":"=r"(x)); break; case 8: asm volatile("csrr %0,hpmcounter8":"=r"(x)); break;
 case 10: asm volatile("csrr %0,hpmcounter10":"=r"(x)); break; case 11: asm volatile("csrr %0,hpmcounter11":"=r"(x)); break; case 14: asm volatile("csrr %0,hpmcounter14":"=r"(x)); break;
 case 13: asm volatile("csrr %0,hpmcounter13":"=r"(x)); break; case 16: asm volatile("csrr %0,hpmcounter16":"=r"(x)); break;} return x; }
static int cmpl(const void*a,const void*b){ long x=*(long*)a,y=*(long*)b; return x<y?-1:x>y; }
int ids[]={0,8,10,11,13,14,16};
#define RUN(nm,stmt) do{ long d[7][41]; for(int r=0;r<41;r++){ long a[7],b[7]; for(int i=0;i<7;i++)a[i]=rd(ids[i]); stmt; for(int i=0;i<7;i++)b[i]=rd(ids[i]); for(int i=0;i<7;i++) d[i][r]=b[i]-a[i]; } \
  printf("%-14s",nm); for(int i=0;i<7;i++){ qsort(d[i],41,8,cmpl); printf(" c%d:%ld",ids[i],d[i][20]); } printf("\n"); }while(0)
int main(){ cpu_set_t s; CPU_ZERO(&s); CPU_SET(1,&s); sched_setaffinity(0,sizeof s,&s); static long cell;
  RUN("empty",); RUN("ij_direct",ij_direct()); RUN("ij_const",ij_const()); RUN("ij_ldconst",ij_ldconst(&cell)); RUN("ij_call",ij_call()); RUN("ij_alt",ij_alt()); RUN("ij_alt4",ij_alt4());
  return 0; }
