#include "common.h"
typedef long (*lf)(const uint8_t*,long);
typedef long (*cf)(const uint8_t*,const uint8_t*,long);
int main(){
  lf L[3]={lbk_0,lbk_64,lbk_256}; cf C[3]={corrk_0,corrk_64,corrk_256}; int K[3]={0,64,256};
  long n=6000; uint8_t *a=malloc(n+64),*b=malloc(n+64),*z=calloc(n+64,1),*o=malloc(n+64),*y=malloc(n+64);
  memset(o,1,n+64);
  const char* pats[]={"0","1","01","0011","001","0001","00000001","0000000000000001","011","00101101","RANDOM"};
  for(int k=0;k<3;k++){
    for(unsigned p=0;p<sizeof pats/sizeof pats[0];p++){
      if(!strcmp(pats[p],"RANDOM")) for(long i=0;i<n;i++) a[i]=xr()&1;
      else { int pl=strlen(pats[p]); for(long i=0;i<n;i++) a[i]=pats[p][i%pl]-'0'; }
      L[k](a,n); L[k](a,n); uint64_t t=rdcyc(); L[k](a,n); double c=(double)(rdcyc()-t)/n;
      printf("hist K=%d pat=%s cyc/iter %.3f\n",K[k],pats[p],c);
    }
    for(long i=0;i<n;i++){a[i]=xr()&1; y[i]=xr()&1; b[i]=!a[i];}
    const uint8_t* ys[4]={a,b,z,y}; double r[4];
    for(int v=0;v<4;v++){ C[k](a,ys[v],n); C[k](a,ys[v],n); uint64_t t=rdcyc(); C[k](a,ys[v],n); r[v]=(double)(rdcyc()-t)/n; }
    printf("corr K=%d Y=X %.3f Y=!X %.3f Y=const %.3f Y=indep %.3f\n",K[k],r[0],r[1],r[2],r[3]);
    fflush(stdout);
  }
  return 0;
}
