#include "common.h"
#include "itab.h"
extern char sled_start[], sled_end[];
int main(int argc,char**argv){
  const char*m=argv[1];
  if(!strcmp(m,"sled")){
    long sizes[]={1,2,4,8,12,16,20,24,28,32,36,40,48,56,64,80,96,128,192,256,384,512};
    for(int si=0;si<22;si++){
      long S=sizes[si]*1024; void(*f)(void)=(void(*)(void))(sled_end-S);
      long nops=S/4; long R=3000000/nops; if(R<4)R=4;
      f();f();
      uint64_t c0=rdcycle(),i0=rdinstret();
      for(long r=0;r<R;r++)f();
      uint64_t c1=rdcycle(),i1=rdinstret();
      printf("sled S=%ldKB cyc/nop=%.4f ipc=%.3f cyc/64B=%.3f\n",sizes[si],(double)(c1-c0)/(R*nops),(double)(i1-i0)/(c1-c0),(double)(c1-c0)/(R*S/64.0));
    }
    return 0;
  }
  for(int e=0;e<NENT;e++){
    if(strcmp(ents[e].kind,m))continue;
    long reps=400000/ents[e].nj; if(reps<20)reps=20;
    ents[e].fn(reps/4+2);
    uint64_t c0=rdcycle();
    ents[e].fn(reps);
    uint64_t c1=rdcycle();
    double a=(double)(c1-c0)/((double)reps*ents[e].nj);
    c0=rdcycle(); ents[e].fn(reps); c1=rdcycle();
    double b=(double)(c1-c0)/((double)reps*ents[e].nj);
    printf("%s %s p1=%ld p2=%ld cyc/jump=%.3f rep=%.3f\n",m,ents[e].name,ents[e].p1,ents[e].p2,a,b);
  }
  return 0;
}
