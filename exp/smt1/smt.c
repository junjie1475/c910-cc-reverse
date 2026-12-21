#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <pthread.h>
#include <unistd.h>
#include <errno.h>
#include <sched.h>
#include <sys/syscall.h>
#include <linux/futex.h>
typedef uint64_t u64;
#define MAXT 128
static inline u64 cyc(void){u64 x;asm volatile("fence\n rdcycle %0\n fence":"=r"(x)::"memory");return x;}
static inline u64 tim(void){u64 x;asm volatile("rdtime %0":"=r"(x)::"memory");return x;}
static inline u64 ins(void){u64 x;asm volatile("rdinstret %0":"=r"(x)::"memory");return x;}
static int N=1;
#define PAD __attribute__((aligned(4096)))
static PAD volatile int bcount; static PAD volatile int bseq;
static PAD volatile int started; static PAD volatile int stop; static PAD volatile u64 aprog;
static PAD volatile u64 pp;
static PAD volatile int nready;
static PAD char buf[MAXT][64*1024];
static PAD char abuf[MAXT][64*1024];
static void fwait(volatile int*a,int v){syscall(SYS_futex,a,FUTEX_WAIT,v,0,0,0);}
static void fwake(volatile int*a){syscall(SYS_futex,a,FUTEX_WAKE,1<<20,0,0,0);}
static void barrier(void){int s=bseq;if(__atomic_add_fetch(&bcount,1,__ATOMIC_SEQ_CST)==N){bcount=0;__atomic_add_fetch(&bseq,1,__ATOMIC_SEQ_CST);fwake(&bseq);}
  else while(bseq==s)fwait(&bseq,s);}
#define R4(x) x x x x
#define R16(x) R4(R4(x))
// ---- kernels; one unit each
static void k_alu(int n){while(n--)asm volatile(R16("addi t0,t0,1\naddi t1,t1,1\naddi t2,t2,1\naddi t3,t3,1\naddi t4,t4,1\naddi t5,t5,1\naddi a6,a6,1\naddi a7,a7,1\n"):::"t0","t1","t2","t3","t4","t5","a6","a7");}
static void k_div(int n){u64 a=0x7123456789abcdefULL,b=12345;while(n--)asm volatile(R4("div t0,%0,%1\ndiv t1,%0,%1\ndiv t2,%0,%1\ndiv t3,%0,%1\n")::"r"(a),"r"(b):"t0","t1","t2","t3");}
static void k_fp(int n){while(n--)asm volatile(R16("fmul.d ft0,fa0,fa1\nfmul.d ft1,fa0,fa1\nfmul.d ft2,fa0,fa1\nfmul.d ft3,fa0,fa1\n"):::"ft0","ft1","ft2","ft3");}
#define WS 8192
static void mkchase(int id){int n=WS/64;int p[WS/64];for(int i=0;i<n;i++)p[i]=i;unsigned r=12345;for(int i=n-1;i>0;i--){r=r*1103515245+12345;int j=(r>>8)%i;int t=p[i];p[i]=p[j];p[j]=t;}
  for(int i=0;i<n;i++)*(void**)(buf[id]+64*p[i])=buf[id]+64*p[(i+1)%n];}
static void k_chase(int id,int n){void*p=buf[id];while(n--)asm volatile(R16(R4("ld %0,0(%0)\n")):"+r"(p)::"memory");}
static void k_sweep(int id){char*p=abuf[id];for(int i=0;i<65536;i+=64)(*(volatile u64*)(p+i))++;}
enum{V_ALU,V_DIV,V_FP,V_CHASE,V_PP};static const char*vn[]={"alu","div","fmul","chase8K","pingpong"};
enum{A_NONE,A_SPIN,A_ALU,A_DIV,A_FP,A_SWEEP,A_NUM};static const char*an[]={"none","spin","alu","div","fmul","sweep64K"};
static void victim(int k,int id){switch(k){case V_ALU:k_alu(1000);break;case V_DIV:k_div(200);break;case V_FP:k_fp(500);break;case V_CHASE:k_chase(id,256);break;}}
static void aggr(int k,int id){u64 c=0;started=1;while(!stop){switch(k){case A_SPIN:break;case A_ALU:k_alu(4);break;case A_DIV:k_div(4);break;case A_FP:k_fp(4);break;case A_SWEEP:k_sweep(id);break;}c++;}aprog=c;}
static int VK,REPS;
static u64 one(int id,int v,int a,int ak){ // executed by all threads
  static u64 res;static u64 prog; 
  if(id==v){stop=0;started=0;aprog=0;} barrier();
  if(VK==V_PP){ if(a<0)return 0; int it=200;
    if(id==v){pp=0;} barrier();
    if(id==v){while(!started);for(int i=0;i<20;i++){pp=2*i+1;while(pp!=2*i+2);} u64 t=cyc();for(int i=20;i<20+it;i++){pp=2*i+1;while(pp!=2*i+2);}res=(cyc()-t)/it;}
    else if(id==a){started=1;for(int i=0;i<20+it;i++){while(pp!=2*i+1);pp=2*i+2;}}
    barrier();return res;}
  if(id==v){ if(a>=0)while(!started); victim(VK,id); u64 t=cyc();victim(VK,id);res=cyc()-t;stop=1;}
  else if(id==a)aggr(ak,id);
  barrier();(void)prog;return res;}
static void matrix(int id){
  mkchase(id);
  for(int v=0;v<N;v++){
    if(VK!=V_PP)for(int r=0;r<REPS;r++){u64 x=one(id,v,-1,0);u64 y;barrier();if(id==v)printf("M %s v=%d a=- none rep%d cyc=%lu\n",vn[VK],v,r,x);barrier();(void)y;}
    for(int a=0;a<N;a++)if(a!=v)for(int ak=(VK==V_PP?A_SPIN:A_SPIN);ak<(VK==V_PP?A_SPIN+1:A_NUM);ak++)for(int r=0;r<REPS;r++){
      u64 x=one(id,v,a,ak);if(id==v)printf("M %s v=%d a=%d %s rep%d cyc=%lu aprog=%lu\n",vn[VK],v,a,VK==V_PP?"-":an[ak],r,x,(u64)aprog);barrier();}
  }
  // positive control on each context: same-context interleave
  if(VK!=V_PP)for(int v=0;v<N;v++){ if(id==v)for(int ak=A_ALU;ak<A_NUM;ak++){
      u64 tot=0;int n=VK==V_CHASE?256/2:VK==V_ALU?1000/4:VK==V_DIV?200/4:500/4;
      for(int i=0;i<n;i++){ // interleave aggressor unit with victim unit
        u64 t; if(ak==A_SWEEP){k_sweep(id);} t=cyc();
        if(ak!=A_SWEEP)switch(ak){case A_ALU:k_alu(4);break;case A_DIV:k_div(4);break;case A_FP:k_fp(4);break;}
        switch(VK){case V_ALU:k_alu(4);break;case V_DIV:k_div(4);break;case V_FP:k_fp(4);break;case V_CHASE:k_chase(id,2);break;}
        tot+=cyc()-t;}
      printf("SELF %s ctx=%d with %s cyc=%lu\n",vn[VK],v,an[ak],tot);} barrier();}
}
static PAD volatile u64 dur[MAXT];
static void scale(int id){ // k active threads simultaneously
  mkchase(id);
  for(int vk=0;vk<4;vk++)for(int k=1;k<=N;k++)for(int r=0;r<2;r++){
    if(id==0)started=0; barrier();
    if(id<k){__atomic_add_fetch(&started,1,__ATOMIC_SEQ_CST);while(started<k);victim(vk,id);u64 t=cyc();victim(vk,id);dur[id]=cyc()-t;victim(vk,id);}
    barrier(); if(id==0){printf("SCALE %s active=%d rep%d cyc:",vn[vk],k,r);for(int i=0;i<k;i++)printf(" %lu",dur[i]);puts("");}barrier();}
}
static int mode;
static volatile int quit;
static void info(int id){unsigned c=99,n=99;long r=syscall(SYS_getcpu,&c,&n,0);printf("INFO id=%d getcpu ret=%ld cpu=%u node=%u tid=%ld cyc=%lu time=%lu inst=%lu\n",id,r,c,n,(long)syscall(SYS_gettid),cyc(),tim(),ins());}
static void body(int id){ for(int i=0;i<N;i++){if(i==id)info(id);barrier();} if(mode==1)matrix(id); if(mode==2)scale(id);}
static volatile int go;
static void*thr(void*p){int id=(long)p;__atomic_add_fetch(&nready,1,__ATOMIC_SEQ_CST);while(!go)fwait(&go,0);body(id);return 0;}
int main(int c,char**v){setvbuf(stdout,0,_IOLBF,0);mode=atoi(v[1]);int want=atoi(v[2]);if(c>3)VK=atoi(v[3]);REPS=c>4?atoi(v[4]):3;
  if(mode==0){ // sanity
    cpu_set_t s;CPU_ZERO(&s);int r=syscall(SYS_sched_getaffinity,0,sizeof s,&s);printf("affinity ret=%d errno=%d count=%d\n",r,r<0?errno:0,r>0?CPU_COUNT(&s):-1);
    for(int i=1;i<=4;i*=2){u64 t=cyc(),T=tim(),I=ins();k_alu(1000*i);u64 t2=cyc(),T2=tim(),I2=ins();printf("cal n=%d cyc=%lu time=%lu inst=%lu (expected inst ~%d)\n",i,t2-t,T2-T,I2-I,130000*i);}
  }
  pthread_t th[MAXT];pthread_attr_t at;pthread_attr_init(&at);pthread_attr_setstacksize(&at,128*1024);
  for(int i=1;i<want&&i<MAXT;i++){int e=pthread_create(&th[i],&at,thr,(void*)(long)i);if(e){printf("pthread_create #%d failed err=%d (%s)\n",i,e,strerror(e));break;}N++;}
  printf("contexts usable N=%d\n",N);
  while(nready<N-1);go=1;fwake(&go);
  body(0);for(int i=1;i<N;i++)pthread_join(th[i],0);puts("END");return 0;}
