extern void run_lo0_12_s0(long,long);
extern void run_lo0_12_s1(long,long);
extern void run_lo0_12_s2(long,long);
extern void run_lo0_12_s3(long,long);
extern void run_lo0_12_s4(long,long);
extern void run_lo0_12_s5(long,long);
extern void run_lo0_12_s6(long,long);
extern void run_lo0_12_s7(long,long);
extern void run_lo0_12_s8(long,long);
extern void run_lo0_12_s9(long,long);
extern void run_lo0_12_s10(long,long);
extern void run_lo0_12_s11(long,long);
extern void run_lo4_12_s0(long,long);
extern void run_lo4_12_s1(long,long);
extern void run_lo4_12_s2(long,long);
extern void run_lo4_12_s3(long,long);
extern void run_lo4_12_s4(long,long);
extern void run_lo4_12_s5(long,long);
extern void run_lo4_12_s6(long,long);
extern void run_lo4_12_s7(long,long);
extern void run_lo4_12_s8(long,long);
extern void run_lo4_12_s9(long,long);
extern void run_lo4_12_s10(long,long);
extern void run_lo4_12_s11(long,long);
extern void run_lo8_12_s0(long,long);
extern void run_lo8_12_s1(long,long);
extern void run_lo8_12_s2(long,long);
extern void run_lo8_12_s3(long,long);
extern void run_lo8_12_s4(long,long);
extern void run_lo8_12_s5(long,long);
extern void run_lo8_12_s6(long,long);
extern void run_lo8_12_s7(long,long);
extern void run_lo8_12_s8(long,long);
extern void run_lo8_12_s9(long,long);
extern void run_lo8_12_s10(long,long);
extern void run_lo8_12_s11(long,long);
extern void run_lo16_12_s0(long,long);
extern void run_lo16_12_s1(long,long);
extern void run_lo16_12_s2(long,long);
extern void run_lo16_12_s3(long,long);
extern void run_lo16_12_s4(long,long);
extern void run_lo16_12_s5(long,long);
extern void run_lo16_12_s6(long,long);
extern void run_lo16_12_s7(long,long);
extern void run_lo16_12_s8(long,long);
extern void run_lo16_12_s9(long,long);
extern void run_lo16_12_s10(long,long);
extern void run_lo16_12_s11(long,long);
extern void run_lo0_8_s0(long,long);
extern void run_lo0_8_s1(long,long);
extern void run_lo0_8_s2(long,long);
extern void run_lo0_8_s3(long,long);
extern void run_lo0_8_s4(long,long);
extern void run_lo0_8_s5(long,long);
extern void run_lo0_8_s6(long,long);
extern void run_lo0_8_s7(long,long);
extern void run_lo8_8_s0(long,long);
extern void run_lo8_8_s1(long,long);
extern void run_lo8_8_s2(long,long);
extern void run_lo8_8_s3(long,long);
extern void run_lo8_8_s4(long,long);
extern void run_lo8_8_s5(long,long);
extern void run_lo8_8_s6(long,long);
extern void run_lo8_8_s7(long,long);
extern void run_rp0(long,long);
extern void run_rp2(long,long);
extern void run_rp4(long,long);
extern void run_rp8(long,long);
extern void run_rp16(long,long);
static struct {const char*k; int nop; int P; int s; void(*f)(long,long);} RT[]={
{"LO",0,12,0,run_lo0_12_s0},
{"LO",0,12,1,run_lo0_12_s1},
{"LO",0,12,2,run_lo0_12_s2},
{"LO",0,12,3,run_lo0_12_s3},
{"LO",0,12,4,run_lo0_12_s4},
{"LO",0,12,5,run_lo0_12_s5},
{"LO",0,12,6,run_lo0_12_s6},
{"LO",0,12,7,run_lo0_12_s7},
{"LO",0,12,8,run_lo0_12_s8},
{"LO",0,12,9,run_lo0_12_s9},
{"LO",0,12,10,run_lo0_12_s10},
{"LO",0,12,11,run_lo0_12_s11},
{"LO",4,12,0,run_lo4_12_s0},
{"LO",4,12,1,run_lo4_12_s1},
{"LO",4,12,2,run_lo4_12_s2},
{"LO",4,12,3,run_lo4_12_s3},
{"LO",4,12,4,run_lo4_12_s4},
{"LO",4,12,5,run_lo4_12_s5},
{"LO",4,12,6,run_lo4_12_s6},
{"LO",4,12,7,run_lo4_12_s7},
{"LO",4,12,8,run_lo4_12_s8},
{"LO",4,12,9,run_lo4_12_s9},
{"LO",4,12,10,run_lo4_12_s10},
{"LO",4,12,11,run_lo4_12_s11},
{"LO",8,12,0,run_lo8_12_s0},
{"LO",8,12,1,run_lo8_12_s1},
{"LO",8,12,2,run_lo8_12_s2},
{"LO",8,12,3,run_lo8_12_s3},
{"LO",8,12,4,run_lo8_12_s4},
{"LO",8,12,5,run_lo8_12_s5},
{"LO",8,12,6,run_lo8_12_s6},
{"LO",8,12,7,run_lo8_12_s7},
{"LO",8,12,8,run_lo8_12_s8},
{"LO",8,12,9,run_lo8_12_s9},
{"LO",8,12,10,run_lo8_12_s10},
{"LO",8,12,11,run_lo8_12_s11},
{"LO",16,12,0,run_lo16_12_s0},
{"LO",16,12,1,run_lo16_12_s1},
{"LO",16,12,2,run_lo16_12_s2},
{"LO",16,12,3,run_lo16_12_s3},
{"LO",16,12,4,run_lo16_12_s4},
{"LO",16,12,5,run_lo16_12_s5},
{"LO",16,12,6,run_lo16_12_s6},
{"LO",16,12,7,run_lo16_12_s7},
{"LO",16,12,8,run_lo16_12_s8},
{"LO",16,12,9,run_lo16_12_s9},
{"LO",16,12,10,run_lo16_12_s10},
{"LO",16,12,11,run_lo16_12_s11},
{"LO",0,8,0,run_lo0_8_s0},
{"LO",0,8,1,run_lo0_8_s1},
{"LO",0,8,2,run_lo0_8_s2},
{"LO",0,8,3,run_lo0_8_s3},
{"LO",0,8,4,run_lo0_8_s4},
{"LO",0,8,5,run_lo0_8_s5},
{"LO",0,8,6,run_lo0_8_s6},
{"LO",0,8,7,run_lo0_8_s7},
{"LO",8,8,0,run_lo8_8_s0},
{"LO",8,8,1,run_lo8_8_s1},
{"LO",8,8,2,run_lo8_8_s2},
{"LO",8,8,3,run_lo8_8_s3},
{"LO",8,8,4,run_lo8_8_s4},
{"LO",8,8,5,run_lo8_8_s5},
{"LO",8,8,6,run_lo8_8_s6},
{"LO",8,8,7,run_lo8_8_s7},
{"R1",0,1,0,run_rp0},
{"R1",2,1,0,run_rp2},
{"R1",4,1,0,run_rp4},
{"R1",8,1,0,run_rp8},
{"R1",16,1,0,run_rp16},
};
extern void nest_call(long,long,long,void*);
extern void spec_pop(long,char*,char*,char*,char*,char*);
