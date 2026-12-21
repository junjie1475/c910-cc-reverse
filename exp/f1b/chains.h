void jc_8_64(void);
void jc_8_80(void);
void jc_8_96(void);
void jc_8_112(void);
void jc_8_128(void);
void jc_8_144(void);
void jc_8_160(void);
void jc_8_176(void);
void jc_8_192(void);
void jc_8_224(void);
void jc_8_256(void);
void jc_16_64(void);
void jc_16_96(void);
void jc_16_128(void);
void jc_16_160(void);
void jc_16_192(void);
void jc_16_256(void);
void jc_64_32(void);
void jc_64_64(void);
void jc_64_96(void);
void jc_64_128(void);
void jc_64_192(void);
void jc_64_256(void);
static struct {int s,n; void(*f)(void);} CH[]={
{8,64,jc_8_64},
{8,80,jc_8_80},
{8,96,jc_8_96},
{8,112,jc_8_112},
{8,128,jc_8_128},
{8,144,jc_8_144},
{8,160,jc_8_160},
{8,176,jc_8_176},
{8,192,jc_8_192},
{8,224,jc_8_224},
{8,256,jc_8_256},
{16,64,jc_16_64},
{16,96,jc_16_96},
{16,128,jc_16_128},
{16,160,jc_16_160},
{16,192,jc_16_192},
{16,256,jc_16_256},
{64,32,jc_64_32},
{64,64,jc_64_64},
{64,96,jc_64_96},
{64,128,jc_64_128},
{64,192,jc_64_192},
{64,256,jc_64_256},
};
