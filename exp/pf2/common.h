#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef uint64_t u64; typedef int64_t i64; typedef uint8_t u8;
#define NI __attribute__((noinline,noclone,aligned(64)))
/* fully serialised timed load */
NI static u64 tload(volatile void*p){u64 a,b,v;
 asm volatile("fence\n rdcycle %0\n and %2,%0,zero\n add %2,%2,%3\n ld %2,0(%2)\n and %2,%2,zero\n fence\n rdcycle %1\n add %1,%1,%2\n":"=&r"(a),"=&r"(b),"=&r"(v):"r"(p):"memory");return b-a;}
/* training access: single static load PC, fully serialised; returns its latency */
NI static u64 train(volatile void*p){u64 a,b,v;
 asm volatile("fence\n rdcycle %0\n and %2,%0,zero\n add %2,%2,%3\n ld %2,0(%2)\n and %2,%2,zero\n fence\n rdcycle %1\n add %1,%1,%2\n":"=&r"(a),"=&r"(b),"=&r"(v):"r"(p):"memory");return b-a;}
NI static void touch(volatile void*p){asm volatile("fence\n lb zero,0(%0)\n fence":: "r"(p):"memory");}
NI static void trainst(volatile void*p){asm volatile("fence\n sd zero,0(%0)\n fence":: "r"(p):"memory");}
NI static void delay(u64 n){asm volatile("1: addi %0,%0,-1\n bnez %0,1b\n fence":"+r"(n));}
static u64 rs=88172645463325252ull; static u64 rnd(void){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return rs;}
static int cmp(const void*a,const void*b){u64 x=*(u64*)a,y=*(u64*)b;return x<y?-1:x>y;}
static u8*amap(size_t n){u8*p=aligned_alloc(1<<16,n);if(!p){puts("alloc fail");exit(1);}return p;}
