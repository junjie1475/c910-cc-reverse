.option norvc
.text
.globl db1
.p2align 6
db1:
 lbu t0, 0(a0)
 xor t0, t0, a1
 beqz t0, 1f
 addi a2, a2, 1
1:
 ret
.globl db2
.p2align 6
db2:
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
 ret
.globl db4
.p2align 6
db4:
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
 ret
.globl db8
.p2align 6
db8:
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
 ret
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
.globl db64
.p2align 6
db64:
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
 ret
.globl db128
.p2align 6
db128:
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
 ret
.globl db256
.p2align 6
db256:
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
 ret
.globl jc4
.p2align 6
jc4:
 j 1f
 nop
1:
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
.globl jc8
.p2align 6
jc8:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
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
.globl jc16
.p2align 6
jc16:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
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
.globl jc128
.p2align 6
jc128:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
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
.globl jc256
.p2align 6
jc256:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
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
.globl jc512
.p2align 6
jc512:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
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
.globl jc1024
.p2align 6
jc1024:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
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
