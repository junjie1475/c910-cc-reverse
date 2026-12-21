#include "jit.h"
static inline u64 rc(){u64 x;__asm__ volatile("rdcycle %0":"=r"(x));return x;}
static inline u64 ri(){u64 x;__asm__ volatile("rdinstret %0":"=r"(x));return x;}
static inline u64 rt(){u64 x;__asm__ volatile("rdtime %0":"=r"(x));return x;}
int main(int c,char**v){
  u8*A=arena(1<<26); printf("arena %p\n",A);
  if(!strcmp(v[1],"cal")){
    for(int n=0;n<=1000;n+=500){u64 a=rc(),b=ri(),t=rt();for(volatile int i=0;i<n;i++);printf("n=%d cyc %lu inst %lu time %lu\n",n,rc()-a,ri()-b,rt()-t);}
    int offs[]={8,10,24,40}; u8*p=A+0x1000;
    for(int cond=0;cond<2;cond++)for(int k=0;k<6;k++){ if(cond&&k!=BEQ)continue;
     for(int o=0;o<4;o++)for(int r=0;r<4;r++){
      p+=64*5; site(p,offs[o],k);fencei(); u64 L[14];
      for(int i=0;i<14;i++)L[i]=probe(p,cond);
      printf("%s %s off%d:",kn[k],cond?"NT":"T",offs[o]);for(int i=0;i<14;i++)printf(" %lu",L[i]);puts("");}}
  } else {
    int off=atoi(v[2]); int Ns[]={1,2,3,4,5,6,8,9,12,16,17,24,32,48,64};
    int kind=atoi(v[3]);
    for(int s=6;s<=20;s++)for(int ni=0;ni<15;ni++){int N=Ns[ni]; if(((u64)N<<s)>(1u<<26))continue;
      for(int i=0;i<N;i++)site(A+((u64)i<<s),off,kind); fencei();
      u64 sum=0,mn=~0ull,mx=0;int slow=0; static u64 L[64];
      for(int r=0;r<12;r++)for(int i=0;i<N;i++)L[i]=probe(A+((u64)i<<s),TAKEN);
      for(int i=0;i<N;i++){sum+=L[i];if(L[i]<mn)mn=L[i];if(L[i]>mx)mx=L[i];}
      for(int i=0;i<N;i++)if(L[i]>mn+2)slow++;
      printf("s%d N%d avg %.1f min %lu max %lu slow %d\n",s,N,(double)sum/N,mn,mx,slow);
    }
  }
}
