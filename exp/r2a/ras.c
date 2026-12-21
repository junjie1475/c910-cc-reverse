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

static uint64_t frames[2*64+8] __attribute__((aligned(16)));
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

int main(int argc, char **argv) {
  int pass = argc>1 ? atoi(argv[1]) : 1;
  for (int p=0;p<pass;p++) {
    printf("=== pass %d\n", p);
    long Ds[]={2,4,8,12,14,15,16,17,18,20,24,28,30,31,32,33,34,36,40,48,63,64,65,66,72,96,128,160,200,240};
    for (unsigned i=0;i<sizeof Ds/sizeof *Ds;i++) e1(Ds[i], 150, 20);
    long F=300;
    for (int m=4; m<=16; m*=2) {
      ufill(0, rec1, "rec1(X)", F, m, 200, 20);
      ufill(1, rec2, "rec2(Y)", F, m, 200, 20);
      ufill(1, rec0, "none", 1, m, 200, 20);
      ufill(2, rec1, "rec1(X)", F, m, 200, 20);
      ufill(3, rec1, "rec1(X)", F, m, 200, 20);
      ufill(4, rec1, "rec1(X)", F, m, 200, 20);
      ufill(2, rec0, "none", 1, m, 200, 20);
      ufill(3, rec0, "none", 1, m, 200, 20);
    }
  }
  return 0;
}
