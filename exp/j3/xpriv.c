#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <unistd.h>
#include <sched.h>
#include <sys/mman.h>
#include <sys/syscall.h>
#include <linux/bpf.h>
#ifndef MAP_FIXED_NOREPLACE
#define MAP_FIXED_NOREPLACE 0x100000
#endif
static inline long rdc(void){ long x; asm volatile("rdcycle %0":"=r"(x)::"memory"); return x; }
static inline long h8(void){ long x; asm volatile("csrr %0,hpmcounter8":"=r"(x)::"memory"); return x; }
static inline long h10(void){ long x; asm volatile("csrr %0,hpmcounter10":"=r"(x)::"memory"); return x; }
static inline long h11(void){ long x; asm volatile("csrr %0,hpmcounter11":"=r"(x)::"memory"); return x; }
static inline long h14(void){ long x; asm volatile("csrr %0,hpmcounter14":"=r"(x)::"memory"); return x; }
static struct bpf_insn P[4096]; static int np;
#define I(c,d,s,o,i) (P[np++]=(struct bpf_insn){.code=(c),.dst_reg=(d),.src_reg=(s),.off=(o),.imm=(i)})
static unsigned char img[2][65536]; static unsigned imglen[2]; static unsigned long ksym[2];
static int load(int slot,const char*name){
  union bpf_attr a; memset(&a,0,sizeof a); static char log[1<<20];
  a.prog_type=BPF_PROG_TYPE_SOCKET_FILTER; a.insns=(long)P; a.insn_cnt=np; a.license=(long)"GPL";
  int fd=syscall(SYS_bpf,BPF_PROG_LOAD,&a,sizeof a);
  if(fd<0){ a.log_buf=(long)log; a.log_size=sizeof log; a.log_level=1; fd=syscall(SYS_bpf,BPF_PROG_LOAD,&a,sizeof a);
    perror("load"); size_t L=strlen(log); printf("%s\n",log+(L>4000?L-4000:0)); exit(1); }
  struct bpf_prog_info info; memset(&info,0,sizeof info);
  info.nr_jited_ksyms=1; info.jited_ksyms=(long)&ksym[slot]; info.jited_prog_len=sizeof img[slot]; info.jited_prog_insns=(long)img[slot];
  memset(&a,0,sizeof a); a.info.bpf_fd=fd; a.info.info_len=sizeof info; a.info.info=(long)&info;
  syscall(SYS_bpf,BPF_OBJ_GET_INFO_BY_FD,&a,sizeof a); imglen[slot]=info.jited_prog_len;
  printf("%s: fd=%d insns=%d jited_len=%u ksym=%lx\n",name,fd,np,imglen[slot],ksym[slot]);
  char fn[256]; sprintf(fn,"%s/%s_%lx.bin",getenv("OUT"),name,ksym[slot]); FILE*f=fopen(fn,"wb"); fwrite(img[slot],1,imglen[slot],f); fclose(f);
  return fd;
}
static char tdata[4096];
static unsigned trun(int fd,int size,int rep){ union bpf_attr a; memset(&a,0,sizeof a);
  a.test.prog_fd=fd; a.test.data_in=(long)tdata; a.test.data_size_in=size; a.test.repeat=rep;
  if(syscall(SYS_bpf,BPF_PROG_TEST_RUN,&a,sizeof a)) perror("testrun"); return a.test.retval; }
typedef long (*jf)(void*);
/* map a copy of image slot at user address ua (same page offset as given) ; extra page after for stubs */
static unsigned long mb[64],ml[64]; static int nm_;
static void *mapcopy(int slot, unsigned long ua){
  unsigned long base=ua&~0xfffUL, end=(ua+imglen[slot]+0xfff)&~0xfffUL; end+=0x2000;
  void*p=mmap((void*)base,end-base,PROT_READ|PROT_WRITE|PROT_EXEC,MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED_NOREPLACE,-1,0);
  if(p!=(void*)base){ printf("mmap %lx failed (%p)\n",base,p); return NULL; }
  mb[nm_]=base; ml[nm_++]=end-base;
  memcpy((void*)ua,img[slot],imglen[slot]);
  return (void*)ua;
}
static void flush(void*a,size_t n){ __builtin___clear_cache((char*)a,(char*)a+n); }
/* stub: li a0,0 ; ret  (uncompressed) */
static void put_stub(unsigned long at){ uint32_t *s=(uint32_t*)at; s[0]=0x00000513; s[1]=0x00008067; }
/* patch every helper call (jalr ra / c.jalr) in copy at ua so it calls stub at st */
static int patch_calls(int slot, unsigned long ua, unsigned long st, int verbose){
  unsigned char *c=(unsigned char*)ua; unsigned L=imglen[slot];
  int off[20000], n=0; for(unsigned i=0;i<L;){ off[n++]=i; i+= ((c[i]&3)==3)?4:2; } off[n]=L;
  int np_=0;
  for(int k=0;k<n;k++){
    unsigned i=off[k]; int rs=-1, is32=0;
    if((c[i]&3)==3){ uint32_t x; memcpy(&x,c+i,4); if((x&0x7f)==0x67 && ((x>>7)&31)==1){ rs=(x>>15)&31; is32=1; } }
    else { uint16_t x; memcpy(&x,c+i,2); if((x&0xf003)==0x9002 && ((x>>2)&31)==0 && ((x>>7)&31)!=0){ rs=(x>>7)&31; } }
    if(rs<0) continue;
    /* walk back over instructions writing rs */
    int s=k; while(s>0){ unsigned j=off[s-1]; int rd=-1;
      if((c[j]&3)==3){ uint32_t x; memcpy(&x,c+j,4); int op=x&0x7f; if(op==0x37||op==0x17||op==0x13||op==0x1b||op==0x33) rd=(x>>7)&31; }
      else { uint16_t x; memcpy(&x,c+j,2); int q=x&3,f3=x>>13; if((q==1&&f3<=3)||(q==2&&f3==0)) rd=(x>>7)&31; }
      if(rd!=rs) break; s--; }
    unsigned st0=off[s], len=i-st0;
    if(verbose) printf("  call@%x rs=x%d seq@%x len=%u is32=%d\n",i,rs,st0,len,is32);
    long d=(long)st-(long)(ua+st0); long hi=(d+0x800)>>12, lo=d-(hi<<12);
    if(len>=8){
      uint32_t au=0x17|(rs<<7)|((uint32_t)hi<<12); uint32_t ad=0x13|(rs<<7)|(rs<<15)|((uint32_t)(lo&0xfff)<<20);
      memcpy(c+st0,&au,4); memcpy(c+st0+4,&ad,4);
      for(unsigned q=st0+8;q<i;){ if(i-q>=4){ uint32_t nop=0x13; memcpy(c+q,&nop,4); q+=4;} else { uint16_t cn=0x0001; memcpy(c+q,&cn,2); q+=2; } }
      if(is32){ uint32_t jr=0x67|(1<<7)|(rs<<15); memcpy(c+i,&jr,4); }
    } else if(len==4 && is32){
      uint32_t au=0x17|(rs<<7)|((uint32_t)hi<<12); uint32_t jr=0x67|(1<<7)|(rs<<15)|((uint32_t)(lo&0xfff)<<20);
      memcpy(c+st0,&au,4); memcpy(c+i,&jr,4);
    } else { printf("  cannot patch len=%u\n",len); return -1; }
    np_++;
  }
  return np_;
}
static int cmpl(const void*a,const void*b){ long x=*(long*)a,y=*(long*)b; return x<y?-1:x>y; }
#define R 1500
static long vc[R],v8[R],v10[R],v11[R],v14[R];
static void rep(const char*nm){
  double m8=0,m11=0; for(int i=0;i<R;i++){m8+=v8[i];m11+=v11[i];}
  qsort(vc,R,8,cmpl);qsort(v8,R,8,cmpl);qsort(v10,R,8,cmpl);qsort(v11,R,8,cmpl);qsort(v14,R,8,cmpl);
  printf("%-52s cyc med %6ld p10 %6ld | mis8 med %4ld mean %7.2f | h10 %4ld h11 med %4ld mean %7.2f | h14 %4ld\n",nm,vc[R/2],vc[R/10],v8[R/2],m8/R,v10[R/2],v11[R/2],m11/R,v14[R/2]);
}
static int fd1,fd2;
static uint32_t ctxNT[1024], ctxT[1024];
int main(){
  cpu_set_t s; CPU_ZERO(&s); CPU_SET(1,&s); sched_setaffinity(0,sizeof s,&s);
  for(int i=0;i<1024;i++){ ctxNT[i]=50; ctxT[i]=200; }
  /* P1: direction test: 8 x (40 always-taken prefix + 1 test branch taken iff len>100) */
  np=0; I(BPF_LDX|BPF_MEM|BPF_W,2,1,0,0); I(BPF_ALU64|BPF_MOV|BPF_K,3,0,0,0x7fffffff); I(BPF_ALU64|BPF_MOV|BPF_K,4,0,0,100);
  I(BPF_ALU64|BPF_MOV|BPF_K,0,0,0,0); I(BPF_ALU64|BPF_MOV|BPF_K,5,0,0,0);
  for(int t=0;t<8;t++){ for(int k=0;k<40;k++){ I(BPF_JMP|BPF_JNE|BPF_X,2,3,1,0); I(BPF_ALU64|BPF_MOV|BPF_X,5,2,0,0);} I(BPF_JMP|BPF_JGT|BPF_X,2,4,1,0); I(BPF_ALU64|BPF_ADD|BPF_K,0,0,0,1); }
  I(BPF_JMP|BPF_EXIT,0,0,0,0);
  fd1=load(0,"p1dir");
  printf("  kernel p1: size64 ret=%u (expect 8)  size214 ret=%u (expect 0)\n",trun(fd1,64,1),trun(fd1,214,1));
  /* P2: 4 x (40 prefix + helper call) */
  np=0; I(BPF_ALU64|BPF_MOV|BPF_X,6,1,0,0);
  for(int t=0;t<4;t++){ I(BPF_LDX|BPF_MEM|BPF_W,2,6,0,0); I(BPF_ALU64|BPF_MOV|BPF_K,3,0,0,0x7fffffff);
    for(int k=0;k<40;k++){ I(BPF_JMP|BPF_JNE|BPF_X,2,3,1,0); I(BPF_ALU64|BPF_MOV|BPF_X,5,2,0,0);} I(BPF_JMP|BPF_CALL,0,0,0,BPF_FUNC_get_prandom_u32); }
  I(BPF_ALU64|BPF_MOV|BPF_K,0,0,0,7); I(BPF_JMP|BPF_EXIT,0,0,0,0);
  fd2=load(1,"p2call"); printf("  kernel p2 ret=%u (expect 7)\n",trun(fd2,64,1));
  const unsigned long M38=(1UL<<38)-1;
  /* ---------- direction aliasing ---------- */
  unsigned long u0=ksym[0]&M38;
  int flips[]={14,16,18,20,22,24,26,28,30,32,34,36,37}; int nfl=13;
  jf c0=(jf)mapcopy(0,u0); if(!c0) return 1; flush((void*)(u0&~0xfffUL),imglen[0]+0x3000);
  jf cf[16];
  for(int f=0;f<nfl;f++){ unsigned long ua=u0^(1UL<<flips[f]); cf[f]=(jf)mapcopy(0,ua); if(cf[f]) flush((void*)(ua&~0xfffUL),imglen[0]+0x3000); }
  printf("  user copy u0=%lx ret NT=%ld T=%ld (expect 8,0)\n",u0,c0(ctxNT),c0(ctxT));
  printf("=== DIR: probe = user copy@u0 run once with NT data; trainer before each probe ===\n");
  for(int cond=-4; cond<nfl; cond++){
    char nm[96];
    if(cond==-4) sprintf(nm,"DIR trainer none");
    else if(cond==-3) sprintf(nm,"DIR trainer kernel p1 NT x4 (control)");
    else if(cond==-2) sprintf(nm,"DIR trainer kernel p1 T x4");
    else if(cond==-1) sprintf(nm,"DIR trainer user@u0 T x4 (pos ctrl)");
    else { if(!cf[cond]) continue; sprintf(nm,"DIR trainer user@u0^(1<<%d) T x4",flips[cond]); }
    for(int r=-100;r<R;r++){
      if(cond==-3) trun(fd1,64,4); else if(cond==-2) trun(fd1,214,4);
      else if(cond==-1){ for(int q=0;q<4;q++) c0(ctxT);} else if(cond>=0){ for(int q=0;q<4;q++) cf[cond](ctxT);}
      long a8=h8(),a11=h11(),a10=h10(),a14=h14(),t0=rdc(); c0(ctxNT); long t1=rdc(),b8=h8(),b11=h11(),b10=h10(),b14=h14();
      if(r>=0){vc[r]=t1-t0;v8[r]=b8-a8;v11[r]=b11-a11;v10[r]=b10-a10;v14[r]=b14-a14;}
    }
    rep(nm);
  }
  /* also probe user T after kernel NT trainer */
  for(int cond=0;cond<3;cond++){
    const char*nm[]={"DIRrev probeT trainer none","DIRrev probeT trainer kernel NT x4","DIRrev probeT trainer kernel T x4 (control)"};
    for(int r=-100;r<R;r++){
      if(cond==1) trun(fd1,64,4); else if(cond==2) trun(fd1,214,4);
      long a8=h8(),a11=h11(),a10=h10(),a14=h14(),t0=rdc(); c0(ctxT); long t1=rdc(),b8=h8(),b11=h11(),b10=h10(),b14=h14();
      if(r>=0){vc[r]=t1-t0;v8[r]=b8-a8;v11[r]=b11-a11;v10[r]=b10-a10;v14[r]=b14-a14;}
    }
    rep(nm[cond]);
  }
  printf("=== DIR kernel-probe: probe = kernel p1 NT x1 (counters around syscall incl. kernel), trainer = user copy ===\n");
  for(int cond=0;cond<4;cond++){
    const char*nm[]={"KDIR trainer none","KDIR trainer user@u0 NT x4 (control)","KDIR trainer user@u0 T x4","KDIR trainer user@u0^(1<<30) T x4"};
    for(int r=-100;r<R;r++){
      if(cond==1){for(int q=0;q<4;q++)c0(ctxNT);} else if(cond==2){for(int q=0;q<4;q++)c0(ctxT);} else if(cond==3){ int f=8; for(int q=0;q<4;q++)cf[f](ctxT);}
      long a8=h8(),a11=h11(),a10=h10(),a14=h14(),t0=rdc(); trun(fd1,64,1); long t1=rdc(),b8=h8(),b11=h11(),b10=h10(),b14=h14();
      if(r>=0){vc[r]=t1-t0;v8[r]=b8-a8;v11[r]=b11-a11;v10[r]=b10-a10;v14[r]=b14-a14;}
    }
    rep(nm[cond]);
  }
  for(int i=0;i<nm_;i++) munmap((void*)mb[i],ml[i]); nm_=0;
  /* ---------- indirect (helper call) aliasing ---------- */
  unsigned long w0=ksym[1]&M38;
  jf d0=(jf)mapcopy(1,w0); if(!d0) return 1;
  unsigned long pg_end=((w0+imglen[1]+0xfff)&~0xfffUL);
  unsigned long stA=pg_end+0x100, stB=pg_end+0x1a40;
  put_stub(stA); put_stub(stB);
  printf("  patch u-copy@%lx -> stubA %lx: %d calls\n",w0,stA,patch_calls(1,w0,stA,1));
  flush((void*)(w0&~0xfffUL),imglen[1]+0x3000);
  int iflips[]={16,20,24,30,37}; jf df[5];
  for(int f=0;f<5;f++){ unsigned long ua=w0^(1UL<<iflips[f]); df[f]=(jf)mapcopy(1,ua); if(!df[f]) continue;
    unsigned long pe=((ua+imglen[1]+0xfff)&~0xfffUL); put_stub(pe+0x100); put_stub(pe+0x1a40);
    patch_calls(1,ua,pe+0x1a40,0); flush((void*)(ua&~0xfffUL),imglen[1]+0x3000); }
  /* a second copy region at same low-38 as w0 is impossible; use in-place repatch variant: copy@w0 to stubB */
  printf("  user p2 copy ret=%ld (expect 7)\n",d0(ctxNT));
  printf("=== IND: probe = user copy@w0 (4 jalr -> stubA); trainer before each ===\n");
  for(int cond=-2; cond<5; cond++){
    char nm[96];
    if(cond==-2) sprintf(nm,"IND trainer none");
    else if(cond==-1) sprintf(nm,"IND trainer kernel p2 x4 (jalr->kernel helper)");
    else { if(!df[cond]) continue; sprintf(nm,"IND trainer user@w0^(1<<%d) x4 (jalr->stubB)",iflips[cond]); }
    for(int r=-100;r<R;r++){
      if(cond==-1) trun(fd2,64,4); else if(cond>=0){ for(int q=0;q<4;q++) df[cond](ctxNT);}
      long a8=h8(),a11=h11(),a10=h10(),a14=h14(),t0=rdc(); d0(ctxNT); long t1=rdc(),b8=h8(),b11=h11(),b10=h10(),b14=h14();
      if(r>=0){vc[r]=t1-t0;v8[r]=b8-a8;v11[r]=b11-a11;v10[r]=b10-a10;v14[r]=b14-a14;}
    }
    rep(nm);
  }
  return 0;
}
