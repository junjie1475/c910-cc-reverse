#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef long (*F)(long);
long vic(long);long al7(long);long ct7(long);long al8(long);long ct8(long);long al9(long);long ct9(long);long al10(long);long ct10(long);long al11(long);long ct11(long);long al12(long);long ct12(long);long al13(long);long ct13(long);long al14(long);long ct14(long);long al15(long);long ct15(long);long al16(long);long ct16(long);long al17(long);long ct17(long);long al18(long);long ct18(long);long al19(long);long ct19(long);long al20(long);long ct20(long);long al21(long);long ct21(long);long g_ret(long);long g_divloop(long);long g_nop_line(long);long g_div_line(long);long g_br_64(long);long g_br_512(long);long g_br_4k(long);long g_br_32k(long);long g_nop_64(long);long g_nop_512(long);long g_nop_4k(long);long g_nop_32k(long);
long b_o0(long);long b_o4(long);long b_r0(long);long b_r4(long);long n_32(long);long m_32(long);long n_64(long);long m_64(long);long n_128(long);long m_128(long);long n_256(long);long m_256(long);long n_1024(long);long m_1024(long);long p0(long);long p2(long);long p4(long);
long jd_al(long);long jd_ct(long);long ji_al(long);long ji_ct(long);long jr_al(long);long jr_ct(long);
struct{const char*n;F f;long a;}T[]={{"jd_al",jd_al,0},{"jd_ct",jd_ct,0},{"ji_al",ji_al,0},{"ji_ct",ji_ct,0},{"jr_al",jr_al,0},{"jr_ct",jr_ct,0},{"b_o0",(F)b_o0,0},{"b_o4",(F)b_o4,0},{"b_r0",(F)b_r0,0},{"b_r4",(F)b_r4,0},{"n_32",(F)n_32,0},{"m_32",(F)m_32,0},{"n_64",(F)n_64,0},{"m_64",(F)m_64,0},{"n_128",(F)n_128,0},{"m_128",(F)m_128,0},{"n_256",(F)n_256,0},{"m_256",(F)m_256,0},{"n_1024",(F)n_1024,0},{"m_1024",(F)m_1024,0},{"p0",(F)p0,0},{"p2",(F)p2,0},{"p4",(F)p4,0},{"T",vic,1},{"N",vic,0},{"vic",vic,0},{"al7",al7,0},{"ct7",ct7,0},{"al8",al8,0},{"ct8",ct8,0},{"al9",al9,0},{"ct9",ct9,0},{"al10",al10,0},{"ct10",ct10,0},{"al11",al11,0},{"ct11",ct11,0},{"al12",al12,0},{"ct12",ct12,0},{"al13",al13,0},{"ct13",ct13,0},{"al14",al14,0},{"ct14",ct14,0},{"al15",al15,0},{"ct15",ct15,0},{"al16",al16,0},{"ct16",ct16,0},{"al17",al17,0},{"ct17",ct17,0},{"al18",al18,0},{"ct18",ct18,0},{"al19",al19,0},{"ct19",ct19,0},{"al20",al20,0},{"ct20",ct20,0},{"al21",al21,0},{"ct21",ct21,0},{"g_ret",g_ret,0},{"g_divloop",g_divloop,0},{"g_nop_line",g_nop_line,0},{"g_div_line",g_div_line,0},{"g_br_64",g_br_64,0},{"g_br_512",g_br_512,0},{"g_br_4k",g_br_4k,0},{"g_br_32k",g_br_32k,0},{"g_nop_64",g_nop_64,0},{"g_nop_512",g_nop_512,0},{"g_nop_4k",g_nop_4k,0},{"g_nop_32k",g_nop_32k,0},};
#define M 4000
static F fn[M];static long ar[M],o[M];static int id[M];
/* args: reps prog...   prog = tok,tok ; tok = name[:arg][*count] */
int main(int c,char**v){int reps=atoi(v[1]);
 for(int a=2;a<c;a++){char b[4000];strcpy(b,v[a]);int n=0;
  for(char*t=strtok(b,",");t;t=strtok(0,",")){int cnt=1;char*s=strchr(t,'*');if(s){cnt=atoi(s+1);*s=0;}
   s=strchr(t,':');long arg=0;int ha=0;if(s){ha=1;arg=atol(s+1);*s=0;}
   int k=-1;for(unsigned i=0;i<sizeof T/sizeof*T;i++)if(!strcmp(T[i].n,t))k=i;
   if(k<0){printf("bad %s\n",t);return 1;}
   while(cnt--){fn[n]=T[k].f;ar[n]=ha?arg:T[k].a;id[n]=k;n++;}}
  printf("%s\n",v[a]);
  for(int r=0;r<reps;r++){for(int i=0;i<n;i++)o[i]=fn[i](ar[i]);
   printf("  r%d",r);for(int i=0;i<n;i++)if(T[id[i]].f==vic)printf(" %s%ld",T[id[i]].n,o[i]);puts("");}
 }}
