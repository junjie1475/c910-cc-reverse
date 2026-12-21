#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <pthread.h>
#include <sched.h>
#include <unistd.h>
#include <errno.h>
#include <sys/syscall.h>
static volatile int rel,up;
static void*t(void*p){unsigned c=9;syscall(SYS_getcpu,&c,0,0);printf("  thread %ld on cpu %u\n",(long)p,c);__atomic_add_fetch(&up,1,__ATOMIC_SEQ_CST);while(!rel);return 0;}
int main(int c,char**v){int sk=atoi(v[1]);setvbuf(stdout,0,_IOLBF,0);
 pthread_attr_t a;pthread_attr_init(&a);pthread_attr_setstacksize(&a,sk*1024);
 for(int r=0;r<5;r++){pthread_t h[8];int n=0,e=0;rel=up=0;
  while(n<8&&!(e=pthread_create(&h[n],&a,t,(void*)(long)n)))n++;
  while(up<n);
  static char st[65536];long q=0;
  if(n<8){errno=0;q=syscall(SYS_clone,CLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSVSEM,st+65536-256,0,0,0);
   if(q==0){for(;;)syscall(SYS_exit,0);} }
  printf("round %d stack=%dK live helpers=%d create err=%d(%s) rawclone=%ld errno=%d\n",r,sk,n,e,strerror(e),q,errno);
  rel=1;for(int i=0;i<n;i++)pthread_join(h[i],0);for(volatile int i=0;i<20000;i++);}
 puts("END");}
