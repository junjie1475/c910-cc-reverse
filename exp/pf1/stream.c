#include "common.h"
/* Long demand streams, same code for every pattern: line = f(i). Cold memory. */
int main(int c,char**v){int gap=atoi(v[1]);size_t L=1<<15,n=6000;struct{const char*n;int perm;long s;}T[]={{"ascending +1",0,1},{"descending -1",0,-1},{"shuffled in page",1,0},{"+2",0,2},{"-2",0,-2},{"+4",0,4},{"-4",0,-4},{"+5",0,5},{"shuffled in page (repeat)",1,0},{"ascending +1 (repeat)",0,1}};
 int N=sizeof T/sizeof*T;size_t sz=N*L*64;u8*m=amap(sz);for(size_t i=0;i<sz;i+=4096)*(volatile u8*)(m+i)=0;
 u8*e=amap(16<<20);for(size_t i=0;i<16<<20;i+=64)*(volatile u8*)(e+i)=1;static u64 x[8000];
 for(int t=0;t<N;t++){u8*b=m+t*L*64;u64 tot=0;int cur=0;u8 pm[64];for(size_t i=0;i<n;i++){long l;
   if(T[t].perm){if(i%64==0){for(int j=0;j<64;j++)pm[j]=j;for(int j=63;j;j--){int q=rnd()%(j+1);u8 z=pm[j];pm[j]=pm[q];pm[q]=z;}}l=(i&~63ul)+pm[i&63];}
   else l=T[t].s>0?(long)i*T[t].s:(long)L-1+(long)i*T[t].s;
   x[i]=train(b+l*64);tot+=x[i];if(gap)delay(gap);}
  qsort(x,n,8,cmp);printf("%-28s mean %6.1f  p5 %lu p25 %lu p50 %lu p75 %lu p95 %lu\n",T[t].n,(double)tot/n,x[n/20],x[n/4],x[n/2],x[n*3/4],x[n*19/20]);}
}
