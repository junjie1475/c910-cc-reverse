#include "common.h"
#define DP(d,P) long pair_##d##_##P(long,long,long);
#define DPP(d) DP(d,0) DP(d,32)
DPP(16) DPP(32) DPP(64) DPP(128) DPP(256) DPP(512) DPP(1024) DPP(2048) DPP(4096) DPP(8192) DPP(16384) DPP(32768) DPP(65536) DPP(131072) DPP(262144) DPP(524288) DPP(1048576) DPP(2097152) DPP(4194304)
typedef long (*pf)(long,long,long);
#define PE(d,P) {d,P,pair_##d##_##P}
struct {long d; int P; pf f;} PT[]={
#define PEE(d) PE(d,0),PE(d,32),
PEE(16) PEE(32) PEE(64) PEE(128) PEE(256) PEE(512) PEE(1024) PEE(2048) PEE(4096) PEE(8192) PEE(16384) PEE(32768) PEE(65536) PEE(131072) PEE(262144) PEE(524288) PEE(1048576) PEE(2097152) PEE(4194304)
};
#define DCAP(d) long cap_##d(void*,const uint8_t*,long); extern char cap_##d##_base[];
DCAP(16) DCAP(32) DCAP(64) DCAP(256) DCAP(1024) DCAP(4096)
typedef long (*cf)(void*,const uint8_t*,long);
struct {long d; long max; cf f; char *base;} CT[]={
 {16,16384,cap_16,cap_16_base},{32,16384,cap_32,cap_32_base},{64,8192,cap_64,cap_64_base},
 {256,8192,cap_256,cap_256_base},{1024,2048,cap_1024,cap_1024_base},{4096,512,cap_4096,cap_4096_base}};
typedef long (*corrf)(const uint8_t*,const uint8_t*,long);
struct {int D; corrf f;} CR[]={{0,corr_0},{2,corr_2},{4,corr_4},{8,corr_8},{16,corr_16},{32,corr_32},{64,corr_64},{128,corr_128},{256,corr_256},{512,corr_512},{1024,corr_1024}};

static uint8_t *A,*B,*C;
static double run_lb(const uint8_t*a,long n){ loop_branch(a,n); loop_branch(a,n); uint64_t t=now(); loop_branch(a,n); return (double)(now()-t)/n; }
int main(int argc,char**argv){
  const char*m=argv[1]; if(argc>2) TM=atoi(argv[2]);
  long L=1<<20; A=malloc(L); B=malloc(L); C=malloc(L);
  if(!strcmp(m,"pen")){
    long n=50000;
    memset(A,0,n); printf("pen allNT %.3f\n",run_lb(A,n));
    memset(A,1,n); printf("pen allT %.3f\n",run_lb(A,n));
    for(long i=0;i<n;i++) A[i]=xr()&1; printf("pen random %.3f\n",run_lb(A,n));
    for(long p=2;p<=4096;p*=2){ uint8_t pat[4096]; for(long i=0;i<p;i++) pat[i]=xr()&1; for(long i=0;i<n;i++) A[i]=pat[i%p]; printf("pen period %ld %.3f\n",p,run_lb(A,n)); }
    fflush(stdout);
  } else if(!strcmp(m,"corr")){
    long n=4000;
    for(long i=0;i<n;i++){ A[i]=xr()&1; C[i]=xr()&1; }
    memset(B,0,n);
    for(unsigned k=0;k<sizeof CR/sizeof CR[0];k++){
      double r[3]; const uint8_t* ys[3]={A,B,C};
      for(int v=0;v<3;v++){ CR[k].f(A,ys[v],n); CR[k].f(A,ys[v],n); uint64_t t=now(); CR[k].f(A,ys[v],n); r[v]=(double)(now()-t)/n; }
      printf("corr D=%d Y=X %.3f Y=const %.3f Y=rand %.3f  -> Ymiss_frac_est %.3f\n",CR[k].D,r[0],r[1],r[2],(r[0]-r[1])/(r[2]-r[1])*0.5);
      fflush(stdout);
    }
  } else if(!strcmp(m,"pair")){
    int P=atoi(argv[3]); long n=5000;
    for(unsigned k=0;k<sizeof PT/sizeof PT[0];k++){ if(PT[k].P!=P) continue;
      double r[4]; long dirs[4][2]={{1,0},{0,1},{1,1},{0,0}};
      for(int v=0;v<4;v++){ PT[k].f(1000,dirs[v][0],dirs[v][1]); uint64_t t=now(); PT[k].f(n,dirs[v][0],dirs[v][1]); r[v]=(double)(now()-t)/n; }
      printf("pair P=%d d=%ld TN %.3f NT %.3f TT %.3f NN %.3f  excess %.3f\n",P,PT[k].d,r[0],r[1],r[2],r[3],(r[0]+r[1]-r[2]-r[3])/2);
      fflush(stdout);
    }
  } else if(!strcmp(m,"cap")){
    long d=atol(argv[3]);
    for(unsigned k=0;k<6;k++){ if(CT[k].d!=d) continue;
      for(long N=16;N<=CT[k].max;N*=2){
        void*entry=CT[k].base+(CT[k].max-N)*d;
        for(long i=0;i<N;i++) A[i]=xr()&1; memset(B,1,N); memset(C,0,N);
        long passes=65536/N; if(passes<6) passes=6;
        double r[3]; const uint8_t*ps[3]={A,B,C};
        for(int v=0;v<3;v++){ CT[k].f(entry,ps[v],10); uint64_t t=now(); CT[k].f(entry,ps[v],passes); r[v]=(double)(now()-t)/(passes*N); }
        printf("cap d=%ld N=%ld rand %.3f allT %.3f allNT %.3f  excess/br %.3f\n",d,N,r[0],r[1],r[2],r[0]-(r[1]+r[2])/2);
        fflush(stdout);
      }
    }
  }
  return 0;
}
