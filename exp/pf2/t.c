#include "common.h"
/* unfenced full-speed loop, one load PC, branchless clamp to the last address so that
   wrong-path iterations past the end cannot touch lines beyond it */
NI static void burst(u8*b,long s,long n){long i=0,o,t;
 asm volatile("1: addi %1,%0,0\n sub %2,%1,%5\n srai %2,%2,63\n and %1,%1,%2\n not %2,%2\n and %2,%2,%5\n or %1,%1,%2\n"
 " mul %1,%1,%4\n add %1,%1,%3\n lb zero,0(%1)\n addi %0,%0,1\n ble %0,%5,1b\n fence\n":"+&r"(i),"=&r"(o),"=&r"(t):"r"(b),"r"(s),"r"(n-1):"memory");}
/* dependent chain, no fences: total cycles / n. next = f(value loaded) */
NI static u64 chain(u64*p,long n){u64 a,b;asm volatile("fence\n rdcycle %0":"=r"(a)::"memory");while(n--)p=(u64*)*(volatile u64*)p;asm volatile("fence\n add %1,%1,zero\n rdcycle %0":"=r"(b),"+r"(p)::"memory");return b-a;}
static u64 x[70000];static void st(const char*s,size_t n){u64 t=0;for(size_t i=0;i<n;i++)t+=x[i];qsort(x,n,8,cmp);printf("%-34s n=%zu mean %6.1f min %lu p5 %lu p50 %lu p95 %lu\n",s,n,(double)t/n,x[0],x[n/20],x[n/2],x[n*19/20]);}
static u8*e;static void evict(void){for(size_t i=0;i<8<<20;i+=64)*(volatile u8*)(e+i)=1;}
static void evl1(void){for(int r=0;r<3;r++)for(size_t i=0;i<256<<10;i+=64)*(volatile u8*)(e+i);}
static void order(uint32_t*o,size_t n,int kind){ /* 0 asc 1 desc 2 shuffled within page 3 +2 then odd */
 for(size_t i=0;i<n;i++)o[i]=kind==1?n-1-i:kind==3?(i<n/2?2*i:2*(i-n/2)+1):i;
 if(kind==2)for(size_t p=0;p<n;p+=64)for(int j=63;j;j--){int q=rnd()%(j+1);uint32_t z=o[p+j];o[p+j]=o[p+q];o[p+q]=z;}}
static const char*on[]={"ascending","descending","shuffled in page","+2"};
int main(){e=amap(8<<20);evict();static uint32_t o[1<<16];
 puts("== A: positive control: line loaded then displaced from L1 only / not displaced / displaced from all");
 {size_t n=512;u8*m=amap(n*4096);for(size_t i=0;i<n;i++)m[i*4096+4032]=0;
  for(int k=0;k<3;k++){evict();for(size_t i=0;i<100;i++){u8*q=m+(k*110+i)*4096+(i%50)*64;touch(q);if(k==1)evl1();if(k==2&&i%25==0){}x[i]=0;if(k!=2){touch(q-(i%50)*64+4032);x[i]=tload(q);}}
   if(k==2){evict();for(size_t i=0;i<100;i++){u8*pg=m+(k*110+i)*4096;touch(pg+4032);delay(100);x[i]=tload(pg+(i%50)*64);}}
   st(k==0?"L1 hit":k==1?"L2 hit":"memory",100);}}
 puts("== B: streams over data resident in L2 but not in L1 (1MB, second lap timed)");
 {size_t n=1<<14;u8*m=amap(n*64);for(int k=0;k<4;k++)for(int g=0;g<=100;g+=100){order(o,n,k);for(size_t i=0;i<n;i++)*(volatile u8*)(m+64ul*i);evl1();for(size_t i=0;i<n;i++){x[i]=train(m+64ul*o[i]);if(g)delay(g);}char s[64];sprintf(s,"%s gap %d",on[k],g);st(s,n);}}
 puts("== C: unfenced dependent chain over cold 4MB (cycles per access)");
 {size_t n=1<<16;u8*m=amap(n*64);for(int r=0;r<2;r++)for(int k=0;k<4;k++){order(o,n,k);for(size_t i=0;i<n;i++)*(u64*)(m+64ul*o[i])=(u64)(m+64ul*o[(i+1)%n]);evict();u64 t=chain((u64*)(m+64ul*o[0]),n-1);printf("%-20s %.1f\n",on[k],(double)t/(n-1));}}
 puts("== D: unfenced burst of 256 loads, wait, then ONE probe k strides past the end (median[min] of 15)");
 {static long S[]={8,-8,64,-64,128,-128,192,-192,256,-256,512,-512};static int K[]={0,1,2,3,4,8,16,24,32};int R=15,q=0;size_t RG=1<<19;
  /* 256*512=128KB either side of centre, probes up to 32 strides further */
  int nreg=48;u8*m=amap(nreg*RG);for(size_t i=0;i<nreg*RG;i+=4096)m[i+4032]=0;
  for(int dl=0;dl<2;dl++){printf("delay after burst %d\n",dl?2000:0);for(int si=0;si<12;si++){printf("%5ld B:",S[si]);for(int ki=0;ki<9;ki++){for(int r=0;r<R;r++){
    if(q%nreg==0)evict();u8*c=m+(q%nreg)*RG+RG/2;q++;long s=S[si],ls=labs(s)<64?(s>0?64:-64):s,last=255*s;
    long pr=(last&~63)+K[ki]*ls;touch(c+(pr&~4095l)+(((pr&4095)+39*64)&4095));delay(100);
    burst(c,s,256);if(dl)delay(2000);x[r]=tload(c+pr);}
    qsort(x,R,8,cmp);printf(" k%d %lu[%lu]",K[ki],x[R/2],x[0]);}puts("");}}}
}
