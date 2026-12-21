#include "common.h"
/* mispredict classification from e1: T hit 12 / miss 17 ; NT hit 12 / miss 21 */
#define MISS(l,o) ((l)>14)
static void run(ul p,int o,int n){while(n--)ex(p,o);}
/* ---- software counter model vs. hardware, per execution */
static void model(void){
 static uint8_t seq[6000],obs[6000];int N=4000;
 for(int s=0;s<3;s++){ul p=0x40000000+(ul[]){0x1008,0x2146,0x32fc}[s];mk(p);fi();
 for(H=0;H<3;H+=1)for(int kind=0;kind<10;kind++){
  static const char*nm[]={"rand50","rand75","rand25","per2","per3","per4","per8","TTNN","runs","copyprev"};
  for(int i=0;i<N;i++){int r=rnd()>>20&255;seq[i]=kind==0?r<128:kind==1?r<192:kind==2?r<64:kind==3?i&1:kind==4?i%3!=0:kind==5?i%4!=0:kind==6?(0xB2>>(i&7))&1:kind==7?(i>>1)&1:kind==8?(i?(r<40?!seq[i-1]:seq[i-1]):0):r&1;}
  run(p,1,2);run(p,0,8);int ms=0;
  if(kind==9){ul q=p+0x5054;mk(q);fi();for(int i=0;i<N;i++){int o=seq[i];br(q,o);obs[i]=MISS(br(p,o),o);}}
  else for(int i=0;i<N;i++)obs[i]=MISS(ex(p,seq[i]),0);
  for(int i=N/2;i<N;i++)ms+=obs[i];
  printf("model site%d H%d %-8s missrate(2nd half) %.3f agree:",s,H,nm[kind],2.0*ms/N);
  for(int b=1;b<=4;b++){int c=0,mx=(1<<b)-1,ag=0;for(int i=0;i<N;i++){int pr=c>mx/2;ag+=(pr!=seq[i])==obs[i];if(seq[i]){if(c<mx)c++;}else if(c)c--;}printf(" %dbit %.4f",b,(double)ag/N);}puts("");
 }}H=0;}
/* flip: B T.., A NT.. , probe B T.   evict: A T instead.  rescue: B NT, A T, B T(refill), B T probe; none = no A */
static int flip(ul B,ul A,int o){run(B,1,6);run(A,o,6);return MISS(br(B,1),1);}
static int rescue(ul B,ul A,int o){run(B,0,6);run(A,o,6);br(B,1);return MISS(br(B,1),1);}
static void scan(ul base,int step,int lo,int hi,int lab){
 static const int xo[]={0x008,0x146,0x2fc,0x3aa,0x1d4};
 int nf=0,ne=0,nr=0,nrc=0;
 printf("scan%d base 0x%lx d=%d..%d step %d (5 victims); listing d where any victim affected: flips/evicts/rescues/(rescue ctl A:NT)\n",lab,base,lo,hi,step);
 for(int d=lo;d<=hi;d+=step){int f=0,e=0,r=0,rc=0;
  for(int s=0;s<5;s++){ul B=0x40100000+0x3000*s+0x400+xo[s],A=B+base+d;mk(B);mk(A);fi();
   f+=flip(B,A,0);e+=flip(B,A,1);r+=!rescue(B,A,1);rc+=!rescue(B,A,0);}
  nf+=f;ne+=e;nr+=r;nrc+=rc;if(f|e|r|rc)printf("  d=%d: %d %d %d (%d)\n",d,f,e,r,rc);}
 printf("  totals %d %d %d (%d)\n",nf,ne,nr,nrc);}
static void bits(void){
 for(int k=10;k<=37;k++){ul D=1UL<<k;ul a0=0x40100000+D;
  if(k>=25){void*m=mmap((void*)a0,1<<16,7,MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED,-1,0);if(m!=(void*)a0){printf("bit %d mmap fail\n",k);continue;}}
  int f=0,r=0,rc=0,f2=0,r2=0;
  for(int s=0;s<16;s++){ul B=0x40100000+0x408+s*0x7a2,A=B+D,A2=A+512;mk(B);mk(A);mk(A2);fi();
   f+=flip(B,A,0);r+=!rescue(B,A,1);rc+=!rescue(B,A,0);f2+=flip(B,A2,0);r2+=!rescue(B,A2,1);}
  printf("bit %d (D=0x%lx): flip %d/16 rescue %d/16 (ctl %d) | D+512: flip %d rescue %d\n",k,D,f,r,rc,f2,r2);}
 int f=0,r=0,n=0;for(int t=0;t<200;t++){ul B=0x40000000+((rnd()>>9)&0xffffff&~1UL)+64,A=B+1024*(1+(rnd()>>9)%16384);mk(B);mk(A);fi();n++;f+=flip(B,A,0);r+=!rescue(B,A,1);}
 printf("random multiples of 1024: flip %d/%d rescue %d/%d\n",f,n,r,n);
 f=r=n=0;for(int t=0;t<200;t++){ul B=0x40000000+((rnd()>>9)&0xffffff&~1UL)+64,A=B+1024*(1+(rnd()>>9)%16384)+32+2*((rnd()>>9)%480);mk(B);mk(A);fi();n++;f+=flip(B,A,0);r+=!rescue(B,A,1);}
 printf("random non-multiples     : flip %d/%d rescue %d/%d\n",f,n,r,n);}
/* ---- cross core concurrent */
static volatile int stop,rdy;static volatile ul wsite;static volatile int wo;
static void*ham(void*a){rdy=1+cpu();ul p=wsite;int o=wo;while(!stop)for(int i=0;i<50;i++)br(p,o);return 0;}
static int probeN(ul p,int o,int n){int m=0;for(int i=0;i<n;i++)m+=MISS(br(p,o),o);return m;}
static void conc(void){ul p=0x40001146;ul al=p+0x4400;mk(p);mk(al);fi();
 for(int rep=0;rep<2;rep++)for(int same=0;same<2;same++)for(int o=0;o<2;o++){
  run(p,1,2);run(p,o,8);int base=probeN(p,o,1000);
  int ctl=0;for(int i=0;i<1000;i++){run(same?p:al,!o,3);ctl+=MISS(br(p,o),o);}
  stop=0;rdy=0;wsite=same?p:al;wo=!o;asm volatile("fence");pthread_t t;if(pthread_create(&t,0,ham,0)){puts("err");return;}
  while(!rdy)asm volatile("fence");run(p,o,8);int c=probeN(p,o,4000);stop=1;pthread_join(t,0);for(volatile int z=0;z<20000;z++);
  printf("conc rep%d main cpu%d(%s) worker cpu%d hammers %s with %s: misses alone %d/1000, concurrent %d/4000 ; same-core interleave ctl %d/1000\n",rep,cpu(),o?"T":"NT",rdy-1,same?"same PC":"aliased PC",o?"NT":"T",base,c,ctl);}}
/* transfer: does core0 inherit training done by core1 ? */
#define NS 64
static ul S(int i){return 0x40200000+i*(4096+64+4)+8;}
static void*tw(void*a){int o=(long)a;for(int i=0;i<NS;i++){run(S(i),1,2);run(S(i),o,8);}rdy=1+cpu();return 0;}
static int p2(ul off,int o){int m=0;for(int i=0;i<NS;i++){ul p=S(i)+off;warm(p);br(p,o);m+=MISS(br(p,o),o);}return m;}
static void xfer(void){for(int i=0;i<NS;i++)mk(S(i));fi();
 for(int rep=0;rep<2;rep++)for(int mo=0;mo<2;mo++)for(int wo_=0;wo_<2;wo_++){
  for(int i=0;i<NS;i++){run(S(i),1,2);run(S(i),mo,8);}
  pthread_t t;if(pthread_create(&t,0,tw,(void*)(long)wo_)){puts("err");return;}pthread_join(t,0);for(volatile int z=0;z<20000;z++);
  int m=0;for(int i=0;i<NS;i++)m+=MISS(br(S(i),1),1);
  printf("xfer rep%d core0 trained %s, then cpu%d trained %s; core0 first probe T misses %d/%d\n",rep,mo?"T":"NT",rdy-1,wo_?"T":"NT",m,NS);}}
/* ---- address spaces */
static volatile int priv=5;static void dly(ul c){ul t=cyc();while(cyc()-t<c);}
static long rawfork(void){return syscall(SYS_clone,SIGCHLD,0,0,0,0);}
static ul offs[]={0,1024,1024*77,512,1024*5+256,1024*3+2};
static void sp(int usefork,void*(*f)(void*),long a){fflush(stdout);
 if(usefork){long c=rawfork();if(c<0){printf("fork err %d\n",errno);exit(1);}if(!c){f((void*)a);fflush(stdout);_exit(0);}dly(2000000);}
 else{pthread_t t;if(pthread_create(&t,0,f,(void*)a)){puts("err");exit(1);}pthread_join(t,0);dly(200000);}}
static void*c_tr(void*a){long x=(long)a;int o=x&1;ul off=offs[x>>1];priv+=100;
 for(int i=0;i<NS;i++){ul q=S(i)+off;run(q,1,2);run(q,0,8);}
 for(int i=0;i<NS;i++){run(S(i),1,2);run(S(i),o,8);}
 printf("   [train pid %d cpu %d priv %d]",getpid(),cpu(),priv);return 0;}
static void*c_id(void*a){priv+=1000;printf("[idle pid %d cpu %d priv %d]",getpid(),cpu(),priv);return 0;}
static void*c_p1(void*a){long x=(long)a;int po=x&1;int m=0;long s=0;for(int i=0;i<NS;i++){warm(S(i));long l=br(S(i),po);m+=MISS(l,po);s+=l;}
 printf("[probe pid %d cpu %d priv %d] first exec, probe %s: misses %d/%d mean %.1f",getpid(),cpu(),priv,po?"T":"NT",m,NS,(double)s/NS);return 0;}
static void*c_p2(void*a){long x=(long)a;ul off=offs[x>>1];int m=p2(off,1);printf("[probe pid %d cpu %d priv %d] off %lu 2nd T: misses %d/%d",getpid(),cpu(),priv,off,m,NS);return 0;}
static void as(int uf){setvbuf(stdout,0,_IOFBF,8192);for(int k=0;k<6;k++)for(int i=0;i<NS;i++){mk(S(i)+offs[k]);}fi();
 for(int idle=0;idle<2;idle++)for(int po=0;po<2;po++)for(int o=0;o<2;o++){sp(uf,c_tr,o);if(idle)sp(uf,c_id,0);sp(uf,c_p1,po);printf(" <= %s trained %s idle%d\n",uf?"PROC":"THREAD",o?"T":"NT",idle);}
 for(int k=0;k<6;k++)for(int o=0;o<2;o++){sp(uf,c_tr,k*2+o);sp(uf,c_p2,k*2);printf(" <= %s trained %s\n",uf?"PROC":"THREAD",o?"T":"NT");}
 /* parent core unaffected by child in other AS */
 for(int o=0;o<2;o++){for(int i=0;i<NS;i++)run(S(i),1,8);sp(uf,c_tr,o);int m=0;for(int i=0;i<NS;i++)m+=MISS(br(S(i),1),1);printf(" parent cpu %d trained T, child on other core trained %s: parent misses %d/%d\n",cpu(),o?"T":"NT",m,NS);}
 fflush(stdout);}

/* e3: does a history helper disturb a site exactly when their PC[9:1] overlap? */
static void ov(void){
 ul hc=(ul)h_const,hr=(ul)h_rand;static uint8_t seq[1200],obs[1200];
 printf("h_const 0x%lx (idx %lu) h_rand 0x%lx (idx %lu)\n",hc,hc>>1&511,hr,hr>>1&511);
 for(H=1;H<3;H++){
  /* find conditional branches in the helper by decoding it */
  static uint8_t isb[512];memset(isb,0,512);int nb=0;ul q=H==1?hc:hr;for(;;){uint16_t h=*(uint16_t*)q;if(h==0x8082)break;
    if((h&3)==3){if((h&0x7f)==0x63){isb[q>>1&511]=1;nb++;}q+=4;}else{if((h&0xe003)==0xc001||(h&0xe003)==0xe001){isb[q>>1&511]=1;nb++;}q+=2;}}
  int t[2]={0},d[2]={0};
  for(int k=0;k<512;k++){ul p=0x40300000+(k<<1)+0x400*(k&7)+0x400;mk(p);fi();run(p,1,2);run(p,0,8);
   for(int i=0;i<60;i++){seq[i]=rnd()>>20&1;obs[i]=MISS(ex(p,seq[i]),0);}
   int c=0,bad=0;for(int i=0;i<60;i++){bad+=((c>1)!=seq[i])!=obs[i];if(seq[i]){if(c<3)c++;}else if(c)c--;}
   int x=isb[p>>1&511];t[x]++;d[x]+=bad>0;}
  printf("H%d helper has %d cond branches, %d distinct idx | sites sharing idx: %d, deviate from 2-bit model: %d | sites not sharing: %d, deviate: %d\n",H,nb,t[1],t[1],d[1],t[0],d[0]);
 }H=0;}
/* dense: hold an independent random direction in every one of N consecutive halfword indices, read back by rescue-type probe */
static void dense(int N){static uint8_t dir[4096];int bad=0;
 for(int i=0;i<N;i++)mk(0x40400000+i*(4096+2)+8);fi();
 for(int i=0;i<N;i++)dir[i]=rnd()>>20&1;
 for(int i=0;i<N;i++)run(0x40400000+i*(4096+2)+8,dir[i],4);
 for(int i=0;i<N;i++){ul p=0x40400000+i*(4096+2)+8;br(p,1);bad+=(!MISS(br(p,1),1))!=dir[i];}
 printf("dense N=%d consecutive PC[..:1] indices, random directions: %d wrong on readback (%.3f)\n",N,bad,(double)bad/N);}
int main(int c,char**v){setvbuf(stdout,0,_IOLBF,0);initR();if(v[1][0]=='o')ov();else for(int r=0;r<3;r++)for(int n=128;n<=2048;n*=2)dense(n);puts("end");return 0;}
