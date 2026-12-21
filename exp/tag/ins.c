#include "jit.h"
/* untimed call */
static __attribute__((noinline)) void call(u8*e,u64 A3,u64 A4,u64 A5){
  register u64 a3 __asm__("a3")=A3; register u64 a4 __asm__("a4")=A4; register u64 a5 __asm__("a5")=A5; register u64 a7 __asm__("a7")=(u64)e;
  __asm__ volatile(".option push\n.option norvc\n fence\n li t1,1\n jalr ra,0(a7)\n fence\n.option pop":"+r"(a5),"+r"(a7):"r"(a3),"r"(a4):"ra","t0","t1","a0","a1","a2","memory");}
/* timed call w/o warm */
static __attribute__((noinline)) u64 tcall(u8*e,u64 A3,u64 A4){
  register u64 a0 __asm__("a0")=0; register u64 a3 __asm__("a3")=A3; register u64 a4 __asm__("a4")=A4; register u64 a7 __asm__("a7")=(u64)e;
  __asm__ volatile(".option push\n.option norvc\n fence\n jalr ra,0(a7)\n fence\n.option pop":"+r"(a0),"+r"(a7):"r"(a3),"r"(a4):"ra","t0","t1","a1","a2","a5","memory");return a0;}
static void nops(u8*a,int n){for(int i=0;i<n;i++)p32(a+4*i,0x13);}
#define PO 24
static u64 train(u8*P){u64 x=0;for(int i=0;i<40;i++)x=probe(P,TAKEN);return x;}
/* ---- evictor matrix ---- */
enum {E_BEQT,E_BEQN,E_J,E_JALC,E_JR,E_CALLR,E_NOP,E_RETOK,E_RETBAD,E_NE};
static const char*en[]={"beq_taken","beq_nottaken","j","jal_t0","jr_a3","jalr_t0_a3","nop","ret_RASok","ret_RASbad"};
static void mkE(u8*l,int e){
  switch(e){case E_BEQT:case E_BEQN:site(l,PO,BEQ);break;case E_J:site(l,PO,J);break;case E_JALC:site(l,PO,JALC);break;
  case E_JR:site(l,PO,JR);break;case E_CALLR:site(l,PO,CALLR);break;case E_NOP:site(l,PO,NOPK);break;
  case E_RETOK:nops(l,16);p32(l+PO,0x8067);break;
  case E_RETBAD:nops(l,16);p32(l+12,0x00008293);/*mv t0,ra*/p32(l+16,0x00068093);/*mv ra,a3*/p32(l+PO,0x8067);p32(l+48,0x00028067);/*jr t0: rs1=x5 =>RAS-type hint*/break;}}
static u64 runE(u8*l,int e){
  if(e==E_RETOK){call(l+8,0,0,0);return 0;} if(e==E_RETBAD){call(l,(u64)(l+48),0,0);return 0;}
  return probe(l,e==E_BEQN?NOTTK:TAKEN);}
/* ---- wrong path gadget: L = line holding M(+8) and Q(+24) ---- */
enum {Q_BEQT,Q_BEQDEP,Q_BEQN,Q_J,Q_JR,Q_NOP,Q_N};
static const char*qn[]={"beq_taken","beq_taken_cond_unresolved","beq_nottaken","j","jr","nop"};
static u32 chop(int c){return c==0?0x0267C7B3/*div a5,a5,t1*/:0x00078793/*addi a5,a5,0*/;}
static u8* mkG(u8*L,int q,int c,int n){ /* entry returned */
  nops(L,64); u8*M=L+8; for(int i=1;i<=n;i++)p32(M-4*i,chop(c));
  p32(M,e_beq(15,0,(int)(L+128-M))); p32(L+128,0x8067);
  u32 w=0x13; int o=16;/*QT=L+40*/
  switch(q){case Q_BEQT:case Q_BEQN:w=e_beq(14,0,o);break;case Q_BEQDEP:w=e_beq(15,0,o);break;case Q_J:w=e_jal(0,o);break;case Q_JR:w=e_jalr(0,13);break;}
  p32(L+24,w); p32(L+44,0x8067); return M-4*n;}
/* returns probe(P) after running gadget; wp=1 => Q only on wrong path */
static u64 gtrial(u8*P,u8*L,int q,int c,int n,int wp,u64*before){
  u8*en_=mkG(L,q,c,n); fencei(); u64 a4=(q==Q_BEQN)?1:0;
  for(int i=0;i<3;i++)call(en_,(u64)(L+40),a4,1); /* M not taken, warms I$ */
  call(L+128,0,0,0);
  *before=train(P); call(en_,(u64)(L+40),a4,wp?0:1);
  return probe(P,TAKEN);}
/* ---- exposed j ---- */
static u8* mkJX(u8*Pb,u8*T,int kind){ /* branch at Pb+PO, prefix 2 lines */
  u8*s=Pb-128; nops(s,64); p32(s,0xC0002073|(11<<7)); int o=(int)(T-(Pb+PO)); p32(Pb+PO,kind==JR?e_jalr(0,13):e_jal(0,o)); return s;}
static void mkT(u8*T){nops(T,64);p32(T+192,0xC0002073|(12<<7));p32(T+196,0x40000033|(11<<20)|(12<<15)|(10<<7));p32(T+200,0x8067);}
int main(int c,char**v){
  u8*A=arena(1<<27); int m=atoi(v[1]); u64 b; int sub=c>2?atoi(v[2]):0;
  u8*bases[6]={A+0x100000,A+0x100040,A+0x1000c0,A+0x103100,A+0x207140,A+0x5211c0};
  if(m==1){ /* evictor matrix, single execution; ctl = evictor displaced by one 64B set group */
    for(int e0=0;e0<E_NE;e0++)for(int ctl=0;ctl<2;ctl++){int e=(sub&&(e0==E_J||e0==E_JALC))?E_NOP:e0;printf("EV %-13s %s :",en[e],ctl?"diffset":"sameset");
      for(int k=0;k<6;k++){u8*P=bases[k];site(P,PO,BEQ);u8*E=P+0x8000+0x200*(e0+1)+(ctl?0x40:0);mkE(E,e);fencei();
        b=train(P);u64 t=runE(E,e);u64 a=probe(P,TAKEN),a2=probe(P,TAKEN);printf("  %lu(%lu)%lu,%lu",b,t,a,a2);}
      puts("");}
    /* repeated: evictor latency & whether P evicted at i-th execution, P restored in between */
    for(int e=0;e<E_NE;e++){for(int k=0;k<2;k++){u8*P=bases[k+1];u8*E=P+0x10000+0x200*(e+1);mkE(E,e);site(P,PO,BEQ);fencei();train(P);
      printf("REP %-13s:",en[e]);for(int i=0;i<14;i++){u64 t=runE(E,e);u64 a=probe(P,TAKEN);probe(P,TAKEN);probe(P,TAKEN);printf(" %lu/%lu",t,a);}puts("");}}
    /* repeated without P: jr executed back to back, then P */
    for(int e=0;e<E_NE;e++){u8*P=bases[1];u8*E=P+0x18000+0x200*(e+1);mkE(E,e);fencei();u64 r[4];int ns[4]={2,4,8,16};
      for(int j=0;j<4;j++){for(int i=0;i<30;i++)runE(E,e);train(P);for(int i=0;i<ns[j];i++)runE(E,e);r[j]=probe(P,TAKEN);}
      printf("WARMREP %-13s P after 2,4,8,16 execs: %lu %lu %lu %lu\n",en[e],r[0],r[1],r[2],r[3]);}
  }
  if(m==2){ /* wrong-path */
    for(int q=0;q<Q_N;q++)for(int wp=1;wp>=0;wp--){printf("WP %-26s %s :",qn[q],wp?"wrongpath":"rightpath");
      for(int k=0;k<6;k++){u8*P=bases[k];site(P,PO,BEQ);u64 a=gtrial(P,P+0x8000+0x400*(q+1),q,0,12,wp,&b);printf(" %lu>%lu",b,a);}
      printf("  | Q in other set:");for(int k=0;k<6;k++){u8*P=bases[k];site(P,PO,BEQ);u64 a=gtrial(P,P+0x8040+0x400*(q+1),q,0,12,wp,&b);printf(" %lu>%lu",b,a);}
      puts("");}
    for(int q=0;q<Q_N;q+=(q==0?3:2))for(int ch=0;ch<2;ch++){printf("WPSWEEP %s chain=%s:",qn[q],ch?"addi":"div");
      for(int n=0;n<=(ch?40:8);n++){u8*P=bases[1+n%3];site(P,PO,BEQ);u64 a=gtrial(P,P+0x20000+0x400*(n+1),q,ch,n,1,&b);printf(" %d:%lu",n,a);}puts("");}
    /* in-flight: P (correct,hit) older than M, M wrong path runs Q; does P's commit re-insert? */
    for(int withQ=0;withQ<2;withQ++)for(int withP=0;withP<2;withP++){printf("INFLIGHT Q_wrongpath=%s P_inflight=%d:",withQ?"beq_taken":"nop",withP);
      for(int k=0;k<6;k++){u8*P=bases[k];u8*L=P+0x40000+0x400*(withQ*2+withP);mkG(L,withQ?Q_BEQT:Q_NOP,0,0);
        /* prologue block D (other set): divs then j to P line or directly to M */
        u8*D=P+0x60000+0x400*(withQ*2+withP)+0x80;nops(D,64);for(int i=0;i<14;i++)p32(D+4*i,chop(0));
        p32(D+56,e_jal(0,0)); /* patched below */
        /* gadget-form of P line */
        #define GP() do{nops(P,16);p32(P+PO,benc(BEQ,TOFF-PO));p32(P+48,e_jal(0,(int)(L+8-(P+48))));}while(0)
        p32(D+56,e_jal(0,(int)((withP?P+16:L+8)-(D+56))));
        GP();fencei();for(int i=0;i<3;i++)call(D,0,0,1);call(L+128,0,0,0);
        site(P,PO,BEQ);fencei();b=train(P);
        GP();fencei();call(P+16,0,0,1);/*warm P line/Mline: M NT, runs Q right-path */
        for(int i=0;i<4;i++)call(P+16,0,0,1);
        /* restore P entry w/o Q: a5=0 path would run M; use site form */
        site(P,PO,BEQ);fencei();train(P);GP();fencei();
        /* I$ warm of P line without branch: jump to P+60(nop)->next line? skip; 14 divs cover the miss */
        call(D,0,0,0);
        site(P,PO,BEQ);fencei();u64 a=probe(P,TAKEN);printf(" %lu>%lu",b,a);}
      puts("");}
  }
  if(m==3){ /* placement bits by eviction */
    for(int bi=0;bi<3;bi++){u8*P=bases[bi*2+1];site(P,PO,BEQ);printf("BITEV base%d:",bi);
      for(int d=1;d<=25;d++){ if(d<6)continue; u8*Q=(u8*)((u64)P^(1ull<<d));site(Q,PO,BEQ);fencei();for(int i=0;i<4;i++)probe(Q,0);train(P);probe(Q,0);printf(" b%d:%lu",d,probe(P,0));}puts("");
      printf("LOWOFF base%d (Q=P+0x%x+delta):",bi,0x8000);
      for(int d=-16;d<=16;d+=2){u8*Q=P+0x8000;site(Q,PO+d,BEQ);fencei();for(int i=0;i<4;i++)probe(Q,0);train(P);u64 q=probe(Q,0);printf(" %d:%lu(q%lu)",d,probe(P,0),q);}puts("");}
    /* random deltas */
    u32 x=12345;int cc=0,cn=0,nc=0,nn=0;u8*P=bases[1];site(P,PO,BEQ);
    for(int i=0;i<300;i++){x=x*1103515245u+12345;u32 ln=(x>>8)&0x1ffff;/*lines within 8MB*/ x=x*1103515245u+12345; if((x>>16)&1)ln&=~7u,ln|=((u64)P>>6)&7;
      int off=8+4*((x>>18)%10);if((x>>25)&1)off=PO;u8*Q=A+0x800000+((u64)ln<<6);site(Q,off,BEQ);fencei();for(int j=0;j<4;j++)probe(Q,0);train(P);probe(Q,0);u64 t=probe(P,0);
      int pred=(((u64)(Q+off)^(u64)(P+PO))&0x1fc)==0; int ev=t>=15; if(pred&&ev)cc++;else if(pred)cn++;else if(ev){nc++;printf("unexpected evict Q=%p off%d t%lu\n",Q,off,t);}else nn++;}
    printf("RANDOM pred=conflict iff PC[8:2] equal: conflict&evicted %d conflict&kept %d noconf&evicted %d noconf&kept %d\n",cc,cn,nc,nn);
  }
  if(m==4){ /* tag / target sharing: Q=P+2^b branches to the SAME target as P */
    for(int bi=0;bi<3;bi++){u8*P=bases[bi*2];printf("TAGBEQ base%d:",bi);
      for(int d=6;d<=11;d++){u8*Q=P+(1<<d);site(P,PO,BEQ);site(Q,PO,BEQ);p32(Q+PO,e_beq(14,0,(int)(P+TOFF-(Q+PO))));fencei();
        for(int i=0;i<20;i++){probe(Q,0);probe(P,0);}u64 q=probe(Q,0),q2=probe(Q,0),p=probe(P,0);printf(" b%d:Q=%lu,%lu,P=%lu",d,q,q2,p);}puts("");
      /* low bits: same line rewritten, branch moved by delta, same T */
      printf("LOWTAG base%d:",bi);
      for(int d=-8;d<=8;d+=2){for(int r=0;r<10;r++){site(P,PO+d,BEQ);fencei();probe(P,0);probe(P,0);site(P,PO,BEQ);fencei();probe(P,0);probe(P,0);}
        site(P,PO+d,BEQ);fencei();u64 q=probe(P,0),q2=probe(P,0);printf(" %d:%lu,%lu",d,q,q2);}puts("");
      /* target change at same PC */
      printf("RETARGET base%d:",bi);
      site(P,PO,BEQ);fencei();train(P);site(P,PO,BEQ);fencei();printf(" same-rewrite:%lu |T-4:",probe(P,0));
      for(int r=0;r<3;r++){site(P,PO,BEQ);p32(P+PO,e_beq(14,0,TOFF-PO-4));fencei();for(int i=0;i<4;i++)printf(" %lu",probe(P,0));printf(" |T:");site(P,PO,BEQ);fencei();for(int i=0;i<4;i++)printf(" %lu",probe(P,0));printf(" |T-4:");}puts("");
      printf("NTKEEP base%d:",bi);train(P);for(int n=1;n<=4;n++){for(int i=0;i<n;i++)probe(P,NOTTK);printf(" afterNT%d:",n);for(int i=0;i<5;i++)printf(" %lu",probe(P,0));train(P);}puts("");
    }
    for(int kind=J;kind<=JR;kind++)for(int bi=0;bi<2;bi++){u8*P=A+0x2000000+bi*0x40040;u8*T=P+(1<<19)+0x100;mkT(T);
      u8*Ev=P+0x200;site(Ev,PO,BEQ);u8*Ec=P+0x240;site(Ec,PO,BEQ);u8*s=mkJX(P,T,kind);fencei();
      printf("JX %s first:",kn[kind]);for(int i=0;i<10;i++)printf(" %lu",tcall(s,(u64)T,0));
      printf(" | after alias beq:");for(int i=0;i<4;i++){probe(Ev,0);u64 a=tcall(s,(u64)T,0),b2=tcall(s,(u64)T,0);printf(" %lu,%lu",a,b2);}
      printf(" | after nonalias beq:");for(int i=0;i<4;i++){probe(Ec,0);u64 a=tcall(s,(u64)T,0),b2=tcall(s,(u64)T,0);printf(" %lu,%lu",a,b2);}puts("");
      printf("JXTAG %s:",kn[kind]);for(int d=9;d<=(kind==J?20:25);d++){u8*Q=P+(1<<d);if(d==19)T=P+(1<<18)+0x100,mkT(T);u8*sq=mkJX(Q,T,kind);s=mkJX(P,T,kind);fencei();
        for(int i=0;i<16;i++){tcall(sq,(u64)T,0);tcall(s,(u64)T,0);}u64 q=tcall(sq,(u64)T,0),q2=tcall(sq,(u64)T,0);printf(" b%d:%lu,%lu",d,q,q2);}puts("");}
  }
}
