#include "common.h"
#include "offs.h"
int main(int argc,char**argv){
  int P=atoi(argv[1]); long lo=atol(argv[2]), hi=atol(argv[3]);
  long (*f)(long,long,long,void*) = P? al_32: al_0; char*A = P? al_32_A: al_0_A;
  printf("P=%d A=%p\n",P,(void*)A);
  long dirs[4][2]={{1,0},{0,1},{1,1},{0,0}}; long n=256;
  for(long k=lo;k<hi && k<NOFFS;k++){
    void*B=A+OFFS[k]; double r[4];
    for(int v=0;v<4;v++){ f(64,dirs[v][0],dirs[v][1],B); uint64_t t=rdcyc(); f(n,dirs[v][0],dirs[v][1],B); r[v]=(double)(rdcyc()-t)/n; }
    printf("al P=%d off=%ld B=%p TN %.2f NT %.2f TT %.2f NN %.2f\n",P,OFFS[k],B,r[0],r[1],r[2],r[3]);
  }
  fflush(stdout); return 0;
}
