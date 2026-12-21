#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
static inline long sc(long n,long a0,long a1,long a2){
 register long x10 asm("a0")=a0; register long x11 asm("a1")=a1; register long x12 asm("a2")=a2; register long x17 asm("a7")=n;
 asm volatile("ecall":"+r"(x10):"r"(x11),"r"(x12),"r"(x17):"memory"); return x10;}
extern void db16(unsigned char*,long), db32(unsigned char*,long), dbpoll(unsigned char*,long);
extern void jc32(void), jc64(void), jc2048(void), jchain(void), ras_garbage(void);
extern void ib32(uint64_t*); extern char ib32_start[];
extern long ras_test(long a,long par);
static inline uint64_t cyc(void){uint64_t v;asm volatile("csrr %0, cycle":"=r"(v)::"memory");return v;}
static unsigned char arr[64] __attribute__((aligned(64)));
static unsigned char zer[64] __attribute__((aligned(64)));
static unsigned char parr[4096+64] __attribute__((aligned(64)));
static uint64_t tabS[32] __attribute__((aligned(64))), tabO[32] __attribute__((aligned(64)));
static uint64_t seed=0x9876543;
static unsigned rnd(void){seed=seed*6364136223846793005ull+1442695040888963407ull;return seed>>33;}
static const char *names[]={"none","fencei_x1","fencei_x8","fencei_x64","fence_rw_x1","fence_rw_x64",
 "nop_x64","nop_x4096","getpid_x1","getpid_x16","sched_yield_x1","write0_x1","brk0_x1",
 "jchain64","pollute_dir4k","ras_garbage32","pollute_jc2048","snprintf","clock_gettime_sys","UNTRAINED","loop16_empty","getpid_x64","fencei_x1024","combo","nop_x16384"};
#define NACT 25
static char wbuf[256]; static volatile double dv=3.14159;
void do_action(long a){
 switch(a){
 case 0: break;
 case 1: asm volatile("fence.i":::"memory"); break;
 case 2: asm volatile(".rept 8\n fence.i\n .endr":::"memory"); break;
 case 3: asm volatile(".rept 64\n fence.i\n .endr":::"memory"); break;
 case 4: asm volatile("fence rw,rw":::"memory"); break;
 case 5: asm volatile(".rept 64\n fence rw,rw\n .endr":::"memory"); break;
 case 6: asm volatile(".option push\n.option norvc\n.rept 64\n nop\n .endr\n.option pop":::"memory"); break;
 case 7: asm volatile(".option push\n.option norvc\n.rept 4096\n nop\n .endr\n.option pop":::"memory"); break;
 case 8: sc(172,0,0,0); break;
 case 9: for(int i=0;i<16;i++) sc(172,0,0,0); break;
 case 10: sc(124,0,0,0); break;
 case 11: sc(64,1,(long)wbuf,0); break;
 case 12: sc(214,0,0,0); break;
 case 13: jchain(); break;
 case 14: dbpoll(parr,0); dbpoll(parr,1); break;
 case 15: ras_garbage(); break;
 case 16: jc2048(); break;
 case 17: snprintf(wbuf,sizeof wbuf,"%d %f %s %x",(int)a,dv,"abc",12345); break;
 case 18: { uint64_t ts[2]; sc(113,1,(long)ts,0); } break;
 case 19: break;
 case 20: for(volatile int i=0;i<16;i++); break;
 case 21: for(int i=0;i<64;i++) sc(172,0,0,0); break;
 case 22: asm volatile(".rept 1024\n fence.i\n .endr":::"memory"); break;
 case 23: asm volatile(".rept 64\n fence.i\n fence rw,rw\n .endr":::"memory"); for(int i=0;i<16;i++) sc(172,0,0,0); sc(124,0,0,0); sc(214,0,0,0); break;
 case 24: asm volatile(".option push\n.option norvc\n.rept 16384\n nop\n .endr\n.option pop":::"memory"); break;
 }
}
static double sum[NACT][2]; static uint64_t mn[NACT][2],mx[NACT][2]; static int cnt[NACT][2];
static void rec(int a,int o,uint64_t d){sum[a][o]+=d;cnt[a][o]++;if(d<mn[a][o])mn[a][o]=d;if(d>mx[a][o])mx[a][o]=d;}
static void newpat(void){for(int i=0;i<64;i++)arr[i]=rnd()&1;
 for(int i=0;i<32;i++){uint64_t s=(uint64_t)ib32_start+16*i; int b=rnd()&1; tabS[i]=s+12+4*b; tabO[i]=s+16-4*b;}}
int main(int argc,char**argv){
 const char*test=argv[1]; if(argc>5) seed=strtoull(argv[5],0,0); int R=atoi(argv[2]); int TRAIN=atoi(argv[3]);
 int acts[64],nact=0; for(char*p=strdup(argv[4]),*t=strtok(p,",");t;t=strtok(0,",")) acts[nact++]=atoi(t);
 for(int i=0;i<4096+64;i++)parr[i]=rnd()&1;
 for(int a=0;a<NACT;a++)for(int o=0;o<2;o++){mn[a][o]=~0ull;mx[a][o]=0;}
 newpat(); /* warm-up everything once */
 for(int r=0;r<R+1;r++) for(int ai=0;ai<nact;ai++){int a=acts[ai];
  for(int tm=0;tm<2;tm++){ newpat();
   for(int opp=0;opp<2;opp++){ uint64_t d=0,t0,t1; int tr=(a==19)?0:TRAIN;
    if(!strcmp(test,"d16")||!strcmp(test,"d32")||!strcmp(test,"z32")){
      void(*f)(unsigned char*,long)= test[1]=='1'?db16:db32; unsigned char*x= test[0]=='z'?zer:arr;
      for(int k=0;k<tr;k++) f(x,tm);
      do_action(a); t0=cyc(); f(x,tm^opp); t1=cyc(); d=t1-t0;
    } else if(!strcmp(test,"i32")){
      for(int k=0;k<tr;k++) ib32(tabS);
      do_action(a); t0=cyc(); ib32(opp?tabO:tabS); t1=cyc(); d=t1-t0;
    } else if(!strcmp(test,"j32")||!strcmp(test,"j64")){
      void(*f)(void)= test[1]=='3'?jc32:jc64;
      if(opp){ /* opp slot: evicted reference = pollute after training */ for(int k=0;k<tr;k++) f(); jc2048(); t0=cyc(); f(); t1=cyc(); d=t1-t0; }
      else { for(int k=0;k<tr;k++) f(); do_action(a); t0=cyc(); f(); t1=cyc(); d=t1-t0; }
    } else if(!strcmp(test,"ras")){
      for(int k=0;k<tr;k++) ras_test(0,tm);
      d=ras_test(a,tm^opp);
    }
    if(r==0) continue; /* first rep = warm-up, discarded */
    rec(a,opp,d);
   }}}
 printf("SUMMARY test=%s R=%d TRAIN=%d (warm-up rep discarded; n per cell=%d)\n",test,R,TRAIN,2*R);
 printf("%-18s %9s %6s %6s %9s %6s %6s %9s\n","action","same_mean","min","max","opp_mean","min","max","opp-same");
 for(int ai=0;ai<nact;ai++){int a=acts[ai]; if(!cnt[a][0])continue;
  double s=sum[a][0]/cnt[a][0],o=sum[a][1]/cnt[a][1];
  printf("%-18s %9.1f %6llu %6llu %9.1f %6llu %6llu %9.1f\n",names[a],s,(unsigned long long)mn[a][0],(unsigned long long)mx[a][0],o,(unsigned long long)mn[a][1],(unsigned long long)mx[a][1],o-s); cnt[a][0]=0;}
 return 0;}
