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
  if(m==1){
    enum{BT,BN,JJ,JT0,JR0,JRT1,JRA,JRT0,NP,ROK,RBAD,JRALT,NK};
    static const char*n[]={"beq_taken","beq_nottaken","j","jal_t0","jr_a3","jalr_t1_a3","jalr_ra_a3","jalr_t0_a3","nop","ret_RASok","ret_RASbad","jr_a3_alt_target"};
    for(int e=0;e<NK;e++)for(int ctl=0;ctl<2;ctl++)for(int k=0;k<8;k++){
      u8*P=A+0x100000+64*k,*E=P+0x8000+0x400*e+0x200+0; if(ctl)E=(u8*)((u64)E^0x40);
      site(P,PO,BEQ);site(E,PO,NOPK);u32 w[]={benc(BEQ,24),benc(BEQ,24),benc(J,24),benc(JALC,24),0x00068067,0x00068367,0x000680e7,0x000682e7,0x13,0x8067,0x8067,0x00068067};
      p32(E+PO,w[e]);
      if(e==JRA){p32(E+8,0x00008293);p32(E+56,0x00028067);} /* save ra in t0, return jr t0 */
      if(e==RBAD){nops(E,14);p32(E+12,0x00008293);p32(E+16,0x00068093);p32(E+PO,0x8067);p32(E+48,0x00028067);}
      no=0;for(int i=0;i<40;i++)S(P,0);int st=no;
      for(int i=0;i<12;i++){u8*ent=e==ROK?E+8:E;add(E+60,ent,(u64)(E+TOFF)-((e==JRALT&&(0x6A5>>i&1))?8:0),e==BN);S(P,0);S(P,0);S(P,0);}
      go();printf("%s %-16s set%d:",ctl?"CTL":"EV ",n[e],k);for(int i=0;i<12;i++)printf(" %lu/%lu",(e==ROK||e==RBAD)?0:O[st+4*i].out,O[st+4*i+1].out);
      int bad=0;for(int i=0;i<12;i++)bad+=O[st+4*i+3].out>=15;printf(" (restored-miss %d)\n",bad);}
  }
  if(m==2){ /* index function with high bits */
    u64 bs[]={0x4000000000000000ull,0x123456000ull,0x2A5A5A000ull,0x0ull};
    for(int bi=0;bi<3;bi++){u64 pg=bs[bi]?bs[bi]:0;u8*P;if(bi==0)P=A+0x100000+0x80;else{if(!mapat(pg,8192)){printf("map base fail\n");continue;}P=(u8*)pg+0x880;}
      site(P,PO,BEQ);no=0;for(int i=0;i<40;i++)S(P,0);go();
      printf("BASE P=%p\n",P+PO);
      for(int d=9;d<=62;d++){u64 q0=((u64)(P+PO))^(1ull<<d);u8*qp=(u8*)(q0&~4095ull);
        if(d>=12&&!(bi==0&&d<24)){if(!mapat((u64)qp,8192)){printf(" d%d:mapfail",d);continue;}}
        printf(" d%d:",d);int cnt=0;
        for(int vv=0;vv<256;vv++){u8*Q=(u8*)(q0^((u64)vv<<1));
          if(d<12&&Q+12>P&&Q<P+64)continue;
          u8 sv[16];memcpy(sv,Q,12);p32(Q,e_beq(0,0,8));p32(Q+4,0x13);p32(Q+8,0x8067);
          no=0;for(int i=0;i<4;i++)S(P,0);add(RET,Q,0,0);S(P,0);go();
          if(O[3].out>=15)printf("[noise]");if(O[5].out>=15){printf("%s%x",cnt?",":"",vv);cnt++;}memcpy(Q,sv,12);}
        if(!cnt)printf("none");}
      puts("");}
  }
  if(m==3){ /* tight reuse: X miss then X again after d instrs */
    for(int it=1;it<=4;it++)for(int d=0;d<=8;d++){u8*G=A+0x200000+0x1000*d+0x80;nops(G,64);
      /* a5 = iterations; X at G+24 -> G+32; d nops; addi a5,-1; bnez a5 ->X ; rdcycle end */
      p32(G,0xC0002073|(11<<7));p32(G+24,e_beq(0,0,8));u8*q=G+32+4*d;p32(q,0xfff78793);p32(q+4,e_beq(0,15,(int)(G+24-(q+4)))|0x1000);
      p32(q+8,0xC0002073|(12<<7));p32(q+12,0x40000033|(11<<20)|(12<<15)|(10<<7));p32(q+16,0x8067);
      u8*X=G+0x8200+24,*Y=G+0x8240+24;u8*qq[2]={Y,X};for(int i=0;i<2;i++){p32(qq[i],e_beq(0,0,8));p32(qq[i]+4,0x13);p32(qq[i]+8,0x8067);}
      printf("REUSE iters=%d d=%d",it,d);
      for(int a=0;a<2;a++){no=0;for(int i=0;i<60;i++){add(RET,qq[a],0,0);add(q+16,G,0,0);O[no-1].a5=it;}go();printf(" %s: %lu %lu %lu",a?"X-evicted":"kept",O[no-5].out,O[no-3].out,O[no-1].out);}
      puts("");}
  }
  if(m==4){ /* retarget with exposed front end */
    for(int kind=BEQ;kind<=J;kind++)for(int k=0;k<4;k++){u8*P=A+0x280000+0x40*k;u8*s=P-128;u8*T[2]={P+0x200-0x40*k,P+0x600-0x40*k};
      nops(s,48);p32(s,0xC0002073|(11<<7));for(int t=0;t<2;t++){nops(T[t],64);p32(T[t]+192,0xC0002073|(12<<7));p32(T[t]+196,0x40000033|(11<<20)|(12<<15)|(10<<7));p32(T[t]+200,0x8067);}
      printf("RETARGET %s set%d:",kn[kind],k);
      for(int ph=0;ph<8;ph++){int t=ph&1;p32(P+PO,benc(kind,(int)(T[t]-(P+PO))));no=0;for(int i=0;i<(ph<2?30:5);i++){add(T[t]+200,s,0,0);}go();
        printf(" |%c",'A'+t);for(int i=0;i<5;i++)printf(" %lu",O[no-5+i].out);}
      puts("");
      printf("  rewrite-same-target control:");for(int ph=0;ph<3;ph++){p32(P+PO,benc(kind,(int)(T[1]-(P+PO))));no=0;for(int i=0;i<4;i++)add(T[1]+200,s,0,0);go();for(int i=0;i<4;i++)printf(" %lu",O[i].out);printf(" |");}puts("");}
  }
}
