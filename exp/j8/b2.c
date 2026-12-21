#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <sys/mman.h>

static inline uint64_t rdcyc(void){ uint64_t x; asm volatile("rdcycle %0":"=r"(x)::"memory"); return x; }
static inline uint64_t rdins(void){ uint64_t x; asm volatile("rdinstret %0":"=r"(x)::"memory"); return x; }

static uint32_t enc_jal(int rd, long off){
  return (((off>>20)&1)<<31)|(((off>>1)&0x3ff)<<21)|(((off>>11)&1)<<20)|(((off>>12)&0xff)<<12)|(rd<<7)|0x6f; }
static uint32_t enc_b(int f3, int rs1, int rs2, long off){
  return (((off>>12)&1)<<31)|(((off>>5)&0x3f)<<25)|(rs2<<20)|(rs1<<15)|(f3<<12)|(((off>>1)&0xf)<<8)|(((off>>11)&1)<<7)|0x63; }
static uint16_t enc_cj(long off){
  uint16_t c=0xA001;
  c|=((off>>11)&1)<<12; c|=((off>>4)&1)<<11; c|=((off>>8)&3)<<9; c|=((off>>10)&1)<<8;
  c|=((off>>6)&1)<<7; c|=((off>>7)&1)<<6; c|=((off>>1)&7)<<3; c|=((off>>5)&1)<<2; return c; }

/* ---- written-range tracking ---- */
#define MAXW 4096
static uintptr_t wa[MAXW], wb[MAXW]; static int nw;
static int bad;
static void track(uintptr_t a, uintptr_t b){ if(nw<MAXW){wa[nw]=a;wb[nw]=b;nw++;} else bad=1; }
static void wipe(void){ for(int i=0;i<nw;i++) memset((void*)wa[i],0,wb[i]-wa[i]); nw=0; bad=0; }
static void w16(uintptr_t a, uint16_t v){ *(volatile uint16_t*)a=v; track(a,a+2); }
static void w32(uintptr_t a, uint32_t v){ w16(a,v&0xffff); w16(a+2,v>>16); }
static int inr(long d,long lim){ return d>=-lim && d<lim; }
static void J(uintptr_t at, uintptr_t t){ long d=(long)(t-at); if(!inr(d,1L<<20)){bad=1;return;} w32(at,enc_jal(0,d)); }
static void CALL(uintptr_t at, uintptr_t t){ long d=(long)(t-at); if(!inr(d,1L<<20)){bad=1;return;} w32(at,enc_jal(1,d)); }
static void CJ(uintptr_t at, uintptr_t t){ long d=(long)(t-at); if(!inr(d,2048)){bad=1;return;} w16(at,enc_cj(d)); }
static void BEQ(uintptr_t at, uintptr_t t){ long d=(long)(t-at); if(!inr(d,4096)){bad=1;return;} w32(at,enc_b(0,0,0,d)); }
static void BNE0(uintptr_t at, uintptr_t t){ long d=(long)(t-at); if(!inr(d,4096)){bad=1;return;} w32(at,enc_b(1,0,0,d)); } /* never taken */
static void BNEZT1(uintptr_t at, uintptr_t t){ long d=(long)(t-at); if(!inr(d,4096)){bad=1;return;} w32(at,enc_b(1,6,0,d)); }
static void JR(uintptr_t at, int rs){ w32(at,(rs<<15)|0x67); }          /* jalr x0,0(rs) */
static void JALR_RA(uintptr_t at, int rs){ w32(at,(rs<<15)|(1<<7)|0x67); } /* jalr ra,0(rs) */
static void RET(uintptr_t at){ w32(at,0x00008067); }
static void NOP4(uintptr_t at){ w32(at,0x00000013); }
static void NOPS(uintptr_t at, int bytes){ for(int i=0;i<bytes;i+=2) w16(at+i,0x0001); }
static void JFAR(uintptr_t at, uintptr_t t, int reg){ long d=(long)(t-at); if(inr(d,1L<<20)) J(at,t); else JR(at,reg); }
/* entry: mv t6,ra ; jal L */
static void ENTRY(uintptr_t at, uintptr_t L){ w32(at,0x00008f93); w32(at+4,0x00100f13); w32(at+8,0x07b00e93); w32(at+12,0x00000e13); NOPS(at+16,32); JFAR(at+16,L,11); }
/* stub: addi a0,a0,-1; beqz a0,+8; jal L (or jalr a1); jalr x0,0(t6) */
static void STUB(uintptr_t at, uintptr_t L){ NOPS(at,48); w32(at,0xfff50513); w32(at+4,enc_b(0,10,0,8)); JFAR(at+8,L,11); w32(at+12,(31<<15)|0x67); }


static uint32_t R_(int f7,int rs2,int rs1,int f3,int rd){ return (f7<<25)|(rs2<<20)|(rs1<<15)|(f3<<12)|(rd<<7)|0x33; }
static uint32_t I_(int imm,int rs1,int f3,int rd){ return ((imm&0xfff)<<20)|(rs1<<15)|(f3<<12)|(rd<<7)|0x13; }
#define T1 6
#define T3 28
#define T4 29
#define T5 30
typedef long (*fn_t)(long, uintptr_t, uintptr_t, uintptr_t, uintptr_t, uintptr_t);
static uintptr_t A2,A3,A4,A5;
static int cmpd(const void*a,const void*b){ double x=*(double*)a,y=*(double*)b; return x<y?-1:x>y; }
/* run: entry E, loop L; returns median cycles/iter */
static double run(const char *tag, uintptr_t E, uintptr_t L, long it){
  if(bad){ printf("%s BUILD-FAIL\n",tag); wipe(); return -1; }
  asm volatile("fence.i":::"memory");
  fn_t f=(fn_t)(void*)E;
  f(it/4+2, L, A2,A3,A4,A5);
  double c[5], ins[5];
  for(int r=0;r<5;r++){ uint64_t c0=rdcyc(),i0=rdins(); f(it,L,A2,A3,A4,A5); uint64_t c1=rdcyc(),i1=rdins();
    c[r]=(double)(c1-c0)/it; ins[r]=(double)(i1-i0)/it; }
  qsort(c,5,sizeof(double),cmpd);
  printf("%-34s cyc/it min=%.3f med=%.3f max=%.3f ins/it=%.2f\n",tag,c[0],c[2],c[4],ins[2]); fflush(stdout);
  wipe();
  return c[2];
}

static uint8_t *R0; static size_t RSZ=(size_t)24<<20;
#define IT 3000

/* A: index-bit pair test.  X -> Y=X+off -> stub(near Y) -> X */
static void idx_test(char k, long off){
  uintptr_t X=(uintptr_t)R0+0x10000, Y=X+off, S=Y+0x100, E=S+0x80;
  char tag[64]; snprintf(tag,64,"idx %c off=%ld(0x%lx)",k,off,off);
  NOPS(X,16); NOPS(Y,16);
  if(k=='C'){ CJ(X,Y); CJ(Y,S);} else { J(X,Y); J(Y,S);}
  STUB(S,X); ENTRY(E,X); run(tag,E,X,IT);
}
static void idx_none(void){ /* single-branch control */
  uintptr_t X=(uintptr_t)R0+0x10000, S=X+0x100, E=S+0x80;
  NOPS(X,16); J(X,S); STUB(S,X); ENTRY(E,X); run("idx single (control)",E,X,IT);
}

/* B: tag test. same-target calls at X and Y=X+dist. diff=1: Y calls G instead of F */
static uintptr_t mapat(uintptr_t a, size_t sz){
  void *p=mmap((void*)a,sz,PROT_READ|PROT_WRITE|PROT_EXEC,MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED,-1,0);
  if(p==MAP_FAILED||(uintptr_t)p!=a) return 0;
  return a; }
static void tag_test(long dist_lo, int sh, int diff){
  uintptr_t X=(uintptr_t)R0+0x100000;
  uintptr_t Y = X + ((uintptr_t)1<<sh) + dist_lo;
  if(sh>=23){ if(!mapat(Y & ~0xffffUL, 0x10000)){ printf("tag sh=%d mmap fail\n",sh); return; } }
  uintptr_t F=X-0x800+0x40, G=X-0x800+0x80, S=X-0x400+0x100, E=X-0x400+0x190;
  char tag[80]; snprintf(tag,80,"tag 2^%d+%ld %s",sh,dist_lo,diff?"difftgt":"sametgt");
  A2=Y; A3=S; A4=F; A5=G;
  NOPS(X,16); NOPS(Y,16); RET(F); RET(G);
  long dF=(long)(F-Y); int far=!inr(dF,1L<<20);
  if(!far){ CALL(X,F); J(X+4,Y); if(diff) CALL(Y,G); else CALL(Y,F); NOP4(Y+4); NOP4(Y+8); J(Y+12,S); }
  else { JALR_RA(X,14); JR(X+4,12); JALR_RA(Y, diff?15:14); NOP4(Y+4); NOP4(Y+8); JR(Y+12,13); }
  STUB(S,X); ENTRY(E,X); run(tag,E,X,IT);
}

/* C: insertion test. X: jal P ; P: jal Y ; Y: <type> ; Y+16: jal stub.  Y at X+yoff */
static void ins_test(char ty, long yoff){
  uintptr_t X=(uintptr_t)R0+0x200000, P=X+0x1000+128, Y=X+yoff, S=X+0x1000+0x100, E=X+0x1000+0x180, F=X+0x1000+0x1c0;
  char tag[64]; snprintf(tag,64,"ins type=%c yoff=%ld",ty,yoff);
  NOPS(X,16); NOPS(P,16); NOPS(Y,32);
  J(X,P);
  A2=Y+16;
  if(ty=='R'){ CALL(P,Y); J(P+4,S); RET(Y); }
  else {
    J(P,Y);
    switch(ty){
      case 'T': w32(Y,enc_jal(0,4)); break;       /* jal x0,+4 : taken to fallthrough */
      case 'K': w32(Y,enc_b(0,0,0,4)); break;     /* beq x0,x0,+4 */
      case 'c': w16(Y,enc_cj(2)); break;          /* c.j +2 */
      case 'N': BNE0(Y,Y+16); break;               /* never-taken cond */
      case 'I': JR(Y,12); break;                   /* indirect jalr to Y+16 */
      case 'D': J(Y,Y+16); break;                  /* normal taken jump (redirect) */
      case 'L': CALL(Y,F); RET(F); w32(Y+4,enc_jal(0,12)); break; /* call F, F rets to Y+4, jal Y+16 */
      case 'Z': break;                              /* no branch */
    }
    J(Y+16,S);
  }
  STUB(S,X); ENTRY(E,X); run(tag,E,X,IT);
}

/* D: update timing.  S0: li t1,2; jal b | b: <jal|beq> T | T: addi t1,-1; nop*g; bnez t1,b; jal E | E: jal stub */
static void upd_test(char bk, int g, int alias){
  uintptr_t X=(uintptr_t)R0+0x300000;
  uintptr_t S0=X+0x1000+400-4, b=X, T=X+0x2000+4, Ee=X+0x3000+(alias?0:300), S=X+0x1000+440, E=X+0x1000+0x1e0+0x200;
  char tag[64]; snprintf(tag,64,"upd b=%c g=%d %s",bk,g,alias?"ALIAS":"ctrl");
  NOPS(S0,16); NOPS(b,16); NOPS(T,4*g+32); NOPS(Ee,16);
  w32(S0,0x00200313); J(S0+4,b);
  if(bk=='B') BEQ(b,T); else if(bk=='J') J(b,T); else { bad=1; }
  if(bk=='B'){ /* BEQ range 4KB: T must be close; move T */ }
  w32(T,0xfff30313); for(int i=0;i<g;i++) NOP4(T+4+4*i); BNEZT1(T+4+4*g,b); J(T+8+4*g,Ee);
  J(Ee,S); STUB(S,S0); ENTRY(E,S0); run(tag,E,S0,IT);
}
/* variant for B-kind with nearby T (beq range) */
static void upd_testB(int g, int alias){
  uintptr_t X=(uintptr_t)R0+0x400000;
  uintptr_t S0=X+0x1000+400-4, b=X, T=X+0x800+4, Ee=X+0x3000+(alias?0:300), S=X+0x1000+440, E=X+0x1000+0x1e0+0x200;
  char tag[64]; snprintf(tag,64,"upd b=B g=%d %s",g,alias?"ALIAS":"ctrl");
  NOPS(S0,16); NOPS(b,16); NOPS(T,4*g+32); NOPS(Ee,16);
  w32(S0,0x00200313); J(S0+4,b);
  BEQ(b,T);
  w32(T,0xfff30313); for(int i=0;i<g;i++) NOP4(T+4+4*i); BNEZT1(T+4+4*g,b); J(T+8+4*g,Ee);
  J(Ee,S); STUB(S,S0); ENTRY(E,S0); run(tag,E,S0,IT);
}


/* ===== job4 tests ===== */
/* far alias test with direct branches: X:<k> -> X+0x40: jalr a2 -> Y:<k> -> Y+0x80: jalr a3 -> stub */
static void far_test(char k, int sh, long lo){
  uintptr_t X=(uintptr_t)R0+0x100000, Y=X+((uintptr_t)1<<sh)+lo, S=X-0x300, E=X-0x280;
  if(sh>=23){ if(!mapat(Y & ~0xffffUL, 0x10000)){ printf("far sh=%d mmap fail\n",sh); return; } }
  char tag[64]; snprintf(tag,64,"far %c 2^%d+%ld",k,sh,lo);
  A2=Y; A3=S;
  NOPS(X,16); NOPS(Y,16); NOPS(X+0x40,8); NOPS(Y+0x80,8);
  if(k=='B'){ BEQ(X,X+0x40); BEQ(Y,Y+0x80);} else { J(X,X+0x40); J(Y,Y+0x80);} 
  JR(X+0x40,12); JR(Y+0x80,13);
  STUB(S,X); ENTRY(E,X); run(tag,E,X,IT);
}
static void far_none(char k){
  uintptr_t X=(uintptr_t)R0+0x100000, S=X-0x300, E=X-0x280;
  char tag[64]; snprintf(tag,64,"far %c single",k);
  A2=S; NOPS(X,16); NOPS(X+0x40,8);
  if(k=='B') BEQ(X,X+0x40); else J(X,X+0x40);
  JR(X+0x40,12); STUB(S,X); ENTRY(E,X); run(tag,E,X,IT);
}

/* upd2: fixed-position T branch. S0: [div t4,t4,t5]*nd ; li t1,2 ; jal b
   b: <J: jal Ts | B: beq x0,x0,Ts | D: beq t3,t3,Ts>
   Ts = Tb-4-4g-(dep?4:0): addi t1,t1,-1 ; [add t3,t4|x0,x0] ; nop*g ; Tb: bnez t1,b ; Tb+4: jal Ee
   Ee: jal S ; S: stub -> S0 */
static void upd2(char bk, int g, int nd, int dep, int alias){
  uintptr_t X=(uintptr_t)R0+0x500000;
  uintptr_t b=X, Tb=X+0x800+256, Ee=X+0x3000+(alias?0:300), S=X+0x1000+440, E=X+0x1000+0x3e0;
  uintptr_t S0=X+0x1000+400-4-4*nd;
  int extra=(bk=='D')?4:0;
  uintptr_t Ts=Tb-4-4*g-extra;
  char tag[80]; snprintf(tag,80,"upd2 b=%c g=%d nd=%d %s %s",bk,g,nd,bk=='D'?(dep?"dep":"nodep"):"",alias?"ALIAS":"ctrl");
  NOPS(S0,4*nd+16); NOPS(b,16); NOPS(Ts,Tb-Ts+16); NOPS(Ee,16);
  for(int i=0;i<nd;i++) w32(S0+4*i,R_(1,T5,T4,4,T4));
  w32(S0+4*nd,0x00200313); J(S0+4*nd+4,b);
  if(bk=='J') J(b,Ts); else if(bk=='B') BEQ(b,Ts); else w32(b,enc_b(0,T3,T3,(long)(Ts-b)));
  w32(Ts,0xfff30313);
  if(bk=='D') w32(Ts+4,R_(0,0,dep?T4:0,0,T3));
  for(int i=0;i<g;i++) NOP4(Ts+4+extra+4*i);
  BNEZT1(Tb,b); J(Tb+4,Ee);
  J(Ee,S); STUB(S,S0); ENTRY(E,S0); run(tag,E,S0,nd?1000:IT);
}

/* twice: chain A (K at stride 8) run twice, then chain B (aliasing or not) run twice */
static void twice(int K, int alias, char k){
  uintptr_t X=(uintptr_t)R0+0x600000;
  uintptr_t A=X, B=X+4096+(alias?0:256), C=X+400, C2=X+4096+432, S0=X+0x2000+460-4, S=X+0x2000+480-4, E=X+0x3000;
  char tag[64]; snprintf(tag,64,"twice %c K=%d %s",k,K,alias?"ALIAS":"ctrl");
  for(int i=0;i<K;i++){ NOPS(A+8*i,8); NOPS(B+8*i,8); }
  for(int i=0;i<K;i++){ uintptr_t na=(i<K-1)?A+8*(i+1):C, nb=(i<K-1)?B+8*(i+1):C2;
    if(k=='B'){ BEQ(A+8*i,na); BEQ(B+8*i,nb);} else { J(A+8*i,na); J(B+8*i,nb);} }
  NOPS(C,24); NOPS(C2,24);
  w32(C,0xfff30313); BNEZT1(C+4,A); w32(C+8,0x00200313); J(C+12,B);
  w32(C2,0xfff30313); BNEZT1(C2+4,B); J(C2+8,S);
  NOPS(S0,16); w32(S0,0x00200313); J(S0+4,A);
  STUB(S,S0); ENTRY(E,S0); run(tag,E,S0,IT);
}

/* indirect insertion: X: jal P ; P: jal Ys ; Ys..: xorshift ; Y: jalr t3 (t3 = a2 + {0|16}) ; Y+16/Y+32: jal S */
static void ins_ind(int rnd, long yoff){
  uintptr_t X=(uintptr_t)R0+0x200000, P=X+0x1000+128, Y=X+yoff, S=X+0x1000+0x100, E=X+0x1000+0x180;
  char tag[64]; snprintf(tag,64,"insind %s yoff=%ld",rnd?"random":"const",yoff);
  uintptr_t Ys=Y-32;
  NOPS(X,16); NOPS(P,16); NOPS(Ys,80);
  J(X,P); J(P,Ys);
  w32(Ys+0,I_(13,T5,1,T3)); w32(Ys+4,R_(0,T3,T5,4,T5)); w32(Ys+8,I_(7,T5,5,T3)); w32(Ys+12,R_(0,T3,T5,4,T5));
  w32(Ys+16,I_(17,T5,1,T3)); w32(Ys+20,R_(0,T3,T5,4,T5)); w32(Ys+24,I_(rnd?16:0,T5,7,T3)); w32(Ys+28,R_(0,12,T3,0,T3));
  JR(Y,T3); A2=Y+16;
  J(Y+16,S); J(Y+32,S);
  STUB(S,X); ENTRY(E,X); run(tag,E,X,IT);
}

/* ===== job5 tests ===== */
/* u3: commit blocker (mul chain, not loop-carried) older than B1.
   S0: mul t4,t5,t5 ; [mul t4,t4,t5]*(m-1) ; li t1,2 ; jal b
   b: <J|B> Ts ; Ts: addi t1,-1 ; nop*g ; Tb: bnez t1,b ; jal Ee ; Ee: jal S ; S: stub->S0 */
static void u3(char bk, int g, int m, int alias){
  uintptr_t X=(uintptr_t)R0+0x700000;
  uintptr_t b=X, Tb=X+0x800+256, Ee=X+0x3000+(alias?0:300), S=X+0x1000+440, E=X+0x1000+0x3e0;
  uintptr_t S0=X+0x1000+400-4-4*m;
  uintptr_t Ts=Tb-4-4*g;
  char tag[80]; snprintf(tag,80,"u3 b=%c g=%d m=%d %s",bk,g,m,alias?"ALIAS":"ctrl");
  NOPS(S0,4*m+16); NOPS(b,16); NOPS(Ts,Tb-Ts+16); NOPS(Ee,16);
  for(int i=0;i<m;i++) w32(S0+4*i, i==0?R_(1,T5,T5,0,T4):R_(1,T5,T4,0,T4));
  w32(S0+4*m,0x00200313); J(S0+4*m+4,b);
  if(bk=='J') J(b,Ts); else BEQ(b,Ts);
  w32(Ts,0xfff30313);
  for(int i=0;i<g;i++) NOP4(Ts+4+4*i);
  BNEZT1(Tb,b); J(Tb+4,Ee);
  J(Ee,S); STUB(S,S0); ENTRY(E,S0); run(tag,E,S0,IT);
}
/* full: n compressed jumps: pass A at 4i (i<n/2), then pass B at 4i+2, all within 2*n bytes */
static void full(int n, int spread){
  uintptr_t X=(uintptr_t)R0+0x10000, S=X+0x700, E=S+0x80;
  char tag[64]; snprintf(tag,64,"full n=%d %s",n,spread?"stride4(1KB span)":"halfword-packed(512B span)");
  static uintptr_t a[600]; int h=n/2;
  if(!spread){ for(int i=0;i<h;i++){ a[i]=X+4*i; a[h+i]=X+4*i+2; } }
  else { for(int i=0;i<n;i++) a[i]=X+4*i; }
  for(int i=0;i<n;i++) NOPS(a[i]&~3UL,4);
  for(int i=0;i<n;i++) CJ(a[i], i<n-1?a[i+1]:S);
  STUB(S,X); ENTRY(E,X); run(tag,E,X,600);
}

/* ===== job6 tests ===== */
/* u4: no conditional branches in the measured path (calls/returns only).
   S0: [mul chain m] ; jal C1
   C1: call F ; nop*g ; C2: call F ; nop*P ; jal Ee
   F=b: <J: jal F2 | B: beq x0,x0,F2> ; F2: ret
   Ee: jal S ; S: stub -> S0 */
static void u4(char bk, int g, int m, int P, int alias){
  uintptr_t X=(uintptr_t)R0+0x800000;
  uintptr_t b=X, F2=X+64, C1=X+0x1000+128, C2=C1+4+4*g, JE=C2+4+4*P;
  uintptr_t Ee=X+0x3000+(alias?0:300), S=X+0x2000+440, E=X+0x2000+0x3e0;
  uintptr_t S0=X+0x2000+400-4*m;
  char tag[80]; snprintf(tag,80,"u4 b=%c g=%d m=%d P=%d %s",bk,g,m,P,alias?"ALIAS":"ctrl");
  NOPS(S0,4*m+16); NOPS(b,16); NOPS(F2,16); NOPS(C1,JE-C1+16); NOPS(Ee,16);
  for(int i=0;i<m;i++) w32(S0+4*i, i==0?R_(1,T5,T5,0,T4):R_(1,T5,T4,0,T4));
  J(S0+4*m,C1);
  if(bk=='J') J(b,F2); else BEQ(b,F2);
  RET(F2);
  CALL(C1,b); for(int i=0;i<g;i++) NOP4(C1+4+4*i);
  CALL(C2,b); for(int i=0;i<P;i++) NOP4(C2+4+4*i);
  J(JE,Ee); J(Ee,S); STUB(S,S0); ENTRY(E,S0); run(tag,E,S0,IT);
}
/* wp: wrong-path insertion.  X: jal C ; C: call F ; F: addi ra,ra,(wrong?8:0) ; ret
   C+4: W (jal Wt, or nop if !w) ; C+8: nop ; C+12: jal S ; Wt: nops ; jal S
   alias: C+4 at same index as X */
static void wp(int w, int wrong, int alias){
  uintptr_t X0=(uintptr_t)R0+0x900000, X=X0;
  uintptr_t C= alias? X0+0x1000-4 : X0+0x1000+252;
  uintptr_t F=X0+0x1000+320, Wt=X0+0x3000+200, S=X0+0x2000+440, E=X0+0x2000+0x3e0;
  char tag[80]; snprintf(tag,80,"wp W=%s %s %s",w?"jal":"none",wrong?"wrongpath":"correctpath",alias?"ALIAS":"ctrl");
  NOPS(X,16); NOPS(C,32); NOPS(F,16); NOPS(Wt,32);
  J(X,C); CALL(C,F); w32(F,I_(wrong?8:0,1,0,1)); RET(F+4);
  if(w) J(C+4,Wt);
  J(C+12,S); J(Wt+8,S);
  STUB(S,X); ENTRY(E,X); run(tag,E,X,IT);
}

/* ===== job7 tests ===== */
/* u5: like u4 but blocker = div chain (nd divs, first independent per iteration) */
static void u5(char bk, int nd, int alias){
  uintptr_t X=(uintptr_t)R0+0x800000; int P=128, g=0;
  uintptr_t b=X, F2=X+64, C1=X+0x1000+128, C2=C1+4+4*g, JE=C2+4+4*P;
  uintptr_t Ee=X+0x3000+(alias?0:300), S=X+0x2000+440, E=X+0x2000+0x3e0;
  uintptr_t S0=X+0x2000+400-4*nd;
  char tag[80]; snprintf(tag,80,"u5 b=%c nd=%d %s",bk,nd,alias?"ALIAS":"ctrl");
  NOPS(S0,4*nd+16); NOPS(b,16); NOPS(F2,16); NOPS(C1,JE-C1+16); NOPS(Ee,16);
  for(int i=0;i<nd;i++) w32(S0+4*i, i==0?R_(1,T5,T5,4,T4):R_(1,T5,T4,4,T4));
  J(S0+4*nd,C1);
  if(bk=='J') J(b,F2); else BEQ(b,F2);
  RET(F2);
  CALL(C1,b); CALL(C2,b); for(int i=0;i<P;i++) NOP4(C2+4+4*i);
  J(JE,Ee); J(Ee,S); STUB(S,S0); ENTRY(E,S0); run(tag,E,S0,IT);
}
/* u6: B2 depends on the blocker result; B1 does not.
   S0: div chain nd ; jal C1 ; C1: call b ; add t3,(dep?t4:x0),x0 ; call b ; add t3,x0,x0 ; nop*P ; jal Ee
   b: beq t3,t3,F2 ; F2: ret */
static void u6(int nd, int dep, int alias){
  uintptr_t X=(uintptr_t)R0+0x800000; int P=128;
  uintptr_t b=X, F2=X+64, C1=X+0x1000+128, JE=C1+16+4*P;
  uintptr_t Ee=X+0x3000+(alias?0:300), S=X+0x2000+440, E=X+0x2000+0x3e0;
  uintptr_t S0=X+0x2000+400-4*nd;
  char tag[80]; snprintf(tag,80,"u6 nd=%d %s %s",nd,dep?"dep":"nodep",alias?"ALIAS":"ctrl");
  NOPS(S0,4*nd+16); NOPS(b,16); NOPS(F2,16); NOPS(C1,JE-C1+16); NOPS(Ee,16);
  for(int i=0;i<nd;i++) w32(S0+4*i, i==0?R_(1,T5,T5,4,T4):R_(1,T5,T4,4,T4));
  J(S0+4*nd,C1);
  w32(b,enc_b(0,T3,T3,(long)(F2-b))); RET(F2);
  CALL(C1,b); w32(C1+4,R_(0,0,dep?T4:0,0,T3)); CALL(C1+8,b); w32(C1+12,R_(0,0,0,0,T3));
  for(int i=0;i<P;i++) NOP4(C1+16+4*i);
  J(JE,Ee); J(Ee,S); STUB(S,S0); ENTRY(E,S0); run(tag,E,S0,IT);
}
/* wp2: long wrong path (ret depends on a div). W at C+4: 'J' jal Wt, 'B' beq x0,x0,Wt, 'N' none */
static void wp2(char w, int wrong, int alias){
  uintptr_t X0=(uintptr_t)R0+0x900000, X=X0;
  uintptr_t C= alias? X0+0x1000-4 : X0+0x1000+252;
  uintptr_t F=X0+0x1000+320, Wt=X0+0x1800+200, S=X0+0x2000+440, E=X0+0x2000+0x3e0;
  char tag[80]; snprintf(tag,80,"wp2 W=%c %s %s",w,wrong?"wrongpath":"correctpath",alias?"ALIAS":"ctrl");
  NOPS(X,16); NOPS(C,32); NOPS(F,16); NOPS(Wt,32);
  J(X,C); CALL(C,F);
  w32(F,R_(1,T5,T5,4,T4)); w32(F+4, wrong?I_(3,T4,1,T4):I_(0,T4,7,T4)); w32(F+8,R_(0,T4,1,0,1)); RET(F+12);
  if(w=='J') J(C+4,Wt); else if(w=='B') BEQ(C+4,Wt);
  J(C+12,S); J(Wt+8,S);
  STUB(S,X); ENTRY(E,X); run(tag,E,X,IT);
}
static void lat(void){
  long x=3,y=1; uint64_t c0=rdcyc();
  for(int i=0;i<100;i++) asm volatile(".rept 100\n mul %0,%0,%1\n .endr":"+r"(x):"r"(y));
  uint64_t c1=rdcyc();
  for(int i=0;i<20;i++) asm volatile(".rept 100\n div %0,%0,%1\n .endr":"+r"(x):"r"(y));
  uint64_t c2=rdcyc();
  printf("lat mul=%.3f cyc  div=%.3f cyc (x=%ld)\n",(c1-c0)/10000.0,(c2-c1)/2000.0,x);
}

/* ===== job8 tests ===== */
/* wp3: wrong-path insertion. ret mispredicted every time (ra += 8 in F), optionally delayed by a mul chain (m).
   W (type w) at C+pos on the wrong path; correct path continues at C+12. */
static void wp3(char w, int pos, int m, int alias){
  uintptr_t X0=(uintptr_t)R0+0x900000, X=X0;
  uintptr_t C= alias? X0+0x1000-pos : X0+0x1000+256-pos;
  uintptr_t F=X0+0x1000+320, Wt=X0+0x1800+200, S=X0+0x2000+440, E=X0+0x2000+0x3e0;
  char tag[80]; snprintf(tag,80,"wp3 W=%c pos=%d m=%d %s",w,pos,m,alias?"ALIAS":"ctrl");
  NOPS(X,16); NOPS(C,32); NOPS(F,4*m+16); NOPS(Wt,32);
  J(X,C); CALL(C,F);
  if(m==0){ w32(F,I_(8,1,0,1)); RET(F+4); }
  else { for(int i=0;i<m;i++) w32(F+4*i, i==0?R_(1,T5,T5,0,T4):R_(1,T5,T4,0,T4));
         w32(F+4*m,I_(3,T4,1,T4)); w32(F+4*m+4,R_(0,T4,1,0,1)); RET(F+4*m+8); }
  if(w=='J') J(C+pos,Wt); else if(w=='B') BEQ(C+pos,Wt);
  J(C+12,S); J(Wt+8,S);
  STUB(S,X); ENTRY(E,X); run(tag,E,X,IT);
}

int main(int argc,char**argv){
  uint8_t *m=mmap(0,RSZ+(4<<20),PROT_READ|PROT_WRITE|PROT_EXEC,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
  if(m==MAP_FAILED){ perror("mmap"); return 1; }
  R0=(uint8_t*)(((uintptr_t)m+(4<<20)-1)&~(uintptr_t)((4<<20)-1));
  printf("region %p\n",R0);
  const char *s=argc>1?argv[1]:"idx";
  if(!strcmp(s,"idx")){
    idx_none();
    long Ds[]={0,2,4,8,16,32,64,128,256,-1};
    for(int rep=0;rep<2;rep++){
      for(int i=0;Ds[i]>=0;i++) idx_test('C',512+Ds[i]);
      for(int i=1;Ds[i]>=0;i++) idx_test('C',Ds[i]==2?6:Ds[i]); /* non-alias near controls */
      for(int i=0;Ds[i]>=0;i++) idx_test('J',512+Ds[i]);
      for(int i=0;Ds[i]>=0;i++) idx_test('J',4096+Ds[i]);
      idx_test('C',1024); idx_test('C',1024+2); idx_test('C',1536+2); idx_test('C',1536+4);
      idx_test('J',1024+4); idx_test('J',2048+128); idx_test('J',65536); idx_test('J',65536+2); idx_test('J',65536+8); idx_test('J',65536+256);
    }
  } else if(!strcmp(s,"tag")){
    for(int sh=9;sh<=40;sh++){ tag_test(0,sh,0); tag_test(0,sh,1); tag_test(256,sh,0); if(sh==9||sh==19||sh==20||sh==30) { tag_test(0,sh,0); } }
  } else if(!strcmp(s,"ins")){
    const char *ty="ZDTKcNIRL";
    for(int rep=0;rep<2;rep++) for(const char*p=ty;*p;p++){ ins_test(*p,512); ins_test(*p,704); }
    for(const char*p=ty;*p;p++) ins_test(*p,512*5);
  } else if(!strcmp(s,"far")){
    far_none('J'); far_none('B');
    for(int sh=9;sh<=44;sh++){ far_test('J',sh,0); far_test('J',sh,256); far_test('B',sh,0); far_test('B',sh,256); }
  } else if(!strcmp(s,"updJ")){
    int gs[]={0,1,2,3,4,5,6,8,10,12,16,24,32,48,-1};
    for(int i=0;gs[i]>=0;i++){ upd2('J',gs[i],0,0,1); upd2('J',gs[i],0,0,0); }
    for(int i=0;gs[i]>=0;i++){ upd2('B',gs[i],0,0,1); upd2('B',gs[i],0,0,0); }
  } else if(!strcmp(s,"updD")){
    int nds[]={0,2,4,8,-1};
    for(int i=0;nds[i]>=0;i++) for(int dep=1;dep>=0;dep--){ upd2('D',0,nds[i],dep,1); upd2('D',0,nds[i],dep,0); }
    for(int dep=1;dep>=0;dep--){ upd2('D',8,4,dep,1); upd2('D',8,4,dep,0); }
  } else if(!strcmp(s,"twice")){
    int Ks[]={1,2,4,8,16,-1};
    for(int i=0;Ks[i]>=0;i++){ twice(Ks[i],1,'J'); twice(Ks[i],0,'J'); }
    for(int i=0;Ks[i]>=0;i++){ twice(Ks[i],1,'B'); twice(Ks[i],0,'B'); }
  } else if(!strcmp(s,"insind")){
    for(int rep=0;rep<2;rep++){ ins_ind(1,512); ins_ind(1,704); ins_ind(0,512); ins_ind(0,704); }
    ins_test('Z',512); ins_test('D',512); ins_test('I',512);
  } else if(!strcmp(s,"u3J")){
    int ms[]={0,1,2,3,4,5,6,8,10,12,16,-1};
    for(int gi=0;gi<2;gi++){ int g=gi?8:1; for(int i=0;ms[i]>=0;i++){ u3('J',g,ms[i],1); u3('J',g,ms[i],0);} }
  } else if(!strcmp(s,"u3B")){
    int ms[]={0,1,2,3,4,5,6,8,10,12,16,-1};
    for(int gi=0;gi<2;gi++){ int g=gi?8:1; for(int i=0;ms[i]>=0;i++){ u3('B',g,ms[i],1); u3('B',g,ms[i],0);} }
  } else if(!strcmp(s,"full")){
    int ns[]={64,128,192,240,256,-1};
    for(int i=0;ns[i]>=0;i++) full(ns[i],0);
    full(128,1); full(192,1); full(256,1);
  } else if(!strcmp(s,"u4J")||!strcmp(s,"u4B")){
    char bk=s[2]; int ms[]={0,1,2,3,4,5,6,8,10,12,-1};
    for(int gi=0;gi<2;gi++){ int g=gi?16:0; for(int i=0;ms[i]>=0;i++){ u4(bk,g,ms[i],128,1); u4(bk,g,ms[i],128,0);} }
    u4(bk,0,0,0,1); u4(bk,0,0,0,0); u4(bk,0,8,0,1); u4(bk,0,8,0,0);
  } else if(!strcmp(s,"wp")){
    for(int rep=0;rep<2;rep++) for(int w=0;w<2;w++) for(int wr=1;wr>=0;wr--){ wp(w,wr,1); wp(w,wr,0); }
  } else if(!strcmp(s,"u5")){
    lat();
    for(int k=0;k<2;k++){ char bk=k?'B':'J'; for(int nd=0;nd<=3;nd++){ u5(bk,nd,1); u5(bk,nd,0);} }
  } else if(!strcmp(s,"u6")){
    for(int nd=0;nd<=2;nd++) for(int dep=1;dep>=0;dep--){ u6(nd,dep,1); u6(nd,dep,0); }
  } else if(!strcmp(s,"wp2")){
    const char *ws="NJB";
    for(int rep=0;rep<2;rep++) for(const char*p=ws;*p;p++) for(int wr=1;wr>=0;wr--){ wp2(*p,wr,1); wp2(*p,wr,0); }
  } else if(!strcmp(s,"wp3")){
    int m=atoi(argv[2]); const char *ws="NJB";
    for(int rep=0;rep<2;rep++) for(int pos=4;pos<=8;pos+=4) for(const char*p=ws;*p;p++){ wp3(*p,pos,m,1); wp3(*p,pos,m,0); }
  } else if(!strcmp(s,"upd")){
    int gs[]={0,1,2,3,4,6,8,12,16,24,32,48,64,-1};
    for(int i=0;gs[i]>=0;i++){ upd_test('J',gs[i],1); upd_test('J',gs[i],0); }
    for(int i=0;gs[i]>=0;i++){ upd_testB(gs[i],1); upd_testB(gs[i],0); }
    for(int i=0;i<4;i++){ upd_test('J',gs[i],1); upd_test('J',gs[i],0); }
  }
  return 0;
}
