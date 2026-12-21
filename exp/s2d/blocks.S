.option norvc
.text
.globl db16
.p2align 6
db16:
 lbu t0, 0(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 3(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 4(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 5(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 6(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 7(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 8(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 9(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 10(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 11(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 12(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 13(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 14(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 15(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 ret
.globl db32
.p2align 6
db32:
 lbu t0, 0(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 3(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 4(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 5(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 6(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 7(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 8(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 9(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 10(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 11(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 12(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 13(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 14(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 15(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 16(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 17(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 18(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 19(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 20(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 21(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 22(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 23(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 24(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 25(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 26(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 27(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 28(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 29(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 30(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 31(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 ret
.globl dbpoll
.p2align 6
dbpoll:
 lbu t0, 0(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 3(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 4(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 5(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 6(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 7(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 8(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 9(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 10(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 11(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 12(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 13(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 14(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 15(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 16(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 17(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 18(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 19(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 20(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 21(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 22(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 23(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 24(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 25(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 26(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 27(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 28(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 29(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 30(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 31(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 32(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 33(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 34(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 35(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 36(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 37(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 38(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 39(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 40(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 41(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 42(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 43(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 44(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 45(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 46(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 47(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 48(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 49(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 50(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 51(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 52(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 53(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 54(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 55(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 56(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 57(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 58(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 59(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 60(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 61(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 62(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 63(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 64(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 65(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 66(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 67(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 68(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 69(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 70(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 71(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 72(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 73(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 74(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 75(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 76(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 77(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 78(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 79(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 80(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 81(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 82(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 83(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 84(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 85(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 86(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 87(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 88(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 89(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 90(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 91(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 92(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 93(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 94(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 95(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 96(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 97(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 98(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 99(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 100(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 101(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 102(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 103(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 104(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 105(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 106(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 107(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 108(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 109(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 110(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 111(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 112(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 113(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 114(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 115(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 116(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 117(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 118(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 119(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 120(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 121(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 122(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 123(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 124(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 125(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 126(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 127(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 128(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 129(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 130(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 131(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 132(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 133(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 134(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 135(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 136(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 137(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 138(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 139(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 140(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 141(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 142(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 143(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 144(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 145(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 146(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 147(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 148(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 149(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 150(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 151(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 152(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 153(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 154(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 155(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 156(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 157(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 158(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 159(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 160(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 161(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 162(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 163(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 164(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 165(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 166(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 167(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 168(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 169(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 170(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 171(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 172(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 173(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 174(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 175(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 176(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 177(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 178(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 179(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 180(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 181(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 182(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 183(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 184(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 185(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 186(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 187(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 188(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 189(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 190(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 191(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 192(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 193(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 194(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 195(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 196(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 197(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 198(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 199(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 200(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 201(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 202(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 203(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 204(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 205(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 206(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 207(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 208(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 209(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 210(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 211(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 212(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 213(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 214(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 215(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 216(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 217(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 218(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 219(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 220(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 221(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 222(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 223(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 224(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 225(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 226(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 227(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 228(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 229(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 230(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 231(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 232(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 233(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 234(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 235(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 236(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 237(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 238(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 239(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 240(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 241(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 242(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 243(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 244(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 245(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 246(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 247(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 248(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 249(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 250(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 251(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 252(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 253(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 254(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 255(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 256(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 257(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 258(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 259(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 260(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 261(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 262(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 263(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 264(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 265(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 266(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 267(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 268(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 269(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 270(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 271(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 272(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 273(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 274(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 275(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 276(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 277(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 278(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 279(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 280(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 281(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 282(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 283(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 284(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 285(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 286(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 287(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 288(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 289(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 290(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 291(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 292(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 293(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 294(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 295(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 296(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 297(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 298(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 299(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 300(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 301(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 302(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 303(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 304(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 305(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 306(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 307(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 308(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 309(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 310(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 311(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 312(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 313(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 314(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 315(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 316(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 317(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 318(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 319(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 320(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 321(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 322(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 323(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 324(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 325(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 326(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 327(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 328(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 329(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 330(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 331(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 332(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 333(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 334(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 335(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 336(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 337(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 338(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 339(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 340(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 341(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 342(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 343(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 344(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 345(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 346(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 347(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 348(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 349(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 350(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 351(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 352(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 353(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 354(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 355(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 356(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 357(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 358(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 359(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 360(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 361(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 362(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 363(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 364(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 365(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 366(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 367(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 368(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 369(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 370(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 371(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 372(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 373(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 374(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 375(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 376(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 377(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 378(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 379(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 380(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 381(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 382(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 383(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 384(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 385(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 386(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 387(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 388(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 389(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 390(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 391(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 392(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 393(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 394(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 395(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 396(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 397(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 398(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 399(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 400(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 401(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 402(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 403(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 404(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 405(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 406(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 407(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 408(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 409(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 410(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 411(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 412(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 413(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 414(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 415(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 416(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 417(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 418(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 419(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 420(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 421(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 422(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 423(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 424(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 425(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 426(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 427(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 428(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 429(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 430(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 431(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 432(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 433(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 434(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 435(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 436(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 437(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 438(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 439(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 440(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 441(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 442(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 443(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 444(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 445(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 446(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 447(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 448(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 449(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 450(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 451(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 452(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 453(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 454(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 455(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 456(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 457(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 458(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 459(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 460(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 461(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 462(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 463(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 464(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 465(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 466(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 467(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 468(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 469(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 470(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 471(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 472(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 473(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 474(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 475(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 476(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 477(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 478(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 479(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 480(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 481(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 482(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 483(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 484(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 485(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 486(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 487(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 488(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 489(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 490(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 491(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 492(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 493(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 494(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 495(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 496(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 497(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 498(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 499(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 500(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 501(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 502(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 503(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 504(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 505(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 506(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 507(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 508(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 509(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 510(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 511(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 512(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 513(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 514(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 515(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 516(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 517(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 518(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 519(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 520(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 521(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 522(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 523(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 524(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 525(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 526(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 527(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 528(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 529(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 530(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 531(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 532(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 533(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 534(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 535(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 536(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 537(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 538(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 539(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 540(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 541(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 542(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 543(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 544(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 545(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 546(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 547(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 548(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 549(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 550(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 551(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 552(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 553(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 554(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 555(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 556(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 557(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 558(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 559(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 560(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 561(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 562(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 563(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 564(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 565(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 566(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 567(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 568(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 569(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 570(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 571(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 572(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 573(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 574(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 575(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 576(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 577(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 578(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 579(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 580(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 581(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 582(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 583(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 584(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 585(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 586(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 587(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 588(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 589(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 590(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 591(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 592(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 593(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 594(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 595(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 596(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 597(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 598(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 599(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 600(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 601(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 602(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 603(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 604(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 605(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 606(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 607(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 608(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 609(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 610(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 611(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 612(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 613(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 614(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 615(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 616(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 617(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 618(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 619(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 620(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 621(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 622(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 623(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 624(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 625(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 626(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 627(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 628(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 629(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 630(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 631(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 632(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 633(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 634(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 635(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 636(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 637(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 638(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 639(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 640(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 641(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 642(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 643(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 644(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 645(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 646(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 647(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 648(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 649(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 650(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 651(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 652(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 653(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 654(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 655(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 656(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 657(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 658(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 659(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 660(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 661(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 662(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 663(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 664(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 665(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 666(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 667(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 668(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 669(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 670(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 671(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 672(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 673(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 674(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 675(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 676(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 677(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 678(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 679(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 680(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 681(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 682(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 683(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 684(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 685(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 686(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 687(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 688(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 689(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 690(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 691(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 692(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 693(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 694(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 695(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 696(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 697(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 698(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 699(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 700(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 701(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 702(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 703(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 704(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 705(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 706(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 707(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 708(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 709(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 710(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 711(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 712(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 713(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 714(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 715(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 716(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 717(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 718(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 719(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 720(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 721(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 722(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 723(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 724(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 725(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 726(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 727(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 728(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 729(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 730(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 731(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 732(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 733(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 734(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 735(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 736(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 737(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 738(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 739(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 740(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 741(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 742(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 743(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 744(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 745(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 746(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 747(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 748(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 749(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 750(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 751(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 752(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 753(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 754(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 755(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 756(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 757(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 758(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 759(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 760(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 761(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 762(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 763(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 764(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 765(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 766(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 767(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 768(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 769(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 770(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 771(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 772(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 773(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 774(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 775(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 776(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 777(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 778(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 779(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 780(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 781(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 782(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 783(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 784(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 785(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 786(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 787(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 788(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 789(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 790(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 791(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 792(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 793(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 794(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 795(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 796(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 797(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 798(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 799(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 800(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 801(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 802(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 803(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 804(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 805(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 806(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 807(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 808(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 809(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 810(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 811(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 812(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 813(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 814(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 815(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 816(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 817(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 818(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 819(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 820(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 821(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 822(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 823(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 824(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 825(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 826(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 827(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 828(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 829(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 830(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 831(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 832(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 833(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 834(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 835(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 836(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 837(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 838(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 839(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 840(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 841(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 842(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 843(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 844(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 845(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 846(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 847(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 848(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 849(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 850(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 851(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 852(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 853(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 854(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 855(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 856(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 857(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 858(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 859(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 860(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 861(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 862(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 863(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 864(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 865(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 866(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 867(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 868(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 869(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 870(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 871(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 872(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 873(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 874(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 875(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 876(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 877(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 878(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 879(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 880(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 881(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 882(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 883(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 884(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 885(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 886(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 887(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 888(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 889(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 890(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 891(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 892(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 893(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 894(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 895(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 896(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 897(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 898(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 899(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 900(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 901(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 902(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 903(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 904(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 905(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 906(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 907(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 908(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 909(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 910(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 911(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 912(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 913(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 914(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 915(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 916(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 917(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 918(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 919(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 920(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 921(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 922(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 923(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 924(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 925(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 926(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 927(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 928(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 929(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 930(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 931(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 932(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 933(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 934(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 935(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 936(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 937(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 938(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 939(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 940(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 941(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 942(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 943(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 944(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 945(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 946(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 947(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 948(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 949(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 950(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 951(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 952(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 953(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 954(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 955(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 956(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 957(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 958(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 959(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 960(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 961(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 962(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 963(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 964(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 965(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 966(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 967(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 968(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 969(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 970(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 971(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 972(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 973(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 974(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 975(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 976(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 977(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 978(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 979(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 980(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 981(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 982(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 983(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 984(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 985(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 986(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 987(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 988(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 989(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 990(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 991(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 992(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 993(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 994(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 995(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 996(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 997(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 998(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 999(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1000(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1001(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1002(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1003(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1004(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1005(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1006(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1007(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1008(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1009(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1010(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1011(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1012(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1013(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1014(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1015(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1016(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1017(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1018(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1019(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1020(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1021(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1022(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1023(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1024(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1025(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1026(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1027(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1028(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1029(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1030(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1031(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1032(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1033(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1034(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1035(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1036(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1037(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1038(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1039(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1040(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1041(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1042(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1043(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1044(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1045(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1046(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1047(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1048(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1049(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1050(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1051(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1052(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1053(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1054(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1055(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1056(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1057(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1058(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1059(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1060(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1061(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1062(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1063(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1064(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1065(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1066(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1067(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1068(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1069(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1070(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1071(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1072(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1073(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1074(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1075(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1076(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1077(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1078(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1079(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1080(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1081(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1082(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1083(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1084(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1085(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1086(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1087(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1088(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1089(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1090(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1091(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1092(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1093(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1094(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1095(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1096(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1097(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1098(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1099(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1100(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1101(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1102(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1103(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1104(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1105(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1106(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1107(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1108(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1109(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1110(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1111(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1112(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1113(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1114(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1115(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1116(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1117(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1118(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1119(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1120(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1121(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1122(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1123(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1124(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1125(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1126(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1127(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1128(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1129(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1130(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1131(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1132(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1133(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1134(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1135(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1136(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1137(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1138(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1139(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1140(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1141(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1142(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1143(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1144(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1145(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1146(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1147(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1148(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1149(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1150(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1151(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1152(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1153(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1154(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1155(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1156(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1157(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1158(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1159(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1160(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1161(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1162(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1163(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1164(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1165(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1166(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1167(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1168(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1169(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1170(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1171(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1172(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1173(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1174(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1175(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1176(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1177(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1178(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1179(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1180(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1181(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1182(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1183(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1184(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1185(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1186(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1187(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1188(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1189(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1190(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1191(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1192(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1193(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1194(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1195(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1196(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1197(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1198(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1199(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1200(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1201(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1202(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1203(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1204(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1205(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1206(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1207(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1208(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1209(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1210(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1211(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1212(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1213(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1214(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1215(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1216(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1217(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1218(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1219(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1220(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1221(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1222(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1223(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1224(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1225(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1226(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1227(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1228(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1229(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1230(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1231(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1232(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1233(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1234(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1235(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1236(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1237(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1238(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1239(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1240(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1241(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1242(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1243(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1244(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1245(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1246(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1247(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1248(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1249(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1250(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1251(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1252(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1253(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1254(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1255(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1256(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1257(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1258(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1259(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1260(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1261(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1262(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1263(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1264(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1265(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1266(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1267(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1268(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1269(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1270(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1271(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1272(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1273(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1274(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1275(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1276(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1277(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1278(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1279(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1280(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1281(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1282(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1283(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1284(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1285(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1286(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1287(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1288(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1289(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1290(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1291(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1292(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1293(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1294(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1295(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1296(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1297(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1298(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1299(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1300(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1301(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1302(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1303(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1304(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1305(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1306(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1307(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1308(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1309(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1310(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1311(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1312(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1313(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1314(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1315(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1316(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1317(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1318(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1319(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1320(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1321(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1322(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1323(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1324(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1325(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1326(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1327(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1328(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1329(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1330(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1331(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1332(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1333(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1334(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1335(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1336(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1337(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1338(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1339(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1340(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1341(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1342(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1343(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1344(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1345(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1346(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1347(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1348(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1349(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1350(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1351(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1352(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1353(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1354(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1355(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1356(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1357(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1358(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1359(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1360(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1361(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1362(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1363(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1364(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1365(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1366(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1367(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1368(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1369(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1370(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1371(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1372(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1373(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1374(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1375(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1376(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1377(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1378(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1379(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1380(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1381(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1382(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1383(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1384(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1385(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1386(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1387(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1388(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1389(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1390(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1391(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1392(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1393(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1394(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1395(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1396(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1397(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1398(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1399(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1400(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1401(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1402(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1403(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1404(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1405(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1406(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1407(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1408(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1409(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1410(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1411(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1412(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1413(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1414(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1415(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1416(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1417(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1418(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1419(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1420(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1421(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1422(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1423(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1424(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1425(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1426(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1427(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1428(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1429(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1430(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1431(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1432(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1433(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1434(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1435(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1436(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1437(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1438(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1439(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1440(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1441(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1442(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1443(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1444(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1445(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1446(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1447(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1448(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1449(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1450(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1451(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1452(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1453(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1454(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1455(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1456(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1457(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1458(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1459(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1460(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1461(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1462(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1463(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1464(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1465(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1466(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1467(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1468(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1469(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1470(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1471(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1472(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1473(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1474(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1475(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1476(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1477(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1478(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1479(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1480(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1481(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1482(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1483(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1484(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1485(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1486(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1487(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1488(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1489(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1490(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1491(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1492(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1493(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1494(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1495(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1496(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1497(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1498(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1499(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1500(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1501(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1502(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1503(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1504(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1505(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1506(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1507(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1508(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1509(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1510(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1511(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1512(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1513(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1514(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1515(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1516(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1517(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1518(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1519(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1520(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1521(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1522(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1523(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1524(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1525(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1526(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1527(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1528(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1529(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1530(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1531(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1532(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1533(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1534(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1535(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1536(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1537(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1538(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1539(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1540(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1541(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1542(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1543(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1544(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1545(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1546(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1547(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1548(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1549(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1550(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1551(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1552(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1553(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1554(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1555(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1556(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1557(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1558(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1559(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1560(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1561(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1562(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1563(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1564(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1565(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1566(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1567(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1568(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1569(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1570(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1571(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1572(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1573(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1574(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1575(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1576(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1577(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1578(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1579(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1580(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1581(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1582(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1583(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1584(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1585(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1586(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1587(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1588(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1589(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1590(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1591(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1592(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1593(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1594(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1595(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1596(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1597(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1598(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1599(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1600(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1601(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1602(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1603(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1604(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1605(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1606(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1607(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1608(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1609(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1610(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1611(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1612(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1613(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1614(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1615(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1616(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1617(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1618(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1619(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1620(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1621(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1622(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1623(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1624(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1625(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1626(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1627(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1628(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1629(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1630(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1631(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1632(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1633(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1634(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1635(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1636(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1637(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1638(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1639(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1640(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1641(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1642(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1643(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1644(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1645(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1646(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1647(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1648(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1649(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1650(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1651(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1652(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1653(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1654(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1655(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1656(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1657(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1658(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1659(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1660(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1661(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1662(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1663(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1664(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1665(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1666(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1667(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1668(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1669(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1670(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1671(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1672(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1673(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1674(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1675(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1676(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1677(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1678(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1679(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1680(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1681(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1682(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1683(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1684(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1685(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1686(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1687(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1688(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1689(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1690(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1691(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1692(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1693(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1694(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1695(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1696(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1697(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1698(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1699(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1700(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1701(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1702(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1703(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1704(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1705(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1706(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1707(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1708(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1709(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1710(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1711(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1712(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1713(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1714(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1715(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1716(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1717(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1718(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1719(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1720(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1721(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1722(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1723(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1724(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1725(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1726(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1727(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1728(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1729(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1730(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1731(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1732(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1733(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1734(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1735(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1736(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1737(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1738(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1739(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1740(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1741(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1742(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1743(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1744(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1745(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1746(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1747(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1748(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1749(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1750(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1751(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1752(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1753(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1754(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1755(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1756(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1757(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1758(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1759(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1760(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1761(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1762(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1763(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1764(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1765(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1766(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1767(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1768(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1769(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1770(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1771(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1772(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1773(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1774(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1775(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1776(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1777(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1778(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1779(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1780(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1781(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1782(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1783(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1784(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1785(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1786(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1787(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1788(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1789(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1790(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1791(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1792(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1793(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1794(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1795(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1796(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1797(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1798(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1799(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1800(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1801(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1802(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1803(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1804(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1805(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1806(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1807(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1808(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1809(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1810(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1811(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1812(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1813(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1814(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1815(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1816(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1817(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1818(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1819(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1820(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1821(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1822(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1823(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1824(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1825(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1826(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1827(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1828(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1829(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1830(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1831(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1832(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1833(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1834(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1835(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1836(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1837(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1838(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1839(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1840(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1841(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1842(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1843(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1844(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1845(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1846(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1847(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1848(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1849(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1850(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1851(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1852(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1853(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1854(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1855(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1856(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1857(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1858(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1859(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1860(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1861(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1862(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1863(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1864(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1865(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1866(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1867(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1868(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1869(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1870(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1871(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1872(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1873(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1874(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1875(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1876(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1877(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1878(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1879(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1880(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1881(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1882(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1883(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1884(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1885(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1886(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1887(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1888(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1889(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1890(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1891(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1892(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1893(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1894(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1895(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1896(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1897(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1898(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1899(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1900(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1901(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1902(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1903(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1904(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1905(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1906(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1907(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1908(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1909(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1910(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1911(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1912(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1913(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1914(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1915(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1916(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1917(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1918(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1919(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1920(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1921(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1922(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1923(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1924(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1925(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1926(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1927(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1928(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1929(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1930(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1931(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1932(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1933(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1934(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1935(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1936(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1937(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1938(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1939(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1940(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1941(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1942(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1943(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1944(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1945(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1946(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1947(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1948(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1949(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1950(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1951(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1952(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1953(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1954(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1955(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1956(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1957(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1958(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1959(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1960(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1961(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1962(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1963(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1964(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1965(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1966(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1967(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1968(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1969(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1970(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1971(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1972(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1973(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1974(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1975(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1976(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1977(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1978(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1979(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1980(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1981(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1982(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1983(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1984(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1985(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1986(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1987(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1988(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1989(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1990(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1991(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1992(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1993(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1994(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1995(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1996(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1997(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1998(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1999(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2000(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2001(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2002(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2003(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2004(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2005(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2006(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2007(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2008(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2009(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2010(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2011(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2012(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2013(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2014(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2015(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2016(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2017(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2018(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2019(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2020(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2021(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2022(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2023(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2024(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2025(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2026(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2027(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2028(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2029(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2030(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2031(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2032(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2033(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2034(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2035(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2036(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2037(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2038(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2039(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2040(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2041(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2042(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2043(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2044(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2045(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2046(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2047(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 addi a0,a0,2047
 addi a0,a0,1
 lbu t0, 0(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 3(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 4(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 5(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 6(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 7(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 8(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 9(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 10(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 11(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 12(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 13(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 14(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 15(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 16(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 17(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 18(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 19(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 20(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 21(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 22(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 23(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 24(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 25(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 26(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 27(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 28(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 29(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 30(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 31(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 32(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 33(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 34(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 35(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 36(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 37(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 38(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 39(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 40(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 41(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 42(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 43(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 44(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 45(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 46(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 47(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 48(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 49(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 50(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 51(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 52(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 53(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 54(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 55(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 56(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 57(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 58(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 59(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 60(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 61(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 62(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 63(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 64(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 65(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 66(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 67(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 68(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 69(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 70(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 71(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 72(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 73(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 74(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 75(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 76(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 77(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 78(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 79(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 80(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 81(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 82(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 83(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 84(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 85(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 86(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 87(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 88(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 89(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 90(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 91(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 92(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 93(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 94(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 95(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 96(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 97(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 98(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 99(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 100(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 101(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 102(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 103(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 104(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 105(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 106(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 107(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 108(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 109(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 110(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 111(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 112(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 113(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 114(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 115(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 116(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 117(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 118(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 119(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 120(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 121(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 122(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 123(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 124(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 125(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 126(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 127(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 128(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 129(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 130(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 131(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 132(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 133(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 134(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 135(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 136(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 137(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 138(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 139(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 140(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 141(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 142(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 143(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 144(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 145(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 146(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 147(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 148(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 149(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 150(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 151(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 152(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 153(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 154(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 155(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 156(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 157(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 158(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 159(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 160(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 161(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 162(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 163(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 164(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 165(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 166(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 167(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 168(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 169(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 170(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 171(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 172(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 173(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 174(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 175(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 176(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 177(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 178(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 179(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 180(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 181(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 182(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 183(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 184(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 185(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 186(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 187(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 188(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 189(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 190(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 191(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 192(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 193(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 194(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 195(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 196(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 197(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 198(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 199(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 200(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 201(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 202(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 203(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 204(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 205(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 206(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 207(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 208(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 209(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 210(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 211(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 212(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 213(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 214(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 215(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 216(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 217(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 218(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 219(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 220(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 221(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 222(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 223(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 224(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 225(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 226(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 227(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 228(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 229(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 230(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 231(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 232(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 233(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 234(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 235(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 236(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 237(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 238(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 239(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 240(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 241(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 242(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 243(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 244(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 245(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 246(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 247(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 248(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 249(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 250(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 251(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 252(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 253(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 254(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 255(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 256(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 257(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 258(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 259(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 260(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 261(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 262(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 263(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 264(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 265(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 266(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 267(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 268(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 269(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 270(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 271(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 272(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 273(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 274(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 275(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 276(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 277(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 278(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 279(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 280(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 281(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 282(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 283(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 284(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 285(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 286(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 287(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 288(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 289(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 290(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 291(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 292(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 293(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 294(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 295(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 296(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 297(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 298(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 299(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 300(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 301(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 302(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 303(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 304(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 305(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 306(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 307(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 308(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 309(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 310(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 311(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 312(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 313(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 314(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 315(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 316(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 317(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 318(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 319(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 320(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 321(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 322(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 323(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 324(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 325(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 326(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 327(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 328(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 329(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 330(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 331(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 332(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 333(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 334(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 335(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 336(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 337(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 338(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 339(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 340(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 341(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 342(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 343(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 344(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 345(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 346(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 347(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 348(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 349(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 350(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 351(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 352(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 353(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 354(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 355(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 356(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 357(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 358(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 359(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 360(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 361(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 362(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 363(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 364(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 365(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 366(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 367(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 368(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 369(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 370(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 371(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 372(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 373(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 374(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 375(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 376(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 377(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 378(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 379(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 380(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 381(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 382(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 383(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 384(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 385(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 386(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 387(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 388(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 389(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 390(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 391(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 392(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 393(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 394(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 395(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 396(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 397(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 398(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 399(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 400(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 401(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 402(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 403(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 404(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 405(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 406(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 407(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 408(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 409(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 410(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 411(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 412(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 413(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 414(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 415(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 416(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 417(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 418(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 419(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 420(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 421(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 422(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 423(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 424(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 425(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 426(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 427(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 428(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 429(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 430(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 431(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 432(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 433(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 434(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 435(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 436(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 437(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 438(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 439(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 440(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 441(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 442(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 443(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 444(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 445(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 446(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 447(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 448(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 449(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 450(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 451(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 452(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 453(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 454(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 455(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 456(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 457(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 458(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 459(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 460(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 461(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 462(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 463(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 464(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 465(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 466(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 467(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 468(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 469(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 470(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 471(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 472(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 473(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 474(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 475(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 476(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 477(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 478(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 479(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 480(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 481(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 482(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 483(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 484(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 485(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 486(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 487(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 488(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 489(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 490(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 491(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 492(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 493(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 494(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 495(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 496(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 497(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 498(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 499(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 500(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 501(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 502(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 503(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 504(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 505(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 506(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 507(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 508(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 509(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 510(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 511(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 512(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 513(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 514(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 515(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 516(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 517(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 518(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 519(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 520(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 521(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 522(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 523(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 524(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 525(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 526(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 527(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 528(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 529(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 530(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 531(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 532(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 533(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 534(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 535(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 536(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 537(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 538(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 539(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 540(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 541(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 542(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 543(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 544(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 545(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 546(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 547(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 548(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 549(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 550(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 551(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 552(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 553(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 554(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 555(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 556(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 557(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 558(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 559(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 560(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 561(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 562(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 563(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 564(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 565(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 566(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 567(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 568(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 569(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 570(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 571(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 572(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 573(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 574(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 575(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 576(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 577(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 578(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 579(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 580(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 581(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 582(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 583(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 584(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 585(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 586(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 587(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 588(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 589(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 590(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 591(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 592(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 593(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 594(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 595(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 596(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 597(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 598(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 599(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 600(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 601(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 602(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 603(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 604(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 605(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 606(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 607(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 608(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 609(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 610(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 611(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 612(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 613(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 614(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 615(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 616(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 617(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 618(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 619(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 620(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 621(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 622(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 623(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 624(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 625(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 626(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 627(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 628(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 629(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 630(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 631(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 632(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 633(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 634(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 635(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 636(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 637(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 638(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 639(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 640(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 641(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 642(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 643(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 644(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 645(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 646(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 647(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 648(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 649(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 650(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 651(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 652(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 653(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 654(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 655(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 656(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 657(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 658(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 659(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 660(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 661(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 662(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 663(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 664(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 665(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 666(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 667(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 668(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 669(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 670(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 671(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 672(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 673(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 674(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 675(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 676(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 677(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 678(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 679(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 680(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 681(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 682(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 683(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 684(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 685(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 686(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 687(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 688(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 689(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 690(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 691(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 692(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 693(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 694(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 695(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 696(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 697(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 698(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 699(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 700(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 701(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 702(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 703(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 704(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 705(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 706(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 707(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 708(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 709(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 710(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 711(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 712(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 713(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 714(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 715(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 716(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 717(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 718(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 719(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 720(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 721(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 722(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 723(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 724(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 725(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 726(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 727(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 728(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 729(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 730(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 731(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 732(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 733(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 734(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 735(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 736(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 737(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 738(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 739(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 740(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 741(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 742(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 743(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 744(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 745(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 746(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 747(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 748(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 749(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 750(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 751(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 752(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 753(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 754(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 755(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 756(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 757(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 758(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 759(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 760(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 761(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 762(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 763(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 764(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 765(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 766(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 767(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 768(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 769(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 770(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 771(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 772(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 773(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 774(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 775(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 776(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 777(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 778(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 779(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 780(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 781(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 782(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 783(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 784(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 785(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 786(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 787(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 788(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 789(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 790(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 791(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 792(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 793(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 794(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 795(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 796(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 797(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 798(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 799(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 800(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 801(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 802(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 803(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 804(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 805(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 806(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 807(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 808(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 809(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 810(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 811(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 812(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 813(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 814(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 815(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 816(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 817(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 818(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 819(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 820(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 821(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 822(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 823(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 824(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 825(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 826(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 827(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 828(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 829(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 830(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 831(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 832(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 833(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 834(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 835(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 836(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 837(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 838(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 839(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 840(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 841(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 842(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 843(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 844(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 845(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 846(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 847(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 848(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 849(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 850(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 851(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 852(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 853(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 854(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 855(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 856(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 857(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 858(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 859(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 860(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 861(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 862(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 863(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 864(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 865(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 866(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 867(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 868(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 869(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 870(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 871(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 872(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 873(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 874(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 875(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 876(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 877(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 878(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 879(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 880(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 881(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 882(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 883(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 884(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 885(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 886(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 887(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 888(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 889(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 890(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 891(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 892(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 893(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 894(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 895(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 896(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 897(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 898(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 899(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 900(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 901(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 902(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 903(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 904(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 905(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 906(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 907(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 908(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 909(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 910(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 911(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 912(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 913(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 914(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 915(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 916(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 917(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 918(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 919(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 920(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 921(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 922(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 923(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 924(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 925(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 926(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 927(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 928(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 929(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 930(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 931(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 932(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 933(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 934(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 935(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 936(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 937(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 938(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 939(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 940(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 941(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 942(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 943(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 944(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 945(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 946(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 947(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 948(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 949(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 950(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 951(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 952(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 953(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 954(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 955(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 956(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 957(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 958(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 959(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 960(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 961(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 962(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 963(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 964(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 965(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 966(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 967(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 968(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 969(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 970(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 971(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 972(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 973(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 974(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 975(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 976(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 977(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 978(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 979(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 980(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 981(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 982(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 983(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 984(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 985(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 986(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 987(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 988(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 989(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 990(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 991(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 992(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 993(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 994(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 995(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 996(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 997(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 998(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 999(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1000(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1001(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1002(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1003(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1004(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1005(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1006(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1007(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1008(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1009(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1010(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1011(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1012(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1013(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1014(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1015(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1016(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1017(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1018(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1019(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1020(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1021(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1022(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1023(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1024(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1025(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1026(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1027(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1028(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1029(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1030(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1031(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1032(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1033(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1034(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1035(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1036(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1037(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1038(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1039(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1040(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1041(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1042(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1043(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1044(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1045(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1046(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1047(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1048(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1049(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1050(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1051(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1052(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1053(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1054(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1055(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1056(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1057(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1058(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1059(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1060(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1061(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1062(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1063(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1064(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1065(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1066(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1067(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1068(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1069(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1070(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1071(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1072(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1073(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1074(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1075(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1076(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1077(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1078(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1079(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1080(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1081(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1082(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1083(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1084(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1085(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1086(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1087(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1088(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1089(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1090(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1091(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1092(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1093(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1094(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1095(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1096(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1097(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1098(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1099(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1100(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1101(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1102(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1103(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1104(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1105(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1106(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1107(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1108(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1109(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1110(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1111(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1112(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1113(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1114(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1115(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1116(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1117(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1118(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1119(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1120(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1121(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1122(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1123(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1124(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1125(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1126(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1127(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1128(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1129(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1130(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1131(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1132(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1133(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1134(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1135(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1136(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1137(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1138(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1139(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1140(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1141(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1142(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1143(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1144(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1145(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1146(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1147(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1148(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1149(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1150(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1151(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1152(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1153(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1154(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1155(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1156(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1157(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1158(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1159(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1160(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1161(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1162(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1163(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1164(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1165(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1166(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1167(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1168(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1169(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1170(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1171(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1172(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1173(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1174(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1175(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1176(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1177(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1178(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1179(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1180(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1181(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1182(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1183(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1184(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1185(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1186(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1187(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1188(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1189(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1190(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1191(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1192(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1193(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1194(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1195(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1196(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1197(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1198(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1199(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1200(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1201(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1202(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1203(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1204(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1205(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1206(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1207(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1208(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1209(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1210(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1211(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1212(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1213(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1214(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1215(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1216(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1217(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1218(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1219(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1220(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1221(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1222(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1223(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1224(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1225(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1226(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1227(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1228(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1229(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1230(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1231(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1232(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1233(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1234(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1235(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1236(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1237(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1238(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1239(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1240(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1241(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1242(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1243(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1244(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1245(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1246(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1247(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1248(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1249(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1250(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1251(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1252(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1253(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1254(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1255(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1256(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1257(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1258(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1259(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1260(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1261(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1262(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1263(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1264(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1265(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1266(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1267(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1268(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1269(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1270(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1271(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1272(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1273(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1274(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1275(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1276(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1277(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1278(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1279(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1280(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1281(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1282(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1283(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1284(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1285(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1286(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1287(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1288(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1289(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1290(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1291(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1292(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1293(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1294(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1295(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1296(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1297(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1298(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1299(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1300(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1301(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1302(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1303(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1304(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1305(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1306(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1307(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1308(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1309(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1310(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1311(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1312(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1313(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1314(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1315(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1316(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1317(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1318(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1319(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1320(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1321(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1322(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1323(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1324(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1325(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1326(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1327(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1328(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1329(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1330(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1331(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1332(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1333(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1334(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1335(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1336(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1337(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1338(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1339(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1340(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1341(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1342(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1343(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1344(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1345(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1346(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1347(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1348(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1349(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1350(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1351(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1352(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1353(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1354(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1355(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1356(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1357(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1358(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1359(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1360(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1361(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1362(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1363(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1364(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1365(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1366(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1367(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1368(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1369(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1370(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1371(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1372(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1373(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1374(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1375(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1376(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1377(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1378(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1379(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1380(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1381(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1382(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1383(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1384(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1385(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1386(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1387(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1388(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1389(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1390(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1391(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1392(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1393(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1394(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1395(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1396(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1397(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1398(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1399(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1400(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1401(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1402(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1403(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1404(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1405(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1406(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1407(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1408(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1409(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1410(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1411(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1412(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1413(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1414(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1415(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1416(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1417(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1418(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1419(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1420(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1421(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1422(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1423(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1424(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1425(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1426(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1427(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1428(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1429(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1430(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1431(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1432(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1433(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1434(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1435(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1436(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1437(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1438(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1439(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1440(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1441(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1442(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1443(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1444(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1445(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1446(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1447(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1448(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1449(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1450(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1451(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1452(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1453(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1454(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1455(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1456(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1457(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1458(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1459(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1460(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1461(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1462(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1463(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1464(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1465(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1466(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1467(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1468(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1469(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1470(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1471(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1472(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1473(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1474(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1475(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1476(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1477(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1478(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1479(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1480(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1481(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1482(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1483(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1484(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1485(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1486(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1487(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1488(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1489(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1490(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1491(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1492(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1493(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1494(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1495(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1496(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1497(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1498(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1499(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1500(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1501(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1502(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1503(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1504(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1505(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1506(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1507(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1508(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1509(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1510(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1511(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1512(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1513(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1514(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1515(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1516(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1517(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1518(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1519(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1520(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1521(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1522(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1523(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1524(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1525(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1526(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1527(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1528(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1529(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1530(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1531(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1532(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1533(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1534(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1535(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1536(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1537(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1538(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1539(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1540(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1541(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1542(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1543(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1544(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1545(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1546(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1547(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1548(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1549(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1550(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1551(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1552(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1553(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1554(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1555(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1556(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1557(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1558(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1559(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1560(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1561(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1562(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1563(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1564(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1565(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1566(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1567(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1568(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1569(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1570(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1571(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1572(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1573(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1574(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1575(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1576(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1577(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1578(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1579(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1580(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1581(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1582(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1583(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1584(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1585(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1586(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1587(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1588(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1589(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1590(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1591(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1592(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1593(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1594(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1595(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1596(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1597(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1598(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1599(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1600(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1601(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1602(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1603(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1604(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1605(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1606(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1607(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1608(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1609(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1610(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1611(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1612(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1613(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1614(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1615(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1616(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1617(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1618(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1619(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1620(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1621(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1622(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1623(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1624(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1625(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1626(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1627(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1628(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1629(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1630(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1631(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1632(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1633(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1634(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1635(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1636(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1637(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1638(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1639(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1640(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1641(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1642(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1643(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1644(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1645(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1646(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1647(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1648(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1649(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1650(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1651(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1652(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1653(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1654(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1655(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1656(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1657(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1658(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1659(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1660(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1661(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1662(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1663(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1664(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1665(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1666(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1667(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1668(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1669(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1670(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1671(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1672(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1673(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1674(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1675(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1676(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1677(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1678(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1679(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1680(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1681(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1682(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1683(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1684(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1685(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1686(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1687(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1688(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1689(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1690(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1691(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1692(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1693(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1694(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1695(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1696(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1697(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1698(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1699(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1700(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1701(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1702(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1703(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1704(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1705(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1706(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1707(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1708(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1709(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1710(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1711(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1712(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1713(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1714(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1715(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1716(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1717(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1718(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1719(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1720(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1721(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1722(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1723(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1724(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1725(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1726(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1727(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1728(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1729(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1730(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1731(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1732(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1733(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1734(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1735(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1736(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1737(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1738(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1739(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1740(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1741(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1742(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1743(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1744(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1745(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1746(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1747(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1748(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1749(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1750(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1751(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1752(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1753(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1754(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1755(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1756(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1757(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1758(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1759(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1760(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1761(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1762(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1763(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1764(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1765(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1766(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1767(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1768(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1769(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1770(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1771(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1772(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1773(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1774(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1775(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1776(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1777(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1778(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1779(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1780(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1781(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1782(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1783(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1784(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1785(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1786(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1787(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1788(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1789(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1790(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1791(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1792(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1793(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1794(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1795(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1796(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1797(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1798(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1799(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1800(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1801(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1802(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1803(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1804(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1805(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1806(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1807(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1808(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1809(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1810(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1811(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1812(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1813(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1814(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1815(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1816(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1817(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1818(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1819(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1820(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1821(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1822(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1823(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1824(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1825(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1826(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1827(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1828(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1829(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1830(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1831(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1832(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1833(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1834(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1835(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1836(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1837(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1838(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1839(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1840(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1841(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1842(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1843(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1844(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1845(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1846(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1847(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1848(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1849(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1850(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1851(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1852(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1853(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1854(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1855(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1856(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1857(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1858(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1859(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1860(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1861(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1862(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1863(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1864(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1865(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1866(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1867(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1868(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1869(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1870(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1871(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1872(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1873(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1874(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1875(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1876(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1877(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1878(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1879(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1880(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1881(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1882(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1883(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1884(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1885(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1886(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1887(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1888(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1889(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1890(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1891(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1892(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1893(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1894(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1895(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1896(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1897(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1898(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1899(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1900(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1901(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1902(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1903(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1904(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1905(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1906(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1907(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1908(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1909(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1910(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1911(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1912(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1913(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1914(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1915(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1916(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1917(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1918(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1919(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1920(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1921(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1922(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1923(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1924(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1925(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1926(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1927(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1928(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1929(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1930(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1931(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1932(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1933(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1934(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1935(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1936(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1937(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1938(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1939(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1940(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1941(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1942(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1943(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1944(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1945(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1946(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1947(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1948(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1949(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1950(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1951(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1952(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1953(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1954(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1955(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1956(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1957(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1958(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1959(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1960(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1961(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1962(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1963(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1964(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1965(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1966(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1967(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1968(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1969(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1970(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1971(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1972(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1973(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1974(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1975(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1976(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1977(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1978(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1979(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1980(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1981(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1982(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1983(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1984(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1985(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1986(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1987(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1988(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1989(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1990(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1991(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1992(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1993(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1994(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1995(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1996(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1997(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1998(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 1999(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2000(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2001(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2002(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2003(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2004(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2005(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2006(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2007(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2008(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2009(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2010(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2011(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2012(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2013(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2014(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2015(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2016(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2017(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2018(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2019(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2020(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2021(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2022(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2023(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2024(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2025(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2026(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2027(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2028(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2029(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2030(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2031(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2032(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2033(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2034(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2035(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2036(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2037(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2038(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2039(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2040(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2041(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2042(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2043(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2044(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2045(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2046(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 lbu t0, 2047(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 ret
.globl jc32
.p2align 6
jc32:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 ret
.globl jc64
.p2align 6
jc64:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 ret
.globl jc2048
.p2align 6
jc2048:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 ret
.globl ib32
.globl ib32_start
.p2align 6
ib32:
ib32_start:
 ld t1, 0(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 8(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 16(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 24(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 32(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 40(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 48(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 56(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 64(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 72(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 80(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 88(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 96(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 104(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 112(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 120(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 128(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 136(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 144(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 152(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 160(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 168(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 176(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 184(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 192(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 200(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 208(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 216(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 224(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 232(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 240(a0)
 jalr x0, 0(t1)
 nop
 nop
 ld t1, 248(a0)
 jalr x0, 0(t1)
 nop
 nop
 ret
