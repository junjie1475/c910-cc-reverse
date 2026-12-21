#include "common.h"
static uint32_t jal(char*from,char*to){long off=to-from; if(off>=(1<<20)||off<-(1<<20)){printf("jal range\n");exit(1);}
  return (uint32_t)((((off>>20)&1)<<31)|(((off>>1)&0x3ff)<<21)|(((off>>11)&1)<<20)|(((off>>12)&0xff)<<12)|0x6f);}
static void put(char*a,uint32_t w){*(uint32_t*)a=w;}
static void mkentry(char*e,char*first){put(e,0xfff50513);put(e+4,0x00054463);put(e+8,jal(e+8,first));put(e+12,0x00008067);}
static char *evb;
static void flush(void){volatile long s=0; for(long i=0;i<512*1024;i+=64)s+=evb[i]; __asm__ volatile("fence.i":::"memory");}
static double runfn(char*e,long reps,long jumps_per_rep){
  void(*f)(long)=(void(*)(long))e;
  f(reps/5+2);
  uint64_t c0=rdcycle(); f(reps); uint64_t c1=rdcycle();
  return (double)(c1-c0)/reps; /* cycles per period */
}
static char *mapfix(char*want){char*p=mmap(want,4096,PROT_READ|PROT_WRITE|PROT_EXEC,MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED,-1,0);
  if(p!=want){printf("mapfix fail %p\n",want);exit(1);} memset(p,0,4096); return p;}
int main(int argc,char**argv){
  evb=bigalloc(512*1024);
  if(!strcmp(argv[1],"ivipt")){
    char *va=(char*)0x1000000000L,*fill=(char*)0x2000000000L;
    long Ws[]={8192,16384,32768};
    for(int wi=0;wi<3;wi++)for(int arr=0;arr<2;arr++){long W=Ws[wi];int NM=12;char*tg[16];
      for(int i=0;i<NM;i++){char*want=arr==0?va+i*W:va+i*4096L; tg[i]=mapfix(want);
        if(arr==1)for(long k=0;k<W/4096-1;k++){char*q=mapfix(fill);q[0]=1;fill+=4096;}}
      char*ep=mapfix(arr==0?va+NM*W:va+NM*4096L);
      va+=0x1000000L;
      /* chain N uses slot N-1 in the line at offset 0x100 of each target page; random cyclic order */
      for(int N=1;N<=NM;N++){int perm[16];for(int i=0;i<N;i++)perm[i]=i;
        for(int i=N-1;i>0;i--){int j=rnd()%(i+1);int t=perm[i];perm[i]=perm[j];perm[j]=t;}
        char*e=ep+0xC00+16*(N-1); int slot=(N-1)*4;
        for(int k=0;k<N;k++){char*a=tg[perm[k]]+0x100+slot; char*to= k+1<N? tg[perm[k+1]]+0x100+slot : e; put(a,jal(a,to));}
        mkentry(e,tg[perm[0]]+0x100+slot);
      }
      flush();
      printf("ivipt W=%ld %s cyc/jump:",W,arr==0?"X(virt-same-color,phys-consec)":"Y(virt-consec,phys-W-spaced)");
      for(int N=1;N<=NM;N++){long reps=100000/N; printf(" %d:%.2f",N,runfn(ep+0xC00+16*(N-1),reps,N)/N);}
      printf("\n");
    }
    return 0;
  }
  if(!strcmp(argv[1],"irepl")){
    const char*seqs[]={"ABCD","ABCDE","ABCDEF","ABCDEFGH","ABCDAE","ABCDAEAF","ABCDABCE","AAAABCDE","ABACADAE",
      "ABCDEDCB","ABCDEABCDF","ABCADBCE","ABCDBE","ABCDCE","ABCDDE","ABCDEAB","ABCDEBA","ABACABADE","A","AB","ABCDEFGHIJKLMNOP","ABCDEFG","ABCDEFGHI","ABCDEFGHIJKL","ABCDEDCBA","ABCDEEDCBA","AABBCCDDEE","ABCDEEEE"};
    int NS=sizeof seqs/sizeof*seqs; long T=atol(argv[2]);
    for(int r=0;r<2;r++)for(int s=0;s<NS;s++){
      const char*q=seqs[s]; int L=strlen(q); int NB=16;
      char*reg=mmap(0,NB*T+8192,PROT_READ|PROT_WRITE|PROT_EXEC,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);
      reg=(char*)(((long)reg+4095)&~4095L);
      memset(reg,0,NB*T+4096); /* touch pages in address order so frames are allocated in VA order */
      char*e=reg+NB*T+0xC00; int occ[26]={0}; char*addr[64];
      for(int j=0;j<L;j++){int b=q[j]-'A'; addr[j]=reg+b*T+0x100+4*occ[b]; occ[b]++;}
      for(int j=0;j<L;j++)put(addr[j],jal(addr[j],j+1<L?addr[j+1]:e));
      mkentry(e,addr[0]); flush();
      long reps=200000/L; double cp=runfn(e,reps,L);
      printf("irepl T=%ld r=%d seq=%s L=%d cyc/period=%.2f cyc/visit=%.3f\n",T,r,q,L,cp,cp/L);
    }
    return 0;
  }

  if(!strcmp(argv[1],"drepl")){
    const char*seqs[]={"ABCD","ABCDE","ABCDEF","ABCDEFG","ABCDEFGH","ABCDAE","ABCDAEAF","ABCDABCE","AAAABCDE","ABACADAE",
      "ABCDEDCB","ABCDEABCDF","ABCADBCE","ABCDBE","ABCDCE","ABCDDE","ABCDEAB","ABCDEBA","ABACABADE","ABCDEFGHIJKLMNOP","ABCDEDCBA","AABBCCDDEE","ABCDEEEE"};
    int NS=sizeof seqs/sizeof*seqs; long T=atol(argv[2]);
    for(int r=0;r<2;r++)for(int s=0;s<NS;s++){
      const char*q=seqs[s]; int L=strlen(q); int NB=16;
      char*reg=bigalloc(NB*T+8192); reg+=0x100;
      int occ[26]={0}; char*addr[64];
      for(int j=0;j<L;j++){int b=q[j]-'A'; addr[j]=reg+b*T+8*occ[b]; occ[b]++;}
      for(int j=0;j<L;j++)*(char**)addr[j]=addr[(j+1)%L];
      void**p=(void**)addr[0]; long steps=200000/L*L;
      for(long i=0;i<steps/4;i++)p=(void**)*p;
      __asm__ volatile(""::"r"(p):"memory");
      uint64_t c0=rdcycle(); for(long i=0;i<steps;i++)p=(void**)*p; __asm__ volatile(""::"r"(p):"memory"); uint64_t c1=rdcycle();
      double cv=(double)(c1-c0)/steps;
      printf("drepl T=%ld r=%d seq=%s L=%d cyc/period=%.2f cyc/load=%.3f\n",T,r,q,L,cv*L,cv);
    }
    return 0;
  }
  return 1;
}
