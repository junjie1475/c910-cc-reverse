#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <unistd.h>
#include <pthread.h>
static inline uint64_t T(void){ uint64_t x; asm volatile("rdcycle %0":"=r"(x)::"memory"); return x; }
#define FENCE() asm volatile("fence rw,rw":::"memory")
static inline void cflush(const void*p){asm volatile(".insn i 0x0F, 2, x0, %0, 2"::"r"(p):"memory");}
static volatile uint64_t sink;
static int cmpu(const void*a,const void*b){uint64_t x=*(uint64_t*)a,y=*(uint64_t*)b;return x<y?-1:x>y;}
static void stats(const char*name,uint64_t*v,int n){
  if(n<=0){printf("%-46s n=0\n",name);return;}
  qsort(v,n,8,cmpu);
  printf("%-46s n=%d min=%llu p10=%llu med=%llu p90=%llu max=%llu\n",name,n,
   (unsigned long long)v[0],(unsigned long long)v[n/10],(unsigned long long)v[n/2],(unsigned long long)v[n*9/10],(unsigned long long)v[n-1]);
}
static inline uint64_t time_load(const volatile char*p){
  uint64_t t0,t1; char v; FENCE(); t0=T(); FENCE(); v=*p; FENCE(); t1=T(); FENCE(); sink+=v; return t1-t0;
}
/* generic: per round, attacker does A-prep, signals victim which does V-action, attacker measures */
static volatile int go=-1, done=-1; static volatile int vact; static char *buf, *ev, *vev; static size_t ES=4u<<20;
static volatile char *X;
static void sweep(char*e,size_t n){ uint64_t s=0; for(size_t i=0;i<n;i+=64) s+=e[i]; sink+=s; }
static void *victim(void*a){ (void)a;
  for(int r=0;;r++){ while(go!=r); int act=vact; if(act<0){done=r;break;}
    if(act&1) (void)*X;                                                  /* touch X */
    if(act&2){ for(int k=1;k<=6;k++) (void)*(volatile char*)(X+(size_t)k*16384); for(int k=1;k<=6;k++) (void)*(volatile char*)(X+(size_t)k*16384);} /* evict X from victim L1 (6 congruent, 4-way) */
    if(act&4) sweep(vev,ES);                                             /* evict X from victim L1+L2 */
    FENCE(); done=r; }
  return 0; }
static int R=0;
static void vdo(int act){ vact=act; FENCE(); go=R; while(done!=R); FENCE(); R++; }
#define N 30
int main(int argc,char**argv){
  setvbuf(stdout,NULL,_IONBF,0); (void)argc;
  int part=atoi(argv[1]);
  if(posix_memalign((void**)&buf,65536,1<<20)) return 1; memset(buf,1,1<<20); X=buf+65536+0x400;
  ev=malloc(ES); memset(ev,3,ES); vev=malloc(ES); memset(vev,4,ES);
  volatile char *tlbw=X+2048;
  pthread_t th; pthread_create(&th,0,victim,0);
  uint64_t v[N];
  if(part==0){
    for(int t=0;t<N;t++){ (void)*X; FENCE(); vdo(0); (void)*tlbw; v[t]=time_load(X);} stats("baseline own-L1 hit",v,N);
    for(int t=0;t<N;t++){ cflush((void*)X); FENCE(); vdo(0); (void)*tlbw; v[t]=time_load(X);} stats("flush, victim idle",v,N);
    for(int t=0;t<N;t++){ cflush((void*)X); FENCE(); vdo(1); (void)*tlbw; v[t]=time_load(X);} stats("flush, victim touch (X in victim L1)",v,N);
    for(int t=0;t<N;t++){ cflush((void*)X); FENCE(); vdo(1|2); (void)*tlbw; v[t]=time_load(X);} stats("flush, victim touch+evict own L1",v,N);
    for(int t=0;t<N;t++){ cflush((void*)X); FENCE(); vdo(1|4); (void)*tlbw; v[t]=time_load(X);} stats("flush, victim touch+sweep 4MB",v,N);
    for(int t=0;t<N;t++){ cflush((void*)X); FENCE(); vdo(1); (void)*X; FENCE(); vdo(0); (void)*tlbw; v[t]=time_load(X);} stats("victim touch, attacker load, reload (own L1)",v,N);
  } else {
    /* attacker-side eviction (Evict+Reload) */
    for(int t=0;t<N/2;t++){ cflush((void*)X); FENCE(); (void)*X; FENCE(); sweep(ev,ES); FENCE(); vdo(0); (void)*tlbw; v[t]=time_load(X);} stats("E+R: X never in victim; atk sweep 4MB; idle",v,N/2);
    for(int t=0;t<N/2;t++){ cflush((void*)X); FENCE(); vdo(1); (void)*X; FENCE(); sweep(ev,ES); FENCE(); vdo(0); (void)*tlbw; v[t]=time_load(X);} stats("E+R: victim had X; atk sweep 4MB; idle",v,N/2);
    for(int t=0;t<N/2;t++){ cflush((void*)X); FENCE(); vdo(1); vdo(4); (void)*X; FENCE(); sweep(ev,ES); FENCE(); vdo(0); (void)*tlbw; v[t]=time_load(X);} stats("E+R: victim had X then swept; atk sweep; idle",v,N/2);
    for(int t=0;t<N/2;t++){ cflush((void*)X); FENCE(); vdo(1); vdo(4); (void)*X; FENCE(); sweep(ev,ES); FENCE(); vdo(1); (void)*tlbw; v[t]=time_load(X);} stats("E+R: same, victim touches",v,N/2);
  }
  vdo(-1); pthread_join(th,0);
  return 0;
}
