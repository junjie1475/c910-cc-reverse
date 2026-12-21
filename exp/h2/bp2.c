#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#define N 32768
static inline uint64_t rdcyc(void){uint64_t v; asm volatile("rdcycle %0":"=r"(v)); return v;}
static inline uint64_t rdins(void){uint64_t v; asm volatile("rdinstret %0":"=r"(v)); return v;}
static uint8_t A[N], B[N];
static uint64_t s;
static uint32_t rnd(void){ s = s*6364136223846793005ull + 1442695040888963407ull; return (uint32_t)(s>>33); }
/* fill pattern: name -> bits */
static int fill(uint8_t*X, const char*p, uint64_t seed){
  s = seed;
  uint64_t W = 0xB4F18D2C3A65E19Dull;
  for(int i=0;i<N;i++){
    int v;
    if(!strcmp(p,"c0")) v=0; else if(!strcmp(p,"c1")) v=1;
    else if(!strcmp(p,"alt")) v=i&1;
    else if(!strcmp(p,"p3")) v=(i%3)==0;
    else if(!strcmp(p,"p4")) v=(i&3)==0;
    else if(!strcmp(p,"p8one")) v=(i&7)==0;
    else if(!strcmp(p,"p8")) v=(W>>(i&7))&1;
    else if(!strcmp(p,"p16")) v=(W>>(i&15))&1;
    else if(!strcmp(p,"r50")) v=rnd()&1;
    else if(!strcmp(p,"r75")) v=(rnd()%4)!=0;
    else if(!strcmp(p,"r90")) v=(rnd()%10)!=0;
    else return 0;
    X[i]=v;
  }
  return 1;
}
/* identical code for every configuration: A[i] branch then B[i] branch */
__attribute__((noinline)) static uint64_t kern(long n){
  uint64_t c1=0,c2=0;
  for(long i=0;i<n;i++){
    long j=i&(N-1); uint64_t a=A[j], b=B[j];
    asm volatile("beqz %[ra],1f\n\taddi %[x1],%[x1],1\n1:\n\tbeqz %[rb],2f\n\taddi %[x2],%[x2],1\n2:\n"
      :[x1]"+r"(c1),[x2]"+r"(c2):[ra]"r"(a),[rb]"r"(b):"memory");
  }
  return c1*7+c2;
}
/* args: n reps then list of A:B specs. B spec "same" = copy of A, "inv" = inverted A */
int main(int argc,char**argv){
  long n=atol(argv[1]); int reps=atoi(argv[2]); uint64_t sink=0;
  for(int ai=3;ai<argc;ai++){
    char spec[64]; strcpy(spec,argv[ai]); char*bs=strchr(spec,':'); *bs++=0;
    if(!fill(A,spec,111)) {printf("bad %s\n",spec); continue;}
    if(!strcmp(bs,"same")) memcpy(B,A,N);
    else if(!strcmp(bs,"inv")) for(int i=0;i<N;i++) B[i]=!A[i];
    else if(!fill(B,bs,222)) {printf("bad %s\n",bs); continue;}
    sink+=kern(N);
    for(int r=0;r<reps;r++){
      uint64_t c0=rdcyc(),i0=rdins(); sink+=kern(n); uint64_t c1=rdcyc(),i1=rdins();
      printf("%-12s %-6s rep%d cyc/it=%.3f ins/it=%.3f\n",spec,bs,r,(double)(c1-c0)/n,(double)(i1-i0)/n);
    }
  }
  printf("sink %llu\n",(unsigned long long)sink); return 0;
}
