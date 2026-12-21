extern void run_R0_1(long,long);
extern void run_R0_2(long,long);
extern void run_R0_3(long,long);
extern void run_R0_4(long,long);
extern void run_R0_5(long,long);
extern void run_R0_6(long,long);
extern void run_R0_8(long,long);
extern void run_R0_12(long,long);
extern void run_R8_1(long,long);
extern void run_R8_2(long,long);
extern void run_R8_3(long,long);
extern void run_R8_4(long,long);
extern void run_R8_5(long,long);
extern void run_R8_6(long,long);
extern void run_R8_8(long,long);
extern void run_R8_12(long,long);
extern void run_L0_1(long,long);
extern void run_L0_2(long,long);
extern void run_L0_3(long,long);
extern void run_L0_4(long,long);
extern void run_L0_5(long,long);
extern void run_L0_6(long,long);
extern void run_L0_8(long,long);
extern void run_L0_12(long,long);
extern void run_L8_1(long,long);
extern void run_L8_2(long,long);
extern void run_L8_3(long,long);
extern void run_L8_4(long,long);
extern void run_L8_5(long,long);
extern void run_L8_6(long,long);
extern void run_L8_8(long,long);
extern void run_L8_12(long,long);
static struct {const char*st; int nop; int P; void(*f)(long,long);} RT[]={
{"R",0,1,run_R0_1},
{"R",0,2,run_R0_2},
{"R",0,3,run_R0_3},
{"R",0,4,run_R0_4},
{"R",0,5,run_R0_5},
{"R",0,6,run_R0_6},
{"R",0,8,run_R0_8},
{"R",0,12,run_R0_12},
{"R",8,1,run_R8_1},
{"R",8,2,run_R8_2},
{"R",8,3,run_R8_3},
{"R",8,4,run_R8_4},
{"R",8,5,run_R8_5},
{"R",8,6,run_R8_6},
{"R",8,8,run_R8_8},
{"R",8,12,run_R8_12},
{"L",0,1,run_L0_1},
{"L",0,2,run_L0_2},
{"L",0,3,run_L0_3},
{"L",0,4,run_L0_4},
{"L",0,5,run_L0_5},
{"L",0,6,run_L0_6},
{"L",0,8,run_L0_8},
{"L",0,12,run_L0_12},
{"L",8,1,run_L8_1},
{"L",8,2,run_L8_2},
{"L",8,3,run_L8_3},
{"L",8,4,run_L8_4},
{"L",8,5,run_L8_5},
{"L",8,6,run_L8_6},
{"L",8,8,run_L8_8},
{"L",8,12,run_L8_12},
};
extern void nest_call(long,long,long,void*);
extern void spec_ret(long,char*,char*,char*), spec_jr(long,char*,char*,char*), spec_vw(long,char*,char*,char*);
