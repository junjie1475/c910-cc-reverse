#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>

long addchain(long n);
long cond_loop(const uint8_t *a, long n);
long ind_loop(const uint8_t *a, long n);
long ind_loop_h(const uint8_t *a, long n);
long ret_loop_R(const uint8_t *a, long n, long inner);
long ret_loop_J(const uint8_t *a, long n, long inner);
void chain_0(void);
#define D(n) void jchain_##n(void); void tchain_##n(void); void ntchain_##n(void);
D(16) D(64) D(256) D(512) D(1024) D(2048) D(4096) D(8192)

static inline uint64_t rdcyc(void){ uint64_t x; asm volatile("rdcycle %0":"=r"(x)::"memory"); return x; }
static inline uint64_t rdins(void){ uint64_t x; asm volatile("rdinstret %0":"=r"(x)::"memory"); return x; }
static double nsnow(void){ struct timespec t; clock_gettime(CLOCK_MONOTONIC,&t); return t.tv_sec*1e9+t.tv_nsec; }

static uint64_t rs = 88172645463325252ULL;
static uint64_t rnd(void){ rs ^= rs<<13; rs ^= rs>>7; rs ^= rs<<17; return rs; }

/* pattern: kind, k = number of values / period */
static void fill(uint8_t *a, long n, const char *kind, int k){
  if(!strcmp(kind,"const")) { for(long i=0;i<n;i++) a[i]=k; }
  else if(!strcmp(kind,"seq")) { for(long i=0;i<n;i++) a[i]=i%k; }         /* 0,1,..,k-1 repeating */
  else if(!strcmp(kind,"one_in")) { for(long i=0;i<n;i++) a[i]=(i%k)==0; } /* 1 then k-1 zeros */
  else if(!strcmp(kind,"rper")) { uint8_t p[4096]; for(int j=0;j<k;j++) p[j]=rnd()&1; for(long i=0;i<n;i++) a[i]=p[i%k]; } /* random bits, period k */
  else if(!strcmp(kind,"rand")) { for(long i=0;i<n;i++) a[i]=rnd()%k; }
}

typedef long (*lf)(const uint8_t*, long);
typedef long (*rf)(const uint8_t*, long, long);

static void meas_l(const char *tag, lf f, const uint8_t *a, long n){
  f(a,n); f(a,n);
  printf("%-28s", tag);
  for(int r=0;r<3;r++){ uint64_t c0=rdcyc(), i0=rdins(); f(a,n); uint64_t c1=rdcyc(), i1=rdins();
    printf(" cyc/it=%7.3f ins/it=%6.3f |", (double)(c1-c0)/n, (double)(i1-i0)/n); }
  printf("\n"); fflush(stdout);
}
static void meas_r(const char *tag, rf f, const uint8_t *a, long n, long inner){
  f(a,n,inner); f(a,n,inner);
  printf("%-28s", tag);
  for(int r=0;r<3;r++){ uint64_t c0=rdcyc(), i0=rdins(); f(a,n,inner); uint64_t c1=rdcyc(), i1=rdins();
    printf(" cyc/it=%8.3f ins/it=%8.3f |", (double)(c1-c0)/n, (double)(i1-i0)/n); }
  printf("\n"); fflush(stdout);
}

typedef void (*vf)(void);
static double run_chain(vf f, long R, uint64_t *ins){
  uint64_t c0=rdcyc(), i0=rdins();
  for(long r=0;r<R;r++) f();
  uint64_t c1=rdcyc(), i1=rdins();
  *ins = i1-i0; return (double)(c1-c0);
}
static void btb(int lo, int hi){
  struct { int n; vf j,t,nt; } tab[] = {
#define E(n) {n, jchain_##n, tchain_##n, ntchain_##n},
    E(16) E(64) E(256) E(512) E(1024) E(2048) E(4096) E(8192) };
  for(unsigned k=0;k<sizeof tab/sizeof tab[0];k++){
    int n=tab[k].n; if(n<lo||n>hi) continue;
    long R = 262144/n; if(R<16) R=16;
    uint64_t ins;
    vf fs[3]={tab[k].j,tab[k].t,tab[k].nt}; const char *nm[3]={"j(taken jal)","beqz-taken","bnez-nottaken"};
    for(int v=0;v<3;v++){
      run_chain(chain_0,R,&ins); double ov=1e18; for(int r=0;r<3;r++){ double c=run_chain(chain_0,R,&ins); if(c<ov) ov=c; }
      run_chain(fs[v],R,&ins);
      printf("N=%5d %-14s R=%5ld ovh/call=%.2f", n, nm[v], R, ov/R);
      for(int r=0;r<3;r++){ double c=run_chain(fs[v],R,&ins);
        printf(" | cyc/br=%.3f ins/br=%.3f", (c-ov)/((double)R*n), (double)ins/((double)R*n)); }
      printf("\n"); fflush(stdout);
    }
  }
}

int main(int argc, char **argv){
  const char *m = argc>1?argv[1]:"calib";
  static uint8_t a[65536];
  if(!strcmp(m,"calib")){
    for(int r=0;r<3;r++){
      long n = 5000*(r+1);
      uint64_t c0=rdcyc(), i0=rdins(); double t0=nsnow();
      addchain(n);
      uint64_t c1=rdcyc(), i1=rdins(); double t1=nsnow();
      printf("addchain n=%ld (adds=%ld): cycles=%lu instret=%lu ns=%.0f cyc/add=%.3f\n", n, n*64,
        (unsigned long)(c1-c0),(unsigned long)(i1-i0), t1-t0, (double)(c1-c0)/(n*64));
    }
    printf("clock res check: two successive clock_gettime deltas:");
    for(int r=0;r<3;r++){ double t0=nsnow(), t1=nsnow(); printf(" %.0f", t1-t0);} printf("\n");
  } else if(!strcmp(m,"cond")){
    long n=32768;
    struct { const char *k; int p; } P[] = {{"const",0},{"const",1},{"seq",2},{"one_in",4},{"rper",8},{"rper",16},{"rper",32},{"rper",64},{"rper",128},{"rper",256},{"rper",1024},{"rand",2}};
    for(unsigned i=0;i<sizeof P/sizeof P[0];i++){ char t[64]; fill(a,n,P[i].k,P[i].p); snprintf(t,64,"cond %s/%d",P[i].k,P[i].p); meas_l(t,cond_loop,a,n); }
  } else if(!strcmp(m,"ind")){
    long n=16384;
    struct { const char *k; int p; } P[] = {{"const",0},{"const",3},{"seq",2},{"seq",4},{"seq",8},{"rand",2},{"rand",4},{"rand",8}};
    for(int h=0;h<2;h++) for(unsigned i=0;i<sizeof P/sizeof P[0];i++){ char t[64]; fill(a,n,P[i].k,P[i].p); snprintf(t,64,"ind%s %s/%d",h?"_h":"",P[i].k,P[i].p); meas_l(t,h?ind_loop_h:ind_loop,a,n); }
  } else if(!strcmp(m,"ret")){
    struct { const char *k; int p; } P[] = {{"const",0},{"seq",2},{"rand",2}};
    for(int L=0;L<2;L++) for(unsigned i=0;i<3;i++) for(int v=0;v<2;v++){
      long n = L? 1024 : 16384; long inner = L? 300 : 0;
      char t[64]; fill(a,n,P[i].k,P[i].p); snprintf(t,64,"ret%c inner=%ld %s/%d", v?'J':'R', inner, P[i].k,P[i].p);
      meas_r(t, v?ret_loop_J:ret_loop_R, a, n, inner);
    }
  } else if(!strcmp(m,"btb1")) btb(1,1024);
  else if(!strcmp(m,"btb2")) btb(2048,8192);
  return 0;
}
