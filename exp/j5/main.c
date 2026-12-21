#include "lib.h"
#define M (1<<20)
static u8*a[70000];
/* ---- index test ---- */
static u32 rk[1024],ord[1024];
static int pick(int*out,int N,int NP,int C,int sv,int sr,int cap){
  /* sv: all same VA colour; sr: all same first-touch-rank colour; otherwise <=cap per colour */
  static u32 o[1024];
  for(int tr=0;tr<2000;tr++){int cv[64]={0},cr[64]={0},n=0;int v0=rnd()%C,r0=rnd()%C;shuf(o,NP);
    for(int i=0;i<NP&&n<N;i++){int p=o[i],v=p%C,r=rk[p]%C;
      if(sv?v!=v0:cv[v]>=cap)continue; if(sr?r!=r0:cr[r]>=cap)continue; cv[v]++;cr[r]++;out[n++]=p;}
    if(n==N)return 1;}
  return 0;}
static void idx(char*how,int seq){
  int NP=1024;u8*b=mmap(0,8*M,PROT_NONE,MAP_PRIVATE|MAP_ANONYMOUS|MAP_NORESERVE,-1,0);b=(u8*)(((u64)b+2*M-1)&~(2*M-1ul));
  shuf(ord,NP);for(int i=0;i<NP;i++)rk[ord[i]]=i;
  if(!strcmp(how,"touch"))b=amap(4*M,2*M,7);
  for(int i=0;i<NP;i++){u8*p=b+4096l*(seq?i:ord[i]);
    if(!strcmp(how,"fixed")){if(mmap(p,4096,7,MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED,-1,0)!=p){printf("fixed fail\n");exit(1);}}
    *(volatile u8*)p=1;}
  printf("how=%s actual_touch=%s base=%p\n",how,seq?"sequential(rank labels are fake)":"permuted(rank=true order)",(void*)b);
  char*nm[4]={"neither","sameVA","sameRANK","both"};
  struct{char*n;int C,N,cap,ic;}T[]={{"L1D",4,8,2,0},{"L1I",2,6,3,1},{"L2",32,24,3,0}};
  for(int t=0;t<3;t++)for(int c=0;c<4;c++){ if(t==2&&c==3)continue;
    printf("idx %s %s:",T[t].n,nm[c]);
    for(int k=0;k<10;k++){int pg[32];if(!pick(pg,T[t].N,T[t].ic?250:NP,T[t].C,c&1,c>>1,T[t].cap)){printf(" nopick");continue;}
      int off=(rnd()%64)*64;for(int i=0;i<T[t].N;i++)a[i]=b+4096l*pg[i]+off;
      printf(" %.1f",T[t].ic?ichain(a,T[t].N,60,60):dchain(a,T[t].N,20,40));}
    printf("\n");}
}
/* ---- replacement ---- */
static inline __attribute__((always_inline)) u64 tcall(u8*x){u64 t=cyc();((fn)x)(0);return cyc()-t;}
static inline __attribute__((always_inline)) u64 tload(u8*x){u64 t=cyc();sink=*(volatile u64*)x;return cyc()-t;}
static char*pats0[]={"ABC","ABCD","ABCDE","ABCDEFGH",0};
static char*pats1[]={"ABCD","ABCDE","ABCDAE","ABCDBE","ABCDABCE","ABCDDCBAE","ABCDEF","ABCDEFGH","ABCDEABCDEABCDEABCDEABCDE","ABCDEABCDEABCDEABCDEABCDEAB","ABCDEFABCDEFABCDEFABCDEFABCDEF","ABCDEFGHABCDEFGHABCDEFGHABCDEFGH",0};
static char**pats=pats1;static int PS=32,seqso,detail;
static void repl(int I,int trials){
  long S=I?8192:16384;int nl=8,nf=16;long sets=S/64;
  u8*b=amap(4*M,2*M,7);memset(b,0,(nl+nf)*S);
  for(char**pp=pats;*pp;pp++){char*s=*pp;int L=strlen(s);int nc=0;for(int i=0;i<L;i++)if(s[i]-'A'+1>nc)nc=s[i]-'A'+1;
    printf("repl %s %-13s miss%%:",I?"L1I":"L1D",s);
    static u8 D[8][4096];int mn=1<<30,mx=0;double sum=0;
    for(int c=0;c<nc;c++){int miss=0;int H[128]={0};
      for(int t=0;t<trials;t++){long so=(seqso?t%sets:rnd()%sets)*64;
        #define LN(i) (b+(i)*S+so)
        u64 d;
        if(I){
          for(int i=0;i<nf;i++)a[i]=LN(nl+i);
          ichain(a,nf,1,5);             /* flush foreign lines out of the set */
          for(int i=0;i<nf;i++)put(a[i],RET); /* stores: invalidate them in L1I */
          int cnt[8]={0};u8*v[64];
          for(int i=0;i<nl;i++)for(int j=0;j<16;j++)put(LN(i)+j*4,RET);
          for(int i=0;i<L;i++){int l=s[i]-'A';v[i]=LN(l)+4*cnt[l]++;}
          for(int i=0;i<L-1;i++)put(v[i],JAL(v[i+1]-v[i]));
          fencei();
          ((fn)v[0])(0);
          d=tcall(LN(c)+PS);
        } else {
          for(int r=0;r<3;r++)for(int i=0;i<nf;i++){sink=*(volatile u64*)LN(nl+i);asm volatile("fence");}
          for(int i=0;i<L;i++){sink=*(volatile u64*)LN(s[i]-'A');asm volatile("fence");}
          d=tload(LN(c));
        }
        if(d<mn)mn=d;if(d>mx)mx=d;miss+=d>=39;H[d>127?127:d]++;if(detail)D[c][t]=d;}
      sum+=100.0*miss/trials;printf(" %c=%.1f{",'A'+c,100.0*miss/trials);for(int i=0;i<128;i++)if(H[i])printf("%d:%d,",i,H[i]);printf("}");}
    printf("  sum=%.0f lat[%d,%d]\n",sum,mn,mx);
    if(detail==1)for(int c=0;c<nc;c+=nc>4?4:nc)for(int q=0;q<sets;q++){printf("  set %d %c:",q,'A'+c);for(int t=q;t<trials;t+=sets)printf(" %d",D[c][t]);printf("\n");}}
}
int main(int c,char**v){
 setvbuf(stdout,0,_IOLBF,0);
 char*m=v[1]; rs+=atoi(v[2])*7919ull;for(int i=0;i<10;i++)rnd();
 if(!strcmp(m,"idx"))idx(v[3],atoi(v[4]));
 else if(!strcmp(m,"repl")){PS=atoi(v[5]);seqso=detail=atoi(v[6]);if(detail==1)pats=pats0;repl(atoi(v[3]),atoi(v[4]));}
 else if(!strcmp(m,"cap")){u8*b=amap(4*M,2*M,7);memset(b,0,M);
  for(int kb=60;kb<=72;kb++){int n=kb*16;for(int i=0;i<n;i++)a[i]=b+i*64;printf("dcap %dKB %.2f\n",kb,dchain(a,n,3,5));}
  for(int kb=28;kb<=40;kb++){int n=kb*16;for(int i=0;i<n;i++)a[i]=b+i*64+(i%13)*4;double x=ichain(a,n,10,10);for(int i=0;i<n;i++)a[i]=b+i*16;printf("icap %dKB %.2f ctl %.2f\n",kb,x,ichain(a,n,10,10));}}
 else if(!strcmp(m,"loop")){u8*b=amap(4*M,2*M,7);memset(b,0,M);
  for(int sh=0;sh<3;sh++)for(int n=3;n<=16;n++){printf("loop %s n=%d:",sh==0?"random-order,varied slot":sh==1?"random-order,slot0":"varied slot, fallthrough page-separated set",n);
   for(int k=0;k<6;k++){int so=(rnd()%100)*64;for(int i=0;i<n;i++)a[i]=b+i*8192l+so+(sh==1?0:(rnd()%12)*4);printf(" %.1f",ichain(a,n,200,200)*n);}printf(" cyc/iter\n");}}
 puts("END");}
