#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
#include <unistd.h>
#include <pthread.h>
#include <sys/mman.h>
typedef uint64_t u64; typedef void(*fn)(void);
extern u64 d_run(void*,void*),j_run(void*,void*),i_run(void*,void*),n_run(void*,void*),h_run(void*,u64),x_run(void*,u64),ras_run(u64,fn);
extern char d_units[],j_units[],i_units[],n_units[];
#define L X(none)X(none2)X(fencei1)X(fencei8)X(fencei64)X(fencei1024)X(fence1)X(fence8)X(fence64)X(nop8)X(nop64)X(nop1024)X(csr64)X(pause64)X(getpid1)X(getpid8)X(getpid64)X(yield1)X(yield64)X(getuid64)X(flushic1)X(smc)X(corr4)X(corr64)X(floodT)X(floodN)X(floodT8)X(fN16)X(fN64)X(fN256)X(fN512)X(fN1024)X(fN2048)X(fN4096)X(fN8192)X(fT16)X(fT64)X(fT256)X(fT512)X(fT1024)X(fT2048)X(fT4096)X(fT8192)X(slot)
#define X(n) extern void a_##n(void);
L
#undef X
static void a_delay(void){for(int i=0;i<100000;i++)asm volatile("");}
static void a_mmap(void){void*p=mmap(0,65536,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);*(volatile char*)p=1;munmap(p,65536);}
static void a_write0(void){if(write(1,"",0))abort();}
static int cmpi(const void*a,const void*b){return *(int*)a-*(int*)b;}
static void a_libc(void){char b[200];int q[64];for(int i=0;i<64;i++)q[i]=(i*37)&63;snprintf(b,200,"%g %d %s",q[3]*1.7,q[5],"abc");qsort(q,64,4,cmpi);if(b[0]==1)abort();}
static void*th(void*a){return a;}
static void a_thread(void){pthread_t t;if(pthread_create(&t,0,th,0)){puts("pthread fail");return;}pthread_join(t,0);}
static struct{const char*n;fn f;}A[]={
#define X(n) {#n,a_##n},
L
X(delay)X(libc)X(mmap)X(write0)X(thread)
{"flip1",0},{"flip4",0},{"flip16",0},{"flip64",0},{"flip128",0}};
#define NA (int)(sizeof A/sizeof*A)
static unsigned rs=12345;static unsigned rnd(void){rs^=rs<<13;rs^=rs>>17;rs^=rs<<5;return rs;}
extern u64 z_run(u64*,u64);extern char z_a[],z_b[];static u64 zc=(u64)z_a;
static uint8_t dir[256];static u64 tg[128];static uint8_t pat[4096];static u64 xt[128];
static char blk;static int K,U0;
static void warm(char*u){for(int k=U0;k<128;k++)((fn)(u+68*k+20))();
 for(int k=0;k<128;k+=8){(void)*(volatile uint8_t*)&dir[k];(void)*(volatile u64*)&tg[k];}}
static u64 pass(fn act,unsigned r){
 u64 c=0;
 switch(blk){
 case 'R': return ras_run(r,act);
 case 'H': act(); return h_run(pat,K);
 case 'Z': act(); return z_run(&zc,K);
 case 'X': act(); return x_run(xt,K);
 case 'D': act(); warm(d_units); c=d_run(dir,d_units+68*U0);break;
 case 'J': act(); warm(j_units); c=j_run(0,j_units+68*U0);break;
 case 'I': act(); warm(i_units); c=i_run(tg,i_units+68*U0);break;
 case 'N': act(); c=n_run(0,n_units+68*U0);break;}
 return c;}
static void flip(int k){zc=zc==(u64)z_a?(u64)z_b:(u64)z_a;if(k>K)k=K;int s=K/k;for(int i=0;i<k;i++){int j=U0+i*s;dir[j]^=1;u64 b=(u64)i_units+68*j;tg[j]=tg[j]==b+12?b+16:b+12;if(i<K){pat[i*s]^=1;xt[i*s]^=16;}}}
static int cmp(const void*a,const void*b){u64 x=*(u64*)a,y=*(u64*)b;return x<y?-1:x>y;}
static int use(int a,const char*o){
 if(o&&o[0]=='f'&&(!strncmp(A[a].n,"flip",4)||!strncmp(A[a].n,"flood",5)||!strcmp(A[a].n,"libc")||!strcmp(A[a].n,"thread")||!strcmp(A[a].n,"mmap")))return 1;
 if(o)return !strcmp(A[a].n,"none")||!strcmp(A[a].n,"none2")||(o[0]=='s'?!strcmp(A[a].n,"slot"):o[0]=='f'?A[a].n[0]=='f'&&(A[a].n[1]=='N'||A[a].n[1]=='T'):0);
static const char*R[]={"yield1","yield64","flushic1","thread","mmap","write0"};
 (void)o;for(int i=2;i<3;i++)if(!strcmp(R[i],A[a].n))return 0;return 1;}
extern u64 y_j(u64,u64),y_jr(u64,u64),y_jalr(u64,u64),y_ld(u64,u64);
int main(int c,char**v){
 if(v[1][0]=='Y'){u64(*f[])(u64,u64)={y_j,y_jr,y_jalr,y_ld};for(int k=0;k<4;k++){printf("Y%d",k);for(int i=0;i<6;i++)printf(" %lu",f[k](0,1000));puts("");}return 0;}
 blk=v[1][0];char p=v[2][0];int reps=atoi(v[3]);K=atoi(v[4]);U0=128-K;const char*only=c>5?v[5]:0;
 for(int i=0;i<128;i++){dir[i]=p=='T'?1:p=='N'?0:(rnd()>>7)&1;tg[i]=(u64)i_units+68*i+12+4*((rnd()>>9)&1);}
 {int per=p=='A'?2:p=='4'?4:p=='8'?8:64;for(int i=0;i<128;i++){int q=i%per;pat[i]=p=='T'?1:p=='N'?0:per==2?q:per==4?q==3:per==8?(0xb2>>q)&1:(rnd()>>5)&1;xt[i]=pat[i]?0:16;}}
 static u64 cold[40];
 for(int i=0;i<40;i++)cold[i]=pass(a_none,rnd());
 printf("COLD %c%c K=%d:",blk,p,K);for(int i=0;i<40;i++)printf(" %lu",cold[i]);puts("");
 if(!reps){u64 a,b,x,y;asm volatile("rdcycle %0;rdinstret %1":"=r"(a),"=r"(x));for(volatile int i=0;i<10000;i++);
  asm volatile("rdcycle %0;rdinstret %1":"=r"(b),"=r"(y));printf("clk cyc %lu inst %lu\n",b-a,y-x);
  register long a0 asm("a0")=0,a1 asm("a1")=0,a2 asm("a2")=0,a7 asm("a7")=172;asm volatile("ecall":"+r"(a0):"r"(a7),"r"(a1),"r"(a2));printf("getpid=%ld\n",a0);return 0;}
 static u64 q[96][5][32];
 for(int r=0;r<reps;r++){int off=rnd()%NA;
  for(int z=0;z<NA;z++){int a=(off+z*11)%NA;if(!use(a,only))continue;
   u64 pre=0;for(int t=0;t<30;t++)pre=pass(a_none,rnd());
   int k=A[a].f?0:atoi(A[a].n+4);
   if(k)flip(k);
   u64 p1=pass(k?a_none:A[a].f,rnd());
   u64 p2=pass(a_none,rnd()),p3=pass(a_none,rnd()),p4=pass(a_none,rnd());
   if(k)flip(k);
   q[a][0][r]=pre;q[a][1][r]=p1;q[a][2][r]=p2;q[a][3][r]=p3;q[a][4][r]=p4;}}
 for(int a=0;a<NA;a++){if(!use(a,only))continue;printf("%c%c %-10s",blk,p,A[a].n);
  for(int s=0;s<5;s++){qsort(q[a][s],reps,8,cmp);printf(" | %5lu %5lu %5lu",q[a][s][0],q[a][s][reps/2],q[a][s][reps-1]);}puts("");}
}
