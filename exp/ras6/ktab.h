extern void RF_MR_0(long);
extern void RF_MR_1(long);
extern void RF_MR_2(long);
extern void RF_MR_3(long);
extern void RF_MR_4(long);
extern void RF_MR_5(long);
extern void RF_MR_6(long);
extern void RF_MR_7(long);
extern void RF_MR_8(long);
extern void RF_OK_0(long);
extern void RF_OK_1(long);
extern void RF_OK_2(long);
extern void RF_OK_3(long);
extern void RF_OK_4(long);
extern void RF_OK_5(long);
extern void RF_OK_6(long);
extern void RF_OK_7(long);
extern void RF_OK_8(long);
extern void RF_CBR_0(long);
extern void RF_CBR_1(long);
extern void RF_CBR_2(long);
extern void RF_CBR_3(long);
extern void RF_CBR_4(long);
extern void RF_CBR_5(long);
extern void RF_CBR_6(long);
extern void RF_CBR_7(long);
extern void RF_CBR_8(long);
extern void RF_CBC_0(long);
extern void RF_CBC_1(long);
extern void RF_CBC_2(long);
extern void RF_CBC_3(long);
extern void RF_CBC_4(long);
extern void RF_CBC_5(long);
extern void RF_CBC_6(long);
extern void RF_CBC_7(long);
extern void RF_CBC_8(long);
static struct {const char*n; void(*f)(long);} KT[]={
{"RF_MR_0",RF_MR_0},
{"RF_MR_1",RF_MR_1},
{"RF_MR_2",RF_MR_2},
{"RF_MR_3",RF_MR_3},
{"RF_MR_4",RF_MR_4},
{"RF_MR_5",RF_MR_5},
{"RF_MR_6",RF_MR_6},
{"RF_MR_7",RF_MR_7},
{"RF_MR_8",RF_MR_8},
{"RF_OK_0",RF_OK_0},
{"RF_OK_1",RF_OK_1},
{"RF_OK_2",RF_OK_2},
{"RF_OK_3",RF_OK_3},
{"RF_OK_4",RF_OK_4},
{"RF_OK_5",RF_OK_5},
{"RF_OK_6",RF_OK_6},
{"RF_OK_7",RF_OK_7},
{"RF_OK_8",RF_OK_8},
{"RF_CBR_0",RF_CBR_0},
{"RF_CBR_1",RF_CBR_1},
{"RF_CBR_2",RF_CBR_2},
{"RF_CBR_3",RF_CBR_3},
{"RF_CBR_4",RF_CBR_4},
{"RF_CBR_5",RF_CBR_5},
{"RF_CBR_6",RF_CBR_6},
{"RF_CBR_7",RF_CBR_7},
{"RF_CBR_8",RF_CBR_8},
{"RF_CBC_0",RF_CBC_0},
{"RF_CBC_1",RF_CBC_1},
{"RF_CBC_2",RF_CBC_2},
{"RF_CBC_3",RF_CBC_3},
{"RF_CBC_4",RF_CBC_4},
{"RF_CBC_5",RF_CBC_5},
{"RF_CBC_6",RF_CBC_6},
{"RF_CBC_7",RF_CBC_7},
{"RF_CBC_8",RF_CBC_8},
};
extern void run_lo_3_s0(long,long);
extern void run_lo_3_s1(long,long);
extern void run_lo_3_s2(long,long);
extern void run_lo_4_s0(long,long);
extern void run_lo_4_s1(long,long);
extern void run_lo_4_s2(long,long);
extern void run_lo_4_s3(long,long);
extern void run_lo_6_s0(long,long);
extern void run_lo_6_s1(long,long);
extern void run_lo_6_s2(long,long);
extern void run_lo_6_s3(long,long);
extern void run_lo_6_s4(long,long);
extern void run_lo_6_s5(long,long);
extern void run_lo_12_s0(long,long);
extern void run_lo_12_s1(long,long);
extern void run_lo_12_s2(long,long);
extern void run_lo_12_s3(long,long);
extern void run_lo_12_s4(long,long);
extern void run_lo_12_s5(long,long);
extern void run_lo_12_s6(long,long);
extern void run_lo_12_s7(long,long);
extern void run_lo_12_s8(long,long);
extern void run_lo_12_s9(long,long);
extern void run_lo_12_s10(long,long);
extern void run_lo_12_s11(long,long);
static struct {int P; int s; void(*f)(long,long);} RT[]={
{3,0,run_lo_3_s0},
{3,1,run_lo_3_s1},
{3,2,run_lo_3_s2},
{4,0,run_lo_4_s0},
{4,1,run_lo_4_s1},
{4,2,run_lo_4_s2},
{4,3,run_lo_4_s3},
{6,0,run_lo_6_s0},
{6,1,run_lo_6_s1},
{6,2,run_lo_6_s2},
{6,3,run_lo_6_s3},
{6,4,run_lo_6_s4},
{6,5,run_lo_6_s5},
{12,0,run_lo_12_s0},
{12,1,run_lo_12_s1},
{12,2,run_lo_12_s2},
{12,3,run_lo_12_s3},
{12,4,run_lo_12_s4},
{12,5,run_lo_12_s5},
{12,6,run_lo_12_s6},
{12,7,run_lo_12_s7},
{12,8,run_lo_12_s8},
{12,9,run_lo_12_s9},
{12,10,run_lo_12_s10},
{12,11,run_lo_12_s11},
};
extern void nest_call(long,long,long,void*);
