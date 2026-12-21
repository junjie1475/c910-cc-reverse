#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned long u64; typedef unsigned char u8; typedef unsigned short u16;
struct T{void(*f)(u8*,u8*,u8*,u8*,u64,u16*);const char*d;}; extern struct T tab[];
#define NI 3000
#define W 1000
static u8 a[NI],b[NI],c[NI],d[NI]; static u16 res[NI][4];
static u64 s; static u64 rnd(void){s^=s<<13;s^=s>>7;s^=s<<17;return s*0x2545F4914F6CDD1DUL>>40;}
/* fresh random data every run. fraction of timed branches costing >=118 cycles (113=ok,122=redirect) */
static void run(struct T*t,char m,const char*nm,int nc,int pr){
  for(int i=0;i<NI;i++){ int x=rnd()&1,y=rnd()&1,z=rnd()&1; a[i]=x;c[i]=y;
   switch(m){case 'z':a[i]=b[i]=c[i]=d[i]=0;break; case 'o':a[i]=b[i]=c[i]=d[i]=1;break;
    case 'i':b[i]=z;d[i]=rnd()&1;break; case 'c':b[i]=x;d[i]=y;break; case 'v':b[i]=!x;d[i]=!y;break;
    case 'x':b[i]=x;d[i]=!y;break; } }
  t->f(a,b,c,d,NI,&res[0][0]); if(!nm)return;
  printf(" %s",nm); for(int j=0;j<nc;j++){int k=0;for(int i=W;i<NI;i++)k+=res[i][j]>=118;printf(" %.3f",k/(double)(NI-W));}
  if(pr)for(int j=0;j<nc;j++){int h[400]={0};for(int i=W;i<NI;i++)h[res[i][j]>399?399:res[i][j]]++;printf(" [");for(int i=0;i<400;i++)if(h[i]>20)printf("%d:%d ",i,h[i]);printf("]");} }
int main(int cc,char**v){ s=atol(v[1])*7919+12345; run(tab,'i',0,2,0);
 for(struct T*t=tab;t->f;t++){ int nc=t->d[0]=='o'?2:4; printf("%s |",t->d);
  run(t,'z',"T",nc,0);run(t,'o',"NT",nc,0);run(t,'i',"indep",nc,t==tab);run(t,'c',"corr",nc,0);
  if(nc==2)run(t,'v',"inv",nc,0); else run(t,'x',"oppose",nc,t==tab); puts("");fflush(stdout);} }
