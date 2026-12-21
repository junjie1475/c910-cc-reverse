#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/syscall.h>
#include <linux/bpf.h>
static struct bpf_insn P[4096]; static int np;
#define I(c,d,s,o,i) (P[np++]=(struct bpf_insn){.code=(c),.dst_reg=(d),.src_reg=(s),.off=(o),.imm=(i)})
static int load(const char*name){
  union bpf_attr a; memset(&a,0,sizeof a); static char log[1<<16];
  a.prog_type=BPF_PROG_TYPE_SOCKET_FILTER; a.insns=(long)P; a.insn_cnt=np; a.license=(long)"GPL";
  a.log_buf=(long)log; a.log_size=sizeof log; a.log_level=1;
  int fd=syscall(SYS_bpf,BPF_PROG_LOAD,&a,sizeof a);
  if(fd<0){ perror("load"); printf("%s\n",log+ (strlen(log)>3000? strlen(log)-3000:0)); return -1; }
  struct bpf_prog_info info; memset(&info,0,sizeof info); unsigned long ksym=0; static unsigned char img[65536];
  info.nr_jited_ksyms=1; info.jited_ksyms=(long)&ksym; info.jited_prog_len=sizeof img; info.jited_prog_insns=(long)img;
  memset(&a,0,sizeof a); a.info.bpf_fd=fd; a.info.info_len=sizeof info; a.info.info=(long)&info;
  int r=syscall(SYS_bpf,BPF_OBJ_GET_INFO_BY_FD,&a,sizeof a);
  printf("%s: fd=%d info r=%d insn_cnt=%d jited_len=%u ksym=%lx\n",name,fd,r,np,info.jited_prog_len,ksym);
  char fn[256]; sprintf(fn,"%s/%s_%lx.bin",getenv("OUT"),name,ksym); FILE*f=fopen(fn,"wb"); fwrite(img,1,info.jited_prog_len,f); fclose(f);
  return fd;
}
static unsigned trun(int fd,int size){ union bpf_attr a; memset(&a,0,sizeof a); static char data[4096];
  a.test.prog_fd=fd; a.test.data_in=(long)data; a.test.data_size_in=size; a.test.repeat=1;
  int r=syscall(SYS_bpf,BPF_PROG_TEST_RUN,&a,sizeof a); if(r) perror("testrun"); return a.test.retval; }
int main(){
  /* P0: return skb->len */
  np=0; I(BPF_LDX|BPF_MEM|BPF_W,0,1,0,0); I(BPF_JMP|BPF_EXIT,0,0,0,0);
  int f0=load("p0len"); for(int s=14;s<=214;s+=50) printf("  size %d -> len %u\n",s,trun(f0,s));
  /* P1: direction test */
  np=0; I(BPF_LDX|BPF_MEM|BPF_W,2,1,0,0); I(BPF_ALU64|BPF_MOV|BPF_K,3,0,0,0x7fffffff); I(BPF_ALU64|BPF_MOV|BPF_K,4,0,0,100);
  I(BPF_ALU64|BPF_MOV|BPF_K,0,0,0,0); I(BPF_ALU64|BPF_MOV|BPF_K,5,0,0,0);
  for(int t=0;t<8;t++){ for(int k=0;k<40;k++){ I(BPF_JMP|BPF_JNE|BPF_X,2,3,1,0); I(BPF_ALU64|BPF_MOV|BPF_X,5,2,0,0);} I(BPF_JMP|BPF_JGT|BPF_X,2,4,1,0); I(BPF_ALU64|BPF_ADD|BPF_K,0,0,0,1); }
  I(BPF_JMP|BPF_EXIT,0,0,0,0);
  int f1=load("p1dir"); printf("  p1 size64 ret=%u size200 ret=%u\n",trun(f1,64),trun(f1,200));
  /* P2: helper calls */
  np=0; I(BPF_LDX|BPF_MEM|BPF_W,2,1,0,0); I(BPF_ALU64|BPF_MOV|BPF_K,3,0,0,0x7fffffff);
  for(int t=0;t<4;t++){ for(int k=0;k<40;k++){ I(BPF_JMP|BPF_JNE|BPF_X,2,3,1,0); I(BPF_ALU64|BPF_MOV|BPF_X,5,2,0,0);} I(BPF_JMP|BPF_CALL,0,0,0,BPF_FUNC_get_prandom_u32); I(BPF_ALU64|BPF_MOV|BPF_K,3,0,0,0x7fffffff);}
  I(BPF_ALU64|BPF_MOV|BPF_K,0,0,0,0); I(BPF_JMP|BPF_EXIT,0,0,0,0);
  int f2=load("p2call"); printf("  p2 ret=%u\n",trun(f2,64));
  /* reload p1 several times to see address variation */
  for(int i=0;i<3;i++){ np=0; I(BPF_ALU64|BPF_MOV|BPF_K,0,0,0,i); I(BPF_JMP|BPF_EXIT,0,0,0,0); load("small"); }
  return 0;
}
