#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <time.h>
#ifndef K
#define K 0
#endif
#ifndef F
#define F 0
#endif
#ifndef AK
#define AK 0
#endif
#define FILL ".rept " S(F) "\n nop\n.endr\n"
#if AK==0   /* conditional A, skip one nop */
#define ABR " beqz %[a],2f\n nop\n2:\n"
#elif AK==1 /* indirect jump to one of two targets */
#define ABR " la %[t],2f\n slli %[a],%[a],4\n add %[t],%[t],%[a]\n jr %[t]\n .p2align 4\n2: j 5f\n nop\n nop\n nop\n j 5f\n nop\n nop\n nop\n5:\n"
#elif AK==2 /* conditional A picking one of two paths, each with its own direct jump */
#define ABR " beqz %[a],2f\n nop\n j 5f\n .p2align 6\n2: nop\n j 5f\n .p2align 6\n5:\n"
#elif AK==3 /* indirect call to one of two functions, which return */
#define ABR " la %[t],2f\n slli %[a],%[a],4\n add %[t],%[t],%[a]\n jalr ra,0(%[t])\n j 5f\n .p2align 4\n2: ret\n nop\n nop\n nop\n ret\n nop\n nop\n nop\n5:\n"
#endif
#define S_(x) #x
#define S(x) S_(x)
typedef uint64_t u;
static inline u cyc(void){u c;asm volatile("fence\nrdcycle %0":"=r"(c));return c;}
static u ns(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec*1000000000ull+t.tv_nsec;}
/* One code path for every mode; only register masks differ.
 cA = r[3]&ar ;  cB = (r[3]&bA) ^ (r[5]&bR) ^ (prev r[3]&bL) ^ (pattern&bP) ^ bC
 fillers: K branches, cond = random bit & mf */
typedef struct{const char*n;u ar,bA,bR,bL,bP,bC,mf,pat,per;}M;
static u seed=0x9E3779B97F4A7C15ull;
static __attribute__((noinline,aligned(4096))) void run(const M*m,u n){
 u s=seed,r,a,b,t,prev=0,idx=0,mul=0x2545F4914F6CDD1Dull;
 asm volatile(".option push\n.option norvc\n.p2align 6\n"
 "1: srli %[t],%[s],12\n xor %[s],%[s],%[t]\n slli %[t],%[s],25\n xor %[s],%[s],%[t]\n srli %[t],%[s],27\n xor %[s],%[s],%[t]\n"
 " mul %[r],%[s],%[mul]\n srli %[r],%[r],16\n"
 " srl %[b],%[pat],%[idx]\n and %[b],%[b],%[bP]\n"
 " addi %[idx],%[idx],1\n xor %[t],%[idx],%[per]\n snez %[t],%[t]\n neg %[t],%[t]\n and %[idx],%[idx],%[t]\n"
 " and %[t],%[prev],%[bL]\n xor %[b],%[b],%[t]\n"
 " srli %[prev],%[r],3\n andi %[prev],%[prev],1\n"
 " and %[t],%[prev],%[bA]\n xor %[b],%[b],%[t]\n"
 " srli %[t],%[r],5\n and %[t],%[t],%[bR]\n xor %[b],%[b],%[t]\n xor %[b],%[b],%[bC]\n"
 " and %[a],%[prev],%[ar]\n"
 " beqz %[a],2f\n nop\n2:\n"
 ".set j,0\n.rept " S(K) "\n srli %[t],%[r],(8+(j%%38))\n and %[t],%[t],%[mf]\n beqz %[t],3f\n nop\n3:\n.set j,j+1\n.endr\n"
 " beqz %[b],4f\n nop\n4:\n" FILL
 " addi %[n],%[n],-1\n bnez %[n],1b\n.option pop\n"
 :[s]"+&r"(s),[r]"=&r"(r),[a]"=&r"(a),[b]"=&r"(b),[t]"=&r"(t),[prev]"+&r"(prev),[idx]"+&r"(idx),[n]"+&r"(n)
 :[mul]"r"(mul),[pat]"r"(m->pat),[per]"r"(m->per),[bP]"r"(m->bP),[bL]"r"(m->bL),[bA]"r"(m->bA),[bR]"r"(m->bR),[bC]"r"(m->bC),[ar]"r"(m->ar),[mf]"r"(m->mf):"ra");
 seed=s;
}
/*                    ar bA bR bL bP bC mf pat per */
static const M ms[]={
 {"Aconst_Bconst0",    0,0,0,0,0,0,0,0,1},
 {"Aconst_Bconst1",    0,0,0,0,0,1,0,0,1},
 {"Aconst_Brand",      0,0,1,0,0,0,0,0,1},
 {"Aconst_B=hiddenA",  0,1,0,0,0,0,0,0,1},
 {"Arand_Bconst0",     1,0,0,0,0,0,0,0,1},
 {"Arand_Bconst1",     1,0,0,0,0,1,0,0,1},
 {"Arand_Brand",       1,0,1,0,0,0,0,0,1},
 {"Arand_B=A",         1,1,0,0,0,0,0,0,1},
 {"Arand_B=notA",      1,1,0,0,0,1,0,0,1},
 {"Arand_B=prevA",     1,0,0,1,0,0,0,0,1},
 {"Arand_B=A^rand",    1,1,1,0,0,0,0,0,1},
 {"Bper2_TN",          0,0,0,0,1,0,0,0x2,2},
 {"Bper4_TTNN",        0,0,0,0,1,0,0,0x3,4},
 {"Bper3_TTN",         0,0,0,0,1,0,0,0x3,3},
 {"Bper8",             0,0,0,0,1,0,0,0x4b,8},
 {"Bper16",            0,0,0,0,1,0,0,0xa539,16},
 {"Bper32",            0,0,0,0,1,0,0,0x5c1d9a6b,32},
 {"Fconst_Arand_per2", 1,0,0,0,1,0,0,0x2,2},
 {"Frand_Bconst0",     0,0,0,0,0,0,1,0,1},
 {"Frand_Bconst1",     0,0,0,0,0,1,1,0,1},
 {"Frand_Brand",       0,0,1,0,0,0,1,0,1},
 {"Frand_Bper2",       0,0,0,0,1,0,1,0x2,2},
 {"Frand_Bper4",       0,0,0,0,1,0,1,0x3,4},
};
#define NM (int)(sizeof ms/sizeof*ms)
int main(int c,char**v){
 u N=c>1?atoi(v[1]):8000; int R=c>2?atoi(v[2]):3;
 for(int q=0;q<3;q++){u n=20000,t0=ns(),a=cyc();asm volatile("1: .rept 100\n addi %0,%0,1\n .endr\n addi %1,%1,-1\n bnez %1,1b":"+r"(a),"+r"(n));
  asm volatile("":: "r"(a)); u e=cyc(),t1=ns(); u b0=e-(a-2000000);
  printf("CAL dep-addi 2000000: cycles=%lu ns=%lu\n",b0,t1-t0);}
 printf("AK=%d F=%d ",AK,F);printf("K=%d N=%lu (warm N then measured N) cycles/iter x1000\n",K,N);
 static u res[64][16];
 for(int r=0;r<R;r++)for(int i=0;i<NM;i++){int m=(i*7+r*5)%NM; run(ms+m,N);u a=cyc();run(ms+m,N);u e=cyc();res[m][r]=(e-a)*1000/N;}
 for(int m=0;m<NM;m++){printf("%-20s",ms[m].n);for(int r=0;r<R;r++)printf(" %7lu",res[m][r]);puts("");}
 return 0;}
