#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#define K 240
#define NL 16
extern void e1_run(long D, uint64_t *ts);
extern void rec0(long), rec1(long), rec2(long);
extern char rec1_epi[], rec2_epi[], lad0[], lad1[], lad2[], u_exit[];
extern void u_run(void (*fill)(long), long F, void *entry, void *frames, uint64_t *res);

static uint64_t ts[K+2];
static double acc[K+2];

static void e1(long D, int iters, int warm) {
  memset(acc,0,sizeof acc);
  double tot=0, call=0;
  for (int it=0; it<warm+iters; it++) {
    e1_run(D, ts);
    if (it<warm) continue;
    for (long i=0;i<D;i++) acc[i]+= (double)(ts[i]-ts[i+1]);
    tot += (double)(ts[0]-ts[K+1]);
    call += (double)(ts[D]-ts[K+1]);
  }
  printf("E1 D=%ld total=%.1f callphase=%.1f retphase=%.1f | per-return cost, innermost(ret from f_D) first:",
         D, tot/iters, call/iters, (tot-call)/iters);
  for (long i=D-1;i>=0;i--) printf(" %.0f", acc[i]/iters);
  printf("\n");
}

static uint64_t frames[512] __attribute__((aligned(16)));
static uint64_t lcg=12345;
static unsigned rnd(void){ lcg = lcg*6364136223846793005ULL+1442695040888963407ULL; return (unsigned)(lcg>>33); }
#define BLK(base,i) ((char*)(base)+12*(i))
#define SETRA(j,v) (frames[2*(j)+1]=(uint64_t)(v))

/* variant: returns entry; fills frames for m rets */
static void *setup(int v, int m) {
  switch (v) {
  case 0: case 1: /* via rec1_epi, targets X */
    for (int j=0;j<m-1;j++) SETRA(j, rec1_epi);
    SETRA(m-1, u_exit); return rec1_epi;
  case 2: /* ladder fallthrough */
    for (int j=0;j<m-1;j++) SETRA(j, BLK(lad0,j+1));
    SETRA(m-1, u_exit); return BLK(lad0,0);
  case 3: { /* ladder permuted stride 5 */
    for (int j=0;j<m-1;j++) SETRA(j, BLK(lad1,((j+1)*5)%NL));
    SETRA(m-1, u_exit); return BLK(lad1,0); }
  case 4: { /* random */
    int cur = rnd()%NL; void *e = BLK(lad2,cur);
    for (int j=0;j<m-1;j++) { cur=rnd()%NL; SETRA(j, BLK(lad2,cur)); }
    SETRA(m-1, u_exit); return e; }
  }
  return 0;
}
static const char *vname[]={"A:unwind-via-X","B:unwind-via-X","C:ladder-fallthru","D:ladder-perm","E:ladder-random"};

static void ufill(int v, void (*fill)(long), const char *fname, long F, int m, int iters, int warm) {
  uint64_t res[2]; double s=0; uint64_t mn=~0ULL, mx=0;
  for (int it=0; it<warm+iters; it++) {
    void *e = setup(v,m);
    u_run(fill, F, e, frames, res);
    if (it<warm) continue;
    uint64_t d=res[1]-res[0]; s+=d; if(d<mn)mn=d; if(d>mx)mx=d;
  }
  printf("U %-18s fill=%s F=%ld m=%d avg=%.1f min=%lu max=%lu per-ret=%.2f\n", vname[v], fname, F, m, s/iters, mn, mx, s/iters/m);
}


extern void p_run(void (*fn)(long), long D, uint64_t *res);
extern void u_run2(void (*fill)(long), long F, void *entry1, void *frames, uint64_t *res, void *entry2);
extern char u_mid[], u_exit2[];
#define GDECL(P) extern void g##P##_0(long);
GDECL(1) GDECL(2) GDECL(4) GDECL(7) GDECL(8) GDECL(9) GDECL(16)
extern char g8_0_ret[],g8_1_ret[],g8_2_ret[],g8_3_ret[],g8_4_ret[],g8_5_ret[],g8_6_ret[],g8_7_ret[];
static char *g8r[8]={g8_0_ret,g8_1_ret,g8_2_ret,g8_3_ret,g8_4_ret,g8_5_ret,g8_6_ret,g8_7_ret};

static void periodic(int P, void (*fn)(long), long D) {
  uint64_t res[2]; double s=0; int iters=150, warm=20;
  for (int it=0;it<warm+iters;it++){ p_run(fn,D,res); if(it>=warm) s+=res[1]-res[0]; }
  printf("P period=%2d D=%3ld total=%.1f per-level=%.2f\n",P,D,s/iters,s/iters/D);
}

/* stale-order test: fill with g8 chain depth Df, then m unmatched rets through g8 epilogues */
static void order(int shift, long Df, int m) {
  int a[64];
  for (int k=1;k<=m;k++){ /* latest push j<=Df with j == 1-k mod 8 ; RA(j)=g8_{(j-2)%8} */
    long j=Df; while (((j-(1-k))%8+8)%8) j--; a[k]=(int)(((j-2)%8+8)%8); }
  uint64_t res[3]; double s=0; uint64_t mn=~0ULL,mx=0; int iters=200,warm=20;
  for (int it=0;it<warm+iters;it++){
    for (int k=1;k<=m-1;k++) SETRA(k-1, g8r[(a[k]+shift)%8]);
    SETRA(m-1, u_exit2);
    void *entry = g8r[(a[1]+shift+1)%8];
    u_run2(g8_0, Df, entry, frames, res, 0);
    if(it<warm) continue; uint64_t d=res[2]-res[0]; s+=d; if(d<mn)mn=d; if(d>mx)mx=d;
  }
  printf("O shift=%d Df=%ld m=%d (model targets g8_%d,g8_%d,g8_%d..) avg=%.1f min=%lu max=%lu per-ret=%.2f\n",
    shift,Df,m,a[1],a[2],a[3],s/iters,mn,mx,s/iters/m);
}

/* strict-empty test: fill F with fillfn; W neutral unmatched rets via neutral epilogue; then m test rets (variant v) */
static void strict(int v, void (*fill)(long), const char *fn, long F, char *neut, const char *nn, int W, int m) {
  uint64_t res[3]; double s=0; uint64_t mn=~0ULL,mx=0; int iters=200,warm=20;
  for (int it=0;it<warm+iters;it++){
    int j=0; void *e1;
    if (W>0){ for (;j<W-1;j++) SETRA(j, neut); SETRA(j, u_mid); j++; e1=neut; } else e1=u_mid;
    void *e2;
    switch(v){
      case 0: for(int k=0;k<m-1;k++) SETRA(j+k, rec1_epi); e2=rec1_epi; break;
      case 1: for(int k=0;k<m-1;k++) SETRA(j+k, rec2_epi); e2=rec2_epi; break;
      case 2: for(int k=0;k<m-1;k++) SETRA(j+k, BLK(lad0,k+1)); e2=BLK(lad0,0); break;
      default: for(int k=0;k<m-1;k++) SETRA(j+k, BLK(lad1,((k+1)*5)%NL)); e2=BLK(lad1,0); break;
    }
    SETRA(j+m-1, u_exit2);
    u_run2(fill, F, e1, frames, res, e2);
    if(it<warm) continue; uint64_t d=res[2]-res[1]; s+=d; if(d<mn)mn=d; if(d>mx)mx=d;
  }
  static const char *vn[]={"rec1_epi->X","rec2_epi->Y","ladder-fallthru","ladder-perm"};
  printf("S test=%-16s fill=%s F=%ld neutral=%s W=%d m=%d avg=%.1f min=%lu max=%lu per-ret=%.2f\n",
    vn[v],fn,F,nn,W,m,s/iters,mn,mx,s/iters/m);
}

int main(int argc, char **argv) {
  int pass = argc>1 ? atoi(argv[1]) : 1;
  for (int p=0;p<pass;p++) {
    printf("=== pass %d\n", p);
    for (long D=5; D<=12; D++) e1(D,150,20);
    void (*gf[])(long)={g1_0,g2_0,g4_0,g7_0,g8_0,g9_0,g16_0}; int Ps[]={1,2,4,7,8,9,16};
    long Dp[]={8,16,33,64};
    for (int d=0;d<4;d++) for (int i=0;i<7;i++) periodic(Ps[i],gf[i],Dp[d]);
    for (int sh=0; sh<8; sh+=4) { order(sh,32,8); order(sh,32,6); order(sh,35,8); order(sh,64,4); }
    int Ws[]={0,8,64};
    for (int w=0;w<3;w++) for (int v=0;v<4;v++) {
      strict(v, rec2, "rec2(Y)", 300, rec2_epi, "rec2_epi(Y)", Ws[w], 8);
      strict(v, rec1, "rec1(X)", 300, rec1_epi, "rec1_epi(X)", Ws[w], 8);
    }
  }
  return 0;
}
