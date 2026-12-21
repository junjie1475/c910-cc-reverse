#define _GNU_SOURCE
#include "common.h"
#include <fcntl.h>
#include <unistd.h>
/* chase: idx array of addresses forming a cycle; returns cycles per load */
static void **chase(void **p, long steps){
  for(long i=0;i<steps;i+=16){
#define CH p=(void**)*p;
    CH CH CH CH CH CH CH CH CH CH CH CH CH CH CH CH
#undef CH
  }
  return p;
}
static void *sink;
static double timechase(void **start,long warm,long steps){
  void**p=chase(start,warm);
  __asm__ volatile(""::"r"(p):"memory");
  uint64_t c0=rdcycle();
  p=chase(p,steps);
  __asm__ volatile(""::"r"(p):"memory");
  uint64_t c1=rdcycle();
  sink=p;
  return (double)(c1-c0)/steps;
}
/* build cycle over addresses addr[0..n-1] in random (Sattolo) order */
static void **mkcycle(char **addr,long n){
  for(long i=n-1;i>0;i--){long j=rnd()%i;char*t=addr[i];addr[i]=addr[j];addr[j]=t;}
  for(long i=0;i<n;i++) *(char**)addr[i]=addr[(i+1)%n];
  return (void**)addr[0];
}
int main(int argc,char**argv){
  const char*m=argv[1];
  if(!strcmp(m,"timer")){
    struct timespec t0,t1; clock_gettime(CLOCK_MONOTONIC,&t0);
    uint64_t c0=rdcycle(),i0=rdinstret(),r0=rdtime();
    long x=0;
    for(int k=0;k<100000;k++){__asm__ volatile(".rept 10\n addi %0,%0,1\n .endr":"+r"(x));}
    uint64_t c1=rdcycle(),i1=rdinstret(),r1=rdtime();
    clock_gettime(CLOCK_MONOTONIC,&t1);
    printf("timer: 1M dependent addi: cycles=%lu instret=%lu time=%lu ns=%ld x=%ld\n",
      c1-c0,i1-i0,r1-r0,(t1.tv_sec-t0.tv_sec)*1000000000L+(t1.tv_nsec-t0.tv_nsec),x);
    c0=rdcycle();i0=rdinstret();
    for(int k=0;k<100000;k++){__asm__ volatile(".rept 10\n addi %0,%0,1\n addi %0,%0,1\n.endr":"+r"(x));}
    c1=rdcycle();i1=rdinstret();
    printf("timer: 2M dependent addi: cycles=%lu instret=%lu\n",c1-c0,i1-i0);
    return 0;
  }
  if(!strcmp(m,"size")){
    long E=atol(argv[2]);
    long sizes[]={1,2,4,6,8,12,16,20,24,28,32,36,40,48,56,64,80,96,112,128,160,192,256,384,512,768,1024,1536,2048,3072,4096,8192};
    char*buf=bigalloc(8192L*1024);
    char**addr=malloc(sizeof(char*)*(8192L*1024/E));
    for(int si=0;si<(int)(sizeof sizes/sizeof*sizes);si++){
      long S=sizes[si]*1024,n=S/E;
      for(long i=0;i<n;i++)addr[i]=buf+i*E;
      void**st=mkcycle(addr,n);
      long steps=n*4<200000?200000:n*2; if(steps>600000)steps=600000;
      double a=timechase(st,n*2<400000?n*2:400000,steps);
      double b=timechase(st,0,steps);
      printf("size E=%ld S=%ldKB cyc/load=%.3f rep=%.3f\n",E,sizes[si],a,b);
    }
    return 0;
  }
  if(!strcmp(m,"line")){
    long B=512,K=2048; char*buf=bigalloc(B*K);
    int ds[]={8,16,32,64,128,256};
    for(int r=0;r<2;r++)for(int di=0;di<6;di++){
      long d=ds[di]; long *perm=malloc(K*sizeof(long));
      for(long i=0;i<K;i++)perm[i]=i;
      for(long i=K-1;i>0;i--){long j=rnd()%i;long t=perm[i];perm[i]=perm[j];perm[j]=t;}
      for(long i=0;i<K;i++){char*b=buf+perm[i]*B;char*nb=buf+perm[(i+1)%K]*B;
        *(char**)b=b+d; *(char**)(b+d)=nb;}
      double a=timechase((void**)(buf+perm[0]*B),4*K,200000);
      printf("line d=%ld cyc/load=%.3f (avg of off0 + offd)\n",d,a);
      free(perm);
    }
    /* control: offset0 only (1 load per block) */
    {long *perm=malloc(K*sizeof(long));for(long i=0;i<K;i++)perm[i]=i;
     for(long i=K-1;i>0;i--){long j=rnd()%i;long t=perm[i];perm[i]=perm[j];perm[j]=t;}
     for(long i=0;i<K;i++)*(char**)(buf+perm[i]*B)=buf+perm[(i+1)%K]*B;
     printf("line ctrl off0-only cyc/load=%.3f\n",timechase((void**)(buf+perm[0]*B),4*K,200000));}
    return 0;
  }
  if(!strcmp(m,"assoc")){
    long Ts[]={1024,2048,4096,8192,16384,32768,65536,131072,262144};
    int NM=40; char*buf=bigalloc(262144L*NM+4096);
    char*addr[64];
    for(int ti=0;ti<9;ti++){
      long T=Ts[ti]; printf("assoc T=%ld:",T);
      for(int N=1;N<=NM;N++){
        for(int i=0;i<N;i++)addr[i]=buf+i*T;
        void**st=mkcycle(addr,N);
        double a=timechase(st,2000,20000);
        printf(" %d:%.1f",N,a);
      }
      printf("\n");
    }
    return 0;
  }
  if(!strcmp(m,"tlb")){
    int Ps[]={4,8,16,24,32,48,64,96,128,192,256,384,512,1024,2048};
    char*buf=bigalloc(2048L*4096);char**addr=malloc(2048*sizeof(char*));
    for(int pi=0;pi<15;pi++){int P=Ps[pi];
      for(int i=0;i<P;i++)addr[i]=buf+(long)i*4096+(i%64)*64;
      void**st=mkcycle(addr,P);
      printf("tlb P=%d pages(1 line each, spread offsets) cyc/load=%.3f\n",P,timechase(st,4000,100000));}
    return 0;
  }

  if(!strcmp(m,"alias")){
    int fd=open("aliasfile",O_RDWR|O_CREAT|O_TRUNC,0644); printf("alias fd=%d\n",fd);
    char z[8192]; memset(z,0,sizeof z); printf("write=%ld\n",(long)write(fd,z,8192));
    volatile char*a=mmap(0,8192,PROT_READ|PROT_WRITE,MAP_SHARED,fd,0);
    volatile char*b=mmap(0,8192,PROT_READ|PROT_WRITE,MAP_SHARED,fd,0);
    printf("a=%p b=%p\n",a,b);
    if(a!=MAP_FAILED&&b!=MAP_FAILED){a[100]=42;b[200]=7;printf("alias file: b[100]=%d a[200]=%d (42,7 => aliased)\n",b[100],a[200]);}
    volatile char*c=mmap(0,8192,PROT_READ|PROT_WRITE,MAP_SHARED|MAP_ANONYMOUS,-1,0);
    if(c!=MAP_FAILED){volatile char*d=mremap((void*)c,0,8192,MREMAP_MAYMOVE);printf("mremap dup c=%p d=%p\n",c,d);
      if(d!=MAP_FAILED){c[5]=9;printf("alias mremap: d[5]=%d (9 => aliased)\n",d[5]);}}
    return 0;
  }
  if(!strcmp(m,"vipt")){
    /* X: targets at VA stride W (same virtual color), allocated consecutively in time.
       Y: targets virtually consecutive pages, allocated with W/4K-1 filler pages in between (same phys color if frames are sequential). */
    char *va=(char*)0x1000000000L, *fill=(char*)0x2000000000L;
    long Ws[]={8192,16384,32768,65536};
    for(int wi=0;wi<4;wi++){long W=Ws[wi];
      for(int arr=0;arr<2;arr++){
        int NM=24; char*tg[64];
        for(int i=0;i<NM;i++){
          char*want= arr==0 ? va+i*W : va+i*4096L;
          char*p=mmap(want,4096,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED,-1,0);
          if(p!=want){printf("fixed mmap fail %p %p\n",want,p);return 1;}
          p[0]=1; p[2048]=1; tg[i]=p;
          if(arr==1) for(long k=0;k<W/4096-1;k++){char*q=mmap(fill,4096,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED,-1,0);
            if(q!=fill){printf("fill fail\n");return 1;} q[0]=1; fill+=4096;}
        }
        va += (arr==0? NM*W : NM*4096L) + 0x1000000L;
        printf("vipt W=%ld %s:",W,arr==0?"X(virt-same-color,phys-consec)":"Y(virt-consec,phys-W-spaced)");
        for(int N=1;N<=NM;N++){char*ad[64];for(int i=0;i<N;i++)ad[i]=tg[i];
          void**st=mkcycle(ad,N); printf(" %d:%.1f",N,timechase(st,2000,20000));}
        printf("\n");
      }
    }
    return 0;
  }
  printf("bad mode\n");return 1;
}
