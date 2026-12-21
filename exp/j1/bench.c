#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sched.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/syscall.h>
#include <sys/utsname.h>
typedef void (*fn_t)(void);
extern fn_t ftab[]; extern void act(void);
extern void nopsled(void);
extern void ich(void*); extern void pch(void*);
extern long ich_addrs[], pch_addrs[];
extern void bb_rand(void), bb_T(void), bb_NT(void), pb_rand(void);
long g_par[16]; void *g_action; volatile long g_tmid;
static inline long rdc(void){ long x; asm volatile("rdcycle %0":"=r"(x)::"memory"); return x; }
static int cmpl(const void*a,const void*b){ long x=*(long*)a,y=*(long*)b; return x<y?-1:x>y; }
#define R 2000
static long buf[R];
static char rbuf[8192];
static void stats(const char*tag, long *v, int n){
  qsort(v,n,sizeof(long),cmpl);
  printf("%-44s med %6ld p10 %6ld p90 %6ld\n",tag,v[n/2],v[n/10],v[n*9/10]);
}
struct cfg { const char *name; long par[12]; };
static int fd_status, fd_zero;
static struct cfg cfgs[64]; static int ncfg;
static void add(const char*nm,long kpush,long kpop,long deep,long spin,long dosys,long nr,long a0,long a1,long a2,long a3,long sled){
  struct cfg *c=&cfgs[ncfg++]; c->name=strdup(nm);
  long p[12]={kpush,kpop,deep,spin,dosys,nr,a0,a1,a2,a3,0,sled}; memcpy(c->par,p,sizeof p);
}
static long *ich_tbl, *ich_tbl2, *pch_tbl;
static void mk_succ(long *tbl, long *addrs, int M, unsigned seed){
  // successor map: single cycle visiting all M blocks then end block M
  int *perm=malloc(sizeof(int)*M); for(int i=0;i<M;i++)perm[i]=i;
  srand(seed); for(int i=M-1;i>0;i--){int j=rand()%(i+1);int t=perm[i];perm[i]=perm[j];perm[j]=t;}
  tbl[M]=addrs[perm[0]];
  for(int i=0;i<M-1;i++) tbl[perm[i]]=addrs[perm[i+1]];
  tbl[perm[M-1]]=addrs[M];
  free(perm);
}
int main(int argc,char**argv){
  int cpu = argc>1?atoi(argv[1]):1;
  cpu_set_t s; CPU_ZERO(&s); CPU_SET(cpu,&s); sched_setaffinity(0,sizeof s,&s);
  fd_status=open("/proc/self/status",O_RDONLY); fd_zero=open("/dev/zero",O_RDONLY);
  static struct utsname un;
  g_action=(void*)act;
  ich_tbl=malloc(8*65); ich_tbl2=malloc(8*65); pch_tbl=malloc(8*1025);
  mk_succ(ich_tbl,ich_addrs,64,1); mk_succ(ich_tbl2,ich_addrs,64,2); mk_succ(pch_tbl,pch_addrs,1024,3);
  add("none",0,0,-1,0,0,0,0,0,0,0,0);
  add("spin300",0,0,-1,300,0,0,0,0,0,0,0);
  add("spin3000",0,0,-1,3000,0,0,0,0,0,0,0);
  add("nopsled128K",0,0,-1,0,0,0,0,0,0,0,1);
  add("upush1",1,0,-1,0,0,0,0,0,0,0,0);
  add("upop1",0,1,-1,0,0,0,0,0,0,0,0);
  add("upush1pop1",1,1,-1,0,0,0,0,0,0,0,0);
  add("upush2",2,0,-1,0,0,0,0,0,0,0,0);
  int deeps[]={2,4,6,8,10,12,14,16,20,24,32};
  for(int i=0;i<11;i++){char nm[32];sprintf(nm,"udeep%d",deeps[i]);add(nm,0,0,deeps[i],0,0,0,0,0,0,0,0);}
  struct {const char*n; long nr,a0,a1,a2,a3;} sc[]={
    {"getpid",SYS_getpid,0,0,0,0},{"enosys",1000,0,0,0,0},{"sched_yield",SYS_sched_yield,0,0,0,0},
    {"clock_gettime",SYS_clock_gettime,1,(long)rbuf,0,0},{"uname",SYS_uname,(long)&un,0,0,0},
    {"pread_zero4K",SYS_pread64,fd_zero,(long)rbuf,4096,0},{"pread_status",SYS_pread64,fd_status,(long)rbuf,4096,0}};
  for(int i=0;i<7;i++) for(int k=0;k<3;k++){char nm[48];sprintf(nm,"sys_%s_k%d",sc[i].n,k);add(nm,k,0,-1,0,1,sc[i].nr,sc[i].a0,sc[i].a1,sc[i].a2,sc[i].a3,0);}
  for(int pass=0;pass<2;pass++){
  printf("=== pass %d: RAS return cascade (cycles from t_mid to after top return) ===\n",pass);
  int ns[]={4,8,16};
  for(int ni=0;ni<3;ni++){ int n=ns[ni];
    for(int c=0;c<ncfg;c++){
      memcpy(g_par,cfgs[c].par,sizeof cfgs[c].par);
      for(int r=-200;r<R;r++){ ftab[n](); long t=rdc(); if(r>=0) buf[r]=t-g_tmid; }
      char tag[80]; sprintf(tag,"ras n=%d %s",n,cfgs[c].name); stats(tag,buf,R);
    }
  }
  printf("=== pass %d: indirect chain M=64 (cycles) ===\n",pass);
  for(int c=0;c<ncfg;c++){
    if(cfgs[c].par[2]>=0 && cfgs[c].par[2]!=8 && cfgs[c].par[2]!=32) continue;
    memcpy(g_par,cfgs[c].par,sizeof cfgs[c].par);
    for(int r=-200;r<R;r++){ act(); long t0=rdc(); ich(ich_tbl); long t1=rdc(); if(r>=0) buf[r]=t1-t0; }
    char tag[80]; sprintf(tag,"ind %s",cfgs[c].name); stats(tag,buf,R);
  }
  memcpy(g_par,cfgs[0].par,sizeof cfgs[0].par);
  for(int r=-200;r<R;r++){ act(); long t0=rdc(); ich((r&1)?ich_tbl2:ich_tbl); long t1=rdc(); if(r>=0) buf[r]=t1-t0; }
  stats("ind CTRL alternate-tables(all mispredict)",buf,R);
  for(int r=-200;r<R;r++){ pch(pch_tbl); long t0=rdc(); ich(ich_tbl); long t1=rdc(); if(r>=0) buf[r]=t1-t0; }
  stats("ind CTRL user-polluter 1024 indirect",buf,R);
  printf("=== pass %d: cond branch blocks N=512 (cycles) ===\n",pass);
  void (*blks[3])(void)={bb_rand,bb_T,bb_NT}; const char*bn[3]={"rand","T","NT"};
  for(int b=0;b<3;b++){
    for(int c=0;c<ncfg;c++){
      if(cfgs[c].par[2]>=0 && cfgs[c].par[2]!=8 && cfgs[c].par[2]!=32) continue;
      if(cfgs[c].par[0]||cfgs[c].par[1]) continue;
      memcpy(g_par,cfgs[c].par,sizeof cfgs[c].par);
      for(int r=-200;r<R;r++){ act(); long t0=rdc(); blks[b](); long t1=rdc(); if(r>=0) buf[r]=t1-t0; }
      char tag[80]; sprintf(tag,"bht %s %s",bn[b],cfgs[c].name); stats(tag,buf,R);
    }
    for(int r=-200;r<R;r++){ pb_rand(); long t0=rdc(); blks[b](); long t1=rdc(); if(r>=0) buf[r]=t1-t0; }
    char tag[80]; sprintf(tag,"bht %s CTRL user-polluter 4096 cond",bn[b]); stats(tag,buf,R);
  }
  }
  return 0;
}
