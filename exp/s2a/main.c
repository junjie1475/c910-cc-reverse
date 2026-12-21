#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <unistd.h>
static inline long sc(long n,long a0,long a1,long a2){
 register long x10 asm("a0")=a0; register long x11 asm("a1")=a1; register long x12 asm("a2")=a2; register long x17 asm("a7")=n;
 asm volatile("ecall":"+r"(x10):"r"(x11),"r"(x12),"r"(x17):"memory"); return x10;}
extern long dir_small(unsigned char*, long);
extern long dir_mid(unsigned char*, long);
extern long dir_poll(unsigned char*, long);
extern void ind_block(uint64_t*, long);
extern char ind_start[];
extern void jchain(void);
extern long ras_test(long a, long par);
extern void ras_garbage(void);

static unsigned char arr[2048] __attribute__((aligned(64)));
static unsigned char parr[8192+64] __attribute__((aligned(64)));
static uint64_t itab[128*2] __attribute__((aligned(64)));
static uint64_t seed=0x1234567;
static unsigned rnd(void){seed=seed*6364136223846793005ull+1442695040888963407ull;return seed>>33;}
static inline uint64_t cyc(void){uint64_t v;asm volatile("csrr %0, cycle":"=r"(v)::"memory");return v;}

static const char *names[]={"none","fencei_x1","fencei_x8","fencei_x64","fence_rw_x1","fence_rw_x64",
 "nop_x64","nop_x4096","getpid_x1","getpid_x16","sched_yield_x1","write0_x1","brk0_x1",
 "jchain64","pollute_dir16k","ras_garbage32","flush_icache_sys"};
#define NACT 17
static char wbuf[4];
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
 case 14: dir_poll(parr,0); dir_poll(parr,1); dir_poll(parr,0); break;
 case 15: ras_garbage(); break;
 case 16: sc(259,0,0,0); break; /* riscv_flush_icache */
 }
}
static int acts[64]; static int nact=0;
int main(int argc,char**argv){
 int R=atoi(argv[1]); int TRAIN=atoi(argv[2]); const char*which=argv[3]; const char*al=argv[4];
 for(char*p=strdup(al),*t=strtok(p,",");t;t=strtok(0,",")) acts[nact++]=atoi(t);
 for(int i=0;i<2048;i++) arr[i]=rnd()&1;
 for(int i=0;i<8192+64;i++) parr[i]=rnd()&1;
 for(int i=0;i<128;i++){ uint64_t s=(uint64_t)ind_start+16*i; itab[2*i]=s+12; itab[2*i+1]=s+16; }
 int nd=0;for(int i=0;i<1024;i++)nd+=arr[i]; printf("ones in first 1024: %d\n",nd);
 long (*blk)(unsigned char*,long) = !strcmp(which,"small")?dir_small:dir_mid;
 int dotest_dir = strcmp(which,"ind")&&strcmp(which,"ras");
 /* process-cold reference: first ever pass */
 if(dotest_dir){ for(int k=0;k<4;k++){uint64_t t0=cyc(); blk(arr,0); uint64_t t1=cyc(); printf("COLDPASS %d cyc=%llu\n",k,(unsigned long long)(t1-t0));} }
 else if(!strcmp(which,"ind")){ for(int k=0;k<4;k++){uint64_t t0=cyc(); ind_block(itab,0); uint64_t t1=cyc(); printf("COLDPASS %d cyc=%llu\n",k,(unsigned long long)(t1-t0));} }
 static double sum[NACT][2]; static uint64_t mn[NACT][2], mx[NACT][2]; static int cnt[NACT][2];
 for(int a=0;a<NACT;a++)for(int s=0;s<2;s++){mn[a][s]=~0ull;mx[a][s]=0;}
 for(int r=0;r<R;r++) for(int ai=0;ai<nact;ai++){int a=acts[ai];
  for(int tm=0;tm<2;tm++) for(int opp=0;opp<2;opp++){
   uint64_t d;
   if(!strcmp(which,"ras")){
     /* parity: train chain with parity tm (several times), then measure with parity tm^opp */
     for(int k=0;k<TRAIN;k++) ras_test(0,tm);
     d=ras_test(a,tm^opp);
   } else if(!strcmp(which,"ind")){
     for(int k=0;k<TRAIN;k++) ind_block(itab,tm*8);
     do_action(a);
     uint64_t t0=cyc(); ind_block(itab,(tm^opp)*8); uint64_t t1=cyc(); d=t1-t0;
   } else {
     for(int k=0;k<TRAIN;k++) blk(arr,tm);
     do_action(a);
     uint64_t t0=cyc(); blk(arr,tm^opp); uint64_t t1=cyc(); d=t1-t0;
   }
   if(r==0) printf("RAW r%d %-16s tm=%d %s %llu\n",r,names[a],tm,opp?"opp ":"same",(unsigned long long)d);
   sum[a][opp]+=d;cnt[a][opp]++; if(d<mn[a][opp])mn[a][opp]=d; if(d>mx[a][opp])mx[a][opp]=d;
  }}
 printf("SUMMARY test=%s R=%d TRAIN=%d\n%-18s %10s %8s %8s %10s %8s %8s %10s\n",which,R,TRAIN,"action","same_mean","min","max","opp_mean","min","max","opp-same");
 for(int ai=0;ai<nact;ai++){int a=acts[ai]; if(!cnt[a][0])continue;
  double s=sum[a][0]/cnt[a][0], o=sum[a][1]/cnt[a][1];
  printf("%-18s %10.1f %8llu %8llu %10.1f %8llu %8llu %10.1f\n",names[a],s,(unsigned long long)mn[a][0],(unsigned long long)mx[a][0],o,(unsigned long long)mn[a][1],(unsigned long long)mx[a][1],o-s);
  cnt[a][0]=0;}
 return 0;}
