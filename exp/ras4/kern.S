.option norvc
.option norelax
.text
.balign 64
R0_1_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_1_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_R0_1
.balign 64
run_R0_1:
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
  jal ra, R0_1_0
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
R0_2_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_2_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_2_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_2_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_R0_2
.balign 64
run_R0_2:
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
  jal ra, R0_2_0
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
R0_3_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_3_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_3_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_3_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_3_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_3_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_R0_3
.balign 64
run_R0_3:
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
  jal ra, R0_3_0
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
R0_4_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_4_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_4_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_4_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_4_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_4_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_4_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_4_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_R0_4
.balign 64
run_R0_4:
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
  jal ra, R0_4_0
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
R0_5_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_5_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_5_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_5_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_5_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_5_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_5_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_5_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_5_4:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_5_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_R0_5
.balign 64
run_R0_5:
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
  jal ra, R0_5_0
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
R0_6_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_6_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_6_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_6_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_6_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_6_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_6_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_6_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_6_4:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_6_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_6_5:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_6_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_R0_6
.balign 64
run_R0_6:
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
  jal ra, R0_6_0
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
R0_8_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_8_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_8_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_8_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_8_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_8_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_8_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_8_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_8_4:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_8_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_8_5:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_8_6
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_8_6:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_8_7
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_8_7:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_8_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_R0_8
.balign 64
run_R0_8:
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
  jal ra, R0_8_0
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
R0_12_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_12_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_12_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_12_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_12_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_12_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_12_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_12_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_12_4:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_12_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_12_5:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_12_6
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_12_6:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_12_7
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_12_7:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_12_8
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_12_8:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_12_9
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_12_9:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_12_10
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_12_10:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_12_11
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R0_12_11:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, R0_12_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_R0_12
.balign 64
run_R0_12:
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
  jal ra, R0_12_0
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
R8_1_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_1_0
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_R8_1
.balign 64
run_R8_1:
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
  jal ra, R8_1_0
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
R8_2_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_2_1
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_2_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_2_0
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_R8_2
.balign 64
run_R8_2:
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
  jal ra, R8_2_0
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
R8_3_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_3_1
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_3_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_3_2
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_3_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_3_0
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_R8_3
.balign 64
run_R8_3:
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
  jal ra, R8_3_0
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
R8_4_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_4_1
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_4_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_4_2
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_4_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_4_3
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_4_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_4_0
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_R8_4
.balign 64
run_R8_4:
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
  jal ra, R8_4_0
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
R8_5_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_5_1
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_5_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_5_2
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_5_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_5_3
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_5_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_5_4
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_5_4:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_5_0
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_R8_5
.balign 64
run_R8_5:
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
  jal ra, R8_5_0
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
R8_6_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_6_1
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_6_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_6_2
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_6_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_6_3
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_6_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_6_4
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_6_4:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_6_5
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_6_5:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_6_0
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_R8_6
.balign 64
run_R8_6:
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
  jal ra, R8_6_0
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
R8_8_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_8_1
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_8_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_8_2
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_8_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_8_3
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_8_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_8_4
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_8_4:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_8_5
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_8_5:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_8_6
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_8_6:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_8_7
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_8_7:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_8_0
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_R8_8
.balign 64
run_R8_8:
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
  jal ra, R8_8_0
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
R8_12_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_12_1
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_12_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_12_2
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_12_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_12_3
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_12_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_12_4
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_12_4:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_12_5
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_12_5:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_12_6
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_12_6:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_12_7
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_12_7:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_12_8
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_12_8:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_12_9
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_12_9:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_12_10
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_12_10:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_12_11
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
R8_12_11:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, R8_12_0
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_R8_12
.balign 64
run_R8_12:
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
  jal ra, R8_12_0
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
L0_1_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_1_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_L0_1
.balign 64
run_L0_1:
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
  jal ra, L0_1_0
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
L0_2_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_2_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_2_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_2_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_L0_2
.balign 64
run_L0_2:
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
  jal ra, L0_2_0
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
L0_3_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_3_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_3_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_3_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_3_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_3_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_L0_3
.balign 64
run_L0_3:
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
  jal ra, L0_3_0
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
L0_4_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_4_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_4_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_4_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_4_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_4_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_4_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_4_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_L0_4
.balign 64
run_L0_4:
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
  jal ra, L0_4_0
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
L0_5_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_5_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_5_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_5_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_5_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_5_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_5_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_5_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_5_4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_5_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_L0_5
.balign 64
run_L0_5:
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
  jal ra, L0_5_0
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
L0_6_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_6_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_6_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_6_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_6_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_6_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_6_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_6_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_6_4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_6_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_6_5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_6_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_L0_6
.balign 64
run_L0_6:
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
  jal ra, L0_6_0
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
L0_8_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_8_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_8_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_8_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_8_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_8_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_8_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_8_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_8_4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_8_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_8_5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_8_6
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_8_6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_8_7
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_8_7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_8_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_L0_8
.balign 64
run_L0_8:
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
  jal ra, L0_8_0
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
L0_12_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_12_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_12_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_12_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_12_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_12_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_12_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_12_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_12_4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_12_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_12_5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_12_6
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_12_6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_12_7
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_12_7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_12_8
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_12_8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_12_9
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_12_9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_12_10
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_12_10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_12_11
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L0_12_11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, L0_12_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_L0_12
.balign 64
run_L0_12:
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
  jal ra, L0_12_0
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
L8_1_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_1_0
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_L8_1
.balign 64
run_L8_1:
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
  jal ra, L8_1_0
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
L8_2_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_2_1
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_2_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_2_0
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_L8_2
.balign 64
run_L8_2:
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
  jal ra, L8_2_0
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
L8_3_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_3_1
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_3_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_3_2
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_3_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_3_0
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_L8_3
.balign 64
run_L8_3:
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
  jal ra, L8_3_0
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
L8_4_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_4_1
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_4_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_4_2
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_4_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_4_3
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_4_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_4_0
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_L8_4
.balign 64
run_L8_4:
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
  jal ra, L8_4_0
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
L8_5_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_5_1
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_5_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_5_2
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_5_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_5_3
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_5_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_5_4
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_5_4:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_5_0
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_L8_5
.balign 64
run_L8_5:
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
  jal ra, L8_5_0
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
L8_6_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_6_1
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_6_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_6_2
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_6_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_6_3
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_6_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_6_4
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_6_4:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_6_5
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_6_5:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_6_0
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_L8_6
.balign 64
run_L8_6:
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
  jal ra, L8_6_0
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
L8_8_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_8_1
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_8_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_8_2
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_8_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_8_3
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_8_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_8_4
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_8_4:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_8_5
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_8_5:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_8_6
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_8_6:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_8_7
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_8_7:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_8_0
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_L8_8
.balign 64
run_L8_8:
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
  jal ra, L8_8_0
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
L8_12_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_12_1
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_12_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_12_2
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_12_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_12_3
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_12_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_12_4
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_12_4:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_12_5
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_12_5:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_12_6
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_12_6:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_12_7
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_12_7:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_12_8
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_12_8:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_12_9
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_12_9:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_12_10
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_12_10:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_12_11
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
L8_12_11:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, L8_12_0
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_L8_12
.balign 64
run_L8_12:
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
  jal ra, L8_12_0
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
.globl spec_ret
.balign 64
spec_ret:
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
  mv s2, a1
  mv s3, a2
  mv s4, a3
  la ra, spec_ret_d0
  ret
  .word 0
.balign 16
spec_ret_d0:
  la ra, spec_ret_d1
  ret
  .word 0
.balign 16
spec_ret_d1:
  la ra, spec_ret_d2
  ret
  .word 0
.balign 16
spec_ret_d2:
  la ra, spec_ret_d3
  ret
  .word 0
.balign 16
spec_ret_d3:
  la ra, spec_ret_d4
  ret
  .word 0
.balign 16
spec_ret_d4:
  la ra, spec_ret_d5
  ret
  .word 0
.balign 16
spec_ret_d5:
  la ra, spec_ret_d6
  ret
  .word 0
.balign 16
spec_ret_d6:
  la ra, spec_ret_d7
  ret
  .word 0
.balign 16
spec_ret_d7:
  la ra, spec_ret_d8
  ret
  .word 0
.balign 16
spec_ret_d8:
  la ra, spec_ret_d9
  ret
  .word 0
.balign 16
spec_ret_d9:
  la ra, spec_ret_d10
  ret
  .word 0
.balign 16
spec_ret_d10:
  la ra, spec_ret_d11
  ret
  .word 0
.balign 16
spec_ret_d11:
  la ra, spec_ret_d12
  ret
  .word 0
.balign 16
spec_ret_d12:
  la ra, spec_ret_d13
  ret
  .word 0
.balign 16
spec_ret_d13:
  la ra, spec_ret_d14
  ret
  .word 0
.balign 16
spec_ret_d14:
  la ra, spec_ret_d15
  ret
  .word 0
.balign 16
spec_ret_d15:
  la ra, spec_ret_d16
  ret
  .word 0
.balign 16
spec_ret_d16:
  la ra, spec_ret_d17
  ret
  .word 0
.balign 16
spec_ret_d17:
  la ra, spec_ret_d18
  ret
  .word 0
.balign 16
spec_ret_d18:
  la ra, spec_ret_d19
  ret
  .word 0
.balign 16
spec_ret_d19:
  la ra, spec_ret_d20
  ret
  .word 0
.balign 16
spec_ret_d20:
  la ra, spec_ret_d21
  ret
  .word 0
.balign 16
spec_ret_d21:
  la ra, spec_ret_d22
  ret
  .word 0
.balign 16
spec_ret_d22:
  la ra, spec_ret_d23
  ret
  .word 0
.balign 16
spec_ret_d23:
  la ra, spec_ret_d24
  ret
  .word 0
.balign 16
spec_ret_d24:
  la ra, spec_ret_d25
  ret
  .word 0
.balign 16
spec_ret_d25:
  la ra, spec_ret_d26
  ret
  .word 0
.balign 16
spec_ret_d26:
  la ra, spec_ret_d27
  ret
  .word 0
.balign 16
spec_ret_d27:
  la ra, spec_ret_d28
  ret
  .word 0
.balign 16
spec_ret_d28:
  la ra, spec_ret_d29
  ret
  .word 0
.balign 16
spec_ret_d29:
  la ra, spec_ret_d30
  ret
  .word 0
.balign 16
spec_ret_d30:
  la ra, spec_ret_d31
  ret
  .word 0
.balign 16
spec_ret_d31:
  la ra, spec_ret_d32
  ret
  .word 0
.balign 16
spec_ret_d32:
  la ra, spec_ret_d33
  ret
  .word 0
.balign 16
spec_ret_d33:
  la ra, spec_ret_d34
  ret
  .word 0
.balign 16
spec_ret_d34:
  la ra, spec_ret_d35
  ret
  .word 0
.balign 16
spec_ret_d35:
  la ra, spec_ret_d36
  ret
  .word 0
.balign 16
spec_ret_d36:
  la ra, spec_ret_d37
  ret
  .word 0
.balign 16
spec_ret_d37:
  la ra, spec_ret_d38
  ret
  .word 0
.balign 16
spec_ret_d38:
  la ra, spec_ret_d39
  ret
  .word 0
.balign 16
spec_ret_d39:
  li t3, 1
  mv t4, s1
  div t4, t4, t3
  div t4, t4, t3
  div t4, t4, t3
  div t4, t4, t3
  div t4, t4, t3
  div t4, t4, t3
  div t4, t4, t3
  div t4, t4, t3
  la t1, spec_ret_A
  la t2, spec_ret_B
  sub t2, t2, t1
  mul t2, t2, t4
  add ra, t1, t2
  mv t6, ra
  ret
spec_ret_FT:
  ld t5, 0(s2)
  j spec_ret_out
.balign 64
spec_ret_A:
  ld t5, 0(s3)
  j spec_ret_out
.balign 64
spec_ret_B:
  nop
  j spec_ret_out
.balign 64
spec_ret_out:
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
.globl spec_jr
.balign 64
spec_jr:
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
  mv s2, a1
  mv s3, a2
  mv s4, a3
  la ra, spec_jr_d0
  ret
  .word 0
.balign 16
spec_jr_d0:
  la ra, spec_jr_d1
  ret
  .word 0
.balign 16
spec_jr_d1:
  la ra, spec_jr_d2
  ret
  .word 0
.balign 16
spec_jr_d2:
  la ra, spec_jr_d3
  ret
  .word 0
.balign 16
spec_jr_d3:
  la ra, spec_jr_d4
  ret
  .word 0
.balign 16
spec_jr_d4:
  la ra, spec_jr_d5
  ret
  .word 0
.balign 16
spec_jr_d5:
  la ra, spec_jr_d6
  ret
  .word 0
.balign 16
spec_jr_d6:
  la ra, spec_jr_d7
  ret
  .word 0
.balign 16
spec_jr_d7:
  la ra, spec_jr_d8
  ret
  .word 0
.balign 16
spec_jr_d8:
  la ra, spec_jr_d9
  ret
  .word 0
.balign 16
spec_jr_d9:
  la ra, spec_jr_d10
  ret
  .word 0
.balign 16
spec_jr_d10:
  la ra, spec_jr_d11
  ret
  .word 0
.balign 16
spec_jr_d11:
  la ra, spec_jr_d12
  ret
  .word 0
.balign 16
spec_jr_d12:
  la ra, spec_jr_d13
  ret
  .word 0
.balign 16
spec_jr_d13:
  la ra, spec_jr_d14
  ret
  .word 0
.balign 16
spec_jr_d14:
  la ra, spec_jr_d15
  ret
  .word 0
.balign 16
spec_jr_d15:
  la ra, spec_jr_d16
  ret
  .word 0
.balign 16
spec_jr_d16:
  la ra, spec_jr_d17
  ret
  .word 0
.balign 16
spec_jr_d17:
  la ra, spec_jr_d18
  ret
  .word 0
.balign 16
spec_jr_d18:
  la ra, spec_jr_d19
  ret
  .word 0
.balign 16
spec_jr_d19:
  la ra, spec_jr_d20
  ret
  .word 0
.balign 16
spec_jr_d20:
  la ra, spec_jr_d21
  ret
  .word 0
.balign 16
spec_jr_d21:
  la ra, spec_jr_d22
  ret
  .word 0
.balign 16
spec_jr_d22:
  la ra, spec_jr_d23
  ret
  .word 0
.balign 16
spec_jr_d23:
  la ra, spec_jr_d24
  ret
  .word 0
.balign 16
spec_jr_d24:
  la ra, spec_jr_d25
  ret
  .word 0
.balign 16
spec_jr_d25:
  la ra, spec_jr_d26
  ret
  .word 0
.balign 16
spec_jr_d26:
  la ra, spec_jr_d27
  ret
  .word 0
.balign 16
spec_jr_d27:
  la ra, spec_jr_d28
  ret
  .word 0
.balign 16
spec_jr_d28:
  la ra, spec_jr_d29
  ret
  .word 0
.balign 16
spec_jr_d29:
  la ra, spec_jr_d30
  ret
  .word 0
.balign 16
spec_jr_d30:
  la ra, spec_jr_d31
  ret
  .word 0
.balign 16
spec_jr_d31:
  la ra, spec_jr_d32
  ret
  .word 0
.balign 16
spec_jr_d32:
  la ra, spec_jr_d33
  ret
  .word 0
.balign 16
spec_jr_d33:
  la ra, spec_jr_d34
  ret
  .word 0
.balign 16
spec_jr_d34:
  la ra, spec_jr_d35
  ret
  .word 0
.balign 16
spec_jr_d35:
  la ra, spec_jr_d36
  ret
  .word 0
.balign 16
spec_jr_d36:
  la ra, spec_jr_d37
  ret
  .word 0
.balign 16
spec_jr_d37:
  la ra, spec_jr_d38
  ret
  .word 0
.balign 16
spec_jr_d38:
  la ra, spec_jr_d39
  ret
  .word 0
.balign 16
spec_jr_d39:
  li t3, 1
  mv t4, s1
  div t4, t4, t3
  div t4, t4, t3
  div t4, t4, t3
  div t4, t4, t3
  div t4, t4, t3
  div t4, t4, t3
  div t4, t4, t3
  div t4, t4, t3
  la t1, spec_jr_A
  la t2, spec_jr_B
  sub t2, t2, t1
  mul t2, t2, t4
  add ra, t1, t2
  mv t6, ra
  jr t6
spec_jr_FT:
  ld t5, 0(s2)
  j spec_jr_out
.balign 64
spec_jr_A:
  ld t5, 0(s3)
  j spec_jr_out
.balign 64
spec_jr_B:
  nop
  j spec_jr_out
.balign 64
spec_jr_out:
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
.globl spec_vw
.balign 64
spec_vw:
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
  mv s2, a1
  mv s3, a2
  mv s4, a3
  la ra, spec_vw_d0
  ret
  .word 0
.balign 16
spec_vw_d0:
  la ra, spec_vw_d1
  ret
  .word 0
.balign 16
spec_vw_d1:
  la ra, spec_vw_d2
  ret
  .word 0
.balign 16
spec_vw_d2:
  la ra, spec_vw_d3
  ret
  .word 0
.balign 16
spec_vw_d3:
  la ra, spec_vw_d4
  ret
  .word 0
.balign 16
spec_vw_d4:
  la ra, spec_vw_d5
  ret
  .word 0
.balign 16
spec_vw_d5:
  la ra, spec_vw_d6
  ret
  .word 0
.balign 16
spec_vw_d6:
  la ra, spec_vw_d7
  ret
  .word 0
.balign 16
spec_vw_d7:
  la ra, spec_vw_d8
  ret
  .word 0
.balign 16
spec_vw_d8:
  la ra, spec_vw_d9
  ret
  .word 0
.balign 16
spec_vw_d9:
  la ra, spec_vw_d10
  ret
  .word 0
.balign 16
spec_vw_d10:
  la ra, spec_vw_d11
  ret
  .word 0
.balign 16
spec_vw_d11:
  la ra, spec_vw_d12
  ret
  .word 0
.balign 16
spec_vw_d12:
  la ra, spec_vw_d13
  ret
  .word 0
.balign 16
spec_vw_d13:
  la ra, spec_vw_d14
  ret
  .word 0
.balign 16
spec_vw_d14:
  la ra, spec_vw_d15
  ret
  .word 0
.balign 16
spec_vw_d15:
  la ra, spec_vw_d16
  ret
  .word 0
.balign 16
spec_vw_d16:
  la ra, spec_vw_d17
  ret
  .word 0
.balign 16
spec_vw_d17:
  la ra, spec_vw_d18
  ret
  .word 0
.balign 16
spec_vw_d18:
  la ra, spec_vw_d19
  ret
  .word 0
.balign 16
spec_vw_d19:
  la ra, spec_vw_d20
  ret
  .word 0
.balign 16
spec_vw_d20:
  la ra, spec_vw_d21
  ret
  .word 0
.balign 16
spec_vw_d21:
  la ra, spec_vw_d22
  ret
  .word 0
.balign 16
spec_vw_d22:
  la ra, spec_vw_d23
  ret
  .word 0
.balign 16
spec_vw_d23:
  la ra, spec_vw_d24
  ret
  .word 0
.balign 16
spec_vw_d24:
  la ra, spec_vw_d25
  ret
  .word 0
.balign 16
spec_vw_d25:
  la ra, spec_vw_d26
  ret
  .word 0
.balign 16
spec_vw_d26:
  la ra, spec_vw_d27
  ret
  .word 0
.balign 16
spec_vw_d27:
  la ra, spec_vw_d28
  ret
  .word 0
.balign 16
spec_vw_d28:
  la ra, spec_vw_d29
  ret
  .word 0
.balign 16
spec_vw_d29:
  la ra, spec_vw_d30
  ret
  .word 0
.balign 16
spec_vw_d30:
  la ra, spec_vw_d31
  ret
  .word 0
.balign 16
spec_vw_d31:
  la ra, spec_vw_d32
  ret
  .word 0
.balign 16
spec_vw_d32:
  la ra, spec_vw_d33
  ret
  .word 0
.balign 16
spec_vw_d33:
  la ra, spec_vw_d34
  ret
  .word 0
.balign 16
spec_vw_d34:
  la ra, spec_vw_d35
  ret
  .word 0
.balign 16
spec_vw_d35:
  la ra, spec_vw_d36
  ret
  .word 0
.balign 16
spec_vw_d36:
  la ra, spec_vw_d37
  ret
  .word 0
.balign 16
spec_vw_d37:
  la ra, spec_vw_d38
  ret
  .word 0
.balign 16
spec_vw_d38:
  la ra, spec_vw_d39
  ret
  .word 0
.balign 16
spec_vw_d39:
  jal ra, spec_vw_c
spec_vw_W:
  ld t5, 0(s4)
  j spec_vw_out
.balign 64
spec_vw_c:
  li t3, 1
  mv t4, s1
  div t4, t4, t3
  div t4, t4, t3
  div t4, t4, t3
  div t4, t4, t3
  div t4, t4, t3
  div t4, t4, t3
  div t4, t4, t3
  div t4, t4, t3
  la t1, spec_vw_A
  la t2, spec_vw_B
  sub t2, t2, t1
  mul t2, t2, t4
  add ra, t1, t2
  mv t6, ra
  ret
spec_vw_FT:
  ld t5, 0(s2)
  j spec_vw_out
.balign 64
spec_vw_A:
  ld t5, 0(s3)
  j spec_vw_out
.balign 64
spec_vw_B:
  nop
  j spec_vw_out
.balign 64
spec_vw_out:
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
