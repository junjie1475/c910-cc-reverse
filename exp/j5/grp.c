#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include "g0.h"
#include "g8192.h"
static inline uint64_t rdcyc(void){uint64_t x; __asm__ volatile("rdcycle %0":"=r"(x)::"memory"); return x;}
long run_g0(long,long,long,void*),run_g8192(long,long,long,void*); extern char g0_A[],g8192_A[];
int main(int argc,char**argv){
  int ph=atoi(argv[1]); long n=atol(argv[2]);
  long (*f)(long,long,long,void*)= ph? run_g8192: run_g0; char*A= ph? g8192_A: g0_A;
  const long*E= ph? ENT_g8192: ENT_g0; const long*N= ph? END_g8192: END_g0; int ne= ph? sizeof ENT_g8192/8: sizeof ENT_g0/8;
  printf("ph=%d A=%p chunks=%d\n",ph,A,ne);
  long dirs[4][2]={{1,0},{0,0},{1,0},{0,0}};
  for(int c=0;c<ne;c++){
    double r[4];
    for(int v=0;v<4;v++){ f(4,dirs[v][0],dirs[v][1],A+E[c]); uint64_t t=rdcyc(); f(n,dirs[v][0],dirs[v][1],A+E[c]); r[v]=(double)(rdcyc()-t)/n; }
    double ex=(r[0]+r[2]-r[1]-r[3])/2;
    printf("grp ph=%d chunk=%d off=[%ld,%ld) TN %.2f NN %.2f TN2 %.2f NN2 %.2f ex %.2f%s\n",ph,c,E[c],N[c],r[0],r[1],r[2],r[3],ex,ex>5?" ALIAS?":"");
    fflush(stdout);
  }
  return 0;
}
