extern void ST_desc_ret_2(long);
extern void ST_desc_j_2(long);
extern void ST_desc_ret_3(long);
extern void ST_desc_j_3(long);
extern void ST_desc_ret_4(long);
extern void ST_desc_j_4(long);
extern void ST_desc_ret_5(long);
extern void ST_desc_j_5(long);
extern void ST_desc_ret_6(long);
extern void ST_desc_j_6(long);
extern void ST_desc_ret_7(long);
extern void ST_desc_j_7(long);
extern void ST_desc_ret_8(long);
extern void ST_desc_j_8(long);
extern void ST_desc_ret_9(long);
extern void ST_desc_j_9(long);
extern void ST_desc_ret_10(long);
extern void ST_desc_j_10(long);
extern void ST_desc_ret_11(long);
extern void ST_desc_j_11(long);
extern void ST_desc_ret_12(long);
extern void ST_desc_j_12(long);
extern void ST_desc_ret_13(long);
extern void ST_desc_j_13(long);
extern void ST_desc_ret_14(long);
extern void ST_desc_j_14(long);
extern void ST_desc_ret_15(long);
extern void ST_desc_j_15(long);
extern void ST_desc_ret_16(long);
extern void ST_desc_j_16(long);
extern void ST_desc_ret_17(long);
extern void ST_desc_j_17(long);
extern void ST_desc_ret_18(long);
extern void ST_desc_j_18(long);
extern void ST_desc_ret_19(long);
extern void ST_desc_j_19(long);
extern void ST_desc_ret_20(long);
extern void ST_desc_j_20(long);
extern void ST_asc_ret_8(long);
extern void ST_asc_j_8(long);
extern void ST_asc_ret_11(long);
extern void ST_asc_j_11(long);
extern void ST_asc_ret_12(long);
extern void ST_asc_j_12(long);
extern void ST_asc_ret_13(long);
extern void ST_asc_j_13(long);
extern void ST_asc_ret_16(long);
extern void ST_asc_j_16(long);
extern void UQ1_ret(long);
extern void UQ1_j(long);
extern void UQ1_jr(long);
extern void UQ2_ret(long);
extern void UQ2_j(long);
extern void UQ2_jr(long);
extern void UQ4_ret(long);
extern void UQ4_j(long);
extern void UQ4_jr(long);
extern void UQ16_ret(long);
extern void UQ16_j(long);
extern void UQ16_jr(long);
extern void UH16_ret(long);
extern void UH16_j(long);
extern void UH16_jr(long);
extern void UQ1ft_ret(long);
extern void UQ1ft_j(long);
extern void UQ1ft_jr(long);
static struct {const char*n; void(*f)(long);} KT[]={
{"ST_desc_ret_2",ST_desc_ret_2},
{"ST_desc_j_2",ST_desc_j_2},
{"ST_desc_ret_3",ST_desc_ret_3},
{"ST_desc_j_3",ST_desc_j_3},
{"ST_desc_ret_4",ST_desc_ret_4},
{"ST_desc_j_4",ST_desc_j_4},
{"ST_desc_ret_5",ST_desc_ret_5},
{"ST_desc_j_5",ST_desc_j_5},
{"ST_desc_ret_6",ST_desc_ret_6},
{"ST_desc_j_6",ST_desc_j_6},
{"ST_desc_ret_7",ST_desc_ret_7},
{"ST_desc_j_7",ST_desc_j_7},
{"ST_desc_ret_8",ST_desc_ret_8},
{"ST_desc_j_8",ST_desc_j_8},
{"ST_desc_ret_9",ST_desc_ret_9},
{"ST_desc_j_9",ST_desc_j_9},
{"ST_desc_ret_10",ST_desc_ret_10},
{"ST_desc_j_10",ST_desc_j_10},
{"ST_desc_ret_11",ST_desc_ret_11},
{"ST_desc_j_11",ST_desc_j_11},
{"ST_desc_ret_12",ST_desc_ret_12},
{"ST_desc_j_12",ST_desc_j_12},
{"ST_desc_ret_13",ST_desc_ret_13},
{"ST_desc_j_13",ST_desc_j_13},
{"ST_desc_ret_14",ST_desc_ret_14},
{"ST_desc_j_14",ST_desc_j_14},
{"ST_desc_ret_15",ST_desc_ret_15},
{"ST_desc_j_15",ST_desc_j_15},
{"ST_desc_ret_16",ST_desc_ret_16},
{"ST_desc_j_16",ST_desc_j_16},
{"ST_desc_ret_17",ST_desc_ret_17},
{"ST_desc_j_17",ST_desc_j_17},
{"ST_desc_ret_18",ST_desc_ret_18},
{"ST_desc_j_18",ST_desc_j_18},
{"ST_desc_ret_19",ST_desc_ret_19},
{"ST_desc_j_19",ST_desc_j_19},
{"ST_desc_ret_20",ST_desc_ret_20},
{"ST_desc_j_20",ST_desc_j_20},
{"ST_asc_ret_8",ST_asc_ret_8},
{"ST_asc_j_8",ST_asc_j_8},
{"ST_asc_ret_11",ST_asc_ret_11},
{"ST_asc_j_11",ST_asc_j_11},
{"ST_asc_ret_12",ST_asc_ret_12},
{"ST_asc_j_12",ST_asc_j_12},
{"ST_asc_ret_13",ST_asc_ret_13},
{"ST_asc_j_13",ST_asc_j_13},
{"ST_asc_ret_16",ST_asc_ret_16},
{"ST_asc_j_16",ST_asc_j_16},
{"UQ1_ret",UQ1_ret},
{"UQ1_j",UQ1_j},
{"UQ1_jr",UQ1_jr},
{"UQ2_ret",UQ2_ret},
{"UQ2_j",UQ2_j},
{"UQ2_jr",UQ2_jr},
{"UQ4_ret",UQ4_ret},
{"UQ4_j",UQ4_j},
{"UQ4_jr",UQ4_jr},
{"UQ16_ret",UQ16_ret},
{"UQ16_j",UQ16_j},
{"UQ16_jr",UQ16_jr},
{"UH16_ret",UH16_ret},
{"UH16_j",UH16_j},
{"UH16_jr",UH16_jr},
{"UQ1ft_ret",UQ1ft_ret},
{"UQ1ft_j",UQ1ft_j},
{"UQ1ft_jr",UQ1ft_jr},
};
extern void ring1_run(long,long);
extern void ring2_run(long,long);
extern void ring3_run(long,long);
extern void ring4_run(long,long);
extern void ring5_run(long,long);
extern void ring6_run(long,long);
extern void ring7_run(long,long);
extern void ring8_run(long,long);
extern void ring9_run(long,long);
extern void ring11_run(long,long);
extern void ring12_run(long,long);
extern void ring13_run(long,long);
extern void ring24_run(long,long);
static struct {int P; void(*f)(long,long);} RT[]={{1,ring1_run},{2,ring2_run},{3,ring3_run},{4,ring4_run},{5,ring5_run},{6,ring6_run},{7,ring7_run},{8,ring8_run},{9,ring9_run},{11,ring11_run},{12,ring12_run},{13,ring13_run},{24,ring24_run}};
