#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <sys/mman.h>
typedef uint64_t u64; typedef uint32_t u32; typedef uint16_t u16; typedef uint8_t u8;
/* One 64-byte "site": +0 rdcycle a1; nops; P: branch ->T; nops; T=+48: rdcycle a2; sub a0,a2,a1; +56 ret */
enum {BEQ,J,JR,CALLR,NOPK,JALC};
static const char*kn[]={"beq","j","jr","jalr_ra","nop","jal_t0"};
#define TOFF 48
static u32 e_beq(int rs1,int rs2,int o){return ((o>>12&1)<<31)|((o>>5&63)<<25)|(rs2<<20)|(rs1<<15)|((o>>1&15)<<8)|((o>>11&1)<<7)|0x63;}
static u32 e_jal(int rd,int o){return ((o>>20&1)<<31)|((o>>1&1023)<<21)|((o>>11&1)<<20)|((o>>12&255)<<12)|(rd<<7)|0x6f;}
static u32 e_jalr(int rd,int rs){return (rs<<15)|(rd<<7)|0x67;}
static void p32(u8*a,u32 v){memcpy(a,&v,4);}
static void p16(u8*a,u16 v){memcpy(a,&v,2);}
static u32 benc(int kind,int o){
  switch(kind){case BEQ:return e_beq(14,0,o);case J:return e_jal(0,o);case JR:return e_jalr(0,13);
  case CALLR:return e_jalr(5,13);case JALC:return e_jal(5,o);} return 0x13;}
static void site(u8*l,int off,int kind){
  p32(l,0xC0002073|(11<<7));
  int i=4; while(i<TOFF){ if(i==off){p32(l+i,benc(kind,TOFF-off));i+=4;}
    else if((i&2)||i+2==off){p16(l+i,1);i+=2;} else if(i+4<=TOFF){p32(l+i,0x13);i+=4;} else {p16(l+i,1);i+=2;} }
  p32(l+48,0xC0002073|(12<<7)); p32(l+52,0x40000033|(11<<20)|(12<<15)|(10<<7));
  p32(l+56,0x00008067); p32(l+60,0x00008067);
}
static inline void fencei(void){__asm__ volatile("fence\n fence.i":::"memory");}
#define CLOB "ra","t0","a1","a2","a5","memory"
/* warm the I-line via its +56 ret, then timed run */
static __attribute__((noinline)) u64 probe(u8*l,u64 cond){
  register u64 a0 __asm__("a0")=0; register u64 a3 __asm__("a3")=(u64)(l+TOFF); register u64 a4 __asm__("a4")=cond;
  register u64 w __asm__("a6")=(u64)(l+56); register u64 e __asm__("a7")=(u64)l;
  __asm__ volatile(".option push\n.option norvc\n fence\n jalr ra,0(a6)\n fence\n jalr ra,0(a7)\n fence\n.option pop"
   :"+r"(a0):"r"(a3),"r"(a4),"r"(w),"r"(e):CLOB);
  return a0;}
#define TAKEN 0
#define NOTTK 1
static u8*arena(u64 sz){u8*p=mmap(0,sz+(1<<24),PROT_READ|PROT_WRITE|PROT_EXEC,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
  if(p==MAP_FAILED){puts("mmap fail");exit(1);} return (u8*)(((u64)p+(1<<24)-1)&~((1ull<<24)-1));}
