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
static inline void cclean(const void*p){asm volatile(".insn i 0x0F, 2, x0, %0, 1"::"r"(p):"memory");}
static inline void cinval(const void*p){asm volatile(".insn i 0x0F, 2, x0, %0, 0"::"r"(p):"memory");}
static inline void czero(const void*p){asm volatile(".insn i 0x0F, 2, x0, %0, 4"::"r"(p):"memory");}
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
static void waitc(uint64_t n){ uint64_t t=T(); while(T()-t<n); }

/* 1: flushed-reload latency vs delay & context */
static void delay(void){
  char *buf; if(posix_memalign((void**)&buf,4096,1<<22)) return; memset(buf,1,1<<22);
  volatile char *tgt=buf+8192, *tlbw=buf+8192+2048; char *far=buf+(2<<20)+512; /* other DRAM region */
  uint64_t ds[]={0,20,50,100,200,500,1000,3000,10000}; uint64_t v[40];
  const char *cn[]={"A clean,flush","B dirty,flush","C clean,flush,far-miss","D flushed-uncached,reflush","E clean,inval"};
  for(int c=0;c<5;c++) for(unsigned k=0;k<9;k++){
    for(int t=0;t<40;t++){
      if(c==1) *tgt=1; else (void)*tgt; FENCE();
      if(c==3){ cflush((void*)tgt); FENCE(); waitc(3000); }
      if(c==4) cinval((void*)tgt); else cflush((void*)tgt); FENCE();
      waitc(ds[k]);
      if(c==2){ cflush(far); FENCE(); waitc(3000); (void)*(volatile char*)far; FENCE(); }
      (void)*tlbw; FENCE(); v[t]=time_load(tgt);
    }
    char nm[80]; snprintf(nm,80,"%s, wait %llu",cn[c],(unsigned long long)ds[k]); stats(nm,v,40);
  }
}

/* 2: Prime+Probe with proper congruence */
static void pp(int W,size_t S,int vic_off){
  char *big=malloc((8u<<20)+8192); big=(char*)(((uintptr_t)big+65535)&~65535ul); memset(big,0,(6u<<20));
  int off=0x400; char *vs=big+(4u<<20)+off, *vd=big+(4u<<20)+vic_off;
  for(int i=0;i<W;i++) *(char**)(big+off+(size_t)i*S)=big+off+(size_t)((i+1)%W)*S;
  int NT=300; uint64_t *r[3]; for(int c=0;c<3;c++) r[c]=malloc(8*NT);
  for(int t=0;t<NT;t++) for(int c=0;c<3;c++){
    char *q=big+off; for(int i=0;i<W*3;i++) q=*(char**)q; sink+=(uint64_t)q; FENCE();
    if(c==0) (void)*(volatile char*)vs; else if(c==1) (void)*(volatile char*)vd;
    FENCE(); uint64_t t0=T(); q=big+off; for(int i=0;i<W;i++) q=*(char**)q; sink+=(uint64_t)q; FENCE(); r[c][t]=T()-t0;
  }
  printf("Prime+Probe W=%d stride=%zu (prime off 0x400, diff-set victim off 0x%x)\n",W,S,vic_off);
  stats("probe | victim same set",r[0],NT); stats("probe | victim other set",r[1],NT); stats("probe | no victim",r[2],NT);
  /* simple decision accuracy: threshold midway between medians of same and none */
  uint64_t a=r[0][NT/2],b=r[2][NT/2],th=(a+b)/2; int err=0;
  for(int t=0;t<NT;t++){ if(!(r[0][t]>th)) err++; if(r[2][t]>th) err++; if(r[1][t]>th) err++; }
  printf("threshold %llu: misclassified %d/%d\n",(unsigned long long)th,err,3*NT);
}

/* 3: cross-thread Flush+Reload */
static volatile int round_go=-1, round_done=-1; static volatile char *shared; static uint64_t secret=0xA5C3F00F12345678ull;
static int NR=2048, WARM=64, MODE=0;
static int bit_of(int r){ return r<WARM ? 1 : (MODE==1?0:(int)((secret>>(r&63))&1)); }
static void *victim(void*a){ (void)a; for(int r=0;r<NR;r++){ while(round_go!=r); if(bit_of(r)) (void)*shared; FENCE(); round_done=r; } return 0; }
static void xt(int mode){
  MODE=mode;
  printf("nprocs_onln=%ld mode=%s\n",sysconf(_SC_NPROCESSORS_ONLN),mode?"victim never touches after warmup":"secret-dependent");
  char *buf; if(posix_memalign((void**)&buf,4096,1<<16)) return; memset(buf,1,1<<16); shared=buf+8192;
  pthread_t th; if(pthread_create(&th,0,victim,0)){printf("pthread_create failed\n");return;}
  uint64_t *lat=malloc(8*NR); uint64_t *h1=malloc(8*NR),*h0=malloc(8*NR); int n1=0,n0=0;
  for(int r=0;r<NR;r++){ cflush((void*)shared); FENCE(); round_go=r; while(round_done!=r); FENCE(); (void)*(volatile char*)(buf+8192+2048); lat[r]=time_load(shared);
    if(r>=WARM){ if(bit_of(r)) h1[n1++]=lat[r]; else h0[n0++]=lat[r]; } }
  pthread_join(th,0);
  printf("warm-up rounds (victim always touches) latencies r0..r39:"); for(int r=0;r<40;r++) printf(" %llu",(unsigned long long)lat[r]); printf("\n");
  if(n1) stats("xthread reload | victim touched",h1,n1);
  if(n0) stats("xthread reload | victim idle",h0,n0);
  int errs=0; for(int r=WARM;r<NR;r++) if((lat[r]<60)!=bit_of(r)) errs++;
  printf("threshold 60: bit errors %d/%d (after warm-up)\n",errs,NR-WARM);
}

/* 4: CMOs on read-only / code memory */
static const char rodata_arr[8192] __attribute__((aligned(4096))) = {7};
static int victim_fn(int x){ return x*3+1; }
static void ro(const char*what){
  const char *p = !strcmp(what,"text") ? (const char*)(uintptr_t)victim_fn : rodata_arr+4096;
  const char *opn=getenv("OP"); printf("target %s op %s addr %p\n",what,opn,p);
  int op=atoi(opn);
  uint64_t h[50],m[50];
  for(int t=0;t<50;t++){
    (void)*(volatile const char*)p; FENCE(); h[t]=time_load(p);
    switch(op){case 0: cflush(p);break; case 1: cclean(p);break; case 2: cinval(p);break; case 3: czero(p);break; case 4: *(volatile char*)p=5; break;}
    FENCE(); m[t]=time_load(p);
  }
  printf("executed OK, value now %d\n",*(volatile const char*)p);
  stats("reload before op",h,50); stats("reload after op",m,50);
  if(!strcmp(what,"text")) printf("victim_fn(4)=%d\n",victim_fn(sink&0?0:4));
}

int main(int argc,char**argv){
  setvbuf(stdout,NULL,_IONBF,0);
  const char*m=argv[1];
  if(!strcmp(m,"delay")) delay();
  else if(!strcmp(m,"pp")) pp(atoi(argv[2]),strtoul(argv[3],0,0),(int)strtol(argv[4],0,0));
  else if(!strcmp(m,"xt")) xt(atoi(argv[2]));
  else if(!strcmp(m,"ro")) { setenv("OP",argv[3],1); ro(argv[2]); }
  return 0;
}
