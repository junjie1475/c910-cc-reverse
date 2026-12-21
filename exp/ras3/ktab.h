extern void UF1_laN_ret(long);
extern void UF1_laN_jr(long);
extern void UF1_laN_j(long);
extern void UF1_laF_ret(long);
extern void UF1_laF_jr(long);
extern void UF1_laF_j(long);
extern void UF1_ldN_ret(long);
extern void UF1_ldN_jr(long);
extern void UF1_ldN_j(long);
extern void UF1_ldF_ret(long);
extern void UF1_ldF_jr(long);
extern void UF1_ldF_j(long);
extern void UF1_sreg_ret(long);
extern void UF1_sreg_jr(long);
extern void UF1_sreg_j(long);
extern void UF16_laN_ret(long);
extern void UF16_laN_jr(long);
extern void UF16_laN_j(long);
extern void UF16_laF_ret(long);
extern void UF16_laF_jr(long);
extern void UF16_laF_j(long);
extern void UF16_ldN_ret(long);
extern void UF16_ldN_jr(long);
extern void UF16_ldN_j(long);
extern void UF16_ldF_ret(long);
extern void UF16_ldF_jr(long);
extern void UF16_ldF_j(long);
extern void VC_none_ret(long);
extern void VC_none_j(long);
extern void VC_la_ret(long);
extern void VC_la_j(long);
extern void VC_laF_ret(long);
extern void VC_laF_j(long);
extern void STld_ret_8(long);
extern void STld_j_8(long);
extern void STld_ret_11(long);
extern void STld_j_11(long);
extern void STld_ret_12(long);
extern void STld_j_12(long);
extern void STld_ret_13(long);
extern void STld_j_13(long);
static struct {const char*n; void(*f)(long);} KT[]={
{"UF1_laN_ret",UF1_laN_ret},
{"UF1_laN_jr",UF1_laN_jr},
{"UF1_laN_j",UF1_laN_j},
{"UF1_laF_ret",UF1_laF_ret},
{"UF1_laF_jr",UF1_laF_jr},
{"UF1_laF_j",UF1_laF_j},
{"UF1_ldN_ret",UF1_ldN_ret},
{"UF1_ldN_jr",UF1_ldN_jr},
{"UF1_ldN_j",UF1_ldN_j},
{"UF1_ldF_ret",UF1_ldF_ret},
{"UF1_ldF_jr",UF1_ldF_jr},
{"UF1_ldF_j",UF1_ldF_j},
{"UF1_sreg_ret",UF1_sreg_ret},
{"UF1_sreg_jr",UF1_sreg_jr},
{"UF1_sreg_j",UF1_sreg_j},
{"UF16_laN_ret",UF16_laN_ret},
{"UF16_laN_jr",UF16_laN_jr},
{"UF16_laN_j",UF16_laN_j},
{"UF16_laF_ret",UF16_laF_ret},
{"UF16_laF_jr",UF16_laF_jr},
{"UF16_laF_j",UF16_laF_j},
{"UF16_ldN_ret",UF16_ldN_ret},
{"UF16_ldN_jr",UF16_ldN_jr},
{"UF16_ldN_j",UF16_ldN_j},
{"UF16_ldF_ret",UF16_ldF_ret},
{"UF16_ldF_jr",UF16_ldF_jr},
{"UF16_ldF_j",UF16_ldF_j},
{"VC_none_ret",VC_none_ret},
{"VC_none_j",VC_none_j},
{"VC_la_ret",VC_la_ret},
{"VC_la_j",VC_la_j},
{"VC_laF_ret",VC_laF_ret},
{"VC_laF_j",VC_laF_j},
{"STld_ret_8",STld_ret_8},
{"STld_j_8",STld_j_8},
{"STld_ret_11",STld_ret_11},
{"STld_j_11",STld_j_11},
{"STld_ret_12",STld_ret_12},
{"STld_j_12",STld_j_12},
{"STld_ret_13",STld_ret_13},
{"STld_j_13",STld_j_13},
};
extern void lap1_run(long,long);
extern void lap2_run(long,long);
extern void lap3_run(long,long);
extern void lap4_run(long,long);
extern void lap5_run(long,long);
extern void lap6_run(long,long);
extern void lap8_run(long,long);
extern void lap12_run(long,long);
static struct {int P; void(*f)(long,long);} RT[]={{1,lap1_run},{2,lap2_run},{3,lap3_run},{4,lap4_run},{5,lap5_run},{6,lap6_run},{8,lap8_run},{12,lap12_run}};
