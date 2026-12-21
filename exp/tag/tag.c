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

  if(m==1||m==2){ /* exposed beq P: 27=hit, 29=hit with stale target (decode fix), 35=BTB miss (execute redirect) */
    u64 bs[]={0x2A5A5A000ull,0x123457000ull,0x1F0F00000ull};
    for(int bi=0;bi<3;bi++){u8*pg=(u8*)bs[bi];if(!mapat(bs[bi],8192)){puts("mapfail");continue;}
      u8*P=pg+0x480+PO,*s=pg+0x400,*T=pg+0x780;nops(s,64);p32(s,0xC0002073|(11<<7));p32(P,e_beq(14,0,(int)(T-P)));
      nops(T,48);p32(T+192,0xC0002073|(12<<7));p32(T+196,0x40000033|(11<<20)|(12<<15)|(10<<7));p32(T+200,0x8067);
      #define XP() add(T+200,s,0,0)
      no=0;for(int i=0;i<60;i++)XP();go();printf("BASE P=%p trained %lu %lu\n",P,O[58].out,O[59].out);
      if(m==1){for(int d=1;d<=62;d++){u8*Q=(u8*)((u64)P^(1ull<<d));if(d<6)continue;
          if(d>=12&&!mapat((u64)Q&~4095ull,8192)){printf(" d%d:mapfail",d);continue;}
          u8 sv[12];memcpy(sv,Q,12);p32(Q,e_beq(0,0,8));p32(Q+4,0x13);p32(Q+8,0x8067);
          no=0;for(int i=0;i<4;i++)XP();for(int r=0;r<4;r++){add(RET,Q,0,0);XP();XP();XP();add(RET,RET,0,0);XP();}go();
          printf(" d%d:",d);for(int r=0;r<4;r++)printf("%s%lu",r?",":"",O[4+6*r+1].out);printf("(%lu)",O[4+6*3+5].out);memcpy(Q,sv,12);}
        puts("");}
      else{u32 x=777+bi;int h[3][3]={{0}};int other=0;
        #define RN() (x=x*1103515245u+12345,(x>>12)&0xffff)
        for(int i=0;i<450;i++){int cl=i%3;u64 hi=((u64)RN()&0xfff)<<25; if(cl==2&&!hi)hi=1ull<<25;
          u64 mid=((u64)(RN()|(1u<<(RN()%16)))&0xffff)<<9,low=(u64)(1+RN()%255)<<1;
          u64 mask=hi|(cl==2?0:(cl==1||i&8)?mid:0)|(cl==0?low:0);u8*Q=(u8*)((u64)P^mask);u64 qp=(u64)Q&~4095ull;
          if((mask>>12)==0)continue; if(!mapat(qp,8192))continue;
          p32(Q,e_beq(0,0,8));p32(Q+4,0x13);p32(Q+8,0x8067);no=0;for(int k=0;k<4;k++)XP();add(RET,Q,0,0);XP();go();
          u64 t=O[5].out;int o=t<=27?0:t<=31?1:2;h[cl][o]++;
          if((cl==0&&o)||(cl==1&&o!=2)||(cl==2&&o!=1)){if(other++<10)printf(" unexpected cl%d mask %lx t%lu pre %lu\n",cl,mask,t,O[3].out);}}
        printf("RANDOM rows=class(PC[8:1] differ / [8:1] same,[24:9] differ / [24:1] same,[36:25] differ) cols=(27 unaffected / 29 stale target / 35 miss)\n");
        for(int k=0;k<3;k++)printf("   %d %d %d\n",h[k][0],h[k][1],h[k][2]);}
    }}
  if(m==3){ /* P correctly predicted & unresolved while younger Q evicts it; does P's resolve/commit re-insert? */
    const char*qn[]={"nop","j_alias","beq_alias","j_other_set","beq_other_set"};
    for(int q=0;q<5;q++)for(int nd=0;nd<=12;nd+=4)for(int k=0;k<4;k++){u8*P=A+0x300000+0x40*k+0x1000*q,*QL=P+0x600+((q>=3)?0x20:0),*D=P+0x800+0x100;
      nops(P,16);p32(P,0xC0002073|(11<<7));p32(P+4,0x00000613);p32(P+PO,e_beq(14,0,24));p32(P+48,e_beq(12,0,(int)(QL+4-(P+48)))|0x1000);
      p32(P+52,0xC0002073|(12<<7));p32(P+56,0x40000033|(11<<20)|(12<<15)|(10<<7));p32(P+60,0x8067);
      nops(QL,24);if(q)p32(QL+PO,q&1?e_jal(0,8):e_beq(0,0,8));p32(QL+PO+8,0x8067);
      nops(D,20);for(int i=0;i<nd;i++)p32(D+4*i,0x02674733);/*div a4,a4,t1*/p32(D+4*nd,0x00100613);p32(D+4*nd+4,e_jal(0,(int)(P+8-(D+4*nd+4))));
      no=0;for(int i=0;i<30;i++)add(P+60,P,0,0);
      for(int i=0;i<20;i++){add(RET,D,0,0);for(int j=0;j<4;j++)add(P+60,P,0,0);}go();
      printf("UNRES Q=%-13s ndiv=%2d set%d:",qn[q],nd,k);for(int i=12;i<20;i++)printf(" %lu/%lu",O[30+5*i+1].out,O[30+5*i+4].out);puts("");}
  }
  if(m==4){ /* low index bits, order-reversed repeats */
    u8*P=A+0x100000+0x80;site(P,PO,BEQ);no=0;for(int i=0;i<40;i++)S(P,0);go();
    for(int pass=0;pass<4;pass++)for(int d=9;d<=12;d++){int n=0;printf("pass%d d%d evicting v:",pass,d);
      for(int i=0;i<256;i++){int vv=pass==0?i:pass==1?255-i:(i*(pass==2?37:91)+11)&255;u8*Q=(u8*)(((u64)(P+PO))^(1ull<<d)^((u64)vv<<1));u8 sv[12];memcpy(sv,Q,12);
        p32(Q,e_beq(0,0,8));p32(Q+4,0x13);p32(Q+8,0x8067);no=0;for(int j=0;j<6;j++)S(P,0);add(RET,Q,0,0);S(P,0);go();if(O[7].out>=15)printf(" %x",vv),n++;memcpy(Q,sv,12);}
      printf(" (n=%d)\n",n);}
  }
}
