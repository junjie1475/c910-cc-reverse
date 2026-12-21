#include "common.h"
#include "dtab.h"
/* rodata pointer chains: 16 slots at stride 16KB; chain s at line offset 0x100+s*64 */
#define DT 16384
#define DNB 16
extern const char ro_base[];
static const char *dseqs[]={"ABCD","ABCDE","ABCDEF","ABCDEFGH","ABCDAE","ABCDABCE","ABCDEDCB","ABCDBE","ABCDDE","AABBCCDDEE","ACEBD"};
static double dchase(void**p,long steps){
  for(long i=0;i<steps/4;i++)p=(void**)*p;
  __asm__ volatile(""::"r"(p):"memory");
  uint64_t c0=rdcycle(); for(long i=0;i<steps;i++)p=(void**)*p; __asm__ volatile(""::"r"(p):"memory"); uint64_t c1=rdcycle();
  return (double)(c1-c0)/steps;
}
int main(int argc,char**argv){
  if(!strcmp(argv[1],"irepl")){
    for(int r=0;r<2;r++)for(int e=0;e<NENT;e++){int L=strlen(ents[e].q); long reps=200000/L;
      ents[e].fn(reps/5+2); uint64_t c0=rdcycle(); ents[e].fn(reps); uint64_t c1=rdcycle();
      double cp=(double)(c1-c0)/reps;
      printf("srepl T=%ld r=%d seq=%s L=%d cyc/period=%.2f cyc/visit=%.3f\n",ents[e].T,r,ents[e].q,L,cp,cp/L);}
    return 0;
  }
  if(!strcmp(argv[1],"dclean")){
    /* chains in a buffer written once, then flushed out of L1/L2 by streaming 8MB, so lines come back from memory clean;
       compare with the same chain measured right after writing (dirty) */
    char*ev=bigalloc(8L<<20);
    for(int s=0;s<11;s++){const char*q=dseqs[s];int L=strlen(q);
      char*reg=bigalloc(DNB*DT+8192)+0x100; int occ[26]={0}; char*a[64];
      for(int j=0;j<L;j++){int b=q[j]-'A';a[j]=reg+b*DT+8*occ[b];occ[b]++;}
      for(int j=0;j<L;j++)*(char**)a[j]=a[(j+1)%L];
      double dirty=dchase((void**)a[0],200000/L*L);
      volatile long x=0; for(long i=0;i<(8L<<20);i+=64)x+=ev[i];
      double clean=dchase((void**)a[0],200000/L*L);
      printf("dclean seq=%s L=%d dirty-start cyc/load=%.3f after-flush cyc/load=%.3f\n",q,L,dirty,clean);}
    return 0;
  }
  return 1;
}
