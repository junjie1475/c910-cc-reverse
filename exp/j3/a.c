#include "c.h"
#define NI __attribute__((noinline))
/* ---- helper thread on 2nd core ---- */
enum{HLOAD=1,HSTORE,HFLUSH,HINVAL,HCLEAN,HTIME,HNONE,HFLOAD};
static struct{volatile u64 req;char p0[120];volatile u64 ack;char p1[120];volatile u64 cmd;void*volatile ptr;volatile u64 val,ret;char p2[96];}S __attribute__((aligned(128)));
static void*helper(void*x){u64 n=0;for(;;){while(__atomic_load_n(&S.req,__ATOMIC_ACQUIRE)==n);n++;void*p=S.ptr;FENCE();
 switch(S.cmd){case HLOAD:ld(p);break;case HSTORE:*(volatile u64*)p=S.val;break;case HFLUSH:op(FLUSH,p);break;case HINVAL:op(INVAL,p);break;case HCLEAN:op(CLEAN,p);break;case HTIME:S.ret=tload(p);break;case HFLOAD:op(FLUSH,p);FENCE();ld(p);break;}
 FENCE();__atomic_store_n(&S.ack,n,__ATOMIC_RELEASE);}return 0;}
static u64 seq;static u64 H(int c,void*p,u64 v){S.cmd=c;S.ptr=p;S.val=v;__atomic_store_n(&S.req,++seq,__ATOMIC_RELEASE);while(__atomic_load_n(&S.ack,__ATOMIC_ACQUIRE)!=seq);FENCE();return S.ret;}
static void start(void){pthread_t t;int r=pthread_create(&t,0,helper,0);if(r){printf("no thread %d\n",r);_exit(4);}}
static void delay(u64 n){asm volatile("1: addi %0,%0,-1\n bnez %0,1b":"+r"(n));}
#define N 64
static char*big;
static char*P(int i){return big+i*8192+((i*37)%31)*64;}
static void warm(char*p){ld((char*)((u64)p&~4095ul)+3072);FENCE();}
static void evL2(char*x){for(int q=0;q<2;q++)for(int i=1;i<=17;i++)ld(x+(size_t)i*131072);FENCE();}
static void evL1(char*x){for(int q=0;q<2;q++)for(int i=1;i<=5;i++)ld(x+(size_t)i*16384);FENCE();}
static void shuffle(int*a,int n){for(int i=0;i<n;i++)a[i]=i;for(int i=n-1;i>0;i--){int j=rnd()%(i+1),x=a[i];a[i]=a[j];a[j]=x;}}
NI static void victim(int s){ld(P(s));FENCE();}
/* reset kind 0 none 1 flush 2 evL1 3 evL2 ; who 0 self,1 other core; act 1 access */
static void fr(const char*nm,int reset,int who,int act,int thr){int ok=0,hits=0,T=100;static u64 h[100],m[100*16];int hn=0,mn=0;
 for(int t=0;t<T;t++){int s=rnd()%16;for(int i=0;i<16;i++){char*p=P(i);if(who&&t==0)H(HNONE,p,0);
   if(reset==1)op(FLUSH,p);else if(reset==2)evL1(p);else if(reset==3)evL2(p);}FENCE();
  if(act){if(who)H(act==2?HFLOAD:HLOAD,P(s),0);else victim(s);}else if(who)H(HNONE,P(s),0);
  int o[16];shuffle(o,16);int best=-1,nb=0;for(int k=0;k<16;k++){int i=o[k];warm(P(i));u64 x=tload(P(i));if(i==s)h[hn++]=x;else m[mn++]=x;if((int)x<thr){nb++;best=i;}}
  hits+=nb;ok+=(nb==1&&best==s);}
 printf("%s: exact-decode %d/%d, total below-threshold(%d)=%d\n",nm,ok,T,thr,hits);stat("   secret line",h,hn);stat("   other lines",m,mn);}
static u64 probe(char*base,int set,size_t way,int nw){u64 t=0;for(int w=nw-1;w>=0;w--)t+=tload(base+set*64+(size_t)w*way);return t;}
static void prime(char*base,int set,size_t way,int nw){for(int q=0;q<2;q++)for(int w=0;w<nw;w++){ld(base+set*64+(size_t)w*way);FENCE();}}
/* P+P among ns sets */
static void pp(const char*nm,size_t way,int nw,int ns,char*vic,int who,int act,int vflush){int ok=0,T=60;static u64 base[64],a[60],b[60*64];int an=0,bn=0;char*at=big;int off=40;
 for(int i=0;i<ns;i++)base[i]=0;
 for(int t=0;t<T+10;t++){int s=rnd()%ns;for(int i=0;i<ns;i++)prime(at,off+i,way,nw);FENCE();char*v=vic+(off+s)*64;
  int real=act&&t>=10;int c=real?(vflush?HFLOAD:HLOAD):HNONE;if(who)H(c,v,0);else if(real)ld(v);FENCE();
  u64 r[64];int o[64];shuffle(o,ns);for(int k=0;k<ns;k++)r[o[k]]=probe(at,off+o[k],way,nw);
  if(t<10){if(t>1)for(int i=0;i<ns;i++)base[i]+=r[i];if(t==9)for(int i=0;i<ns;i++)base[i]/=8;continue;}
  int bi=0;for(int i=0;i<ns;i++){if((long)(r[i]-base[i])>(long)(r[bi]-base[bi]))bi=i;if(i==s)a[an++]=r[i];else b[bn++]=r[i];}
  ok+=(bi==s);}
 printf("%s: argmax-decode %d/%d (chance %.1f)\n",nm,ok,T,60.0/ns);stat("   victim set probe",a,an);stat("   other sets probe",b,bn);}
#define REP(k,body) for(int k=0;k<N;k++){char*p=P(k);warm(p);body}
/* Flush+Flush: time op o on 16 lines after victim action; act 0 none 1 load 2 store */
NI static u64 optime(int o,char*p){u64 a;FENCE();a=cyc();FENCE();if(o==FLUSH)op(FLUSH,p);else if(o==CLEAN)op(CLEAN,p);else op(INVAL,p);FENCE();return cyc()-a;}
static void ff(int o,int who,int act){static u64 h[100],m[1600];int hn=0,mn=0,ok=0;for(int t=0;t<100;t++){int s=rnd()%16;for(int i=0;i<16;i++)op(FLUSH,P(i));FENCE();delay(2000);
  int cm=act==0?HNONE:act==1?HLOAD:HSTORE;if(who)H(cm,P(s),t);else{if(act==1)ld(P(s));if(act==2)*(volatile u64*)P(s)=t;}FENCE();delay(500);
  int od[16];shuffle(od,16);u64 best=0;int bi=-1,ties=0;for(int k=0;k<16;k++){int i=od[k];warm(P(i));u64 x=optime(o,P(i));if(i==s)h[hn++]=x;else m[mn++]=x;if(x>best){best=x;bi=i;ties=1;}else if(x==best)ties++;}
  ok+=(ties==1&&bi==s);}
 printf("time(%s) %s victim act=%s: unique-max decode %d/100\n",on[o],who?"cross-core":"same-core",act==0?"none":act==1?"load":"store",ok);stat("   victim line",h,hn);stat("   other lines",m,mn);}
static volatile u64 cnt __attribute__((aligned(128)));static char pad[128] __attribute__((aligned(128)));
static void*counter(void*x){asm volatile("1: addi t0,t0,1\n sd t0,0(%0)\n j 1b"::"r"(&cnt):"t0","memory");return 0;}
static u64 rt(void){u64 x;asm volatile("rdtime %0":"=r"(x));return x;}
int main(int c,char**v){if(c>2)for(int i=0;i<atoi(v[2]);i++)rnd();char*m=v[1];setvbuf(stdout,0,_IOLBF,0);size_t sz=16u<<20;big=mm(sz);for(size_t i=0;i<sz;i+=4096)big[i]=1;u64 s[N];
 if(!strcmp(m,"ff")){start();static const int os[]={FLUSH,CLEAN,INVAL};H(HNONE,big,0);
  for(int j=0;j<3;j++)for(int w=0;w<2;w++)for(int a=0;a<3;a++)ff(os[j],w,a);
 }else if(!strcmp(m,"timers")){u64 h[N],f[N];
  REP(k,ld(p);FENCE();u64 a=rt();FENCE();ld(p);FENCE();h[k]=rt()-a;op(FLUSH,p);FENCE();a=rt();FENCE();ld(p);FENCE();f[k]=rt()-a;)stat("rdtime hit",h,N);stat("rdtime flushed",f,N);
  pthread_t t;if(pthread_create(&t,0,counter,0))_exit(4);while(!cnt);delay(1000);
  for(int r=0;r<3;r++){REP(k,ld(p);FENCE();u64 a=cnt;FENCE();ld(p);FENCE();h[k]=cnt-a;op(FLUSH,p);FENCE();a=cnt;FENCE();ld(p);FENCE();f[k]=cnt-a;)stat("counter-thread hit",h,N);stat("counter-thread flushed",f,N);}
 }else if(!strcmp(m,"fr")){
  fr("F+R same-core victim",1,0,1,60);fr("F+R same-core victim idle",1,0,0,60);fr("no-reset control",0,0,1,60);
  fr("E+R L1-evict same-core (thr 30)",2,0,1,30);fr("E+R L1-evict idle",2,0,0,30);
  fr("E+R L2-evict same-core",3,0,1,60);fr("E+R L2-evict idle",3,0,0,60);
 }else if(!strcmp(m,"frx")){start();H(HNONE,big,0);
  fr("F+R cross-core",1,1,1,100);fr("F+R cross-core idle",1,1,0,100);
  fr("E+R L2-evict cross-core",3,1,1,100);fr("E+R L2-evict cross-core idle",3,1,0,100);fr("E+R L2-evict cross-core, victim private copy absent",3,1,2,100);
 }else if(!strcmp(m,"x")){start();
  REP(k,H(HNONE,p,0);op(FLUSH,p);FENCE();s[k]=tload(p);)stat("flushed, other idle",s,N);
  REP(k,op(FLUSH,p);FENCE();H(HLOAD,p,0);s[k]=tload(p);)stat("flushed, other loaded",s,N);
  REP(k,op(FLUSH,p);FENCE();H(HSTORE,p,k);s[k]=tload(p);)stat("flushed, other stored(dirty)",s,N);
  REP(k,ld(p);FENCE();H(HLOAD,p,0);s[k]=tload(p);)stat("both loaded",s,N);
  REP(k,ld(p);FENCE();H(HSTORE,p,5);s[k]=tload(p);)stat("mine then other stored",s,N);
  REP(k,H(HLOAD,p,0);s[k]=H(HTIME,p,0);)stat("other: load,reload",s,N);
  REP(k,H(HLOAD,p,0);op(NOP,p);FENCE();s[k]=H(HTIME,p,0);)stat("other: load,[me nop],reload",s,N);
  REP(k,H(HLOAD,p,0);op(FLUSH,p);FENCE();s[k]=H(HTIME,p,0);)stat("other: load,[me flush],reload",s,N);
  REP(k,H(HLOAD,p,0);op(INVAL,p);FENCE();s[k]=H(HTIME,p,0);)stat("other: load,[me inval],reload",s,N);
  REP(k,H(HLOAD,p,0);op(CLEAN,p);FENCE();s[k]=H(HTIME,p,0);)stat("other: load,[me clean],reload",s,N);
  REP(k,H(HLOAD,p,0);evL2(p);s[k]=H(HTIME,p,0);)stat("other: load,[me L2-evict],reload",s,N);
  int a=0,b=0,d=0;REP(k,*(volatile u64*)p=0x100+k;op(FLUSH,p);FENCE();H(HSTORE,p,0x200+k);op(FLUSH,p);FENCE();u64 x=*(volatile u64*)p;a+=x==0x200+k;b+=x==0x100+k;)printf("other dirty,me flush: new=%d old=%d\n",a,b);
  a=b=0;REP(k,*(volatile u64*)p=0x100+k;op(FLUSH,p);FENCE();H(HSTORE,p,0x200+k);op(INVAL,p);FENCE();u64 x=*(volatile u64*)p;a+=x==0x200+k;b+=x==0x100+k;)printf("other dirty,me inval: new=%d old=%d\n",a,b);
  a=b=0;REP(k,*(volatile u64*)p=0x100+k;op(FLUSH,p);FENCE();H(HSTORE,p,0x200+k);op(CLEAN,p);FENCE();op(INVAL,p);FENCE();u64 x=*(volatile u64*)p;a+=x==0x200+k;b+=x==0x100+k;)printf("other dirty,me clean+inval: new=%d old=%d\n",a,b);(void)d;
 }else if(!strcmp(m,"sem")){int a,b;
  a=b=0;REP(k,*(volatile u64*)p=0x100+k;op(FLUSH,p);FENCE();*(volatile u64*)p=0x200+k;FENCE();op(INVAL,p);FENCE();u64 x=*(volatile u64*)p;a+=x==0x200+k;b+=x==0x100+k;)printf("store,inval: new=%d old=%d\n",a,b);
  a=b=0;REP(k,*(volatile u64*)p=0x100+k;op(FLUSH,p);FENCE();*(volatile u64*)p=0x200+k;FENCE();op(CLEAN,p);FENCE();op(INVAL,p);FENCE();u64 x=*(volatile u64*)p;a+=x==0x200+k;b+=x==0x100+k;)printf("store,clean,inval: new=%d old=%d\n",a,b);
  a=b=0;REP(k,*(volatile u64*)p=0x100+k;op(FLUSH,p);FENCE();*(volatile u64*)p=0x200+k;FENCE();evL1(p);op(INVAL,p);FENCE();u64 x=*(volatile u64*)p;a+=x==0x200+k;b+=x==0x100+k;)printf("store,evict-to-L2,inval: new=%d old=%d\n",a,b);
  char n[60];static char*w;w=mm(1<<20);memset(w,1,1<<20);
  for(int dl=0;dl<=100000;dl=dl?dl*10:100){REP(k,ld(p);FENCE();op(FLUSH,p);FENCE();delay(dl+1);s[k]=tload(p);)sprintf(n,"clean,flush,delay %d",dl);stat(n,s,N);
   REP(k,*(volatile u64*)p=k;FENCE();op(FLUSH,p);FENCE();delay(dl+1);s[k]=tload(p);)sprintf(n,"dirty,flush,delay %d",dl);stat(n,s,N);}
  for(int nw=8;nw<=512;nw*=2){REP(k,*(volatile u64*)p=k;FENCE();op(FLUSH,p);FENCE();for(int i=0;i<nw;i++){char*q=w+((i*64+k*4096)&0xfffff);*(volatile u64*)q=i;FENCE();op(FLUSH,q);}FENCE();delay(3000);warm(p);s[k]=tload(p);)sprintf(n,"dirty,flush,+%d other dirty flush",nw);stat(n,s,N);}
  REP(k,*(volatile u64*)p=k;FENCE();op(FLUSH,p);FENCE();s[k]=tload(p);op(FLUSH,p);FENCE();s[k]=tload(p);)stat("dirty,flush,ld,flush,ld2",s,N);
 }else if(!strcmp(m,"optime")){start();static const int os[]={FLUSH,CLEAN,INVAL};for(int j=0;j<3;j++){int o=os[j];char n[60];
   for(int st=0;st<6;st++){static const char*sn[]={"uncached","L1 clean","L1 dirty","L2-only clean","other-core clean","other-core dirty"};
    REP(k,op(FLUSH,p);FENCE();delay(500);if(st==1||st==3)ld(p);if(st==2)*(volatile u64*)p=k;FENCE();if(st==3)evL1(p);if(st==4)H(HLOAD,p,0);if(st==5)H(HSTORE,p,k);warm(p);delay(200);u64 a=cyc();FENCE();op(o,p);FENCE();s[k]=cyc()-a;)
    sprintf(n,"%s time on %s",on[o],sn[st]);stat(n,s,N);}}
 }else if(!strcmp(m,"pp1")){char*vb=mm(1<<20);memset(vb,1,1<<20);
  for(int r=0;r<2;r++){pp("P+P L1 same-core",16384,4,32,vb,0,1,0);pp("P+P L1 idle",16384,4,32,vb,0,0,0);}
 }else if(!strcmp(m,"ppx")){start();char*vb=big+(12u<<20);H(HNONE,vb,0);
  pp("P+P L2 same-core",131072,16,16,vb,0,1,0);pp("P+P L2 same-core idle",131072,16,16,vb,0,0,0);
  pp("P+P L2 cross-core",131072,16,16,vb,1,1,0);pp("P+P L2 cross-core idle",131072,16,16,vb,1,0,0);
  pp("P+P L2 cross-core,victim self-flush first",131072,16,16,vb,1,1,1);
 }else if(!strcmp(m,"scan")){start();char*vb=mm(1<<20);memset(vb,1,1<<20);char*t=vb+0x5a40;H(HNONE,t,0);
  /* blind search for victim line's L2 set, separate mapping */
  static u64 d[2048];for(int r=0;r<3;r++)for(int i=0;i<2048;i++){prime(big,i,131072,16);H(HNONE,t,0);u64 a=probe(big,i,131072,16);prime(big,i,131072,16);H(HFLOAD,t,0);u64 b=probe(big,i,131072,16);if(b>a+60)d[i]++;}
  printf("victim va=%p big=%p\n",t,big);for(int i=0;i<2048;i++)if(d[i])printf("set %d signalled %lu/3 (page-offset set bits %s)\n",i,d[i],(i%64)==0x29?"match":"NO");
 }else if(!strcmp(m,"ic")){/* functions: 64 page-spaced 'ret' */
  extern char fnarr[];char*cb=fnarr;
  typedef void(*F)(void);
#define FN(k) (cb+((k)*4096)+((k*37)%31)*64)
#define CALL(k) ({u64 a,b;F f=(F)FN(k);FENCE();a=cyc();f();b=cyc();b-a;})
  for(int k=0;k<32;k++)CALL(k);
  for(int o=0;o<6;o++){static const char*nn[]={"call hot","after cbo.flush","after cbo.inval","after cbo.clean","after fence.i","after prefetch.i of flushed"};u64 q[32];
   for(int r=0;r<3;r++)for(int k=0;k<32;k++){CALL(k);CALL(k);if(o==1)op(FLUSH,FN(k));if(o==2)op(INVAL,FN(k));if(o==3)op(CLEAN,FN(k));if(o==4)op(FENCEI,0);if(o==5){op(FLUSH,FN(k));FENCE();op(PFI,FN(k));}FENCE();delay(500);((F)(cb+k*4096+3072))();q[k]=CALL(k);}
   stat(nn[o],q,32);}
  u64 q[32];for(int k=0;k<32;k++){op(FLUSH,FN(k));FENCE();warm(FN(k));CALL(k);FENCE();q[k]=tload(FN(k));}stat("text F+R: flush,victim EXECUTES,load",q,32);
  for(int k=0;k<32;k++){op(FLUSH,FN(k));FENCE();warm(FN(k));q[k]=tload(FN(k));}stat("text F+R: flush,no exec,load",q,32);
 }
 fflush(stdout);_exit(0);}
