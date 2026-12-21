// phase tool: args are phases, run in sequence; ops joined by '+' run concurrently.
// op = thread:action:buf:KB:passes   actions: c random chase, p page-blocked random chase,
// i jump chain through code (one jal per 64B line, random order), g wide independent ALU loop,
// l line-size probe (passes field = byte offset; cycles per page for load@off then load@0),
// w write one word per line, b ALU busy loop (KB = kiloiterations). Prints cycles per element per pass.
#define _GNU_SOURCE
#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <errno.h>
#include <sys/mman.h>
#include <sched.h>
#include <unistd.h>
#include <sys/syscall.h>
typedef uint64_t u;
static inline u cyc(void){u x;asm volatile("fence\n rdcycle %0\n fence":"=r"(x)::"memory");return x;}
static inline u tim(void){u x;asm volatile("rdtime %0":"=r"(x));return x;}
static inline u ins(void){u x;asm volatile("rdinstret %0":"=r"(x));return x;}
static u rs=88172645463325252ULL;static u rnd(void){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return rs;}
#define MAXT 64
typedef struct{int t;char a,b;u kb;int n;}op;
static struct{char*p;u kb;char kind;}B[128];
static char*pool;static u poff;
static volatile u phase __attribute__((aligned(4096)));
static struct{volatile u done;char pad[4088];}D[MAXT] __attribute__((aligned(4096)));
static struct{op o;int has;u r[16];char pad[2048];}W[MAXT] __attribute__((aligned(4096)));
static volatile int quit;
static void shuf(uint32_t*a,u n){for(u i=n-1;i>0;i--){u j=rnd()%(i+1);uint32_t t=a[i];a[i]=a[j];a[j]=t;}}
static void build(op*o){
 if(o->a=='b'||o->a=='g')return; int b=o->b; if(B[b].p){if(B[b].kb!=o->kb){printf("size mismatch %c\n",b);exit(1);}return;}
 u n=o->kb*16;char*p=pool+poff;poff+=(o->kb*1024+4095)&~4095UL;B[b].p=p;B[b].kb=o->kb;
 uint32_t*ix=malloc(n*4);
 for(u i=0;i<n;i++)ix[i]=i;
 if(o->a=='l'){u np=n/64;for(u i=0;i<np;i++)ix[i]=i;shuf(ix,np);for(u i=0;i<np;i++)*(char**)(p+4096UL*ix[i])=p+4096UL*ix[(i+1)%np];free(ix);return;}
 if(o->a=='i'){for(u i=1;i<n;i++)ix[i]=i;shuf(ix+1,n-1);
  for(u i=0;i<n;i++){uint32_t*q=(uint32_t*)(p+64UL*ix[i]);if(i==n-1){*q=0x00008067;break;}
   long d=64L*((long)ix[i+1]-(long)ix[i]);uint32_t m=(uint32_t)d;
   *q=0x6f|(((m>>12)&0xff)<<12)|(((m>>11)&1)<<20)|(((m>>1)&0x3ff)<<21)|(((m>>20)&1)<<31);}
  free(ix);asm volatile("fence.i");return;}
 if(o->a=='p'&&n>64){u np=n/64;uint32_t*pg=malloc(np*4);for(u i=0;i<np;i++)pg[i]=i;shuf(pg,np);
  for(u i=0;i<np;i++){for(u k=0;k<64;k++)ix[i*64+k]=pg[i]*64+k;shuf(ix+i*64,64);}free(pg);}
 else shuf(ix,n);
 for(u i=0;i<n;i++)*(char**)(p+64UL*ix[i])=p+64UL*ix[(i+1)%n];
 free(ix);}
static void __attribute__((noinline)) run(int t){
 op*o=&W[t].o;u n=o->kb*16;
 if(o->a=='l'){char*p=B[(int)o->b].p;u np=n/64,x;int off=o->n;o->n=1;u c0=cyc();for(u i=np;i;i--)asm volatile("add %1,%0,%2\nld %1,0(%1)\nadd %0,%0,%1\nld %0,0(%0)":"+r"(p),"=&r"(x):"r"((u)off):"memory");W[t].r[0]=(cyc()-c0)*100/np;return;}
 for(int k=0;k<o->n;k++){u c0,c1;
  if(o->a=='b'){u m=o->kb*1000,x=1;c0=cyc();for(u i=m;i;i--)asm volatile("add %0,%0,%0\n xori %0,%0,1\n add %0,%0,%0\n xori %0,%0,3":"+r"(x));c1=cyc();W[t].r[k]=(c1-c0)*100/m;}
  else if(o->a=='g'){u m=o->kb*1000;c0=cyc();for(u i=m;i;i--)asm volatile("addi t0,a0,1\naddi t1,a1,1\naddi t2,a2,1\naddi t3,a3,1\naddi t4,a4,1\naddi t5,a5,1\naddi t6,a6,1\naddi t0,a7,1\naddi t1,a0,1\naddi t2,a1,1\naddi t3,a2,1\naddi t4,a3,1\naddi t5,a4,1\naddi t6,a5,1\naddi t0,a6,1\naddi t1,a7,1":::"t0","t1","t2","t3","t4","t5","t6");c1=cyc();W[t].r[k]=(c1-c0)*100/m;}
  else if(o->a=='i'){void(*f)(void)=(void*)B[(int)o->b].p;c0=cyc();f();c1=cyc();W[t].r[k]=(c1-c0)*100/n;}
  else if(o->a=='w'){char*p=B[(int)o->b].p;c0=cyc();for(u i=0;i<n;i++)*(volatile u*)(p+i*64+8)=i;c1=cyc();W[t].r[k]=(c1-c0)*100/n;}
  else{char*p=B[(int)o->b].p;c0=cyc();for(u i=n/8;i;i--)asm volatile("ld %0,0(%0)\nld %0,0(%0)\nld %0,0(%0)\nld %0,0(%0)\nld %0,0(%0)\nld %0,0(%0)\nld %0,0(%0)\nld %0,0(%0)":"+r"(p)::"memory");c1=cyc();W[t].r[k]=(c1-c0)*100/n;}
 }}
static void pausey(void){u x=1000;asm volatile("div %0,%0,%1\ndiv %0,%0,%1\ndiv %0,%0,%1\ndiv %0,%0,%1":"+r"(x):"r"(3UL));}
static int cpuof(void){unsigned c=999,n=0;long r=syscall(SYS_getcpu,&c,&n,0);return r?-1:(int)c;}
static volatile int cpus[MAXT];
static void*wk(void*v){int t=(int)(long)v;cpus[t]=cpuof();u last=0;D[t].done=1;__sync_synchronize();
 for(;;){while(phase==last)pausey();__sync_synchronize();last=phase;if(quit)return 0;if(W[t].has)run(t);__sync_synchronize();D[t].done=last+1;}}
int main(int c,char**v){
 setvbuf(stdout,0,_IONBF,0);
 u c0=cyc(),t0=tim(),i0=ins();for(volatile int i=0;i<10000;i++);
 printf("counters: dcyc %lu dtime %lu dinst %lu\n",cyc()-c0,tim()-t0,ins()-i0);
 if(!strcmp(v[1],"cores")){int m=atoi(v[2]);cpus[0]=cpuof();
  cpu_set_t s;CPU_ZERO(&s);int r=sched_getaffinity(0,sizeof s,&s);printf("affinity r=%d count=%d\n",r,CPU_COUNT(&s));
  int k;for(k=1;k<m;k++){pthread_t h;int e=pthread_create(&h,0,wk,(void*)(long)k);if(e){printf("create #%d failed: %s\n",k,strerror(e));break;}
   u t=0;while(!D[k].done&&t<200000){pausey();t++;}printf("thread %d started=%lu cpu=%d\n",k,D[k].done,cpus[k]);if(!D[k].done)break;}
  printf("CONCURRENT_THREADS_TOTAL %d (main cpu %d)\n",k,cpus[0]);_exit(0);}
 pool=mmap(0,96UL<<20,7,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
 int nt=1;
 for(int i=1;i<c;i++){char*s=strdup(v[i]);for(char*q=strtok(s,"+");q;q=strtok(0,"+")){op o;if(sscanf(q,"%d:%c:%c:%lu:%d",&o.t,&o.a,&o.b,&o.kb,&o.n)!=5){printf("bad %s\n",q);return 1;}if(o.t+1>nt)nt=o.t+1;build(&o);}}
 for(int t=1;t<nt;t++){pthread_t h;int e=pthread_create(&h,0,wk,(void*)(long)t);if(e){printf("create fail %d\n",t);return 1;}while(!D[t].done)pausey();}
 for(int i=1;i<c;i++){for(int t=0;t<nt;t++)W[t].has=0;
  char*s=strdup(v[i]);for(char*q=strtok(s,"+");q;q=strtok(0,"+")){op o;sscanf(q,"%d:%c:%c:%lu:%d",&o.t,&o.a,&o.b,&o.kb,&o.n);W[o.t].o=o;W[o.t].has=1;}
  __sync_synchronize();phase=i;__sync_synchronize();if(W[0].has)run(0);
  for(int t=1;t<nt;t++)while(D[t].done!=(u)i+1)pausey();
  __sync_synchronize();
  for(int t=0;t<nt;t++)if(W[t].has){op*o=&W[t].o;printf("ph%-2d T%d %c %c %6luKB:",i,t,o->a,o->b,o->kb);for(int k=0;k<o->n;k++)printf(" %lu.%02lu",W[t].r[k]/100,W[t].r[k]%100);printf("\n");}
 }
 _exit(0);}
