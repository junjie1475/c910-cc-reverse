#include "common.h"
static void basic(void){
 printf("cpu %d nproc %ld\n",cpu(),sysconf(_SC_NPROCESSORS_ONLN));
 ul a=cyc(),b=cyc();ul i0=ins();struct timespec t0,t1;clock_gettime(CLOCK_MONOTONIC,&t0);
 for(volatile int i=0;i<20000;i++);
 ul c=cyc(),i1=ins();clock_gettime(CLOCK_MONOTONIC,&t1);
 printf("rdcycle b2b %lu loop cyc %lu ins %lu ns %ld\n",b-a,c-b,i1-i0,(t1.tv_sec-t0.tv_sec)*1000000000L+t1.tv_nsec-t0.tv_nsec);
 ul p=0x40001004;mk(p);fi();
 for(H=0;H<3;H++){
  for(int m=0;m<4;m++){long v[400];
   for(int i=0;i<600;i++){long o=m==0?0:m==1?1:m==2?(rnd()>>20&1):(i&1);long d=ex(p,o);if(i>=200)v[i-200]=d|(o<<20);}
   long s[2]={0},n[2]={0};int hist[2][64]={0};for(int i=0;i<400;i++){int o=v[i]>>20;long d=v[i]&0xfffff;s[o]+=d;n[o]++;hist[o][d>63?63:d]++;}
   printf("H%d mode%d(NT,T,rand,alt):",H,m);for(int o=0;o<2;o++){printf(" o%d mean %.1f [",o,n[o]?(double)s[o]/n[o]:0);for(int k=0;k<64;k++)if(hist[o][k])printf("%d:%d ",k,hist[o][k]);printf("]");}puts("");
  }}
 /* period patterns: how long a history */
 for(H=0;H<3;H++)for(int P=2;P<=64;P=P<4?P+1:P*3/2){ul pat[64];for(int i=0;i<P;i++)pat[i]=rnd()>>20&1;pat[0]=1;pat[1]=0;long s=0;int N=P*100;
  for(int i=0;i<N;i++){long d=ex(p,pat[i%P]);if(i>=N*3/4)s+=d;}printf("H%d period %d mean %.2f\n",H,P,(double)s/(N-N*3/4));}
}
static void alias(int nB,int kA,int lo,int hi,int tr){
 printf("alias H%d nB%d kA%d trials %d ; columns: probe(B,T) after A:T / after A:NT  mean,median\n",H,nB,kA,tr);
 for(int q=-2;q<=(hi-lo)*2+1;q++){
  long D; if(q==-2)D=0;else if(q==-1)D=(1L<<20)+(1L<<13)+(1L<<9)+36;else{D=1L<<(lo+q/2);if(q&1)D+=2048+512+128+4;}
  double m[2];long md[2];
  for(int o=1;o>=0;o--){long v[256],s=0;
   for(int t=0;t<tr;t++){ul X=0x40000000+(((rnd()>>9)&((1<<19)-1))<<6)+8;ul A=X,B=X+D;mk(B);if(D)mk(A);fi();
    for(int i=0;i<nB;i++)ex(B,1);
    for(int i=0;i<kA;i++)ex(A,o);
    v[t]=ex(B,1);s+=v[t];}
   qsort(v,tr,sizeof(long),cmp);m[o]=(double)s/tr;md[o]=v[tr/2];}
  printf("D=%9ld 0x%-8lx  T: %.1f %ld  NT: %.1f %ld  %s\n",D,D,m[1],md[1],m[0],md[0],m[0]>m[1]+3?"<== INTERFERE":"");
 }}
#define NS 64
static ul S(int i){return 0x40000000+i*(4096+64+4)+8;}
static double probeall(int o,int warmup){long s=0;for(int i=0;i<NS;i++){if(warmup)warm(S(i));s+=ex(S(i),o);}return (double)s/NS;}
static void trainall(int o,int n){for(int i=0;i<NS;i++)for(int k=0;k<n;k++)ex(S(i),o);}
static volatile int phase; static volatile int go_o;static volatile int wcpu;
static void*wk(void*a){wcpu=cpu();for(int n=1;;n+=2){while(phase!=n)asm volatile("fence");if(go_o<0)return 0;trainall(go_o,16);asm volatile("fence");phase=n+1;}}
static void xcore(void){for(int i=0;i<NS;i++)mk(S(i));fi();
 pthread_t t;int e=pthread_create(&t,0,wk,0);printf("create %d\n",e);if(e)return;int n=1;
 for(int rep=0;rep<3;rep++)for(int o=0;o<2;o++){
  trainall(1,16);trainall(o,16);double self=probeall(1,0);
  trainall(1,16);go_o=o;asm volatile("fence");phase=n;while(phase!=n+1)asm volatile("fence");n+=2;double oth=probeall(1,0);
  trainall(1,16);double none=probeall(1,0);
  printf("xcore H%d rep%d main cpu%d worker cpu%d | last trained %s | by self: %.1f  by other core: %.1f | none %.1f\n",H,rep,cpu(),wcpu,o?"T":"NT",self,oth,none);}
 go_o=-1;asm volatile("fence");phase=n;pthread_join(t,0);puts("joined");}
static volatile int priv=5;
static long rawfork(void){return syscall(SYS_clone,SIGCHLD,0,0,0,0);}
static void dly(ul c){ul t=cyc();while(cyc()-t<c);}
static void forkt(void){for(int i=0;i<NS;i++)mk(S(i));fi();fflush(stdout);
 for(int rep=0;rep<2;rep++)for(int o=0;o<2;o++){
  long c=rawfork();if(c<0){printf("fork err %d\n",errno);return;}
  if(!c){priv=77;trainall(1,8);trainall(o,16);printf("c1 pid %d cpu %d priv %d trained %d\n",getpid(),cpu(),priv,o);fflush(stdout);_exit(0);}
  int st=0;long w=wait4(c,&st,0,0);dly(100000);printf("parent: child %ld wait %ld errno %d priv %d\n",c,w,errno,priv);fflush(stdout);
  c=rawfork();if(c<0){printf("fork2 err %d\n",errno);return;}
  if(!c){double a=probeall(1,1);printf("FORK H%d c2 pid %d cpu %d priv %d: prev child trained %s ; probe T mean %.1f\n",H,getpid(),cpu(),priv,o?"T":"NT",a);fflush(stdout);_exit(0);}
  w=wait4(c,&st,0,0);dly(100000);
 }}
static void*tt(void*a){int o=(long)a;trainall(1,8);trainall(o,16);wcpu=cpu();return 0;}
static void*tp(void*a){static double r;r=probeall(1,1);wcpu=cpu();return &r;}
static void thr(void){for(int i=0;i<NS;i++)mk(S(i));fi();
 for(int rep=0;rep<2;rep++)for(int o=0;o<2;o++){pthread_t t;void*r;int e=pthread_create(&t,0,tt,(void*)(long)o);if(e){printf("err %d\n",e);return;}pthread_join(t,0);int c1=wcpu;dly(50000);
  e=pthread_create(&t,0,tp,0);if(e){printf("err %d\n",e);return;}pthread_join(t,&r);dly(50000);
  printf("THREADSEQ H%d t1 cpu%d t2 cpu%d: t1 trained %s ; t2 probe T mean %.1f\n",H,c1,wcpu,o?"T":"NT",*(double*)r);}}
static volatile int hold=1;static void*hw(void*a){printf("thr %ld cpu %d\n",(long)a,cpu());while(hold)asm volatile("fence");return 0;}
static void many(void){pthread_t t[40];int i;for(i=0;i<40;i++){int e=pthread_create(&t[i],0,hw,(void*)(long)i);if(e){printf("create %d fails %d\n",i,e);break;}dly(100000);}hold=0;while(i--)pthread_join(t[i],0);}
int main(int c,char**v){setvbuf(stdout,0,_IOLBF,0);initR();char m=v[1][0];if(c>2)H=atoi(v[2]);
 if(m=='b')basic();if(m=='a')alias(atoi(v[3]),atoi(v[4]),atoi(v[5]),atoi(v[6]),atoi(v[7]));
 if(m=='x')xcore();if(m=='f')forkt();if(m=='t')thr();if(m=='m')many();puts("end");return 0;}
