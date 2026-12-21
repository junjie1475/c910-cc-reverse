#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef void (*fn)(long);
extern fn ring_tab[25];
extern fn alt_entry;
static inline uint64_t cyc(void){uint64_t v; asm volatile("rdcycle %0":"=r"(v)); return v;}
static uint64_t meas(fn f,long n,int R,int P){
  uint64_t best=~0ull;
  for(int p=0;p<P;p++){
    for(int w=0;w<3;w++) f(n);
    uint64_t t0=cyc(); for(int r=0;r<R;r++) f(n); uint64_t t1=cyc();
    if(t1-t0<best) best=t1-t0;
  }
  return best;
}
int main(int argc,char**argv){
  const char*mode=argv[1]; int R=50,P=5;
  if(!strcmp(mode,"ring")){
    int depths[3]={20,47,48};
    printf("# ring: min cycles x100 per call-chain; D=n+1; excess over P=1 at same n (cycles), excess/(cycle per mispredict~11)\n");
    for(int di=0;di<3;di++){
      long n=depths[di]; double base=0;
      for(int Pp=1;Pp<=24;Pp++){
        double c=meas(ring_tab[Pp],n,R,P)*100.0/R;
        if(Pp==1) base=c;
        printf("ring n=%ld D=%ld period=%d cyc100=%.0f excess=%.1f\n",n,n+1,Pp,c,(c-base)/100.0);
      }
    }
  } else {
    printf("# alt layout sweep: n D cyc100 delta\n");
    double prev=0;
    for(long n=0;n<=40;n++){
      double c=meas(alt_entry,n,R,P)*100.0/R;
      printf("alt %ld %ld %.0f %+.0f\n",n,n+1,c,n?c-prev:0); prev=c;
    }
  }
  return 0;
}
