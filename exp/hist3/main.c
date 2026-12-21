#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned long u64; typedef unsigned char u8; typedef unsigned short u16;
struct T{void(*f)(u8*,u8*,u8*,u8*,u64,u16*);const char*d;}; extern struct T tab[];
#define NI 3000
#define W 1000
static u8 R1[NI],R2[NI],R3[NI],N1[NI],N2[NI],Z[NI],L[NI]; static u16 res[NI][4]; static int thr=0;
static u64 s; static u64 rnd(void){s^=s<<13;s^=s>>7;s^=s<<17;return s*0x2545F4914F6CDD1DUL>>40;}
static void run(struct T*t,u8*a,u8*b,u8*c,u8*d,const char*nm,int nc){ t->f(a,b,c,d,NI,&res[0][0]);
  if(!thr){int h[200]={0};for(int i=W;i<NI;i++)for(int j=0;j<2;j++)h[res[i][j]>199?199:res[i][j]]++;
    printf("hist %s:",nm);for(int i=0;i<200;i++)if(h[i])printf(" %d:%d",i,h[i]);puts("");}
  else {printf(" %s",nm);for(int j=0;j<nc;j++){int m=0;for(int i=W;i<NI;i++)m+=res[i][j]>=thr;printf(" %.3f",m/(double)(NI-W));}}}
int main(int c,char**v){ s=atol(v[1])*7919+12345; 
 for(int i=0;i<NI;i++){R1[i]=rnd()&1;R2[i]=rnd()&1;R3[i]=rnd()&1;N1[i]=!R1[i];N2[i]=!R2[i];L[i]=i>=300?R1[i-300]:0;}
 run(tab,Z,Z,Z,Z,"const",2);run(tab,Z,Z,Z,Z,"const",2);int T0=res[NI-1][0];run(tab,R1,R2,R1,R2,"rand",2); thr=T0+8; printf("thr %d\n",thr);
 if(c>2){ static u8 P[NI]; struct T*t=tab; while(!strstr(t->d," 24 "))t++;
   for(int p=2;p<=40;p++){ for(int i=0;i<NI;i++)P[i]=i%p==0; printf("%s single1 period %d |",t->d,p); run(t,Z,P,Z,Z,"m",2);
     u8 q[512]; for(int i=0;i<p;i++)q[i]=rnd()&1; for(int i=0;i<NI;i++)P[i]=q[i%p]; run(t,Z,P,Z,Z,"randpat",2); printf(" 1/P %.3f\n",1.0/p);fflush(stdout);} }
 for(struct T*t=tab;t->f;t++){ printf("%s |",t->d);
  if(t->d[0]=='o'){run(t,Z,Z,Z,Z,"const",2);run(t,R1,R2,Z,Z,"indep",2);run(t,R1,R1,Z,Z,"corr",2);run(t,R1,N1,Z,Z,"inv",2);run(t,R1,L,Z,Z,"lag300",2);}
  else {run(t,R1,R1,R2,R2,"agree",4);run(t,R1,R1,R2,N2,"oppose",4);run(t,R1,R3,R2,R2,"r3",4);}
    puts("");fflush(stdout);}
}
