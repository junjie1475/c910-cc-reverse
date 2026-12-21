#include "jit.h"
#ifndef MAP_FIXED
#define MAP_FIXED 0x10
#endif
/* single op runner: warm call, timed-by-callee call; every op takes the identical path */
typedef struct{u64 warm,entry,a3,a4,a5,out;}op;
static __attribute__((noinline,aligned(512))) void runops(op*o,long n){
  register op*s2 __asm__("s2")=o; register long s3 __asm__("s3")=n;
  __asm__ volatile(".option push\n.option norvc\n1:\n ld a6,0(s2)\n li t1,1\n fence\n jalr ra,0(a6)\n ld a7,8(s2)\n ld a3,16(s2)\n ld a4,24(s2)\n ld a5,32(s2)\n fence\n jalr ra,0(a7)\n fence\n sd a0,40(s2)\n addi s2,s2,48\n addi s3,s3,-1\n bnez s3,1b\n.option pop"
   :"+r"(s2),"+r"(s3)::"ra","t0","t1","a0","a1","a2","a3","a4","a5","a6","a7","memory");}
static op O[4096];static int no;
static void add(u8*warm,u8*entry,u64 a3,u64 a4){O[no++]=(op){(u64)warm,(u64)entry,a3,a4,1,0};}
static void S(u8*l,u64 cond){add(l+56,l,(u64)(l+TOFF),cond);} /* site probe */
static void go(void){fencei();runops(O,no);}
static void nops(u8*a,int n){for(int i=0;i<n;i++)p32(a+4*i,0x13);}
#define PO 24
static u8*RET; /* a plain ret */
static void*mapat(u64 a,u64 sz){void*p=mmap((void*)a,sz,PROT_READ|PROT_WRITE|PROT_EXEC,MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED,-1,0);return p==MAP_FAILED||(u64)p!=a?0:p;}
int main(int c,char**v){
  u8*A=arena(1<<26);int m=atoi(v[1]);RET=A+0x3f0800+60;p32(RET,0x8067);printf("runops %p A %p\n",(void*)runops,A);


  { setvbuf(stdout,0,_IOLBF,0);
    u64 bs[]={0x2A5A5A000ull,0x123457000ull,0x1F0F00000ull};int bi=atoi(v[2]);
    u8*pg=(u8*)bs[bi];if(!mapat(bs[bi],8192)){puts("mapfail");return 1;}
    u8*P=pg+0x480+PO,*s=pg+0x400,*T=pg+0x780;nops(s,64);p32(s,0xC0002073|(11<<7));p32(P,e_beq(14,0,(int)(T-P)));
    nops(T,48);p32(T+192,0xC0002073|(12<<7));p32(T+196,0x40000033|(11<<20)|(12<<15)|(10<<7));p32(T+200,0x8067);
    #define XP() add(T+200,s,0,0)
    no=0;for(int i=0;i<60;i++)XP();go();printf("BASE P=%p trained %lu %lu\n",P,O[58].out,O[59].out);
    /* t[0]: P after Q=nops (control)  t[1]: P after Q=beq ->Q+8  t[2]: Q=beq -> Q+16 */
    #define TRY(Q) do{u8 sv[20];memcpy(sv,Q,20);for(int z=0;z<3;z++){nops(Q,4);p32(Q+16,0x8067);if(z)p32(Q,e_beq(0,0,z==1?8:16));\
      no=0;for(int k=0;k<6;k++)XP();add(RET,Q,0,0);XP();XP();go();t[z]=O[7].out;t2[z]=O[8].out;pre=O[5].out;}memcpy(Q,sv,20);}while(0)
    u64 t[3],t2[3],pre=0;
    if(m==1){for(int d=9;d<=45;d++){u8*Q=(u8*)((u64)P^(1ull<<d));if(d>=12&&!mapat((u64)Q&~4095ull,8192)){printf("d%d mapfail\n",d);continue;}
        TRY(Q);printf("d%d pre %lu | nopQ %lu,%lu | beqQ+8 %lu,%lu | beqQ+16 %lu,%lu\n",d,pre,t[0],t2[0],t[1],t2[1],t[2],t2[2]);}}
    else{u32 x=4242+bi;static int h[3][3][128];
      #define RN() (x=x*1103515245u+12345,(x>>12)&0xffff)
      for(int i=0;i<450;i++){int cl=i%3;u64 hi=((u64)RN()&0xfff)<<25;if(!hi)hi=1ull<<25;
        u64 mid=((u64)(RN()|(1u<<(RN()%16)))&0xffff)<<9,low=(u64)(1+RN()%255)<<1;
        u64 mask=hi|(cl==1?mid:0)|(cl==0?low|(i&8?mid:0):0);u8*Q=(u8*)((u64)P^mask);if(!mapat((u64)Q&~4095ull,8192))continue;
        TRY(Q);for(int z=0;z<3;z++)h[cl][z][t[z]>127?127:t[z]]++;}
      const char*cn[]={"[8:1] differ","[8:1] same,[24:9] differ","[24:1] same,[36:25] differ"},*zn[]={"Q=nop","Q=beq+8","Q=beq+16"};
      for(int a=0;a<3;a++)for(int z=0;z<3;z++){printf("HIST %-28s %-9s:",cn[a],zn[z]);for(int k=0;k<128;k++)if(h[a][z][k])printf(" %dcyc x%d",k,h[a][z][k]);puts("");}
    }}
}
