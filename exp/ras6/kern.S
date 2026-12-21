.option norvc
.option norelax
.text
.balign 64
RF_MR_0_leaf:
  mv t6, ra
  jal ra, RF_MR_0_L1
RF_MR_0_L1:
  la ra, RF_MR_0_L2
  ret
  .word 0
  .word 0
RF_MR_0_L2:
  mv ra, t6
  ret
.globl RF_MR_0
.balign 64
RF_MR_0:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_MR_0_loop:
  jal ra, RF_MR_0_leaf
  addi s0, s0, -1
  bnez s0, RF_MR_0_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_MR_1_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_1_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_1_leaf:
  mv t6, ra
  jal ra, RF_MR_1_L1
RF_MR_1_L1:
  la ra, RF_MR_1_L2
  ret
  .word 0
  .word 0
RF_MR_1_L2:
  mv ra, t6
  ret
.globl RF_MR_1
.balign 64
RF_MR_1:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_MR_1_loop:
  jal ra, RF_MR_1_q1
  addi s0, s0, -1
  bnez s0, RF_MR_1_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_MR_2_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_2_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_2_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_2_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_2_leaf:
  mv t6, ra
  jal ra, RF_MR_2_L1
RF_MR_2_L1:
  la ra, RF_MR_2_L2
  ret
  .word 0
  .word 0
RF_MR_2_L2:
  mv ra, t6
  ret
.globl RF_MR_2
.balign 64
RF_MR_2:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_MR_2_loop:
  jal ra, RF_MR_2_q1
  addi s0, s0, -1
  bnez s0, RF_MR_2_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_MR_3_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_3_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_3_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_3_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_3_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_3_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_3_leaf:
  mv t6, ra
  jal ra, RF_MR_3_L1
RF_MR_3_L1:
  la ra, RF_MR_3_L2
  ret
  .word 0
  .word 0
RF_MR_3_L2:
  mv ra, t6
  ret
.globl RF_MR_3
.balign 64
RF_MR_3:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_MR_3_loop:
  jal ra, RF_MR_3_q1
  addi s0, s0, -1
  bnez s0, RF_MR_3_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_MR_4_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_4_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_4_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_4_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_4_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_4_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_4_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_4_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_4_leaf:
  mv t6, ra
  jal ra, RF_MR_4_L1
RF_MR_4_L1:
  la ra, RF_MR_4_L2
  ret
  .word 0
  .word 0
RF_MR_4_L2:
  mv ra, t6
  ret
.globl RF_MR_4
.balign 64
RF_MR_4:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_MR_4_loop:
  jal ra, RF_MR_4_q1
  addi s0, s0, -1
  bnez s0, RF_MR_4_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_MR_5_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_5_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_5_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_5_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_5_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_5_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_5_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_5_q5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_5_q5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_5_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_5_leaf:
  mv t6, ra
  jal ra, RF_MR_5_L1
RF_MR_5_L1:
  la ra, RF_MR_5_L2
  ret
  .word 0
  .word 0
RF_MR_5_L2:
  mv ra, t6
  ret
.globl RF_MR_5
.balign 64
RF_MR_5:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_MR_5_loop:
  jal ra, RF_MR_5_q1
  addi s0, s0, -1
  bnez s0, RF_MR_5_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_MR_6_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_6_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_6_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_6_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_6_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_6_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_6_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_6_q5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_6_q5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_6_q6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_6_q6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_6_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_6_leaf:
  mv t6, ra
  jal ra, RF_MR_6_L1
RF_MR_6_L1:
  la ra, RF_MR_6_L2
  ret
  .word 0
  .word 0
RF_MR_6_L2:
  mv ra, t6
  ret
.globl RF_MR_6
.balign 64
RF_MR_6:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_MR_6_loop:
  jal ra, RF_MR_6_q1
  addi s0, s0, -1
  bnez s0, RF_MR_6_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_MR_7_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_7_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_7_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_7_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_7_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_7_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_7_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_7_q5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_7_q5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_7_q6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_7_q6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_7_q7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_7_q7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_7_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_7_leaf:
  mv t6, ra
  jal ra, RF_MR_7_L1
RF_MR_7_L1:
  la ra, RF_MR_7_L2
  ret
  .word 0
  .word 0
RF_MR_7_L2:
  mv ra, t6
  ret
.globl RF_MR_7
.balign 64
RF_MR_7:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_MR_7_loop:
  jal ra, RF_MR_7_q1
  addi s0, s0, -1
  bnez s0, RF_MR_7_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_MR_8_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_8_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_8_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_8_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_8_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_8_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_8_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_8_q5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_8_q5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_8_q6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_8_q6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_8_q7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_8_q7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_8_q8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_8_q8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_MR_8_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_MR_8_leaf:
  mv t6, ra
  jal ra, RF_MR_8_L1
RF_MR_8_L1:
  la ra, RF_MR_8_L2
  ret
  .word 0
  .word 0
RF_MR_8_L2:
  mv ra, t6
  ret
.globl RF_MR_8
.balign 64
RF_MR_8:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_MR_8_loop:
  jal ra, RF_MR_8_q1
  addi s0, s0, -1
  bnez s0, RF_MR_8_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_OK_0_leaf:
  mv t6, ra
  jal ra, RF_OK_0_G
  j RF_OK_0_L2
RF_OK_0_G:
  la t5, RF_OK_0_L2
  ret
RF_OK_0_L2:
  mv ra, t6
  ret
.globl RF_OK_0
.balign 64
RF_OK_0:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_OK_0_loop:
  jal ra, RF_OK_0_leaf
  addi s0, s0, -1
  bnez s0, RF_OK_0_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_OK_1_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_1_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_1_leaf:
  mv t6, ra
  jal ra, RF_OK_1_G
  j RF_OK_1_L2
RF_OK_1_G:
  la t5, RF_OK_1_L2
  ret
RF_OK_1_L2:
  mv ra, t6
  ret
.globl RF_OK_1
.balign 64
RF_OK_1:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_OK_1_loop:
  jal ra, RF_OK_1_q1
  addi s0, s0, -1
  bnez s0, RF_OK_1_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_OK_2_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_2_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_2_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_2_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_2_leaf:
  mv t6, ra
  jal ra, RF_OK_2_G
  j RF_OK_2_L2
RF_OK_2_G:
  la t5, RF_OK_2_L2
  ret
RF_OK_2_L2:
  mv ra, t6
  ret
.globl RF_OK_2
.balign 64
RF_OK_2:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_OK_2_loop:
  jal ra, RF_OK_2_q1
  addi s0, s0, -1
  bnez s0, RF_OK_2_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_OK_3_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_3_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_3_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_3_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_3_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_3_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_3_leaf:
  mv t6, ra
  jal ra, RF_OK_3_G
  j RF_OK_3_L2
RF_OK_3_G:
  la t5, RF_OK_3_L2
  ret
RF_OK_3_L2:
  mv ra, t6
  ret
.globl RF_OK_3
.balign 64
RF_OK_3:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_OK_3_loop:
  jal ra, RF_OK_3_q1
  addi s0, s0, -1
  bnez s0, RF_OK_3_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_OK_4_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_4_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_4_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_4_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_4_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_4_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_4_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_4_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_4_leaf:
  mv t6, ra
  jal ra, RF_OK_4_G
  j RF_OK_4_L2
RF_OK_4_G:
  la t5, RF_OK_4_L2
  ret
RF_OK_4_L2:
  mv ra, t6
  ret
.globl RF_OK_4
.balign 64
RF_OK_4:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_OK_4_loop:
  jal ra, RF_OK_4_q1
  addi s0, s0, -1
  bnez s0, RF_OK_4_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_OK_5_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_5_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_5_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_5_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_5_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_5_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_5_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_5_q5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_5_q5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_5_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_5_leaf:
  mv t6, ra
  jal ra, RF_OK_5_G
  j RF_OK_5_L2
RF_OK_5_G:
  la t5, RF_OK_5_L2
  ret
RF_OK_5_L2:
  mv ra, t6
  ret
.globl RF_OK_5
.balign 64
RF_OK_5:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_OK_5_loop:
  jal ra, RF_OK_5_q1
  addi s0, s0, -1
  bnez s0, RF_OK_5_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_OK_6_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_6_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_6_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_6_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_6_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_6_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_6_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_6_q5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_6_q5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_6_q6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_6_q6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_6_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_6_leaf:
  mv t6, ra
  jal ra, RF_OK_6_G
  j RF_OK_6_L2
RF_OK_6_G:
  la t5, RF_OK_6_L2
  ret
RF_OK_6_L2:
  mv ra, t6
  ret
.globl RF_OK_6
.balign 64
RF_OK_6:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_OK_6_loop:
  jal ra, RF_OK_6_q1
  addi s0, s0, -1
  bnez s0, RF_OK_6_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_OK_7_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_7_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_7_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_7_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_7_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_7_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_7_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_7_q5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_7_q5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_7_q6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_7_q6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_7_q7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_7_q7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_7_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_7_leaf:
  mv t6, ra
  jal ra, RF_OK_7_G
  j RF_OK_7_L2
RF_OK_7_G:
  la t5, RF_OK_7_L2
  ret
RF_OK_7_L2:
  mv ra, t6
  ret
.globl RF_OK_7
.balign 64
RF_OK_7:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_OK_7_loop:
  jal ra, RF_OK_7_q1
  addi s0, s0, -1
  bnez s0, RF_OK_7_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_OK_8_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_8_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_8_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_8_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_8_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_8_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_8_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_8_q5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_8_q5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_8_q6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_8_q6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_8_q7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_8_q7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_8_q8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_8_q8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_OK_8_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_OK_8_leaf:
  mv t6, ra
  jal ra, RF_OK_8_G
  j RF_OK_8_L2
RF_OK_8_G:
  la t5, RF_OK_8_L2
  ret
RF_OK_8_L2:
  mv ra, t6
  ret
.globl RF_OK_8
.balign 64
RF_OK_8:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_OK_8_loop:
  jal ra, RF_OK_8_q1
  addi s0, s0, -1
  bnez s0, RF_OK_8_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_CBR_0_leaf:
  mv t6, ra
  slli t0, s2, 13
  xor s2, s2, t0
  srli t0, s2, 7
  xor s2, s2, t0
  slli t0, s2, 17
  xor s2, s2, t0
  andi t0, s2, 1
  bnez t0, RF_CBR_0_sk
  nop
RF_CBR_0_sk:
  mv ra, t6
  ret
.globl RF_CBR_0
.balign 64
RF_CBR_0:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_CBR_0_loop:
  jal ra, RF_CBR_0_leaf
  addi s0, s0, -1
  bnez s0, RF_CBR_0_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_CBR_1_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_1_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_1_leaf:
  mv t6, ra
  slli t0, s2, 13
  xor s2, s2, t0
  srli t0, s2, 7
  xor s2, s2, t0
  slli t0, s2, 17
  xor s2, s2, t0
  andi t0, s2, 1
  bnez t0, RF_CBR_1_sk
  nop
RF_CBR_1_sk:
  mv ra, t6
  ret
.globl RF_CBR_1
.balign 64
RF_CBR_1:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_CBR_1_loop:
  jal ra, RF_CBR_1_q1
  addi s0, s0, -1
  bnez s0, RF_CBR_1_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_CBR_2_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_2_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_2_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_2_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_2_leaf:
  mv t6, ra
  slli t0, s2, 13
  xor s2, s2, t0
  srli t0, s2, 7
  xor s2, s2, t0
  slli t0, s2, 17
  xor s2, s2, t0
  andi t0, s2, 1
  bnez t0, RF_CBR_2_sk
  nop
RF_CBR_2_sk:
  mv ra, t6
  ret
.globl RF_CBR_2
.balign 64
RF_CBR_2:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_CBR_2_loop:
  jal ra, RF_CBR_2_q1
  addi s0, s0, -1
  bnez s0, RF_CBR_2_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_CBR_3_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_3_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_3_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_3_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_3_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_3_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_3_leaf:
  mv t6, ra
  slli t0, s2, 13
  xor s2, s2, t0
  srli t0, s2, 7
  xor s2, s2, t0
  slli t0, s2, 17
  xor s2, s2, t0
  andi t0, s2, 1
  bnez t0, RF_CBR_3_sk
  nop
RF_CBR_3_sk:
  mv ra, t6
  ret
.globl RF_CBR_3
.balign 64
RF_CBR_3:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_CBR_3_loop:
  jal ra, RF_CBR_3_q1
  addi s0, s0, -1
  bnez s0, RF_CBR_3_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_CBR_4_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_4_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_4_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_4_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_4_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_4_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_4_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_4_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_4_leaf:
  mv t6, ra
  slli t0, s2, 13
  xor s2, s2, t0
  srli t0, s2, 7
  xor s2, s2, t0
  slli t0, s2, 17
  xor s2, s2, t0
  andi t0, s2, 1
  bnez t0, RF_CBR_4_sk
  nop
RF_CBR_4_sk:
  mv ra, t6
  ret
.globl RF_CBR_4
.balign 64
RF_CBR_4:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_CBR_4_loop:
  jal ra, RF_CBR_4_q1
  addi s0, s0, -1
  bnez s0, RF_CBR_4_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_CBR_5_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_5_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_5_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_5_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_5_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_5_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_5_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_5_q5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_5_q5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_5_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_5_leaf:
  mv t6, ra
  slli t0, s2, 13
  xor s2, s2, t0
  srli t0, s2, 7
  xor s2, s2, t0
  slli t0, s2, 17
  xor s2, s2, t0
  andi t0, s2, 1
  bnez t0, RF_CBR_5_sk
  nop
RF_CBR_5_sk:
  mv ra, t6
  ret
.globl RF_CBR_5
.balign 64
RF_CBR_5:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_CBR_5_loop:
  jal ra, RF_CBR_5_q1
  addi s0, s0, -1
  bnez s0, RF_CBR_5_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_CBR_6_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_6_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_6_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_6_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_6_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_6_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_6_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_6_q5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_6_q5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_6_q6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_6_q6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_6_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_6_leaf:
  mv t6, ra
  slli t0, s2, 13
  xor s2, s2, t0
  srli t0, s2, 7
  xor s2, s2, t0
  slli t0, s2, 17
  xor s2, s2, t0
  andi t0, s2, 1
  bnez t0, RF_CBR_6_sk
  nop
RF_CBR_6_sk:
  mv ra, t6
  ret
.globl RF_CBR_6
.balign 64
RF_CBR_6:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_CBR_6_loop:
  jal ra, RF_CBR_6_q1
  addi s0, s0, -1
  bnez s0, RF_CBR_6_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_CBR_7_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_7_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_7_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_7_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_7_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_7_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_7_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_7_q5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_7_q5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_7_q6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_7_q6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_7_q7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_7_q7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_7_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_7_leaf:
  mv t6, ra
  slli t0, s2, 13
  xor s2, s2, t0
  srli t0, s2, 7
  xor s2, s2, t0
  slli t0, s2, 17
  xor s2, s2, t0
  andi t0, s2, 1
  bnez t0, RF_CBR_7_sk
  nop
RF_CBR_7_sk:
  mv ra, t6
  ret
.globl RF_CBR_7
.balign 64
RF_CBR_7:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_CBR_7_loop:
  jal ra, RF_CBR_7_q1
  addi s0, s0, -1
  bnez s0, RF_CBR_7_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_CBR_8_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_8_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_8_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_8_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_8_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_8_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_8_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_8_q5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_8_q5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_8_q6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_8_q6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_8_q7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_8_q7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_8_q8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_8_q8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBR_8_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBR_8_leaf:
  mv t6, ra
  slli t0, s2, 13
  xor s2, s2, t0
  srli t0, s2, 7
  xor s2, s2, t0
  slli t0, s2, 17
  xor s2, s2, t0
  andi t0, s2, 1
  bnez t0, RF_CBR_8_sk
  nop
RF_CBR_8_sk:
  mv ra, t6
  ret
.globl RF_CBR_8
.balign 64
RF_CBR_8:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_CBR_8_loop:
  jal ra, RF_CBR_8_q1
  addi s0, s0, -1
  bnez s0, RF_CBR_8_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_CBC_0_leaf:
  mv t6, ra
  slli t0, s2, 13
  xor s2, s2, t0
  srli t0, s2, 7
  xor s2, s2, t0
  slli t0, s2, 17
  xor s2, s2, t0
  andi t0, s2, 0
  bnez t0, RF_CBC_0_sk
  nop
RF_CBC_0_sk:
  mv ra, t6
  ret
.globl RF_CBC_0
.balign 64
RF_CBC_0:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_CBC_0_loop:
  jal ra, RF_CBC_0_leaf
  addi s0, s0, -1
  bnez s0, RF_CBC_0_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_CBC_1_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_1_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_1_leaf:
  mv t6, ra
  slli t0, s2, 13
  xor s2, s2, t0
  srli t0, s2, 7
  xor s2, s2, t0
  slli t0, s2, 17
  xor s2, s2, t0
  andi t0, s2, 0
  bnez t0, RF_CBC_1_sk
  nop
RF_CBC_1_sk:
  mv ra, t6
  ret
.globl RF_CBC_1
.balign 64
RF_CBC_1:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_CBC_1_loop:
  jal ra, RF_CBC_1_q1
  addi s0, s0, -1
  bnez s0, RF_CBC_1_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_CBC_2_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_2_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_2_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_2_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_2_leaf:
  mv t6, ra
  slli t0, s2, 13
  xor s2, s2, t0
  srli t0, s2, 7
  xor s2, s2, t0
  slli t0, s2, 17
  xor s2, s2, t0
  andi t0, s2, 0
  bnez t0, RF_CBC_2_sk
  nop
RF_CBC_2_sk:
  mv ra, t6
  ret
.globl RF_CBC_2
.balign 64
RF_CBC_2:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_CBC_2_loop:
  jal ra, RF_CBC_2_q1
  addi s0, s0, -1
  bnez s0, RF_CBC_2_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_CBC_3_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_3_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_3_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_3_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_3_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_3_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_3_leaf:
  mv t6, ra
  slli t0, s2, 13
  xor s2, s2, t0
  srli t0, s2, 7
  xor s2, s2, t0
  slli t0, s2, 17
  xor s2, s2, t0
  andi t0, s2, 0
  bnez t0, RF_CBC_3_sk
  nop
RF_CBC_3_sk:
  mv ra, t6
  ret
.globl RF_CBC_3
.balign 64
RF_CBC_3:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_CBC_3_loop:
  jal ra, RF_CBC_3_q1
  addi s0, s0, -1
  bnez s0, RF_CBC_3_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_CBC_4_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_4_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_4_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_4_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_4_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_4_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_4_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_4_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_4_leaf:
  mv t6, ra
  slli t0, s2, 13
  xor s2, s2, t0
  srli t0, s2, 7
  xor s2, s2, t0
  slli t0, s2, 17
  xor s2, s2, t0
  andi t0, s2, 0
  bnez t0, RF_CBC_4_sk
  nop
RF_CBC_4_sk:
  mv ra, t6
  ret
.globl RF_CBC_4
.balign 64
RF_CBC_4:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_CBC_4_loop:
  jal ra, RF_CBC_4_q1
  addi s0, s0, -1
  bnez s0, RF_CBC_4_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_CBC_5_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_5_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_5_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_5_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_5_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_5_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_5_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_5_q5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_5_q5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_5_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_5_leaf:
  mv t6, ra
  slli t0, s2, 13
  xor s2, s2, t0
  srli t0, s2, 7
  xor s2, s2, t0
  slli t0, s2, 17
  xor s2, s2, t0
  andi t0, s2, 0
  bnez t0, RF_CBC_5_sk
  nop
RF_CBC_5_sk:
  mv ra, t6
  ret
.globl RF_CBC_5
.balign 64
RF_CBC_5:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_CBC_5_loop:
  jal ra, RF_CBC_5_q1
  addi s0, s0, -1
  bnez s0, RF_CBC_5_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_CBC_6_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_6_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_6_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_6_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_6_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_6_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_6_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_6_q5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_6_q5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_6_q6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_6_q6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_6_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_6_leaf:
  mv t6, ra
  slli t0, s2, 13
  xor s2, s2, t0
  srli t0, s2, 7
  xor s2, s2, t0
  slli t0, s2, 17
  xor s2, s2, t0
  andi t0, s2, 0
  bnez t0, RF_CBC_6_sk
  nop
RF_CBC_6_sk:
  mv ra, t6
  ret
.globl RF_CBC_6
.balign 64
RF_CBC_6:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_CBC_6_loop:
  jal ra, RF_CBC_6_q1
  addi s0, s0, -1
  bnez s0, RF_CBC_6_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_CBC_7_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_7_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_7_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_7_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_7_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_7_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_7_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_7_q5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_7_q5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_7_q6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_7_q6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_7_q7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_7_q7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_7_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_7_leaf:
  mv t6, ra
  slli t0, s2, 13
  xor s2, s2, t0
  srli t0, s2, 7
  xor s2, s2, t0
  slli t0, s2, 17
  xor s2, s2, t0
  andi t0, s2, 0
  bnez t0, RF_CBC_7_sk
  nop
RF_CBC_7_sk:
  mv ra, t6
  ret
.globl RF_CBC_7
.balign 64
RF_CBC_7:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_CBC_7_loop:
  jal ra, RF_CBC_7_q1
  addi s0, s0, -1
  bnez s0, RF_CBC_7_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
RF_CBC_8_q1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_8_q2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_8_q2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_8_q3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_8_q3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_8_q4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_8_q4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_8_q5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_8_q5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_8_q6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_8_q6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_8_q7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_8_q7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_8_q8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_8_q8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, RF_CBC_8_leaf
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
RF_CBC_8_leaf:
  mv t6, ra
  slli t0, s2, 13
  xor s2, s2, t0
  srli t0, s2, 7
  xor s2, s2, t0
  slli t0, s2, 17
  xor s2, s2, t0
  andi t0, s2, 0
  bnez t0, RF_CBC_8_sk
  nop
RF_CBC_8_sk:
  mv ra, t6
  ret
.globl RF_CBC_8
.balign 64
RF_CBC_8:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s0, a0
  li s2, 0x2545F4914F6CDD1D
RF_CBC_8_loop:
  jal ra, RF_CBC_8_q1
  addi s0, s0, -1
  bnez s0, RF_CBC_8_loop
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
lo_3_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_3_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_3_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_3_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_3_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_3_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_lo_3_s0
.balign 64
run_lo_3_s0:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_3_0
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_3_s1
.balign 64
run_lo_3_s1:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_3_1
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_3_s2
.balign 64
run_lo_3_s2:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_3_2
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
lo_4_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_4_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_4_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_4_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_4_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_4_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_4_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_4_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_lo_4_s0
.balign 64
run_lo_4_s0:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_4_0
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_4_s1
.balign 64
run_lo_4_s1:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_4_1
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_4_s2
.balign 64
run_lo_4_s2:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_4_2
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_4_s3
.balign 64
run_lo_4_s3:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_4_3
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
lo_6_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_6_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_6_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_6_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_6_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_6_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_6_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_6_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_6_4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_6_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_6_5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_6_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_lo_6_s0
.balign 64
run_lo_6_s0:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_6_0
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_6_s1
.balign 64
run_lo_6_s1:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_6_1
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_6_s2
.balign 64
run_lo_6_s2:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_6_2
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_6_s3
.balign 64
run_lo_6_s3:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_6_3
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_6_s4
.balign 64
run_lo_6_s4:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_6_4
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_6_s5
.balign 64
run_lo_6_s5:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_6_5
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.balign 64
lo_12_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_12_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_12_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_12_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_12_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_12_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_12_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_12_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_12_4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_12_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_12_5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_12_6
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_12_6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_12_7
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_12_7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_12_8
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_12_8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_12_9
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_12_9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_12_10
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_12_10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_12_11
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo_12_11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo_12_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_lo_12_s0
.balign 64
run_lo_12_s0:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_12_0
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_12_s1
.balign 64
run_lo_12_s1:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_12_1
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_12_s2
.balign 64
run_lo_12_s2:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_12_2
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_12_s3
.balign 64
run_lo_12_s3:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_12_3
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_12_s4
.balign 64
run_lo_12_s4:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_12_4
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_12_s5
.balign 64
run_lo_12_s5:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_12_5
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_12_s6
.balign 64
run_lo_12_s6:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_12_6
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_12_s7
.balign 64
run_lo_12_s7:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_12_7
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_12_s8
.balign 64
run_lo_12_s8:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_12_8
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_12_s9
.balign 64
run_lo_12_s9:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_12_9
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_12_s10
.balign 64
run_lo_12_s10:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_12_10
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl run_lo_12_s11
.balign 64
run_lo_12_s11:
  addi sp, sp, -112
  sd ra, 0(sp)
  sd s0, 8(sp)
  sd s1, 16(sp)
  sd s2, 24(sp)
  sd s3, 32(sp)
  sd s4, 40(sp)
  sd s5, 48(sp)
  sd s6, 56(sp)
  sd s7, 64(sp)
  sd s8, 72(sp)
  sd s9, 80(sp)
  sd s10, 88(sp)
  sd s11, 96(sp)
  mv s11, sp
  mv s1, a0
  mv s0, a1
1:
  mv a2, s1
  jal ra, lo_12_11
  addi s0, s0, -1
  bnez s0, 1b
  mv sp, s11
  ld ra, 0(sp)
  ld s0, 8(sp)
  ld s1, 16(sp)
  ld s2, 24(sp)
  ld s3, 32(sp)
  ld s4, 40(sp)
  ld s5, 48(sp)
  ld s6, 56(sp)
  ld s7, 64(sp)
  ld s8, 72(sp)
  ld s9, 80(sp)
  ld s10, 88(sp)
  ld s11, 96(sp)
  addi sp, sp, 112
  ret
.globl nest_call
.balign 64
nest_call:
  addi sp, sp, -16
  sd ra, 8(sp)
  beqz a0, 2f
  addi a0, a0, -1
  jal ra, nest_call
  j 3f
2:
  mv a0, a1
  mv a1, a2
  jalr ra, 0(a3)
3:
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
