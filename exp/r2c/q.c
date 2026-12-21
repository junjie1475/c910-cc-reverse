#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#define Q 10
extern void q_run(long D, uint64_t *ts, volatile long *bit, long w);
static uint64_t ts[Q+2];
static volatile long bit;
static uint64_t lcg=987654321;
static unsigned rnd(void){ lcg = lcg*6364136223846793005ULL+1442695040888963407ULL; return (unsigned)(lcg>>33); }
/* mode: 0 random bit, 1 always 0 (A only), 2 always 1 (B only) */
static void run(long D, long w, int mode, int iters) {
  double acc[2][Q+2]={{0}}; int n[2]={0,0};
  for (int it=0; it<iters+50; it++) {
    long b = mode==0 ? (rnd()&1) : (mode==2);
    bit=b;
    q_run(D, ts, &bit, w);
    if (it<50) continue;
    n[b]++;
    for (long i=0;i<D;i++) acc[b][i]+= (double)(ts[i]-ts[i+1]);
  }
  for (int b=0;b<2;b++) if (n[b]) {
    printf("WP D=%ld w=%ld mode=%s actual=%s n=%d | per-return innermost first:", D, w,
      mode==0?"random":mode==1?"allA":"allB", b?"B(calls w)":"A(no call)", n[b]);
    for (long i=D-1;i>=0;i--) printf(" %.1f", acc[b][i]/n[b]);
    printf("\n");
  }
}
int main(void){
  long cfg[][2]={{6,0},{6,1},{6,2},{6,3},{6,4},{8,0},{8,1},{8,2},{4,4},{4,5},{4,6}};
  for (int rep=0; rep<2; rep++)
  for (unsigned c=0;c<sizeof cfg/sizeof*cfg;c++){
    run(cfg[c][0],cfg[c][1],0,600);
    if (rep==0) { run(cfg[c][0],cfg[c][1],1,200); run(cfg[c][0],cfg[c][1],2,200); }
  }
  return 0;
}
