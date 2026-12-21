#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <signal.h>
#include <setjmp.h>
#include <sched.h>
#include <unistd.h>
#include <sys/syscall.h>
extern void w_loop(void), w_randbr(long), w_randind(long), w_retmis(void), w_retok(void), w_l1miss(void*), w_jumps(void), nopsled(void), dch(void);
extern void ich(void*); extern long ich_addrs[];
extern void bb_rand(void), bb_T(void), bb_NT(void), pb_rand(void); extern void pch(void*); extern long pch_addrs[];
long g_par[16]; void *g_action; volatile long g_tmid;
#define NC 31
static int ok[NC+1];
static sigjmp_buf jb; static void h(int s){ siglongjmp(jb,1); }
#define C(n) case n: asm volatile("csrr %0, hpmcounter" #n : "=r"(x)); break;
static long rdhpm(int n){ long x=0; switch(n){ C(3)C(4)C(5)C(6)C(7)C(8)C(9)C(10)C(11)C(12)C(13)C(14)C(15)C(16)C(17)C(18)C(19)C(20)C(21)C(22)C(23)C(24)C(25)C(26)C(27)C(28)C(29)C(30)C(31)
  case 0: asm volatile("rdcycle %0":"=r"(x)); break; case 2: asm volatile("rdinstret %0":"=r"(x)); break; } return x; }
static void snap(long*v){ for(int i=0;i<=NC;i++) v[i]= ok[i]? rdhpm(i):0; }
static int cmpl(const void*a,const void*b){ long x=*(long*)a,y=*(long*)b; return x<y?-1:x>y; }
#define REP 31
static long d[REP][NC+1];
static void report(const char*nm){
  printf("%-22s",nm);
  for(int i=0;i<=NC;i++){ if(!ok[i]||i==1) continue; long t[REP]; for(int r=0;r<REP;r++)t[r]=d[r][i]; qsort(t,REP,8,cmpl); printf(" %d:%ld",i,t[REP/2]); }
  printf("\n");
}
#define RUN(nm, stmt) do{ for(int r=0;r<REP;r++){ long a[NC+1],b[NC+1]; snap(a); stmt; snap(b); for(int i=0;i<=NC;i++) d[r][i]=b[i]-a[i]; } report(nm);}while(0)
static void mk_succ(long *tbl, long *addrs, int M, unsigned seed){
  int *perm=malloc(sizeof(int)*M); for(int i=0;i<M;i++)perm[i]=i;
  srand(seed); for(int i=M-1;i>0;i--){int j=rand()%(i+1);int t=perm[i];perm[i]=perm[j];perm[j]=t;}
  tbl[M]=addrs[perm[0]]; for(int i=0;i<M-1;i++) tbl[perm[i]]=addrs[perm[i+1]]; tbl[perm[M-1]]=addrs[M]; free(perm);
}
int main(){
  cpu_set_t s; CPU_ZERO(&s); CPU_SET(1,&s); sched_setaffinity(0,sizeof s,&s);
  signal(SIGILL,h);
  for(int i=0;i<=NC;i++){ if(i==1) continue; if(!sigsetjmp(jb,1)){ rdhpm(i); ok[i]=1; } }
  printf("readable:"); for(int i=0;i<=NC;i++) if(ok[i]) printf(" %d",i); printf("  (0=cycle 2=instret)\n");
  char *big=malloc(8<<20); memset(big,1,8<<20);
  long *t1=malloc(8*65),*t2=malloc(8*65),*pt=malloc(8*1025);
  mk_succ(t1,ich_addrs,64,1); mk_succ(t2,ich_addrs,64,2); mk_succ(pt,pch_addrs,1024,3);
  RUN("empty",);
  RUN("loop1000",w_loop());
  RUN("randbr1000",w_randbr(0xACE1));
  RUN("randind1000",w_randind(0xACE1));
  RUN("retmis1000",w_retmis());
  RUN("retok1000",w_retok());
  RUN("l1miss1000",w_l1miss(big));
  RUN("jumps4000",w_jumps());
  RUN("nopsled32K",nopsled());
  RUN("getpid x100",for(int k=0;k<100;k++) syscall(SYS_getpid));
  RUN("dch64",dch());
  RUN("ich64",ich(t1));
  RUN("ich64 alt-random",{ unsigned lf=0xACE1; for(int k=0;k<1;k++){} long *tb; static unsigned st=0xACE1; st=(st>>1)^(-(st&1u)&0xB400u); long m=-(long)(st&1); tb=(long*)(((long)t1&~m)|((long)t2&m)); ich(tb);} );
  RUN("pch1024",pch(pt));
  RUN("bb_rand",bb_rand()); RUN("bb_T",bb_T()); RUN("bb_NT",bb_NT()); RUN("pb_rand4096",pb_rand());
  RUN("pb_rand then bb_T",{pb_rand(); bb_T();});
  RUN("pb_rand then bb_rand",{pb_rand(); bb_rand();});
  return 0;
}
