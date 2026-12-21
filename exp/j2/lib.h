#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
#include <sys/mman.h>
typedef uint64_t u64; typedef uint32_t u32; typedef uint8_t u8;
static inline u64 cyc(void){u64 x;asm volatile("fence\n rdcycle %0\n fence":"=r"(x)::"memory");return x;}
static u64 rs=88172645463325252ull;
static u64 rnd(void){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return rs;}
static void shuf(u32*p,int n){for(int i=0;i<n;i++)p[i]=i;for(int i=n-1;i>0;i--){int j=rnd()%(i+1);u32 t=p[i];p[i]=p[j];p[j]=t;}}
static u8* amap(size_t sz,size_t al,int prot){u8*p=mmap(0,sz+al,prot,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);if(p==MAP_FAILED){printf("mmap fail\n");exit(1);}return (u8*)(((u64)p+al-1)&~(al-1));}
/* data chase */
static void* __attribute__((noinline)) chase(void*p,long n){asm volatile("1: ld %0,0(%0)\n addi %1,%1,-1\n bnez %1,1b":"+r"(p),"+r"(n)::"memory");return p;}
static volatile u64 sink;
static double dchain(u8**a,int n,int warm,int meas){ /* random cyclic order; returns cyc/access */
  u32*p=malloc(4*n);shuf(p,n);
  for(int i=0;i<n;i++)*(void**)a[p[i]]=a[p[(i+1)%n]];
  void*q=a[p[0]];q=chase(q,(long)n*warm);
  u64 t=cyc();q=chase(q,(long)n*meas);t=cyc()-t;sink=(u64)q;free(p);return (double)t/((double)n*meas);}
/* code chain */
static u32 JAL(long off){u32 o=(u32)off;return 0x6f|((o>>20&1)<<31)|((o>>1&0x3ff)<<21)|((o>>11&1)<<20)|((o>>12&0xff)<<12);}
static void fencei(void){asm volatile("fence rw,rw\n fence.i":::"memory");}
#define RET 0x00008067
static void put(u8*a,u32 x){*(volatile u32*)a=x;}
static void build(u8**a,u32*p,int n){ /* last block needs 16 bytes */
  for(int i=0;i<n-1;i++)put(a[p[i]],JAL(a[p[i+1]]-a[p[i]]));
  u8*l=a[p[n-1]];put(l,0xfff50513);/*addi a0,a0,-1*/put(l+4,0x00050463);/*beqz a0,+8*/put(l+8,JAL(a[p[0]]-(l+8)));put(l+12,RET);fencei();}
typedef void(*fn)(long);
static double ichain(u8**a,int n,int warm,int meas){
  u32*p=malloc(4*n);shuf(p,n);build(a,p,n);fn f=(fn)a[p[0]];
  f(warm);u64 t=cyc();f(meas);t=cyc()-t;free(p);return (double)t/((double)n*meas);}
