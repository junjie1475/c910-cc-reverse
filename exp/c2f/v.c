#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <unistd.h>
#include <pthread.h>
static inline uint64_t T(void){ uint64_t x; asm volatile("rdcycle %0":"=r"(x)::"memory"); return x; }
#define FENCE() asm volatile("fence rw,rw":::"memory")
static volatile uint64_t sink;
static int cmpu(const void*a,const void*b){uint64_t x=*(uint64_t*)a,y=*(uint64_t*)b;return x<y?-1:x>y;}
static void stats(const char*name,uint64_t*v,int n){
  qsort(v,n,8,cmpu);
  printf("%-40s n=%d min=%llu p10=%llu med=%llu p90=%llu max=%llu\n",name,n,
   (unsigned long long)v[0],(unsigned long long)v[n/10],(unsigned long long)v[n/2],(unsigned long long)v[n*9/10],(unsigned long long)v[n-1]);
}
static inline uint64_t time_load(const volatile char*p){
  uint64_t t0,t1; char v; FENCE(); t0=T(); FENCE(); v=*p; FENCE(); t1=T(); FENCE(); sink+=v; return t1-t0;
}
static volatile int round_go=-1, round_done=-1; static volatile char *vline; static int NR;
static int bit_of(int r){ return (int)((0xA5C3F00F12345678ull>>(r&63))&1); }
static int SELFEV=0;
static void *victim(void*a){ (void)a; for(int r=0;r<NR;r++){ while(round_go!=r); if(bit_of(r)) (void)*vline;
  if(SELFEV){ for(int j=0;j<2;j++) for(int k=1;k<=6;k++) (void)*(volatile char*)(vline+(size_t)k*16384+(size_t)SELFEV*0); }
  FENCE(); round_done=r; } return 0; }
static void report(uint64_t*lat,int n){
  uint64_t *h1=malloc(8*n),*h0=malloc(8*n); int n1=0,n0=0;
  for(int r=8;r<n;r++){ if(bit_of(r)) h1[n1++]=lat[r]; else h0[n0++]=lat[r]; }
  uint64_t c1[4096],c0[4096]; memcpy(c1,h1,8*n1); memcpy(c0,h0,8*n0);
  stats("| victim accessed",h1,n1); stats("| victim idle",h0,n0);
  uint64_t th=(h1[n1/2]+h0[n0/2])/2; int hi = h1[n1/2]>h0[n0/2]; int err=0;
  for(int i=0;i<n1;i++) if(hi ? c1[i]<=th : c1[i]>=th) err++;
  for(int i=0;i<n0;i++) if(hi ? c0[i]>th : c0[i]<th) err++;
  printf("threshold %llu: errors %d/%d\n",(unsigned long long)th,err,n1+n0);
}
int main(int argc,char**argv){
  setvbuf(stdout,NULL,_IONBF,0);
  const char*m=argv[1];
  if(!strcmp(m,"er")){ /* cross-thread Evict+Reload with big sweep */
    size_t ES=strtoul(argv[2],0,0); NR=atoi(argv[3]);
    char *ev=malloc(ES); memset(ev,3,ES); char *buf; if(posix_memalign((void**)&buf,4096,1<<16)) return 1; memset(buf,1,1<<16); vline=buf+8192;
    pthread_t th; pthread_create(&th,0,victim,0); uint64_t *lat=malloc(8*NR);
    for(int r=0;r<NR;r++){ uint64_t s=0; for(size_t i=0;i<ES;i+=64) s+=ev[i]; sink+=s; FENCE();
      round_go=r; while(round_done!=r); FENCE(); (void)*(volatile char*)(buf+8192+2048); lat[r]=time_load(vline); }
    pthread_join(th,0); printf("cross-thread Evict+Reload, sweep %zu KB\n",ES>>10); report(lat,NR);
    printf("raw first 24 rounds:"); for(int r=0;r<24&&r<NR;r++) printf(" %llu",(unsigned long long)lat[r]); printf("\n");
    uint64_t b[20];
    for(int t=0;t<20;t++){ (void)*vline; FENCE(); (void)*(volatile char*)(buf+8192+2048); b[t]=time_load(vline);} stats("after join: own L1 hit",b,20);
    for(int t=0;t<20;t++){ uint64_t s=0; for(size_t i=0;i<ES;i+=64) s+=ev[i]; sink+=s; FENCE(); (void)*(volatile char*)(buf+8192+2048); b[t]=time_load(vline);} stats("after join: sweep then reload",b,20);
  } else if(!strcmp(m,"pp")){ /* cross-thread Prime+Probe on shared cache, W lines stride S */
    int W=atoi(argv[2]); size_t S=strtoul(argv[3],0,0); long voff=strtol(argv[4],0,0); NR=atoi(argv[5]);
    char *big=malloc(S*(W+2)+(1<<17)+(1<<18)); big=(char*)(((uintptr_t)big+131071)&~131071ul);
    memset(big,0,S*(W+1)+4096);
    int off=0x400; for(int i=0;i<W;i++) *(char**)(big+off+(size_t)i*S)=big+off+(size_t)((i+1)%W)*S;
    vline=big+(size_t)W*S+off+voff; SELFEV=argc>6?atoi(argv[6]):0; printf("victim self-evicts own L1: %d\n",SELFEV);
    pthread_t th; pthread_create(&th,0,victim,0); uint64_t *lat=malloc(8*NR);
    for(int r=0;r<NR;r++){ char*q=big+off; for(int i=0;i<W*3;i++) q=*(char**)q; sink+=(uint64_t)q; FENCE();
      round_go=r; while(round_done!=r); FENCE();
      uint64_t t0=T(); q=big+off; for(int i=0;i<W;i++) q=*(char**)q; sink+=(uint64_t)q; FENCE(); lat[r]=T()-t0; }
    pthread_join(th,0); printf("cross-thread Prime+Probe W=%d stride=%zu victim offset +0x%lx from congruent\n",W,S,voff); report(lat,NR);
  }
  return 0;
}
