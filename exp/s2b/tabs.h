#include <stdint.h>
typedef void (*fn)(unsigned char*,long);
extern void db1(unsigned char*,long);
extern void db2(unsigned char*,long);
extern void db4(unsigned char*,long);
extern void db8(unsigned char*,long);
extern void db16(unsigned char*,long);
extern void db32(unsigned char*,long);
extern void db64(unsigned char*,long);
extern void db128(unsigned char*,long);
extern void db256(unsigned char*,long);
extern void jc4(void);
extern void jc8(void);
extern void jc16(void);
extern void jc32(void);
extern void jc64(void);
extern void jc128(void);
extern void jc256(void);
extern void jc512(void);
extern void jc1024(void);
extern void jc2048(void);
static fn dbs[]={db1,db2,db4,db8,db16,db32,db64,db128,db256};
static int dbn[]={1,2,4,8,16,32,64,128,256};
#define NDB 9
typedef void (*jf)(void);
static jf jcs[]={jc4,jc8,jc16,jc32,jc64,jc128,jc256,jc512,jc1024,jc2048};
static int jcn[]={4,8,16,32,64,128,256,512,1024,2048};
#define NJC 10
