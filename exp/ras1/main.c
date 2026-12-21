#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#define MAX 160
typedef void (*fn)(unsigned char*, unsigned long*);
extern fn tab_fix[],tab_rnd[],tab_mrg[],tab_tfix[],tab_trnd[],tab_jr[];
void rec(long); void flat(unsigned char*,long);
static inline unsigned long cyc(void){unsigned long c;asm volatile("fence\nrdcycle %0\nfence":"=r"(c));return c;}
static unsigned char R[1<<16]; static unsigned long s=88172645463325252UL,B[MAX+1];
static unsigned rn(void){s^=s<<13;s^=s>>7;s^=s<<17;return s>>33;}
#define WARM 60
#define IT 150
static unsigned long pos;
static unsigned char*rp(void){pos+=MAX;if(pos>sizeof R-2*MAX)pos=rn()%97;return R+pos;}
/* 10 x mean cycles per chain, over IT iterations after WARM warmup */
static unsigned long run(int m,int n){
  unsigned long a=0; fn f=0;
  fn*t[]={tab_fix,tab_rnd,tab_mrg,tab_jr};
  if(m<4)f=t[m][MAX-n];
  for(int i=0;i<WARM+IT;i++){ if(i==WARM)a=cyc();
    if(m<4){ asm volatile("mv a0,%1\n jalr ra,0(%0)\n"::"r"(f),"r"(rp()):"ra","a0","a1","t0","t1","t2","t3","t4","t5","t6","memory");}
    else if(m==4)rec(n); else flat(rp(),n);
  }
  return (cyc()-a)*10/IT;
}
int main(int c,char**v){
  int seed=atoi(v[2]); while(seed--)rn();
  for(unsigned i=0;i<sizeof R;i++)R[i]=rn()&1;
  if(!strcmp(v[1],"sweep")){
    unsigned long i0,i1,t0,t1,c0=cyc();struct timespec x,y;
    clock_gettime(CLOCK_MONOTONIC,&x);asm volatile("rdinstret %0\nrdtime %1":"=r"(i0),"=r"(t0));
    for(int i=0;i<100000;i++)asm volatile("nop");
    asm volatile("rdinstret %0\nrdtime %1":"=r"(i1),"=r"(t1));clock_gettime(CLOCK_MONOTONIC,&y);
    printf("clk cyc=%lu inst=%lu time=%lu ns=%ld\n",cyc()-c0,i1-i0,t1-t0,(y.tv_sec-x.tv_sec)*1000000000L+y.tv_nsec-x.tv_nsec);
    int lo=atoi(v[3]),hi=atoi(v[4]);
    printf("N fix rnd mrg jr rec flat (cycles*10 per chain)\n");
    for(int n=lo;n<=hi;n++){printf("%d",n);for(int m=0;m<6;m++)printf(" %lu",run(m,n));puts("");}
  } else { /* per-return timing */
    int n=atoi(v[3]);
    for(int m=0;m<2;m++){ static unsigned long sum[2][MAX];
      fn f=(m?tab_trnd:tab_tfix)[MAX-n];
      for(int i=0;i<WARM+IT;i++){ f(rp(),B); if(i>=WARM)for(int k=1;k<n;k++)sum[m][k]+=B[k]-B[k-1];}
      printf("%s N=%d mean cycles*10 of k-th return:",m?"trnd":"tfix",n);
      for(int k=1;k<n;k++)printf(" %d:%lu",k,sum[m][k]*10/IT); puts("");
    }
  }
}
