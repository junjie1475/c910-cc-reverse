.option norvc
.text
.globl g1_0
.globl g1_0_ret
.align 4
g1_0:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g1_0_ret
 call g1_0
g1_0_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g2_0
.globl g2_0_ret
.align 4
g2_0:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g2_0_ret
 call g2_1
g2_0_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g2_1_ret
.align 4
g2_1:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g2_1_ret
 call g2_0
g2_1_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g4_0
.globl g4_0_ret
.align 4
g4_0:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g4_0_ret
 call g4_1
g4_0_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g4_1_ret
.align 4
g4_1:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g4_1_ret
 call g4_2
g4_1_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g4_2_ret
.align 4
g4_2:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g4_2_ret
 call g4_3
g4_2_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g4_3_ret
.align 4
g4_3:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g4_3_ret
 call g4_0
g4_3_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g7_0
.globl g7_0_ret
.align 4
g7_0:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g7_0_ret
 call g7_1
g7_0_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g7_1_ret
.align 4
g7_1:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g7_1_ret
 call g7_2
g7_1_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g7_2_ret
.align 4
g7_2:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g7_2_ret
 call g7_3
g7_2_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g7_3_ret
.align 4
g7_3:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g7_3_ret
 call g7_4
g7_3_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g7_4_ret
.align 4
g7_4:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g7_4_ret
 call g7_5
g7_4_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g7_5_ret
.align 4
g7_5:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g7_5_ret
 call g7_6
g7_5_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g7_6_ret
.align 4
g7_6:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g7_6_ret
 call g7_0
g7_6_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g8_0
.globl g8_0_ret
.align 4
g8_0:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g8_0_ret
 call g8_1
g8_0_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g8_1_ret
.align 4
g8_1:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g8_1_ret
 call g8_2
g8_1_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g8_2_ret
.align 4
g8_2:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g8_2_ret
 call g8_3
g8_2_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g8_3_ret
.align 4
g8_3:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g8_3_ret
 call g8_4
g8_3_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g8_4_ret
.align 4
g8_4:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g8_4_ret
 call g8_5
g8_4_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g8_5_ret
.align 4
g8_5:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g8_5_ret
 call g8_6
g8_5_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g8_6_ret
.align 4
g8_6:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g8_6_ret
 call g8_7
g8_6_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g8_7_ret
.align 4
g8_7:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g8_7_ret
 call g8_0
g8_7_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g9_0
.globl g9_0_ret
.align 4
g9_0:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g9_0_ret
 call g9_1
g9_0_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g9_1_ret
.align 4
g9_1:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g9_1_ret
 call g9_2
g9_1_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g9_2_ret
.align 4
g9_2:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g9_2_ret
 call g9_3
g9_2_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g9_3_ret
.align 4
g9_3:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g9_3_ret
 call g9_4
g9_3_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g9_4_ret
.align 4
g9_4:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g9_4_ret
 call g9_5
g9_4_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g9_5_ret
.align 4
g9_5:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g9_5_ret
 call g9_6
g9_5_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g9_6_ret
.align 4
g9_6:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g9_6_ret
 call g9_7
g9_6_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g9_7_ret
.align 4
g9_7:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g9_7_ret
 call g9_8
g9_7_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g9_8_ret
.align 4
g9_8:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g9_8_ret
 call g9_0
g9_8_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g16_0
.globl g16_0_ret
.align 4
g16_0:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g16_0_ret
 call g16_1
g16_0_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g16_1_ret
.align 4
g16_1:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g16_1_ret
 call g16_2
g16_1_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g16_2_ret
.align 4
g16_2:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g16_2_ret
 call g16_3
g16_2_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g16_3_ret
.align 4
g16_3:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g16_3_ret
 call g16_4
g16_3_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g16_4_ret
.align 4
g16_4:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g16_4_ret
 call g16_5
g16_4_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g16_5_ret
.align 4
g16_5:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g16_5_ret
 call g16_6
g16_5_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g16_6_ret
.align 4
g16_6:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g16_6_ret
 call g16_7
g16_6_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g16_7_ret
.align 4
g16_7:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g16_7_ret
 call g16_8
g16_7_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g16_8_ret
.align 4
g16_8:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g16_8_ret
 call g16_9
g16_8_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g16_9_ret
.align 4
g16_9:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g16_9_ret
 call g16_10
g16_9_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g16_10_ret
.align 4
g16_10:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g16_10_ret
 call g16_11
g16_10_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g16_11_ret
.align 4
g16_11:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g16_11_ret
 call g16_12
g16_11_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g16_12_ret
.align 4
g16_12:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g16_12_ret
 call g16_13
g16_12_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g16_13_ret
.align 4
g16_13:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g16_13_ret
 call g16_14
g16_13_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g16_14_ret
.align 4
g16_14:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g16_14_ret
 call g16_15
g16_14_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl g16_15_ret
.align 4
g16_15:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,g16_15_ret
 call g16_0
g16_15_ret:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.globl p_run
.align 6
p_run:
 addi sp,sp,-32
 sd ra,24(sp)
 sd s11,16(sp)
 mv s11,a2
 mv t2,a0
 mv a0,a1
 rdcycle t1
 sd t1,0(s11)
 jalr ra,0(t2)
 rdcycle t1
 sd t1,8(s11)
 ld s11,16(sp)
 ld ra,24(sp)
 addi sp,sp,32
 ret
.globl u_run2
.globl u_mid
.globl u_exit2
.align 6
u_run2:
 addi sp,sp,-64
 sd ra,56(sp)
 sd s8,48(sp)
 sd s9,40(sp)
 sd s10,32(sp)
 sd s11,24(sp)
 sd s7,16(sp)
 mv s9,a2
 mv s10,a3
 mv s11,a4
 mv s7,a5
 mv t2,a0
 mv a0,a1
 jalr ra,0(t2)
 rdcycle t1
 sd t1,0(s11)
 mv s8,sp
 mv sp,s10
 jr s9
.align 4
u_mid:
 rdcycle t1
 sd t1,8(s11)
 jr s7
.align 4
u_exit2:
 rdcycle t1
 sd t1,16(s11)
 mv sp,s8
 ld s7,16(sp)
 ld s11,24(sp)
 ld s10,32(sp)
 ld s9,40(sp)
 ld s8,48(sp)
 ld ra,56(sp)
 addi sp,sp,64
 ret
