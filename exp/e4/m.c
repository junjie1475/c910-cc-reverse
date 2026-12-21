#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <sys/mman.h>
#include "p.h"
typedef uint64_t u;
extern char creg[],natj[];
extern char pa[],pb[],qa[],qb[],stub0[],stub1[],tF[],tT1[],tT2[],probes[],pjr[],pbne[];
void trial(u*);
#define NL 137
#define REG (9*4096)
static char *pool; static u used,total; static char dummy[REG+4096] __attribute__((aligned(4096)));
static inline u cyc(void){u x;asm volatile("fence\n rdcycle %0\n fence":"=r"(x)::"memory");return x;}
static u tl(char*p){u a,b,t;asm volatile("fence\n rdcycle %0\n add %2,%3,x0\n ld %2,0(%2)\n fence\n rdcycle %1\n":"=&r"(a),"=&r"(b),"=&r"(t):"r"(p):"memory");return b-a;}
static u thr=0, mxh,mnm=1e9;
static char*region(void){ if(used+REG>total){puts("POOL");exit(1);} char*r=pool+used;used+=REG;return r;}
static void call(int NA,int U,int N,int M,char*pr,char*st,char*tg,char*base){
 u a[10]={(u)pa+PS*(64-NA),(u)qa+32*(128-U),(u)pb+PS*(64-N),(u)qb+32*(128-M),(u)base,(u)st,(u)pr,(u)tg,(u)tT1,(u)dummy};
 trial(a);}
static void scan(char*r){ // print touched lines
 int n=0; u lat[NL];
 for(int i=0;i<9;i++) tl(r+i*4096);
 for(int k=0;k<NL;k++){int i=(k*53+7)%NL; lat[i]=tl(r+i*256+128);}
 for(int i=0;i<NL;i++){ if(lat[i]<thr){ if(lat[i]>mxh)mxh=lat[i]; n++;
   if(n>1)putchar('+');
   if(i<64)printf("A%d",i);else if(i<128)printf("B%d",i-64);else if(i==128)printf("SL");else if(i==129)printf("T1");else if(i==130)printf("T2");else printf("x%d",i);}
   else if(lat[i]<mnm)mnm=lat[i]; }
 if(!n)printf("-"); }
#define P(k) (probes+PRS*(k))
static void t(int NA,int U,int N,int M,char*pr){ // train T1 x4 then test
 for(int i=0;i<4;i++)call(NA,U,N,M,pr,stub0,tT1,dummy);
 char*r=region(); call(NA,U,N,M,pr,stub0,tF,r); scan(r);}
extern char nat[];
static void natcall(int D,int s){ register u a1 asm("a1")=s; register u f asm("t3")=(u)(s>1?natj:nat)+64*(64-D);
 asm volatile("jalr ra,0(%0)"::"r"(f),"r"(a1):"ra","memory");}
int main(int c,char**v){
 setvbuf(stdout,0,_IOFBF,1<<16);
 total=(u)REG*2600; pool=mmap(0,total,3,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
 u cal0=0,cal1=1e9; 
 for(int i=0;i<9;i++)dummy[i*4096]=0;
 {char*r=region();for(int i=0;i<9;i++)r[i*4096]=1; for(int i=0;i<9;i++)tl(r+i*4096);
  for(int i=20;i<60;i++){u m=tl(r+i*256+128),h=tl(r+i*256+128); if(m<cal1)cal1=m; if(h>cal0&&i>22)cal0=h; if(i<26)printf("cal miss %lu hit %lu\n",m,h);}
  thr=(cal0+cal1)/2; printf("maxhit %lu minmiss %lu thr %lu\n",cal0,cal1,thr);}
 if(!strcmp(v[1],"start")){printf("VPUSH=%d VPRE=%d VTRAIN=%d VJR=%d VBR=%d touched: ",VPUSH,VPRE,VTRAIN,VJR,VBR);scan(creg);puts("");return 0;}
 for(u o=REG;o<total;o+=4096)pool[o]=1;
 {char*b=malloc(8<<20);for(int i=0;i<8<<20;i+=64)b[i]=1;} // evict
 char*m=v[1];
 if(!strcmp(m,"map")){ int U=atoi(v[2]),lo=atoi(v[3]),hi=atoi(v[4]),st=atoi(v[5]),MM=atoi(v[6]);
  printf("map A=64 U=%d trainT1; row N(B pushes) col M(prior pops)\n",U);
  for(int n=lo;n<=hi;n+=st){printf("N=%d:",n);for(int k=0;k<=MM;k++){putchar(' ');t(64,U,n,k,P(0));}puts("");}
 } else if(!strcmp(m,"kind")){
  for(int rep=0;rep<3;rep++){ char*r;
   printf("rep%d\n",rep);
   printf(" ctl dummy-base:");call(64,0,64,0,P(1),stub0,tF,dummy);r=region();scan(r);puts("");
   printf(" ctl jr trained T1:");t(64,0,64,0,pjr);puts("");
   printf(" ctl bne trained NT:");t(64,0,64,0,pbne);puts("");
   for(int x=0;x<9;x++){ static int UU[]={0,0,0,0,64,64,64,64,64},NN[]={64,64,64,64,0,2,4,4,40},MM[]={0,3,40,100,0,2,3,4,60};
    int U=UU[x],N=NN[x],M=MM[x]; char*w=P(2);
    printf(" U%d N%d M%d: trainedT1:",U,N,M); t(64,U,N,M,w);
    // cold: warm path with other probe, then never-executed ret
    for(int i=0;i<4;i++)call(64,U,N,M,P(3),stub0,tT1,dummy);
    r=region();call(64,U,N,M,P(10+rep*9+x),stub0,tF,r);printf(" cold:");scan(r);
    for(int i=0;i<4;i++)call(64,U,N,M,w,stub0,tT1,dummy); call(64,U,N,M,w,stub0,tT2,dummy);
    r=region();call(64,U,N,M,w,stub0,tF,r);printf(" T1x4,T2x1:");scan(r);
    for(int h=0;h<2;h++){ for(int i=0;i<16;i++){call(64,U,N,M,w,stub0,tT1,dummy);call(64,U,N,M,w,stub1,tT2,dummy);}
     if(h==1)call(64,U,N,M,w,stub0,tT1,dummy);
     r=region();call(64,U,N,M,w,h?stub1:stub0,tF,r);printf(" hist%d(last=%s,ctx=%s):",h,h?"T1":"T2",h?"T2":"T1");scan(r);}
    puts("");}
  }
 } else if(!strcmp(m,"nat")){
  for(int rep=0;rep<2;rep++)for(int D=1;D<=48;D++){ printf("D=%d",D);
   for(int mode=0;mode<4;mode++){ u a; for(int i=0;i<40;i++)natcall(D,mode==2?i&1:mode==3?2:mode); a=cyc(); for(int i=0;i<64;i++)natcall(D,mode==2?i&1:mode==3?2:mode); a=cyc()-a; printf(" %s=%lu.%lu",mode==0?"siteA":mode==1?"siteB":mode==2?"alt":"jr_nonret",a/64,(a%64)*10/64);} puts("");}
 }
 printf("max hit lat %lu min miss lat %lu\n",mxh,mnm);
 return 0;}
