#include "c.h"
#define NL 32
static char*buf,*big;
static char*L(int i){return buf+i*4096+((i*37)%31)*64+1024*0;} /* line in lower half page */
static char*C(int i){return buf+i*4096+3072;}            /* same-page TLB companion */
static void evictall(void){for(size_t i=0;i<(16u<<20);i+=64)ld(big+i);FENCE();}
/* cond: 0 hit,1 op on clean,2 op on dirty,3 big-buffer evicted,4 op after evict,5 hit ctrl w/ nop */
static void lat(int o,int cond,const char*n){static u64 s[4096],t[4096];int k=0,rep=(cond==3||cond==4)?4:12;
 for(int r=0;r<rep;r++){int pm[NL];for(int i=0;i<NL;i++)pm[i]=i;for(int i=NL-1;i>0;i--){int j=rnd()%(i+1),x=pm[i];pm[i]=pm[j];pm[j]=x;}
  for(int i=0;i<NL;i++){if(cond==2)*(volatile u64*)L(i)=r+i;else ld(L(i));}FENCE();
  if(cond>=3)evictall();
  int k0=k;
  if(cond==1||cond==2||cond==4)for(int i=0;i<NL;i++){char*p=L(pm[i]);ld(C(pm[i]));FENCE();u64 a=cyc();FENCE();op(o,p);FENCE();t[k0+i]=cyc()-a;}
  FENCE();for(volatile int d=0;d<300;d++);
  for(int i=NL-1;i>=0;i--){int q=pm[(i*7)%NL];ld(C(q));FENCE();u64 x=tload(L(q));if(r)s[k++]=x;}
 }
 char b[80];snprintf(b,80,"%s reload",n);stat(b,s,k);
 if(cond==1||cond==2||cond==4){snprintf(b,80,"%s op-time",n);stat(b,t+NL,k-NL);}}
static void chase(void){for(size_t sz=8192;sz<=(16u<<20);sz+=(sz&(sz-1))?sz/3:sz/2){size_t n=sz/64;uint32_t*ix=malloc(n*4);for(size_t i=0;i<n;i++)ix[i]=i;
  for(size_t i=n-1;i>0;i--){size_t j=rnd()%i;uint32_t x=ix[i];ix[i]=ix[j];ix[j]=x;}
  for(size_t i=0;i<n;i++)*(void**)(big+64*(size_t)i)=big+64*(size_t)ix[i];
  void*p=big;for(size_t i=0;i<n;i++)p=*(void*volatile*)p; size_t it=n<8000?8000:n>40000?40000:n;
  u64 a=cyc();for(size_t i=0;i<it;i++)p=*(void*volatile*)p;FENCE();a=cyc()-a;printf("chase %zuK %.1f cyc (%d)\n",sz>>10,(double)a/it,p!=0);fflush(stdout);free(ix);}}
static void evset(void){for(int sh=12;sh<=20;sh++){printf("evset stride=%dK:",1<<(sh-10));for(int n=1;n<=24&&((size_t)n+1)<<sh<=(32u<<20);n++){u64 s[15];
   for(int r=0;r<15;r++){char*x=big+64*(3+r*2);ld(x);FENCE();for(int q=0;q<2;q++)for(int i=1;i<=n;i++){ld(x+((size_t)i<<sh));FENCE();}ld(big+2048+64*r);FENCE();s[r]=tload(x);}
   qsort(s,15,8,cmp);printf(" %lu",s[7]);}printf("\n");fflush(stdout);}}
static volatile int alive;static void*th(void*a){__atomic_add_fetch(&alive,1,5);while(alive<100);return 0;}
int main(int c,char**v){char*m=v[1];setvbuf(stdout,0,_IOLBF,0);
 buf=mm(1<<20);memset(buf,1,1<<20);
 if(!strcmp(m,"op")){int o=-1;for(int i=0;i<NOPS;i++)if(!strcmp(on[i],v[2]))o=i;if(o<0)return 9;
  u64*p=(u64*)(buf+8192);p[0]=0x1111;p[8]=0x2222;p[7]=0x7777;FENCE();
  printf("%s: executing\n",on[o]);fflush(stdout);
  errno=0;long r=op(o,p);FENCE();printf("%s: SURVIVED ret=%ld errno=%d\n",on[o],r,errno);
  printf("data after op on dirty line: w0=%lx (wrote 1111) w7=%lx next=%lx\n",p[0],p[7],p[8]);fflush(stdout);
  big=mm(16<<20);memset(big,1,16<<20);
  if(o==ZERO){memset(buf+16384,0xff,512);op(o,buf+16384+128);FENCE();int lo=-1,hi=-1;for(int i=0;i<512;i++)if(!buf[16384+i]){if(lo<0)lo=i;hi=i;}printf("zeroed bytes %d..%d (op at 128)\n",lo,hi);}
  lat(NOP,0,"hit(no op)");lat(NOP,1,"nop,clean");lat(o,1,"op,clean");lat(o,2,"op,dirty");lat(NOP,3,"evicted16M");lat(o,4,"op,on-evicted");
  /* dirty loss: value v1 forced to memory by eviction, then v2 dirty, then op */
  int lost=0,other=0;for(int i=0;i<NL;i++)*(volatile u64*)L(i)=0xA0+i;evictall();
  for(int i=0;i<NL;i++){*(volatile u64*)L(i)=0xB00+i;FENCE();op(o,L(i));FENCE();}
  for(int i=0;i<NL;i++){u64 x=*(volatile u64*)L(i);if(x==0xA0+i)lost++;else if(x!=0xB00+i)other++;}
  printf("dirty-after-op: reverted=%d other=%d kept=%d of %d\n",lost,other,NL-lost-other,NL);
  /* granularity */
  if(o==FLUSH||o==INVAL||o==CLEAN){for(int d=-4;d<=4;d++){u64 s[16];for(int i=0;i<16;i++){char*b=buf+i*8192+1024;for(int j=-4;j<=4;j++)ld(b+j*64);FENCE();op(o,b);FENCE();ld(b+2048);FENCE();s[i]=tload(b+d*64);}char n[40];snprintf(n,40,"gran line%+d",d);stat(n,s,16);}
   u64 s[16];for(int i=0;i<16;i++){char*b=buf+i*8192+1024;ld(b);FENCE();op(o,b+61);FENCE();ld(b+2048);FENCE();s[i]=tload(b);}stat("op at misaligned +61",s,16);}
 }else if(!strcmp(m,"ro")){static const char ro[8192] __attribute__((aligned(4096)))={1,2,3};int o=atoi(v[2]);
  void*p=!strcmp(v[3],"rodata")?(void*)(ro+4096):!strcmp(v[3],"text")?(void*)((u64)&lat&~63ul):!strcmp(v[3],"null")?(void*)0:(void*)0x700000000ul;
  printf("%s on %s\n",on[o],v[3]);fflush(stdout);if(v[3][0]=='r'||v[3][0]=='t'){u64 h[20],f[20];for(int i=0;i<20;i++){ld(p);h[i]=tload(p);op(o,p);FENCE();f[i]=tload(p);}stat("hit",h,20);stat("after op",f,20);}else{op(o,p);printf("SURVIVED\n");}
 }else if(!strcmp(m,"timer")){u64 s[200];for(int i=0;i<200;i++){u64 a=cyc();s[i]=cyc()-a;}stat("rdcycle b2b",s,200);
  u64 a=cyc();u64 n=100000;asm volatile("1: addi %0,%0,-1\n bnez %0,1b":"+r"(n));a=cyc()-a;printf("100k dep addi loop: %lu cyc\n",a);
  u64 t0,t1,i0,i1;asm volatile("rdtime %0\n rdinstret %1":"=r"(t0),"=r"(i0));struct timespec x,y;clock_gettime(CLOCK_MONOTONIC,&x);a=cyc();n=100000;asm volatile("1: addi %0,%0,-1\n bnez %0,1b":"+r"(n));a=cyc()-a;clock_gettime(CLOCK_MONOTONIC,&y);asm volatile("rdtime %0\n rdinstret %1":"=r"(t1),"=r"(i1));
  printf("cyc=%lu dtime=%lu dinstret=%lu clock_ns=%ld\n",a,t1-t0,i1-i0,(y.tv_sec-x.tv_sec)*1000000000L+y.tv_nsec-x.tv_nsec);
 }else if(!strcmp(m,"chase")){big=mm(16<<20);chase();}
 else if(!strcmp(m,"evset")){big=mm(32<<20);for(size_t i=0;i<(32u<<20);i+=4096)big[i]=1;evset();}
 else if(!strcmp(m,"threads")){printf("nproc=%ld\n",sysconf(_SC_NPROCESSORS_ONLN));for(int i=0;i<atoi(v[2]);i++){pthread_t t;int r=pthread_create(&t,0,th,0);printf("create %d -> %d\n",i+1,r);if(r)break;while(alive<i+1);printf("running %d\n",i+1);fflush(stdout);}_exit(0);}
 return 0;}
