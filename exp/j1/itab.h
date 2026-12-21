extern void ch64_4(long);
extern void ch8_4(long);
extern void ch64_8(long);
extern void ch8_8(long);
extern void ch64_12(long);
extern void ch8_12(long);
extern void ch64_16(long);
extern void ch8_16(long);
extern void ch64_20(long);
extern void ch8_20(long);
extern void ch64_24(long);
extern void ch8_24(long);
extern void ch64_28(long);
extern void ch8_28(long);
extern void ch64_32(long);
extern void ch8_32(long);
extern void ch64_40(long);
extern void ch8_40(long);
extern void ch64_48(long);
extern void ch8_48(long);
extern void ch64_64(long);
extern void ch8_64(long);
extern void ch64_96(long);
extern void ch8_96(long);
extern void ch64_128(long);
extern void ch8_128(long);
extern void ch64_256(long);
extern void ch8_256(long);
extern void il4(long);
extern void il8(long);
extern void il16(long);
extern void il32(long);
extern void il64(long);
extern void il128(long);
extern void ia4096_1(long);
extern void ia4096_2(long);
extern void ia4096_3(long);
extern void ia4096_4(long);
extern void ia4096_5(long);
extern void ia4096_6(long);
extern void ia4096_7(long);
extern void ia4096_8(long);
extern void ia4096_9(long);
extern void ia4096_10(long);
extern void ia4096_11(long);
extern void ia4096_12(long);
extern void ia4096_13(long);
extern void ia4096_14(long);
extern void ia4096_15(long);
extern void ia4096_16(long);
extern void ia4096_17(long);
extern void ia4096_18(long);
extern void ia4096_19(long);
extern void ia4096_20(long);
extern void ia4096_21(long);
extern void ia4096_22(long);
extern void ia4096_23(long);
extern void ia4096_24(long);
extern void ia8192_1(long);
extern void ia8192_2(long);
extern void ia8192_3(long);
extern void ia8192_4(long);
extern void ia8192_5(long);
extern void ia8192_6(long);
extern void ia8192_7(long);
extern void ia8192_8(long);
extern void ia8192_9(long);
extern void ia8192_10(long);
extern void ia8192_11(long);
extern void ia8192_12(long);
extern void ia8192_13(long);
extern void ia8192_14(long);
extern void ia8192_15(long);
extern void ia8192_16(long);
extern void ia8192_17(long);
extern void ia8192_18(long);
extern void ia8192_19(long);
extern void ia8192_20(long);
extern void ia8192_21(long);
extern void ia8192_22(long);
extern void ia8192_23(long);
extern void ia8192_24(long);
extern void ia16384_1(long);
extern void ia16384_2(long);
extern void ia16384_3(long);
extern void ia16384_4(long);
extern void ia16384_5(long);
extern void ia16384_6(long);
extern void ia16384_7(long);
extern void ia16384_8(long);
extern void ia16384_9(long);
extern void ia16384_10(long);
extern void ia16384_11(long);
extern void ia16384_12(long);
extern void ia16384_13(long);
extern void ia16384_14(long);
extern void ia16384_15(long);
extern void ia16384_16(long);
extern void ia16384_17(long);
extern void ia16384_18(long);
extern void ia16384_19(long);
extern void ia16384_20(long);
extern void ia16384_21(long);
extern void ia16384_22(long);
extern void ia16384_23(long);
extern void ia16384_24(long);
extern void ia32768_1(long);
extern void ia32768_2(long);
extern void ia32768_3(long);
extern void ia32768_4(long);
extern void ia32768_5(long);
extern void ia32768_6(long);
extern void ia32768_7(long);
extern void ia32768_8(long);
extern void ia32768_9(long);
extern void ia32768_10(long);
extern void ia32768_11(long);
extern void ia32768_12(long);
extern void ia32768_13(long);
extern void ia32768_14(long);
extern void ia32768_15(long);
extern void ia32768_16(long);
extern void ia32768_17(long);
extern void ia32768_18(long);
extern void ia32768_19(long);
extern void ia32768_20(long);
extern void ia32768_21(long);
extern void ia32768_22(long);
extern void ia32768_23(long);
extern void ia32768_24(long);
extern void ia65536_1(long);
extern void ia65536_2(long);
extern void ia65536_3(long);
extern void ia65536_4(long);
extern void ia65536_5(long);
extern void ia65536_6(long);
extern void ia65536_7(long);
extern void ia65536_8(long);
extern void ia65536_9(long);
extern void ia65536_10(long);
extern void ia65536_11(long);
extern void ia65536_12(long);
extern void ia65536_13(long);
extern void ia65536_14(long);
extern void ia65536_15(long);
extern void ia65536_16(long);
extern void ia65536_17(long);
extern void ia65536_18(long);
extern void ia65536_19(long);
extern void ia65536_20(long);
extern void ia65536_21(long);
extern void ia65536_22(long);
extern void ia65536_23(long);
extern void ia65536_24(long);
struct ent{const char*kind;const char*name;void(*fn)(long);long p1,p2,nj;};
static struct ent ents[]={
{"chain","ch64_4",ch64_4,64,4,64},
{"chain","ch8_4",ch8_4,8,4,64},
{"chain","ch64_8",ch64_8,64,8,128},
{"chain","ch8_8",ch8_8,8,8,128},
{"chain","ch64_12",ch64_12,64,12,192},
{"chain","ch8_12",ch8_12,8,12,192},
{"chain","ch64_16",ch64_16,64,16,256},
{"chain","ch8_16",ch8_16,8,16,256},
{"chain","ch64_20",ch64_20,64,20,320},
{"chain","ch8_20",ch8_20,8,20,320},
{"chain","ch64_24",ch64_24,64,24,384},
{"chain","ch8_24",ch8_24,8,24,384},
{"chain","ch64_28",ch64_28,64,28,448},
{"chain","ch8_28",ch8_28,8,28,448},
{"chain","ch64_32",ch64_32,64,32,512},
{"chain","ch8_32",ch8_32,8,32,512},
{"chain","ch64_40",ch64_40,64,40,640},
{"chain","ch8_40",ch8_40,8,40,640},
{"chain","ch64_48",ch64_48,64,48,768},
{"chain","ch8_48",ch8_48,8,48,768},
{"chain","ch64_64",ch64_64,64,64,1024},
{"chain","ch8_64",ch8_64,8,64,1024},
{"chain","ch64_96",ch64_96,64,96,1536},
{"chain","ch8_96",ch8_96,8,96,1536},
{"chain","ch64_128",ch64_128,64,128,2048},
{"chain","ch8_128",ch8_128,8,128,2048},
{"chain","ch64_256",ch64_256,64,256,4096},
{"chain","ch8_256",ch8_256,8,256,4096},
{"iline","il4",il4,4,0,2048},
{"iline","il8",il8,8,0,2048},
{"iline","il16",il16,16,0,2048},
{"iline","il32",il32,32,0,2048},
{"iline","il64",il64,64,0,2048},
{"iline","il128",il128,128,0,2048},
{"iassoc","ia4096_1",ia4096_1,4096,1,1},
{"iassoc","ia4096_2",ia4096_2,4096,2,2},
{"iassoc","ia4096_3",ia4096_3,4096,3,3},
{"iassoc","ia4096_4",ia4096_4,4096,4,4},
{"iassoc","ia4096_5",ia4096_5,4096,5,5},
{"iassoc","ia4096_6",ia4096_6,4096,6,6},
{"iassoc","ia4096_7",ia4096_7,4096,7,7},
{"iassoc","ia4096_8",ia4096_8,4096,8,8},
{"iassoc","ia4096_9",ia4096_9,4096,9,9},
{"iassoc","ia4096_10",ia4096_10,4096,10,10},
{"iassoc","ia4096_11",ia4096_11,4096,11,11},
{"iassoc","ia4096_12",ia4096_12,4096,12,12},
{"iassoc","ia4096_13",ia4096_13,4096,13,13},
{"iassoc","ia4096_14",ia4096_14,4096,14,14},
{"iassoc","ia4096_15",ia4096_15,4096,15,15},
{"iassoc","ia4096_16",ia4096_16,4096,16,16},
{"iassoc","ia4096_17",ia4096_17,4096,17,17},
{"iassoc","ia4096_18",ia4096_18,4096,18,18},
{"iassoc","ia4096_19",ia4096_19,4096,19,19},
{"iassoc","ia4096_20",ia4096_20,4096,20,20},
{"iassoc","ia4096_21",ia4096_21,4096,21,21},
{"iassoc","ia4096_22",ia4096_22,4096,22,22},
{"iassoc","ia4096_23",ia4096_23,4096,23,23},
{"iassoc","ia4096_24",ia4096_24,4096,24,24},
{"iassoc","ia8192_1",ia8192_1,8192,1,1},
{"iassoc","ia8192_2",ia8192_2,8192,2,2},
{"iassoc","ia8192_3",ia8192_3,8192,3,3},
{"iassoc","ia8192_4",ia8192_4,8192,4,4},
{"iassoc","ia8192_5",ia8192_5,8192,5,5},
{"iassoc","ia8192_6",ia8192_6,8192,6,6},
{"iassoc","ia8192_7",ia8192_7,8192,7,7},
{"iassoc","ia8192_8",ia8192_8,8192,8,8},
{"iassoc","ia8192_9",ia8192_9,8192,9,9},
{"iassoc","ia8192_10",ia8192_10,8192,10,10},
{"iassoc","ia8192_11",ia8192_11,8192,11,11},
{"iassoc","ia8192_12",ia8192_12,8192,12,12},
{"iassoc","ia8192_13",ia8192_13,8192,13,13},
{"iassoc","ia8192_14",ia8192_14,8192,14,14},
{"iassoc","ia8192_15",ia8192_15,8192,15,15},
{"iassoc","ia8192_16",ia8192_16,8192,16,16},
{"iassoc","ia8192_17",ia8192_17,8192,17,17},
{"iassoc","ia8192_18",ia8192_18,8192,18,18},
{"iassoc","ia8192_19",ia8192_19,8192,19,19},
{"iassoc","ia8192_20",ia8192_20,8192,20,20},
{"iassoc","ia8192_21",ia8192_21,8192,21,21},
{"iassoc","ia8192_22",ia8192_22,8192,22,22},
{"iassoc","ia8192_23",ia8192_23,8192,23,23},
{"iassoc","ia8192_24",ia8192_24,8192,24,24},
{"iassoc","ia16384_1",ia16384_1,16384,1,1},
{"iassoc","ia16384_2",ia16384_2,16384,2,2},
{"iassoc","ia16384_3",ia16384_3,16384,3,3},
{"iassoc","ia16384_4",ia16384_4,16384,4,4},
{"iassoc","ia16384_5",ia16384_5,16384,5,5},
{"iassoc","ia16384_6",ia16384_6,16384,6,6},
{"iassoc","ia16384_7",ia16384_7,16384,7,7},
{"iassoc","ia16384_8",ia16384_8,16384,8,8},
{"iassoc","ia16384_9",ia16384_9,16384,9,9},
{"iassoc","ia16384_10",ia16384_10,16384,10,10},
{"iassoc","ia16384_11",ia16384_11,16384,11,11},
{"iassoc","ia16384_12",ia16384_12,16384,12,12},
{"iassoc","ia16384_13",ia16384_13,16384,13,13},
{"iassoc","ia16384_14",ia16384_14,16384,14,14},
{"iassoc","ia16384_15",ia16384_15,16384,15,15},
{"iassoc","ia16384_16",ia16384_16,16384,16,16},
{"iassoc","ia16384_17",ia16384_17,16384,17,17},
{"iassoc","ia16384_18",ia16384_18,16384,18,18},
{"iassoc","ia16384_19",ia16384_19,16384,19,19},
{"iassoc","ia16384_20",ia16384_20,16384,20,20},
{"iassoc","ia16384_21",ia16384_21,16384,21,21},
{"iassoc","ia16384_22",ia16384_22,16384,22,22},
{"iassoc","ia16384_23",ia16384_23,16384,23,23},
{"iassoc","ia16384_24",ia16384_24,16384,24,24},
{"iassoc","ia32768_1",ia32768_1,32768,1,1},
{"iassoc","ia32768_2",ia32768_2,32768,2,2},
{"iassoc","ia32768_3",ia32768_3,32768,3,3},
{"iassoc","ia32768_4",ia32768_4,32768,4,4},
{"iassoc","ia32768_5",ia32768_5,32768,5,5},
{"iassoc","ia32768_6",ia32768_6,32768,6,6},
{"iassoc","ia32768_7",ia32768_7,32768,7,7},
{"iassoc","ia32768_8",ia32768_8,32768,8,8},
{"iassoc","ia32768_9",ia32768_9,32768,9,9},
{"iassoc","ia32768_10",ia32768_10,32768,10,10},
{"iassoc","ia32768_11",ia32768_11,32768,11,11},
{"iassoc","ia32768_12",ia32768_12,32768,12,12},
{"iassoc","ia32768_13",ia32768_13,32768,13,13},
{"iassoc","ia32768_14",ia32768_14,32768,14,14},
{"iassoc","ia32768_15",ia32768_15,32768,15,15},
{"iassoc","ia32768_16",ia32768_16,32768,16,16},
{"iassoc","ia32768_17",ia32768_17,32768,17,17},
{"iassoc","ia32768_18",ia32768_18,32768,18,18},
{"iassoc","ia32768_19",ia32768_19,32768,19,19},
{"iassoc","ia32768_20",ia32768_20,32768,20,20},
{"iassoc","ia32768_21",ia32768_21,32768,21,21},
{"iassoc","ia32768_22",ia32768_22,32768,22,22},
{"iassoc","ia32768_23",ia32768_23,32768,23,23},
{"iassoc","ia32768_24",ia32768_24,32768,24,24},
{"iassoc","ia65536_1",ia65536_1,65536,1,1},
{"iassoc","ia65536_2",ia65536_2,65536,2,2},
{"iassoc","ia65536_3",ia65536_3,65536,3,3},
{"iassoc","ia65536_4",ia65536_4,65536,4,4},
{"iassoc","ia65536_5",ia65536_5,65536,5,5},
{"iassoc","ia65536_6",ia65536_6,65536,6,6},
{"iassoc","ia65536_7",ia65536_7,65536,7,7},
{"iassoc","ia65536_8",ia65536_8,65536,8,8},
{"iassoc","ia65536_9",ia65536_9,65536,9,9},
{"iassoc","ia65536_10",ia65536_10,65536,10,10},
{"iassoc","ia65536_11",ia65536_11,65536,11,11},
{"iassoc","ia65536_12",ia65536_12,65536,12,12},
{"iassoc","ia65536_13",ia65536_13,65536,13,13},
{"iassoc","ia65536_14",ia65536_14,65536,14,14},
{"iassoc","ia65536_15",ia65536_15,65536,15,15},
{"iassoc","ia65536_16",ia65536_16,65536,16,16},
{"iassoc","ia65536_17",ia65536_17,65536,17,17},
{"iassoc","ia65536_18",ia65536_18,65536,18,18},
{"iassoc","ia65536_19",ia65536_19,65536,19,19},
{"iassoc","ia65536_20",ia65536_20,65536,20,20},
{"iassoc","ia65536_21",ia65536_21,65536,21,21},
{"iassoc","ia65536_22",ia65536_22,65536,22,22},
{"iassoc","ia65536_23",ia65536_23,65536,23,23},
{"iassoc","ia65536_24",ia65536_24,65536,24,24},
};
#define NENT 154
