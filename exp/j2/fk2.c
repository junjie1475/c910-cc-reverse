#include "common.h"
#include <unistd.h>
int main(int argc,char**argv){
  int mode=atoi(argv[1]); long n=20000;
  uint8_t *Z=calloc(n,1),*O=malloc(n),*R=malloc(n); memset(O,1,n); for(long i=0;i<n;i++) R[i]=xr()&1;
  /* pre-measure before fork */
  uint64_t t0; double pre; lbk_0(O,n); t0=rdcyc(); lbk_0(O,n); pre=(double)(rdcyc()-t0)/n;
  printf("mode=%d pre-fork T0 allT %.3f\n",mode,pre); fflush(stdout);
  uint64_t ns0=nsnow();
  pid_t p=fork();
  if(p<0){ printf("fork failed\n"); fflush(stdout); return 1; }
  if(p==0){
    uint64_t s=nsnow(); long it=0;
    while(nsnow()-s < 2000000ull){ if(mode==1) lbk_0(Z,512); else if(mode==2) lbk_0(O,512); else if(mode==3) lbk_0(R,512); else break; it++; }
    printf("  child pid=%d mode=%d start_ns=%llu end_ns=%llu iters=%ld\n",(int)getpid(),mode,(unsigned long long)(s-ns0),(unsigned long long)(nsnow()-ns0),it);
    fflush(stdout); _exit(0);
  }
  printf("parent: fork returned %d at ns=%llu\n",(int)p,(unsigned long long)(nsnow()-ns0)); fflush(stdout);
  for(int rep=0;rep<4;rep++){
    uint64_t m0=nsnow(); lbk_0(O,n); t0=rdcyc(); lbk_0(O,n); double c=(double)(rdcyc()-t0)/n; uint64_t m1=nsnow();
    lbk_0(Z,n); t0=rdcyc(); lbk_0(Z,n); double c2=(double)(rdcyc()-t0)/n;
    printf("parent rep%d allT %.3f allNT %.3f window_ns=[%llu,%llu]\n",rep,c,c2,(unsigned long long)(m0-ns0),(unsigned long long)(nsnow()-ns0));
    fflush(stdout);
  }
  uint64_t w=nsnow(); while(nsnow()-w<2500000ull);
  printf("parent done ns=%llu\n",(unsigned long long)(nsnow()-ns0)); fflush(stdout);
  return 0;
}
