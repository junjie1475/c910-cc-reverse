#include "common.h"
/* One trial = fresh, cold 32KB region: warm the TLB for the probe page, run N serialised
   training accesses from one PC, wait, then time exactly ONE never-demanded line. */
#define REG 32768l
struct pat{const char*n;long s;int cnt;int kind;}; /* kind 0 stride,1 random lines,2 stores,3 none */
static struct pat P[]={
{"none(no training)",64,0,3},{"random lines",64,8,1},{"single access",64,1,0},{"two accesses +1L",64,2,0},
{"+1 line x8",64,8,0},{"-1 line x8",-64,8,0},{"+2 lines x8",128,8,0},{"-2 lines x8",-128,8,0},
{"+3 lines x8",192,8,0},{"-3 lines x8",-192,8,0},{"+4 lines x8",256,8,0},{"-4 lines x8",-256,8,0},
{"+8 lines x8",512,8,0},{"-8 lines x8",-512,8,0},{"+16 lines x8",1024,8,0},{"-16 lines x8",-1024,8,0},
{"+8 bytes x64",8,64,0},{"-8 bytes x64",-8,64,0},{"+1 line x24",64,24,0},{"-1 line x24",-64,24,0},{"+1 line x8 stores",64,8,2}};
#define NP (int)(sizeof P/sizeof*P)
/* probe positions: k>0 => k strides (min 1 line) beyond last; 0 = last line (positive control);
   100/101 = last line +/-1 line */
static int K[]={0,1,2,3,4,5,6,8,12,100,101};
#define NK (int)(sizeof K/sizeof*K)
int main(int c,char**v){int reps=atoi(v[1]);long dl=atol(v[2]);rs^=atol(v[3])*0x9e3779b97f4a7c15ull;int lo=atoi(v[4]),hi=atoi(v[5]);if(hi>NP)hi=NP;
 int np=hi-lo,nt=np*NK*reps;size_t sz=nt*REG;u8*m=amap(sz);
 for(size_t i=0;i<sz;i+=4096)*(volatile u8*)(m+i+4032)=0; /* map pages; other lines never touched */
 size_t ev=16<<20;u8*e=amap(ev);for(size_t i=0;i<ev;i+=64)*(volatile u8*)(e+i)=1;
 int*ord=malloc(nt*4);u64*res=malloc(nt*8);static u64 tl[64][64];static int tn[64];for(int i=0;i<nt;i++)ord[i]=i;for(int i=nt-1;i>0;i--){int j=rnd()%(i+1),t=ord[i];ord[i]=ord[j];ord[j]=t;}
 int*rg=malloc(nt*4);for(int i=0;i<nt;i++)rg[i]=i;for(int i=nt-1;i>0;i--){int j=rnd()%(i+1),t=rg[i];rg[i]=rg[j];rg[j]=t;}
 for(int q=0;q<nt;q++){int id=ord[q],p=lo+id/(NK*reps),k=K[id/reps%NK];u8*r=m+rg[q]*REG+REG/2; /* centre */
  struct pat*t=&P[p];long s=t->s,ls=labs(s)<64?(s>0?64:-64):s;long seq[64];
  long last=s>0?1024:-1088; /* bytes relative to centre; mid page */ if(labs(s)<64&&s>0)last+=56;
  for(int i=0;i<t->cnt;i++)seq[i]=last-(t->cnt-1-i)*s;
  if(t->kind==1){for(int i=0;i<8;i++){int ok;do{ok=1;seq[i]=(long)(rnd()%64)*64;long d=seq[i]/64-last/64;if(d>=-1&&d<=14)ok=0;for(int j=0;j<i;j++)if(seq[j]==seq[i])ok=0;}while(!ok);}}
  long pr=(k==100?(last&~63)+64:k==101?(last&~63)-64:(last&~63)+k*ls);
  /* TLB warm: same page as probe, 39 lines away */
  long pg=pr&~4095l;touch(r+pg+(((pr&4095)+39*64)&4095));delay(200);
  for(int i=0;i<t->cnt;i++){if(t->kind==2)trainst(r+seq[i]);else tl[p][i]+=train(r+seq[i]);}tn[p]++;
  delay(dl);res[id]=tload(r+pr);}
 printf("median[min-max] probe latency, reps=%d delay=%ld\n%-20s",reps,dl,"pattern");for(int j=0;j<NK;j++)printf(" %12s%d",K[j]==100?"L+":K[j]==101?"L-":"k",K[j]);puts("");
 for(int p=0;p<np;p++){printf("%-20s",P[lo+p].n);for(int j=0;j<NK;j++){u64*x=res+(p*NK+j)*reps;qsort(x,reps,8,cmp);printf(" %4lu[%lu-%lu]",x[reps/2],x[0],x[reps-1]);}puts("");}
 puts("mean latency of i-th training access");for(int p=lo;p<hi;p++)if(P[p].kind<2){printf("%-20s",P[p].n);for(int i=0;i<P[p].cnt;i++)printf(" %lu",tl[p][i]/tn[p]);puts("");}
}
