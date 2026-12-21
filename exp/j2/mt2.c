#include "common.h"
#include <pthread.h>
static volatile int stopf, ready; static volatile long prog;
static int mode; static uint8_t *Z,*O,*R,*ALT; 
static void* t1(void*x){ ready=1; while(!stopf){ switch(mode){
  case 1: lbk_0(Z,512); break; case 2: lbk_0(O,512); break; case 3: lbk_0(R,512); break; case 4: indep(500); break;
  case 5: corrk_0(R,R+700,256); break; } prog++; } return 0; }
int main(){
  long n=20000; Z=calloc(n,1); O=malloc(n); R=malloc(n); ALT=malloc(n); memset(O,1,n); for(long i=0;i<n;i++){R[i]=xr()&1; ALT[i]=i&1;}
  uint8_t *a=malloc(n),*nb=malloc(n); for(long i=0;i<n;i++){a[i]=xr()&1; nb[i]=!a[i];}
  const char* nm[]={"alone","T1 same-PC always-NT","T1 same-PC always-T","T1 same-PC random","T1 indep-ALU","T1 corr random"};
  for(int rep=0;rep<2;rep++)
  for(mode=0;mode<6;mode++){
    pthread_t t; stopf=0; ready=0; prog=0;
    if(mode){ if(pthread_create(&t,0,t1,0)){printf("create failed\n");return 1;} while(!ready); long p0=prog; while(prog<p0+3); }
    long pr0=prog; double r[6]; uint64_t t0;
    lbk_0(O,n); t0=rdcyc(); lbk_0(O,n); r[0]=(double)(rdcyc()-t0)/n;
    lbk_0(Z,n); t0=rdcyc(); lbk_0(Z,n); r[1]=(double)(rdcyc()-t0)/n;
    lbk_0(ALT,n); t0=rdcyc(); lbk_0(ALT,n); r[2]=(double)(rdcyc()-t0)/n;
    lbk_0(R,n); t0=rdcyc(); lbk_0(R,n); r[3]=(double)(rdcyc()-t0)/n;
    indep(1000); t0=rdcyc(); indep(n); r[4]=(double)(rdcyc()-t0)/n;
    corrk_0(a,nb,n); t0=rdcyc(); corrk_0(a,nb,n); r[5]=(double)(rdcyc()-t0)/n;
    long pr1=prog; stopf=1; if(mode) pthread_join(t,0);
    printf("rep%d mode=%d [%s] T0: allT %.3f allNT %.3f alt %.3f rand %.3f indep8 %.3f corrY=!X %.3f  T1prog=%ld\n",rep,mode,nm[mode],r[0],r[1],r[2],r[3],r[4],r[5],pr1-pr0);
    fflush(stdout);
  }
  return 0;
}
