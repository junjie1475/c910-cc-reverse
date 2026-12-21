#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef uint64_t u64;
typedef void (*gf)(long);
typedef void (*pf)(u64*,u64*,gf,long,long);
#define D(n) void n(long);
#define G(X) X(g_ret) X(g_divloop) X(g_nop_line) X(g_div_line) X(g_br_64) X(g_br_512) X(g_br_4k) X(g_br_32k) X(g_nop_64) X(g_nop_512) X(g_nop_4k) X(g_nop_32k) X(b_o0) X(b_o4) X(b_r0) X(b_r4) X(n_32) X(m_32) X(n_64) X(m_64) X(n_128) X(m_128) X(n_256) X(m_256) X(n_1024) X(m_1024)
G(D)
void pass_n1(u64*,u64*,gf,long,long);
void pass_n2(u64*,u64*,gf,long,long);
void pass_n4(u64*,u64*,gf,long,long);
void pass_n8(u64*,u64*,gf,long,long);
void pass_n16(u64*,u64*,gf,long,long);
void pass_n32(u64*,u64*,gf,long,long);
void pass_n64(u64*,u64*,gf,long,long);
void pass_s64(u64*,u64*,gf,long,long);
void pass_s16(u64*,u64*,gf,long,long);
void pass_many(u64*,u64*,gf,long,long); void pass_pat(u64*,u64*,gf,long,long);
#define N(n) {#n,n},
struct{const char*n;gf f;} gs[]={G(N)};
#define MAXP 400
static u64 dat[2][64] __attribute__((aligned(4096))), out[MAXP][72] __attribute__((aligned(4096)));
static u64 x=88172645463325252ull;
static u64 rnd(void){x^=x<<13;x^=x>>7;x^=x<<17;return x;}
/* args: many|pat  same|opp  gapname gaparg flush R reps thr seed */
int main(int c,char**v){
  pf P=!strcmp(v[1],"many")?pass_many:pass_pat; int NS=64;
  if(!strcmp(v[1],"n1")){P=pass_n1;NS=1;}
  if(!strcmp(v[1],"n2")){P=pass_n2;NS=2;}
  if(!strcmp(v[1],"n4")){P=pass_n4;NS=4;}
  if(!strcmp(v[1],"n8")){P=pass_n8;NS=8;}
  if(!strcmp(v[1],"n16")){P=pass_n16;NS=16;}
  if(!strcmp(v[1],"n32")){P=pass_n32;NS=32;}
  if(!strcmp(v[1],"n64")){P=pass_n64;NS=64;}
  if(!strcmp(v[1],"s64")){P=pass_s64;NS=64;}
  if(!strcmp(v[1],"s16")){P=pass_s16;NS=16;}
  int opp=!strcmp(v[2],"opp"); gf g=0;
  for(unsigned i=0;i<sizeof gs/sizeof*gs;i++) if(!strcmp(gs[i].n,v[3])) g=gs[i].f;
  if(!g){puts("badgap");return 1;}
  long ga=atol(v[4]),fl=atol(v[5]); int R=atoi(v[6]),reps=atoi(v[7]); u64 thr=atoi(v[8]);
  x^=(u64)atoi(v[9])*0x9E3779B97F4A7C15ull; for(int i=0;i<10;i++)rnd();
  int post=opp?10:14, n=R+post;
  static gf gfn[MAXP]; static long garg[MAXP]; static u64*dp[MAXP];
  static u64 mt[MAXP],mn[MAXP]; static u64 sum[MAXP]; static u64 h[2][256]; u64 nt=0,nn=0,gc=0,g0=0;
  for(int p=0;p<n;p++){gfn[p]=g_ret;garg[p]=1;dp[p]=dat[0];
    if(opp? p>=R : p>=R+4) dp[p]=dat[1];}
  gfn[R]=g;garg[R]=ga;
  memset(out,1,sizeof out);
  for(int r=0;r<reps;r++){
    for(int i=0;i<NS;i++){dat[0][i]=(rnd()>>20)&1;dat[1][i]=!dat[0][i];}
    for(int p=0;p<n;p++) P(dp[p],out[p],gfn[p],garg[p],fl);
    if(r==0){printf("rep0 pass0 raw:");for(int i=0;i<NS;i++)printf(" %d:%lu",(int)dat[0][i],out[0][i]);
      printf("\nrep0 probe raw:");for(int i=0;i<NS;i++)printf(" %d:%lu",(int)dp[R][i],out[R][i]);puts("");}
    for(int i=0;i<NS;i++) if(dat[0][i])nt++;else nn++;
    gc+=out[R][64];g0+=out[R-1][64];
    for(int p=0;p<n;p++)for(int i=0;i<NS;i++){u64 t=out[p][i];sum[p]+=t;
      if(t>thr){ if(dat[0][i])mt[p]++;else mn[p]++; }
      if(p>=R-4&&p<=R+(opp?0:4)){int k=(p==R)?1:0; h[k][t>255?255:t]++;}}
  }
  printf("gapcyc=%lu nogap=%lu trainedT=%lu trainedNT=%lu\n",gc/reps,g0/reps,nt,nn);
  for(int p=0;p<n;p++) if(p<6||p==R/2||p>=R-3) printf("%s%d mean=%lu.%02lu slowT=%lu slowNT=%lu\n",p<R?"train":p==R?"PROBE":dp[p]==dat[0]?"same":"opp",p<R?p:p-R,sum[p]/(NS*reps),sum[p]*100/(NS*reps)%100,mt[p],mn[p]);
  for(int k=0;k<2;k++){printf("hist%s:",k?"PROBE":"ctl");for(int i=0;i<256;i++)if(h[k][i])printf(" %d:%lu",i,h[k][i]);puts("");}
}
