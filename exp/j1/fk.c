#include "common.h"
#include <unistd.h>
#include <sys/wait.h>
#define M 256
int main(int argc,char**argv){
  long n=4000; uint8_t *a=malloc(n),*z=calloc(n,1),*y=malloc(n),*c=malloc(M),*ci=malloc(M),*r=malloc(4*M);
  for(long i=0;i<n;i++){a[i]=xr()&1; y[i]=xr()&1;} for(int i=0;i<M;i++){c[i]=xr()&1; ci[i]=!c[i];} for(int i=0;i<4*M;i++) r[i]=xr()&1;
  const char* nm[]={"alone(child exits)","child same-code Y=X","child same-code Y=!X","child random flood"};
  for(int rep=0;rep<2;rep++)
  for(int mode=0;mode<4;mode++){
    fflush(stdout);
    uint64_t ns0=nsnow();
    pid_t p=fork();
    if(p<0){ printf("fork failed\n"); return 1; }
    if(p==0){
      uint64_t s=nsnow(), c0=rdcyc(); long it=0;
      if(mode) while(nsnow()-s < 3000000ull*2){ if(mode==1) corr_0(c,c,M); else if(mode==2) corr_0(c,ci,M); else loop_branch(r,2*M); it++; }
      printf("  child mode=%d start_ns=%llu end_ns=%llu iters=%ld cyc=%llu\n",mode,(unsigned long long)(s-ns0),(unsigned long long)(nsnow()-ns0),it,(unsigned long long)(rdcyc()-c0));
      fflush(stdout); _exit(0);
    }
    uint64_t w0=nsnow(); while(nsnow()-w0<200000ull);  /* let child start */
    double res[3]; const uint8_t* ys[3]={a,z,y}; uint64_t m0=nsnow();
    for(int v=0;v<3;v++){ corr_0(a,ys[v],n); uint64_t t0=rdcyc(); corr_0(a,ys[v],n); res[v]=(double)(rdcyc()-t0)/n; }
    uint64_t m1=nsnow();
    int st; waitpid(p,&st,0);
    printf("rep%d mode=%d [%s] Y=X %.3f Y=const %.3f Y=rand %.3f Ymiss_frac_est %.3f  meas_ns=[%llu,%llu]\n",rep,mode,nm[mode],res[0],res[1],res[2],(res[0]-res[1])/(res[2]-res[1])*0.5,(unsigned long long)(m0-ns0),(unsigned long long)(m1-ns0));
    fflush(stdout);
  }
  return 0;
}
