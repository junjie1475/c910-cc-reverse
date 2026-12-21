#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <unistd.h>
#include <pthread.h>

static inline uint64_t T(void){ uint64_t x; asm volatile("rdcycle %0":"=r"(x)::"memory"); return x; }
#define FENCE() asm volatile("fence rw,rw":::"memory")
static inline void cflush(void*p){asm volatile(".insn i 0x0F, 2, x0, %0, 2"::"r"(p):"memory");}
static inline void cclean(void*p){asm volatile(".insn i 0x0F, 2, x0, %0, 1"::"r"(p):"memory");}
static inline void cinval(void*p){asm volatile(".insn i 0x0F, 2, x0, %0, 0"::"r"(p):"memory");}
static inline void czero(void*p){asm volatile(".insn i 0x0F, 2, x0, %0, 4"::"r"(p):"memory");}
static inline void pref_r(void*p){asm volatile("ori x0, %0, 1"::"r"(p):"memory");}
static inline void pref_w(void*p){asm volatile("ori x0, %0, 3"::"r"(p):"memory");}
static volatile uint64_t sink;
static int cmpu(const void*a,const void*b){uint64_t x=*(uint64_t*)a,y=*(uint64_t*)b;return x<y?-1:x>y;}
static uint64_t med(uint64_t*v,int n){qsort(v,n,8,cmpu);return v[n/2];}
static void stats(const char*name,uint64_t*v,int n){
  qsort(v,n,8,cmpu);
  printf("%-34s n=%d min=%llu p10=%llu med=%llu p90=%llu max=%llu\n",name,n,
   (unsigned long long)v[0],(unsigned long long)v[n/10],(unsigned long long)v[n/2],(unsigned long long)v[n*9/10],(unsigned long long)v[n-1]);
}
static inline uint64_t time_load(volatile char*p){
  uint64_t t0,t1; char v; FENCE(); t0=T(); FENCE(); v=*p; FENCE(); t1=T(); FENCE(); sink+=v; return t1-t0;
}
static void spin(int n){ for(volatile int i=0;i<n;i++); }

/* ---------- A: latency vs eviction size ---------- */
static void lat(void){
  size_t MAXE=32u<<20; char *ev=malloc(MAXE); memset(ev,3,MAXE);
  char *buf; posix_memalign((void**)&buf,4096,1<<16); memset(buf,1,1<<16);
  volatile char *tgt=buf+8192; volatile char *tlbw=buf+8192+2048;
  size_t sizes[]={0,8<<10,16<<10,24<<10,32<<10,48<<10,64<<10,96<<10,128<<10,256<<10,512<<10,1<<20,2<<20,4<<20,8<<20,16<<20,32<<20};
  for(unsigned k=0;k<sizeof sizes/sizeof*sizes;k++){
    size_t S=sizes[k]; int N = S>=(4u<<20)?5:15; uint64_t v[16];
    for(int t=0;t<N;t++){
      (void)*tgt; FENCE();
      for(int r=0;r<2;r++){uint64_t s=0; for(size_t i=0;i<S;i+=64) s+=ev[i]; sink+=s;}
      (void)*tlbw; FENCE(); v[t]=time_load(tgt);
    }
    char nm[64]; snprintf(nm,64,"evict %zuKB (tlb-warm)",S>>10); stats(nm,v,N);
  }
  uint64_t v[50];
  for(int t=0;t<50;t++){ (void)*tgt; FENCE(); cflush((void*)tgt); FENCE(); (void)*tlbw; FENCE(); v[t]=time_load(tgt);} stats("cbo.flush (tlb-warm)",v,50);
  for(int t=0;t<50;t++){ (void)*tgt; FENCE(); cflush((void*)tgt); FENCE(); spin(2000); (void)*tlbw; FENCE(); v[t]=time_load(tgt);} stats("cbo.flush+spin2000 (tlb-warm)",v,50);
  for(int t=0;t<50;t++){ *(volatile char*)tgt=1; FENCE(); cflush((void*)tgt); FENCE(); (void)*tlbw; FENCE(); v[t]=time_load(tgt);} stats("dirty+cbo.flush (tlb-warm)",v,50);
  for(int t=0;t<50;t++){ (void)*tgt; FENCE(); cinval((void*)tgt); FENCE(); (void)*tlbw; FENCE(); v[t]=time_load(tgt);} stats("clean line cbo.inval (tlb-warm)",v,50);
  for(int t=0;t<50;t++){ *(volatile char*)tgt=1; FENCE(); cclean((void*)tgt); FENCE(); (void)*tlbw; FENCE(); v[t]=time_load(tgt);} stats("dirty+cbo.clean (tlb-warm)",v,50);
  /* prefetch hints */
  for(int t=0;t<50;t++){ cflush((void*)tgt); FENCE(); pref_r((void*)tgt); spin(2000); (void)*tlbw; FENCE(); v[t]=time_load(tgt);} stats("flush,prefetch.r,spin2000",v,50);
  for(int t=0;t<50;t++){ cflush((void*)tgt); FENCE(); pref_w((void*)tgt); spin(2000); (void)*tlbw; FENCE(); v[t]=time_load(tgt);} stats("flush,prefetch.w,spin2000",v,50);
  for(int t=0;t<50;t++){ cflush((void*)tgt); FENCE(); spin(2000); (void)*tlbw; FENCE(); v[t]=time_load(tgt);} stats("flush,(no prefetch),spin2000",v,50);
}

/* ---------- B: semantics ---------- */
static void sem(void){
  char *buf; posix_memalign((void**)&buf,4096,1<<16); memset(buf,0x11,1<<16);
  for(int i=0;i<(1<<16);i+=64) cflush(buf+i); FENCE(); /* memory now holds 0x11 */
  struct {const char*n;int op;} tests[]={{"dirty, inval",0},{"dirty, clean, inval",1},{"dirty, flush, inval",2},{"dirty, nothing",3},{"dirty, zero(other blk), inval",4},{"dirty, fence.i, inval",5}};
  for(unsigned k=0;k<6;k++){
    char *p=buf+4096*(k+1);
    (void)*(volatile char*)p; p[0]=0x22; p[63]=0x22; p[64]=0x22; FENCE();
    switch(tests[k].op){case 0: cinval(p);break; case 1: cclean(p);FENCE();cinval(p);break; case 2: cflush(p);FENCE();cinval(p);break;
      case 3: break; case 4: czero(p+128);FENCE();cinval(p);break; case 5: asm volatile("fence.i":::"memory"); cinval(p); break;}
    FENCE();
    printf("%-30s p[0]=%02x p[63]=%02x p[64](next blk)=%02x  (0x22=kept, 0x11=old memory)\n",tests[k].n,(unsigned char)p[0],(unsigned char)p[63],(unsigned char)p[64]);
  }
  /* cbo.zero: does it allocate in cache? time a load after cbo.zero on flushed line */
  char *z=buf+32768; uint64_t v[30];
  for(int t=0;t<30;t++){ cflush(z); FENCE(); czero(z); FENCE(); (void)*(volatile char*)(z+2048); FENCE(); v[t]=time_load(z);} stats("flush,cbo.zero,reload",v,30);
}

/* ---------- C: timing of the maintenance ops themselves (Flush+Flush) ---------- */
static uint64_t time_op(int op, void*p){ uint64_t t0,t1; FENCE(); t0=T(); FENCE();
  switch(op){case 0: cflush(p);break; case 1: cclean(p);break; case 2: cinval(p);break; case 3: czero(p);break;}
  FENCE(); t1=T(); FENCE(); return t1-t0; }
static void ff(void){
  char *buf; posix_memalign((void**)&buf,4096,1<<16); memset(buf,1,1<<16);
  char *p=buf+8192; volatile char *w=buf+8192+2048; uint64_t a[100],b[100],c[100];
  const char *nm[]={"cbo.flush","cbo.clean","cbo.inval","cbo.zero"};
  for(int op=0;op<4;op++){
    for(int t=0;t<100;t++){
      (void)*(volatile char*)p; (void)*w; FENCE(); a[t]=time_op(op,p);              /* cached clean */
      *(volatile char*)p=1; (void)*w; FENCE(); b[t]=time_op(op,p);                  /* cached dirty */
      cflush(p); FENCE(); spin(500); (void)*w; FENCE(); c[t]=time_op(op,p);         /* not cached */
    }
    char s[64];
    snprintf(s,64,"%s on cached-clean",nm[op]); stats(s,a,100);
    snprintf(s,64,"%s on cached-dirty",nm[op]); stats(s,b,100);
    snprintf(s,64,"%s on uncached",nm[op]); stats(s,c,100);
  }
  for(int t=0;t<100;t++){ FENCE(); uint64_t t0=T(); FENCE(); FENCE(); a[t]=T()-t0; } stats("empty (timer overhead)",a,100);
}

/* ---------- D: L1 geometry, Prime+Probe, minimal Evict+Reload ---------- */
static char *big;
static uint64_t chase_cpl(size_t S,int N,int off){ /* cycles per load, cyclic chase of N lines stride S */
  for(int i=0;i<N;i++) *(char**)(big+off+(size_t)i*S)=big+off+(size_t)((i+1)%N)*S;
  int reps = 4000/N; if(reps<40)reps=40;
  char *q=big+off; for(int i=0;i<N*4;i++) q=*(char**)q;
  FENCE(); uint64_t t0=T(); for(int i=0;i<N*reps;i++) q=*(char**)q; sink+=(uint64_t)q; FENCE();
  return (T()-t0)*100/(uint64_t)(N*reps);
}
static void geom(int argc,char**argv){
  big=malloc((32u<<20)+8192); big=(char*)(((uintptr_t)big+4095)&~4095ul); memset(big,0,32u<<20);
  int Ns[]={1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,20,24,28,32,40,48,64};
  for(int a=2;a<argc;a++){
    size_t S=strtoul(argv[a],0,0); printf("stride %zu: cycles/load*100:",S);
    for(unsigned k=0;k<sizeof Ns/sizeof*Ns;k++){ if((size_t)Ns[k]*S>(32u<<20)) break; printf(" N%d=%llu",Ns[k],(unsigned long long)chase_cpl(S,Ns[k],0)); }
    printf("\n");
  }
}
static void pp(int W, size_t S){
  big=malloc((8u<<20)+8192); big=(char*)(((uintptr_t)big+4095)&~4095ul); memset(big,0,8u<<20);
  /* prime set at page offset 0x400; victim line at offset 0x400 (same set) or 0x800 (diff set) in another page */
  int off=0x400; char *vic_same=big+(4u<<20)+off, *vic_diff=big+(4u<<20)+0x800;
  for(int i=0;i<W;i++) *(char**)(big+off+(size_t)i*S)=big+off+(size_t)((i+1)%W)*S;
  for(int i=0;i<W;i++) *(char**)(big+0xc00+(size_t)i*S)=big+0xc00+(size_t)((i+1)%W)*S;
  int NT=200; uint64_t *rs=malloc(8*NT),*rd=malloc(8*NT),*rn=malloc(8*NT);
  for(int c=0;c<3;c++) for(int t=0;t<NT;t++){
    char *q=big+off; for(int i=0;i<W*3;i++) q=*(char**)q; sink+=(uint64_t)q; FENCE();          /* prime */
    if(c==0) (void)*(volatile char*)vic_same; else if(c==1) (void)*(volatile char*)vic_diff;     /* victim */
    FENCE(); uint64_t t0=T(); q=big+off; for(int i=0;i<W;i++) q=*(char**)q; sink+=(uint64_t)q; FENCE(); uint64_t d=T()-t0;  /* probe */
    (c==0?rs:c==1?rd:rn)[t]=d;
  }
  printf("Prime+Probe W=%d stride=%zu\n",W,S);
  stats("probe after victim same-set",rs,NT); stats("probe after victim diff-set",rd,NT); stats("probe after no victim",rn,NT);
  /* minimal Evict+Reload: evict target (offset off, other page) with W congruent lines */
  uint64_t e[200],n[200]; volatile char *tg=vic_same;
  for(int t=0;t<200;t++){ (void)*tg; FENCE(); char*q=big+off; for(int i=0;i<W*2;i++) q=*(char**)q; sink+=(uint64_t)q; FENCE(); e[t]=time_load(tg);
                          (void)*tg; FENCE(); q=big+0xc00; for(int i=0;i<W*2;i++) q=*(char**)q; sink+=(uint64_t)q; FENCE(); n[t]=time_load(tg);}
  stats("E+R: reload after W congruent",e,200); stats("E+R: reload after W non-congruent",n,200);
}

/* ---------- E: cross-thread Flush+Reload ---------- */
static volatile int round_go=-1, round_done=-1; static volatile char *shared; static uint64_t secret=0xA5C3F00F12345678ull;
static void *victim(void*a){ (void)a;
  for(int r=0;r<512;r++){ while(round_go!=r); if((secret>>(r&63))&1) (void)*shared; FENCE(); round_done=r; }
  return 0; }
static void xt(void){
  printf("nprocs_onln=%ld nprocs_conf=%ld\n",sysconf(_SC_NPROCESSORS_ONLN),sysconf(_SC_NPROCESSORS_CONF));
  char *buf; posix_memalign((void**)&buf,4096,1<<16); memset(buf,1,1<<16); shared=buf+8192;
  pthread_t th; int rc=pthread_create(&th,0,victim,0); printf("pthread_create rc=%d\n",rc); if(rc) return;
  uint64_t lat[512]; int errs=0; uint64_t h1[256],h0[256]; int n1=0,n0=0;
  for(int r=0;r<512;r++){ cflush((void*)shared); FENCE(); round_go=r; while(round_done!=r); FENCE(); (void)*(volatile char*)(buf+8192+2048); lat[r]=time_load(shared);
    int b=(secret>>(r&63))&1; if(b) h1[n1++]=lat[r]; else h0[n0++]=lat[r]; }
  pthread_join(th,0);
  printf("first 16 rounds latency:"); for(int r=0;r<16;r++) printf(" %llu",(unsigned long long)lat[r]); printf("\n");
  stats("xthread reload, victim touched",h1,n1); stats("xthread reload, victim idle",h0,n0);
  uint64_t thr=(h1[n1/2]+h0[n0/2])/2; uint64_t rec=0;
  for(int r=0;r<64;r++) if(lat[r]<thr) rec|=1ull<<r;
  for(int r=0;r<512;r++){int b=(secret>>(r&63))&1; if((lat[r]<thr)!=b) errs++;}
  printf("threshold=%llu recovered=0x%016llx secret=0x%016llx bit errors=%d/512\n",(unsigned long long)thr,(unsigned long long)rec,(unsigned long long)secret,errs);
}

int main(int argc,char**argv){
  setvbuf(stdout,NULL,_IONBF,0);
  const char*m=argv[1];
  if(!strcmp(m,"lat")) lat(); else if(!strcmp(m,"sem")) sem(); else if(!strcmp(m,"ff")) ff();
  else if(!strcmp(m,"geom")) geom(argc,argv); else if(!strcmp(m,"pp")) pp(atoi(argv[2]),strtoul(argv[3],0,0)); else if(!strcmp(m,"xt")) xt();
  return 0;
}
