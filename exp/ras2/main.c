#include <stdio.h>
#include <stdlib.h>
#define MAX 40
typedef void (*fn)(unsigned char*, unsigned long*);
extern fn tab_tfix[],tab_trnd[],tab_tpad[],tab_tpadm[];
void outer(long,unsigned long*,fn);
static unsigned char R[1<<16]; static unsigned long s=88172645463325252UL,B[MAX+1];
static unsigned rn(void){s^=s<<13;s^=s>>7;s^=s<<17;return s>>33;}
#define WARM 100
#define IT 300
static unsigned long pos;
static unsigned char*rp(void){pos+=MAX;if(pos>sizeof R-2*MAX)pos=rn()%97;return R+pos;}
int main(int c,char**v){
  int seed=atoi(v[1]); while(seed--)rn();
  for(unsigned i=0;i<sizeof R;i++)R[i]=rn()&1;
  fn*t[]={tab_tfix,tab_trnd,tab_tpad,tab_tpadm}; char*nm[]={"tfix","trnd","tpad","tpadm"};
  int ns[]={7,8,9,10,12,15,16,17,18,20,32};
  for(int m=0;m<4;m++)for(int q=0;q<11;q++){ int n=ns[q]; unsigned long sum[MAX]={0},slow[MAX]={0};
    for(int i=0;i<WARM+IT;i++){ t[m][MAX-n](rp(),B);
      if(i>=WARM)for(int k=1;k<n;k++){unsigned long d=B[k]-B[k-1];sum[k]+=d;slow[k]+=d>=19;} }
    printf("%s N=%d k:cyc10/slow%%:",nm[m],n);
    for(int k=1;k<n;k++)printf(" %d:%lu/%lu",k,sum[k]*10/IT,slow[k]*100/IT); puts(""); }
  /* outermost return only: random or constant caller site, fixed inner chain, N calls total */
  puts("outer: N  randsite_cyc10 slow%  constsite_cyc10 slow%");
  for(int n=1;n<=36;n++){ printf("outer %d",n);
    for(int m=0;m<2;m++){ unsigned long a=0,b=0;
      for(int i=0;i<WARM+IT;i++){ outer(m?0:rn()&1,B,tab_tfix[MAX-n]);
        if(i>=WARM){unsigned long d=B[n]-B[n-1];a+=d;b+=d>=19;} }
      printf("  %lu %lu%%",a*10/IT,b*100/IT);} puts(""); }
}
