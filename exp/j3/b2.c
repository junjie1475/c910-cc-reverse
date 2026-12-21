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
static void ENTRY(uintptr_t at, uintptr_t L){ w32(at,0x00008f93); NOPS(at+4,32); JFAR(at+4,L,11); }
/* stub: addi a0,a0,-1; beqz a0,+8; jal L (or jalr a1); jalr x0,0(t6) */
static void STUB(uintptr_t at, uintptr_t L){ NOPS(at,48); w32(at,0xfff50513); w32(at+4,enc_b(0,10,0,8)); JFAR(at+8,L,11); w32(at+12,(31<<15)|0x67); }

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
  } else if(!strcmp(s,"upd")){
    int gs[]={0,1,2,3,4,6,8,12,16,24,32,48,64,-1};
    for(int i=0;gs[i]>=0;i++){ upd_test('J',gs[i],1); upd_test('J',gs[i],0); }
    for(int i=0;gs[i]>=0;i++){ upd_testB(gs[i],1); upd_testB(gs[i],0); }
    for(int i=0;i<4;i++){ upd_test('J',gs[i],1); upd_test('J',gs[i],0); }
  }
  return 0;
}
