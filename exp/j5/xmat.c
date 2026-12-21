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
static inline long h9(void){ long x; asm volatile("csrr %0,hpmcounter9":"=r"(x)::"memory"); return x; }
static struct bpf_insn P[4096]; static int np;
#define I(c,d,s,o,i) (P[np++]=(struct bpf_insn){.code=(c),.dst_reg=(d),.src_reg=(s),.off=(o),.imm=(i)})
#define NS 4
static unsigned char img[NS][65536]; static unsigned imglen[NS]; static unsigned long ksym[NS];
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
  return fd;
}
static char tdata[4096];
static unsigned trun(int fd,int size,int rep){ union bpf_attr a; memset(&a,0,sizeof a);
  a.test.prog_fd=fd; a.test.data_in=(long)tdata; a.test.data_size_in=size; a.test.repeat=rep;
  if(syscall(SYS_bpf,BPF_PROG_TEST_RUN,&a,sizeof a)) perror("testrun"); return a.test.retval; }
typedef long (*jf)(void*);
static void *mapcopy(int slot, unsigned long ua){
  unsigned long base=ua&~0xfffUL, end=(ua+imglen[slot]+0xfff)&~0xfffUL;
  void*p=mmap((void*)base,end-base,PROT_READ|PROT_WRITE|PROT_EXEC,MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED_NOREPLACE,-1,0);
  if(p!=(void*)base){ printf("  mmap %lx failed\n",base); return NULL; }
  memcpy((void*)ua,img[slot],imglen[slot]); __builtin___clear_cache((char*)base,(char*)end);
  return (void*)ua;
}
static int cmpl(const void*a,const void*b){ long x=*(long*)a,y=*(long*)b; return x<y?-1:x>y; }
#define R 1000
static long vc[R],v8[R],v9[R];
static void rep(const char*nm){
  double m8=0; for(int i=0;i<R;i++)m8+=v8[i];
  qsort(vc,R,8,cmpl);qsort(v8,R,8,cmpl);qsort(v9,R,8,cmpl);
  printf("%-60s cyc med %6ld p10 %6ld | condmis med %4ld mean %7.2f p10 %4ld p90 %4ld | condbr med %ld\n",nm,vc[R/2],vc[R/10],v8[R/2],m8/R,v8[R/10],v8[R*9/10],v9[R/2]);
  fflush(stdout);
}
static uint32_t ctxNT[1024], ctxT[1024];
static void buildP1(int pad){
  np=0; I(BPF_LDX|BPF_MEM|BPF_W,2,1,0,0); I(BPF_ALU64|BPF_MOV|BPF_K,3,0,0,0x7fffffff); I(BPF_ALU64|BPF_MOV|BPF_K,4,0,0,100);
  I(BPF_ALU64|BPF_MOV|BPF_K,0,0,0,0); I(BPF_ALU64|BPF_MOV|BPF_K,5,0,0,0);
  for(int k=0;k<pad;k++) I(BPF_ALU64|BPF_MOV|BPF_K,5,0,0,k);
  for(int t=0;t<8;t++){ for(int k=0;k<40;k++){ I(BPF_JMP|BPF_JNE|BPF_X,2,3,1,0); I(BPF_ALU64|BPF_MOV|BPF_X,5,2,0,0);} I(BPF_JMP|BPF_JGT|BPF_X,2,4,1,0); I(BPF_ALU64|BPF_ADD|BPF_K,0,0,0,1); }
  I(BPF_JMP|BPF_EXIT,0,0,0,0);
}
enum { T_NONE, T_K, T_U };
struct tr { int kind; int fd; int size; jf fn; uint32_t *ctx; };
static void do_tr(struct tr *t){ if(t->kind==T_K) trun(t->fd,t->size,4); else if(t->kind==T_U) for(int q=0;q<4;q++) t->fn(t->ctx); }
/* user probe */
static void uprobe(const char*nm, struct tr t, jf pf, uint32_t*pctx){
  for(int r=-100;r<R;r++){ do_tr(&t); long a8=h8(),a9=h9(),t0=rdc(); pf(pctx); long t1=rdc(),b8=h8(),b9=h9(); if(r>=0){vc[r]=t1-t0;v8[r]=b8-a8;v9[r]=b9-a9;} }
  rep(nm);
}
static void kprobe(const char*nm, struct tr t, int fd, int size){
  for(int r=-100;r<R;r++){ do_tr(&t); long a8=h8(),a9=h9(),t0=rdc(); trun(fd,size,1); long t1=rdc(),b8=h8(),b9=h9(); if(r>=0){vc[r]=t1-t0;v8[r]=b8-a8;v9[r]=b9-a9;} }
  rep(nm);
}

static const char *dn[2]={"NT","T"};
int main(){
  cpu_set_t s; CPU_ZERO(&s); CPU_SET(1,&s); sched_setaffinity(0,sizeof s,&s);
  /* directions differ by 2 bytes of packet: len 100 -> NT (100>100 false), len 102 -> T */
  static uint32_t cx[2][1024]; for(int i=0;i<1024;i++){ cx[0][i]=100; cx[1][i]=102; }
  int sz[2]={114,116};
  const unsigned long M38=(1UL<<38)-1;
  int fd[3]; jf u[3]; const char *pn[3]={"A","B","C"};
  for(int i=0;i<3;i++){ buildP1(0); fd[i]=load(i,pn[i]); }
  for(int i=0;i<3;i++){ u[i]=mapcopy(i,ksym[i]&M38); if(!u[i]){printf("map fail\n"); return 1;}
    printf("  %s: kernel ret NT=%u T=%u  user ret NT=%ld T=%ld  ucopy=%lx\n",pn[i],trun(fd[i],sz[0],1),trun(fd[i],sz[1],1),u[i](cx[0]),u[i](cx[1]),ksym[i]&M38); }
  for(int pass=0;pass<3;pass++){
    char nm[128];
    printf("=== pass %d: K->U matrix: trainer kernel prog i (x4, dir d), probe user copy j with T data ===\n",pass);
    for(int j=0;j<3;j++){ sprintf(nm,"KU none -> U%s",pn[j]); uprobe(nm,(struct tr){T_NONE},u[j],cx[1]); }
    for(int i=0;i<3;i++) for(int j=0;j<3;j++) for(int d=0;d<2;d++){
      sprintf(nm,"KU K%s %s -> U%s%s",pn[i],dn[d],pn[j],i==j?" (alias)":""); uprobe(nm,(struct tr){T_K,fd[i],sz[d]},u[j],cx[1]); }
    printf("=== pass %d: U->U matrix: trainer user copy i (x4, dir d), probe user copy j with T data ===\n",pass);
    for(int i=0;i<3;i++) for(int j=0;j<3;j++) for(int d=0;d<2;d++){
      sprintf(nm,"UU U%s %s -> U%s%s",pn[i],dn[d],pn[j],i==j?" (same)":""); uprobe(nm,(struct tr){T_U,0,0,u[i],cx[d]},u[j],cx[1]); }
    printf("=== pass %d: U->K matrix: trainer user copy i (x4, dir d), probe kernel prog j with T data (counts whole syscall) ===\n",pass);
    for(int j=0;j<3;j++){ sprintf(nm,"UK none -> K%s",pn[j]); kprobe(nm,(struct tr){T_NONE},fd[j],sz[1]); }
    for(int i=0;i<3;i++) for(int j=0;j<3;j++) for(int d=0;d<2;d++){
      sprintf(nm,"UK U%s %s -> K%s%s",pn[i],dn[d],pn[j],i==j?" (alias)":""); kprobe(nm,(struct tr){T_U,0,0,u[i],cx[d]},fd[j],sz[1]); }
  }
  return 0;
}
