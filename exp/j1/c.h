#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <pthread.h>
#include <unistd.h>
#include <errno.h>
#include <sys/mman.h>
#include <sys/syscall.h>
#include <time.h>
typedef uint64_t u64; typedef volatile uint8_t vu8;
#define FENCE() asm volatile("fence rw,rw":::"memory")
static inline u64 cyc(void){u64 x;asm volatile("rdcycle %0":"=r"(x)::"memory");return x;}
/* timed load: address-dep on first timer, second timer dep on data */
static inline u64 tload(const void*p){u64 a,b,v;
 asm volatile("fence\n rdcycle %0\n fence\n xor %2,%0,%0\n add %2,%2,%3\n ld %2,0(%2)\n fence\n xor %2,%2,%2\n add %2,%2,zero\n rdcycle %1\n fence":"=&r"(a),"=&r"(b),"=&r"(v):"r"(p):"memory");return b-a;}
static inline void ld(const void*p){u64 v;asm volatile("ld %0,0(%1)":"=r"(v):"r"(p):"memory");}
enum{NOP,FLUSH,CLEAN,INVAL,ZERO,PFR,PFW,PFI,FENCEI,THCIVA,THCALL,THCVA,THIVA,SFL1,SFL1ALL,SFDISC,SFENCE,SYSIC,MSYNC,MADV,HWPROBE,TSO,PAUSE,NTL,NOPS};
static const char*on[]={"nop","cbo.flush","cbo.clean","cbo.inval","cbo.zero","prefetch.r","prefetch.w","prefetch.i","fence.i","th.dcache.civa","th.dcache.ciall","th.dcache.cva","th.dcache.iva","cflush.d.l1.rs1","cflush.d.l1.x0","cdiscard.d.l1","sfence.vma","sys_flush_icache","msync_inval","madvise_dontneed","sys_hwprobe","fence.tso","pause","ntl.all+ld"};
#define CBO(n) asm volatile(".insn i 0x0f,2,x0,%0," #n::"r"(p):"memory")
static inline __attribute__((always_inline)) long op(int o,void*p){long r=0;switch(o){
case NOP:asm volatile("nop");break;
case INVAL:CBO(0);break;case CLEAN:CBO(1);break;case FLUSH:CBO(2);break;case ZERO:CBO(4);break;
case PFI:asm volatile(".insn s 0x13,6,x0,0(%0)"::"r"(p):"memory");break;
case PFR:asm volatile(".insn s 0x13,6,x1,0(%0)"::"r"(p):"memory");break;
case PFW:asm volatile(".insn s 0x13,6,x3,0(%0)"::"r"(p):"memory");break;
case FENCEI:asm volatile(".word 0x0000100f":::"memory");break;
case THCIVA:asm volatile(".insn r 0x0b,0,1,x0,%0,x7"::"r"(p):"memory");break;
case THCVA:asm volatile(".insn r 0x0b,0,1,x0,%0,x5"::"r"(p):"memory");break;
case THIVA:asm volatile(".insn r 0x0b,0,1,x0,%0,x6"::"r"(p):"memory");break;
case THCALL:asm volatile(".word 0x0030000b":::"memory");break;
case SFL1:asm volatile("mv a0,%0\n .word 0xfc050073"::"r"(p):"a0","memory");break;
case SFL1ALL:asm volatile(".word 0xfc000073":::"memory");break;
case SFDISC:asm volatile("mv a0,%0\n .word 0xfc250073"::"r"(p):"a0","memory");break;
case SFENCE:asm volatile("sfence.vma":::"memory");break;
case SYSIC:r=syscall(259,p,(char*)p+64,0);break;
case MSYNC:r=msync((void*)((u64)p&~4095ul),4096,MS_INVALIDATE|MS_SYNC);break;
case MADV:r=madvise((void*)((u64)p&~4095ul),4096,MADV_DONTNEED);break;
case HWPROBE:{static struct{int64_t k;u64 v;}q[8];for(int i=0;i<8;i++)q[i].k=i;r=syscall(258,q,8,0,0,0);if(r==0)for(int i=0;i<8;i++)printf("hwprobe %ld=%lx\n",(long)q[i].k,(long)q[i].v);break;}
case TSO:asm volatile(".word 0x8330000f":::"memory");break;
case PAUSE:asm volatile(".word 0x0100000f":::"memory");break;
case NTL:asm volatile(".insn r 0x33,0,0,x0,x0,x5\n ld zero,0(%0)"::"r"(p):"memory");break;
}return r;}
static int cmp(const void*a,const void*b){u64 x=*(u64*)a,y=*(u64*)b;return x<y?-1:x>y;}
static void stat(const char*n,u64*s,int k){qsort(s,k,8,cmp);double m=0;for(int i=0;i<k;i++)m+=s[i];
 printf("%-34s n=%d min=%lu p10=%lu med=%lu p90=%lu max=%lu mean=%.1f\n",n,k,s[0],s[k/10],s[k/2],s[k*9/10],s[k-1],m/k);fflush(stdout);}
static u64 rs=88172645463325252ull;static inline u64 rnd(void){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return rs;}
static void*mm(size_t n){void*p=mmap(0,n,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);if(p==MAP_FAILED){printf("mmap fail\n");exit(3);}return p;}
