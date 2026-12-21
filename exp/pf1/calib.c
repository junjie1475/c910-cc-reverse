#include "common.h"
/* random-cyclic pointer chase latency vs working set, plus timer checks */
int main(){u64 a,b;asm volatile("rdcycle %0\n rdcycle %1":"=r"(a),"=r"(b));printf("rdcycle back-to-back %lu\n",b-a);
 u64 i0,i1;asm volatile("fence\n rdcycle %0\n rdinstret %1":"=r"(a),"=r"(i0));delay(10000);asm volatile("fence\n rdcycle %0\n rdinstret %1":"=r"(b),"=r"(i1));printf("delay(10000): cycles %lu instret %lu\n",b-a,i1-i0);
 size_t mx=16<<20;u8*m=amap(mx);for(size_t i=0;i<mx;i+=4096)m[i]=0;
 static uint32_t o[1<<18];
 for(size_t w=4096;w<=mx;w*=2){size_t n=w/64;for(size_t i=0;i<n;i++)o[i]=i;for(size_t i=n-1;i;i--){size_t j=rnd()%i;uint32_t t=o[i];o[i]=o[j];o[j]=t;}
  /* Sattolo: single cycle */
  for(size_t i=0;i<n;i++)*(u64*)(m+64ul*i)=(u64)(m+64ul*o[i]);
  u64*p=(u64*)m;size_t c=n<8192?8192:n;for(size_t i=0;i<n;i++)p=(u64*)*p;
  asm volatile("fence\n rdcycle %0":"=r"(a)::"memory");for(size_t i=0;i<c;i++)p=(u64*)*(volatile u64*)p;asm volatile("fence\n add %1,%1,zero\n rdcycle %0":"=r"(b),"+r"(p)::"memory");
  printf("chase %6zu KB: %.1f cyc/access\n",w/1024,(double)(b-a)/c);}
}
