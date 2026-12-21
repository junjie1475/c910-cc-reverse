#include "common.h"
#include <pthread.h>
static volatile int stopf, ready; static volatile long prog;
static int mode; static uint8_t *c,*ci,*r; 
#define M 256
static void* t1(void*a){ ready=1; while(!stopf){ if(mode==1) corr_0(c,c,M); else if(mode==2) corr_0(c,ci,M); else if(mode==3) loop_branch(r,2*M); else if(mode==4){ for(volatile int i=0;i<200;i++); } prog++; } return 0; }
int main(int argc,char**argv){
  if(argc>1) TM=atoi(argv[1]);
  long n=4000; uint8_t *a=malloc(n),*z=calloc(n,1),*y=malloc(n); c=malloc(M); ci=malloc(M); r=malloc(4*M);
  for(long i=0;i<n;i++){a[i]=xr()&1; y[i]=xr()&1;} for(int i=0;i<M;i++){c[i]=xr()&1; ci[i]=!c[i];} for(int i=0;i<4*M;i++) r[i]=xr()&1;
  const char* nm[]={"alone","T1 same-code Y=X","T1 same-code Y=!X","T1 random-branch flood","T1 spin(no-data)"};
  for(int rep=0;rep<2;rep++)
  for(mode=0;mode<5;mode++){
    pthread_t t; stopf=0; ready=0; prog=0;
    if(mode){ if(pthread_create(&t,0,t1,0)){printf("create failed\n");return 1;} while(!ready); long p0=prog; while(prog<p0+3); }
    double res[3]; const uint8_t* ys[3]={a,z,y}; long pr0=prog;
    for(int v=0;v<3;v++){ corr_0(a,ys[v],n); uint64_t t0=now(); corr_0(a,ys[v],n); res[v]=(double)(now()-t0)/n; }
    long pr1=prog;
    stopf=1; if(mode) pthread_join(t,0);
    printf("rep%d mode=%d [%s] Y=X %.3f Y=const %.3f Y=rand %.3f  Ymiss_frac_est %.3f  T1progress_during=%ld\n",rep,mode,nm[mode],res[0],res[1],res[2],(res[0]-res[1])/(res[2]-res[1])*0.5,pr1-pr0);
    fflush(stdout);
  }
  return 0;
}
