#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <pthread.h>
#include <sched.h>
#include <errno.h>
#include <time.h>
#include <unistd.h>
#include <signal.h>
#include <sys/mman.h>
#include <sys/syscall.h>
#include <sys/wait.h>
typedef unsigned long ul;
typedef long (*fn)(long);
static inline ul cyc(void){ul x;asm volatile("rdcycle %0":"=r"(x));return x;}
static inline ul ins(void){ul x;asm volatile("rdinstret %0":"=r"(x));return x;}
static __thread ul rs=88172645463325252UL;
static inline ul rnd(void){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return rs;}
static uint8_t *R; /* code region */
#define RSZ (1UL<<26)
static void initR(void){R=mmap((void*)0x40000000,RSZ,7,MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED,-1,0);if(R==MAP_FAILED){perror("mmap");exit(1);}}
/* site: branch PC = p ; code [p-4,p+20). taken iff arg!=0 */
static void mk(ul p){static const uint32_t c[]={0xC00025F3,0x00051463,0x13,0xC0002673,0x40B60533,0x8067};
 memcpy((void*)(p-4),c,sizeof c);}
static inline void fi(void){asm volatile("fence rw,rw;fence.i");}
static inline long br(ul p,long o){return ((fn)(p-4))(o);}
static inline void warm(ul p){((fn)(p+16))(0);} /* the ret: warms the line only */
static void __attribute__((noinline)) h_const(void){asm volatile(".rept 64\n beq x0,x0,1f\n nop\n1:\n.endr");}
static void __attribute__((noinline)) h_rand(ul r){asm volatile(".rept 32\n andi t1,%0,1\n srli %0,%0,1\n beqz t1,1f\n nop\n1:\n.endr":"+r"(r)::"t1");}
static int H=0;
static inline long ex(ul p,long o){if(H==1)h_const();else if(H==2)h_rand(rnd()>>7);return br(p,o);}
static int cpu(void){unsigned c=99;long r=syscall(SYS_getcpu,&c,0,0);return r?-1:(int)c;}
static int cmp(const void*a,const void*b){long x=*(long*)a,y=*(long*)b;return x<y?-1:x>y;}
