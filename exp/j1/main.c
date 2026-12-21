#include "lib.h"
#define M (1<<20)
static u8*a[70000];
int main(int c,char**v){
 setvbuf(stdout,0,_IOLBF,0);
 char*m=v[1]; if(c>2)rs+=atoi(v[2])*7919ull;
 if(!strcmp(m,"timer")){
  for(int k=0;k<6;k++){u64 t=cyc();printf("back2back %lu\n",cyc()-t);}
  for(int k=1;k<=4;k*=2){struct timespec A,B;clock_gettime(CLOCK_MONOTONIC,&A);u64 i0,i1,r0,r1;asm volatile("rdinstret %0":"=r"(i0));asm volatile("rdtime %0":"=r"(r0));u64 t=cyc();long n=100000*k;
   asm volatile("1: addi %0,%0,-1\n bnez %0,1b":"+r"(n));t=cyc()-t;asm volatile("rdtime %0":"=r"(r1));asm volatile("rdinstret %0":"=r"(i1));clock_gettime(CLOCK_MONOTONIC,&B);
   printf("loop %d00k cyc %lu inst %lu time %lu ns %ld\n",k,t,i1-i0,r1-r0,(B.tv_sec-A.tv_sec)*1000000000l+B.tv_nsec-A.tv_nsec);}
 } else if(!strcmp(m,"dcap")){
  u8*b=amap(4*M,2*M,3);memset(b,1,2*M);
  for(int kb=4;kb<=1024;kb+= kb<64?4:kb<128?16:kb<256?64:256){int n=kb*16;for(int i=0;i<n;i++)a[i]=b+i*64;
   double x=dchain(a,n,3,3);
   /* control: same pages, same count/8.. : one line per page */
   int np=kb/4;for(int i=0;i<np;i++)a[i]=b+i*4096+(i*64)%4096;
   printf("dcap %dKB %.2f  tlbctl(1 line/page,%d) %.2f\n",kb,x,np,dchain(a,np,20,40));}
 } else if(!strcmp(m,"dconf")){
  u8*b=amap(6*M,2*M,3);for(int i=0;i<4*M;i+=4096)b[i]=1;
  for(int S=1024;S<=131072;S*=2){printf("dconf S=%d:",S);
   for(int n=1;n<=20;n++){for(int i=0;i<n;i++)a[i]=b+(long)i*S;double x=dchain(a,n,20,40);
    for(int i=0;i<n;i++)a[i]=b+(long)i*S+i*64;double y=dchain(a,n,20,40);printf(" %d:%.1f/%.1f",n,x,y);}printf("\n");}
 } else if(!strcmp(m,"icap")){
  u8*b=amap(4*M,2*M,7);memset(b,0,M);
  for(int kb=4;kb<=512;kb+= kb<64?4:kb<128?16:kb<256?64:128){int n=kb*16;for(int i=0;i<n;i++)a[i]=b+i*64+(i%13)*4;
   double x=ichain(a,n,3,3);for(int i=0;i<n;i++)a[i]=b+i*16;double y=n>4096?-1:ichain(a,n,3,3);
   printf("icap %dKB %.2f  ctl(same jumps, 1/4 footprint) %.2f\n",kb,x,y);}
 } else if(!strcmp(m,"iconf")){
  u8*b=amap(4*M,2*M,7);memset(b,0,M);
  for(int S=1024;S<=32768;S*=2){printf("iconf S=%d:",S);
   for(int n=1;n<=20;n++){for(int i=0;i<n;i++)a[i]=b+(long)i*S+(i%13)*4;double x=ichain(a,n,30,40);
    for(int i=0;i<n;i++)a[i]=b+(long)i*S+(i%13)*4+i*64;double y=ichain(a,n,30,40);printf(" %d:%.1f/%.1f",n,x,y);}printf("\n");}
 } else if(!strcmp(m,"dline")){
  u8*b=amap(4*M,2*M,3);memset(b,1,M);u8*e=b+M;memset(e,1,M/2);
  for(int o1=128;o1<=192;o1+=24)for(int o2=0;o2<=320;o2+=8){printf("dline first=%d probe=%d:",o1,o2);
   for(int k=0;k<4;k++){u8*x=b+(rnd()%200)*4096+1024;
    for(int i=0;i<M/4;i+=64)sink=*(volatile u64*)(e+i);
    sink=*(volatile u64*)(x+o1);u64 t=cyc();sink=*(volatile u64*)(x+o2);t=cyc()-t;printf(" %lu",t);}printf("\n");}
 } else if(!strcmp(m,"iline")){
  u8*b=amap(4*M,2*M,7);for(int i=0;i<M;i+=4)put(b+i,RET);u8*e=b+M;int n=4096;for(int i=0;i<n;i++)a[i]=e+i*64;u32*p=malloc(4*n);shuf(p,n);build(a,p,n);
  int F[]={128,152,188,192};
  for(int f=0;f<4;f++)for(int o2=0;o2<=320;o2+=4){int o1=F[f];if(o1==o2)continue;printf("iline first=%d probe=%d:",o1,o2);
   for(int k=0;k<4;k++){u8*x=b+(rnd()%200)*4096+1024;
    ((fn)a[p[0]])(1);((fn)(x+o1))(0);u64 t=cyc();((fn)(x+o2))(0);t=cyc()-t;printf(" %lu",t);}printf("\n");}
 }
 puts("END");}
