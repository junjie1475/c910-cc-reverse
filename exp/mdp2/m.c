#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef uint64_t u;
typedef u (*kf)(u*,u*,u,u*,u*);
typedef void (*lf)(u*,u*,u,u);
#define D(x) extern u x(u*,u*,u,u*,u*);
D(k_4_24)D(k_8_24)D(k_12_24)D(k_8_0)D(k_8_12)D(kB_8_24)D(k_0_24)
D(kdep_4_24)D(kdep_8_24)D(kdep_12_24)D(kdep_8_0)D(kdep_8_12)D(kfoot)D(kfootdep)D(k2_a)D(k2_b)D(k2_c)
#define L(x) extern void x(u*,u*,u,u);
L(l_4)L(l_8)L(l_12)L(ld_4)L(ld_8)L(ld_12)
extern u tload(u*);extern kf kftab[16];extern void filler(u*,u);D(k3a_36)D(k3b_36)D(k3c_36)D(k3a_48)D(k3b_48)D(k3c_48)
static u buf[4096] __attribute__((aligned(4096)));
#define A (buf+0)
#define B (buf+64+8)
#define C (buf+128+16)
#define S (buf+256)
static u rdc(void){u x;asm volatile("fence;rdcycle %0":"=r"(x));return x;}
static int cmp(const void*a,const void*b){u x=*(u*)a,y=*(u*)b;return x<y?-1:x>y;}
static u T[200000],W[200000];
static void show(const char*n,int c){ /* first 12, distribution */
  memcpy(W,T,c*8);qsort(W,c,8,cmp);
  printf("%-26s n=%d min=%lu p10=%lu med=%lu p90=%lu max=%lu | first:",n,c,W[0],W[c/10],W[c/2],W[c*9/10],W[c-1]);
  for(int i=0;i<12&&i<c;i++)printf(" %lu",T[i]);
  puts("");}
static void run(kf k,int alias,int n){ for(int i=0;i<n;i++)T[i]=k(alias?B:A,B,5,S,C);}
static uint32_t rs=1;static uint32_t rn(void){rs=rs*1664525u+1013904223u;return rs>>8;}
int main(int c,char**v){
  char m=v[1][0];rs=atoi(v[2]);int warm=50+rs%37;char nm[64];
  memset(buf,0,sizeof buf);memset(T,0,sizeof T);memset(W,0,sizeof W);
  if(m=='c'){ /* calibration + phases for each D/K */
    struct{const char*n;kf k,d;}q[]={{"D4K24",k_4_24,kdep_4_24},{"D8K24",k_8_24,kdep_8_24},{"D12K24",k_12_24,kdep_12_24},{"D8K0",k_8_0,kdep_8_0},{"D8K12",k_8_12,kdep_8_12},{"D0K24",k_0_24,0}};
    for(int i=0;i<6;i++){
#define P(LB,F_,AL_,N_) {sprintf(nm,"%s %s",q[i].n,LB);run(F_,AL_,N_);show(nm,N_);}
      P("N0 noalias",q[i].k,0,warm) P("A alias",q[i].k,1,200) P("N1 noalias-after",q[i].k,0,200)
      if(q[i].d){P("dep noalias",q[i].d,0,100) P("dep alias",q[i].d,1,100)}
    }
  } else if(m=='p'){ /* PC specificity + forgetting; optional training count */
    int tr=atoi(v[3]),after=atoi(v[4]);
    run(k_8_24,0,warm);show("PC1 noalias before",warm);
    run(kB_8_24,0,warm);show("PC2 noalias before",warm);
    run(k_8_24,1,tr);show("PC1 alias train",tr);
    run(kB_8_24,0,20);show("PC2 noalias (untrained)",20);
    run(k_8_24,0,after);show("PC1 noalias after",after);
    u th=T[0]-20;int f=-1,sl=0;for(int i=0;i<after;i++){if(T[i]>=th)sl++;else if(f<0)f=i;}
    printf("slow(>=%lu)=%d first_fast=%d\n",th,sl,f);
    int pr=0;for(int i=1;i<after&&pr<20;i++)if((T[i]>=th)!=(T[i-1]>=th)){printf("flip@%d %lu->%lu\n",i,T[i-1],T[i]);pr++;}
    run(kB_8_24,0,20);show("PC2 noalias (untrained)",20);
    run(k_8_24,1,20);show("PC1 alias again",20);
  } else if(m=='f'){ /* transient footprint */
    int n=200;static u dummy[64];dummy[0]=(u)dummy;
    char*pool=aligned_alloc(4096,4096*1024);
    memset(pool,1,4096*1024); /* mapped; then evict by sweeping second pool */
    char*ev=aligned_alloc(4096,16<<20);memset(ev,1,16<<20);
    int*ord=malloc(1024*sizeof(int));for(int i=0;i<1024;i++)ord[i]=i;
    for(int i=1023;i>0;i--){int j=rn()%(i+1),t=ord[i];ord[i]=ord[j];ord[j]=t;}
    #define FR(i) ((u*)(pool+4096L*ord[i]+64*((ord[i]*7)%60)))
    static u lat[1024];
    u hot[3][16*4];int id=0;
    B[0]=(u)dummy;A[16]=(u)dummy;
    for(int j=0;j<16;j++)for(int i=0;i<10;i++)kftab[j](A,B,(u)dummy,S,C);
    for(int i=0;i<warm;i++){kfootdep(A,B,(u)dummy,S,C);tload(dummy);}
    #define PREP u*f=FR(id);id++;B[0]=(u)f;asm volatile("fence");
    for(int i=0;i<64;i++){PREP kftab[i%16](A,A+16,(u)dummy,S,C);T[i]=tload(f);} /* A[16]=dummy: f never touched */
    show("ctl cold (untouched)",64);
    for(int i=0;i<64;i++){PREP kftab[i%16](A,B,(u)dummy,S,C);T[i]=tload(f);}
    show("ctl hot (noalias, arch.)",64);
    for(int i=0;i<64;i++){PREP kfootdep(B,B,(u)dummy,S,C);T[i]=tload(f);}
    show("ctl alias, forced wait",64);
    for(int r=0;r<6;r++){for(int j=0;j<16;j++){PREP kftab[j](B,B,(u)dummy,S,C);T[j]=tload(f);}
      printf("alias encounter %d, 16 PCs:",r+1);for(int j=0;j<16;j++)printf(" %lu",T[j]);puts("");}
  } else if(m=='s'){ /* store specificity */
    kf k[2][3]={{k3a_36,k3b_36,k3c_36},{k3a_48,k3b_48,k3c_48}};
    const char*nn[]={"untrained","trained on S1","trained on S2"};
    for(int q=0;q<2;q++)for(int j=0;j<3;j++){
      printf("== K=%d %s\n",q?48:36,nn[j]);
      for(int i=0;i<warm;i++)T[i]=k[q][j](A,B,5,S,C);
      show("noalias before",warm);
      if(j){for(int i=0;i<50;i++)T[i]=j==1?k[q][j](B,B,5,S,C):k[q][j](A,B,5,S,B);
        show(j==1?"alias S1":"alias S2",50);}
      for(int i=0;i<50;i++)T[i]=k[q][j](A,B,5,S,C);
      show("noalias after",50);
    }
  } else if(m=='g'){ /* forgetting: filler memory ops then probe with noalias (probe cannot retrain) */
    static u r[20],fc[20];int n=0;u tot=0;
    run(k_8_24,0,warm);u base=T[warm-1];run(k_8_24,1,3);
    r[n]=k_8_24(A,B,5,S,C);fc[n++]=0;
    for(u it=1000;it<=1024000;it*=2){filler(S+512,it);tot+=it*8;r[n]=k_8_24(A,B,5,S,C);fc[n++]=tot;}
    printf("untrained noalias=%lu\n",base);
    for(int i=0;i<n;i++)printf("after %lu filler mem ops: noalias=%lu\n",fc[i],r[i]);
    printf("after int printf: %lu\n",k_8_24(A,B,5,S,C));
    printf("%.1f double printf\n",base/3.0);
    printf("after double printf: %lu\n",k_8_24(A,B,5,S,C));
  } else if(m=='l'){ /* chained loops, no fences */
    lf f[]={l_4,l_8,l_12},d[]={ld_4,ld_8,ld_12};int DD[]={4,8,12};
    for(int i=0;i<3;i++)for(int r=0;r<3;r++){
      u n=500+rs%100,t[6];
      #define TM(x,F,al) {u a=rdc();F(al?B:A,B,5,n);t[x]=rdc()-a;}
      TM(0,f[i],0)TM(1,f[i],1)TM(2,f[i],0)TM(3,d[i],0)TM(4,d[i],1)
      printf("loop D%d rep%d cyc/iter: noalias=%.1f alias=%.1f noalias-after=%.1f dep-noalias=%.1f dep-alias=%.1f\n",DD[i],r,(double)t[0]/n,(double)t[1]/n,(double)t[2]/n,(double)t[3]/n,(double)t[4]/n);
    }
  } else if(m=='r'){ /* random aliasing 1/16 */
    run(k_8_24,0,warm);
    static u al[1000];
    for(int i=0;i<1000;i++){al[i]=rn()%16==0;T[i]=k_8_24(al[i]?B:A,B,5,S,C);}
    show("random 1/16",1000);
    printf("alias idx:");for(int i=0;i<200;i++)if(al[i])printf(" %d(%lu)",i,T[i]);
    puts("");
  }
}
