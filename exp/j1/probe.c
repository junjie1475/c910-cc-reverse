#define _GNU_SOURCE
#include <stdio.h>
#include <signal.h>
#include <setjmp.h>
#include <string.h>
#include <unistd.h>
#include <sys/syscall.h>
#include <linux/bpf.h>
static sigjmp_buf jb;
static void h(int s){ siglongjmp(jb,1); }
#define RD(csr) ({ long x; asm volatile("csrr %0," #csr :"=r"(x)); x; })
#define TRY(name,csr) do{ if(!sigsetjmp(jb,1)){ long a=RD(csr); for(volatile int i=0;i<100000;i++); long b=RD(csr); printf("%-14s ok  delta=%ld\n",name,b-a);} else printf("%-14s SIGILL\n",name);}while(0)
int main(){
  signal(SIGILL,h);
  TRY("cycle",cycle); TRY("time",time); TRY("instret",instret);
  TRY("hpm3",hpmcounter3); TRY("hpm4",hpmcounter4); TRY("hpm5",hpmcounter5); TRY("hpm6",hpmcounter6);
  TRY("hpm7",hpmcounter7); TRY("hpm8",hpmcounter8); TRY("hpm9",hpmcounter9); TRY("hpm10",hpmcounter10);
  /* bpf test: socket filter r0=0;exit */
  struct bpf_insn insns[2]={ {.code=BPF_ALU64|BPF_MOV|BPF_K,.dst_reg=0,.imm=0}, {.code=BPF_JMP|BPF_EXIT} };
  union bpf_attr a; memset(&a,0,sizeof a);
  a.prog_type=BPF_PROG_TYPE_SOCKET_FILTER; a.insns=(long)insns; a.insn_cnt=2; a.license=(long)"GPL";
  int fd=syscall(SYS_bpf,BPF_PROG_LOAD,&a,sizeof a);
  printf("bpf prog load fd=%d\n",fd); if(fd<0){perror("bpf");return 0;}
  char data[64]={0};
  memset(&a,0,sizeof a); a.test.prog_fd=fd; a.test.data_in=(long)data; a.test.data_size_in=64; a.test.repeat=1000;
  int r=syscall(SYS_bpf,BPF_PROG_TEST_RUN,&a,sizeof a); printf("test_run r=%d retval=%u duration=%u\n",r,a.test.retval,a.test.duration); if(r)perror("testrun");
  struct bpf_prog_info info; memset(&info,0,sizeof info); unsigned long ksym=0; unsigned int jlen=0;
  info.nr_jited_ksyms=1; info.jited_ksyms=(long)&ksym;
  memset(&a,0,sizeof a); a.info.bpf_fd=fd; a.info.info_len=sizeof info; a.info.info=(long)&info;
  r=syscall(SYS_bpf,BPF_OBJ_GET_INFO_BY_FD,&a,sizeof a); printf("info r=%d jited_len=%u ksym=%lx\n",r,info.jited_prog_len,ksym);
  return 0;
}
