#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include "offs.h"
static inline uint64_t rdcyc(void){uint64_t x; __asm__ volatile("rdcycle %0":"=r"(x)::"memory"); return x;}
long run_z0(long,long,long,void*),run_z4(long,long,long,void*),run_z8(long,long,long,void*),run_z12(long,long,long,void*);
extern char z0_A[],z4_A[],z8_A[],z12_A[];
int main(int argc,char**argv){
  long lo=atol(argv[1]), hi=atol(argv[2]); long n=256;
  printf("A: z0=%p z4=%p z8=%p z12=%p\n",z0_A,z4_A,z8_A,z12_A);
  long dirs[4][2]={{1,0},{0,1},{1,1},{0,0}};
  for(long i=lo;i<hi&&i<NO;i++){
    long (*f)(long,long,long,void*); char*A;
    switch(FAM[i]){case 0:f=run_z0;A=z0_A;break;case 4:f=run_z4;A=z4_A;break;case 8:f=run_z8;A=z8_A;break;default:f=run_z12;A=z12_A;}
    char*B=A+OFF[i]; double r[4];
    for(int v=0;v<4;v++){ f(64,dirs[v][0],dirs[v][1],B); uint64_t t=rdcyc(); f(n,dirs[v][0],dirs[v][1],B); r[v]=(double)(rdcyc()-t)/n; }
    double ex=(r[0]+r[1]-r[2]-r[3])/2;
    printf("al fam=%d off=%ld A=%p B=%p TN %.2f NT %.2f TT %.2f NN %.2f ex %.2f%s\n",FAM[i],OFF[i],A,B,r[0],r[1],r[2],r[3],ex, ex>4?" ALIAS":"");
  }
  fflush(stdout); return 0;
}
