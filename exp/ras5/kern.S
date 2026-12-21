.option norvc
.option norelax
.text
.balign 64
lo0_12_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_12_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo0_12_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_12_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo0_12_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_12_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo0_12_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_12_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo0_12_4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_12_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo0_12_5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_12_6
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo0_12_6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_12_7
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo0_12_7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_12_8
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo0_12_8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_12_9
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo0_12_9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_12_10
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo0_12_10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_12_11
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo0_12_11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_12_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_lo0_12_s0
.balign 64
run_lo0_12_s0:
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
  jal ra, lo0_12_0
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
.globl run_lo0_12_s1
.balign 64
run_lo0_12_s1:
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
  jal ra, lo0_12_1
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
.globl run_lo0_12_s2
.balign 64
run_lo0_12_s2:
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
  jal ra, lo0_12_2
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
.globl run_lo0_12_s3
.balign 64
run_lo0_12_s3:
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
  jal ra, lo0_12_3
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
.globl run_lo0_12_s4
.balign 64
run_lo0_12_s4:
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
  jal ra, lo0_12_4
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
.globl run_lo0_12_s5
.balign 64
run_lo0_12_s5:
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
  jal ra, lo0_12_5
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
.globl run_lo0_12_s6
.balign 64
run_lo0_12_s6:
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
  jal ra, lo0_12_6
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
.globl run_lo0_12_s7
.balign 64
run_lo0_12_s7:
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
  jal ra, lo0_12_7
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
.globl run_lo0_12_s8
.balign 64
run_lo0_12_s8:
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
  jal ra, lo0_12_8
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
.globl run_lo0_12_s9
.balign 64
run_lo0_12_s9:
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
  jal ra, lo0_12_9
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
.globl run_lo0_12_s10
.balign 64
run_lo0_12_s10:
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
  jal ra, lo0_12_10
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
.globl run_lo0_12_s11
.balign 64
run_lo0_12_s11:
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
  jal ra, lo0_12_11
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
lo4_12_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  jal ra, lo4_12_1
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo4_12_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  jal ra, lo4_12_2
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo4_12_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  jal ra, lo4_12_3
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo4_12_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  jal ra, lo4_12_4
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo4_12_4:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  jal ra, lo4_12_5
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo4_12_5:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  jal ra, lo4_12_6
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo4_12_6:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  jal ra, lo4_12_7
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo4_12_7:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  jal ra, lo4_12_8
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo4_12_8:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  jal ra, lo4_12_9
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo4_12_9:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  jal ra, lo4_12_10
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo4_12_10:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  jal ra, lo4_12_11
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo4_12_11:
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  jal ra, lo4_12_0
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_lo4_12_s0
.balign 64
run_lo4_12_s0:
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
  jal ra, lo4_12_0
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
.globl run_lo4_12_s1
.balign 64
run_lo4_12_s1:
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
  jal ra, lo4_12_1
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
.globl run_lo4_12_s2
.balign 64
run_lo4_12_s2:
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
  jal ra, lo4_12_2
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
.globl run_lo4_12_s3
.balign 64
run_lo4_12_s3:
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
  jal ra, lo4_12_3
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
.globl run_lo4_12_s4
.balign 64
run_lo4_12_s4:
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
  jal ra, lo4_12_4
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
.globl run_lo4_12_s5
.balign 64
run_lo4_12_s5:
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
  jal ra, lo4_12_5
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
.globl run_lo4_12_s6
.balign 64
run_lo4_12_s6:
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
  jal ra, lo4_12_6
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
.globl run_lo4_12_s7
.balign 64
run_lo4_12_s7:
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
  jal ra, lo4_12_7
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
.globl run_lo4_12_s8
.balign 64
run_lo4_12_s8:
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
  jal ra, lo4_12_8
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
.globl run_lo4_12_s9
.balign 64
run_lo4_12_s9:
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
  jal ra, lo4_12_9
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
.globl run_lo4_12_s10
.balign 64
run_lo4_12_s10:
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
  jal ra, lo4_12_10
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
.globl run_lo4_12_s11
.balign 64
run_lo4_12_s11:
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
  jal ra, lo4_12_11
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
lo8_12_0:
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
  jal ra, lo8_12_1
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
lo8_12_1:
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
  jal ra, lo8_12_2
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
lo8_12_2:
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
  jal ra, lo8_12_3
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
lo8_12_3:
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
  jal ra, lo8_12_4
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
lo8_12_4:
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
  jal ra, lo8_12_5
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
lo8_12_5:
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
  jal ra, lo8_12_6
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
lo8_12_6:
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
  jal ra, lo8_12_7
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
lo8_12_7:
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
  jal ra, lo8_12_8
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
lo8_12_8:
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
  jal ra, lo8_12_9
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
lo8_12_9:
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
  jal ra, lo8_12_10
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
lo8_12_10:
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
  jal ra, lo8_12_11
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
lo8_12_11:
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
  jal ra, lo8_12_0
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
.globl run_lo8_12_s0
.balign 64
run_lo8_12_s0:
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
  jal ra, lo8_12_0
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
.globl run_lo8_12_s1
.balign 64
run_lo8_12_s1:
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
  jal ra, lo8_12_1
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
.globl run_lo8_12_s2
.balign 64
run_lo8_12_s2:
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
  jal ra, lo8_12_2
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
.globl run_lo8_12_s3
.balign 64
run_lo8_12_s3:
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
  jal ra, lo8_12_3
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
.globl run_lo8_12_s4
.balign 64
run_lo8_12_s4:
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
  jal ra, lo8_12_4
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
.globl run_lo8_12_s5
.balign 64
run_lo8_12_s5:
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
  jal ra, lo8_12_5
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
.globl run_lo8_12_s6
.balign 64
run_lo8_12_s6:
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
  jal ra, lo8_12_6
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
.globl run_lo8_12_s7
.balign 64
run_lo8_12_s7:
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
  jal ra, lo8_12_7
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
.globl run_lo8_12_s8
.balign 64
run_lo8_12_s8:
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
  jal ra, lo8_12_8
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
.globl run_lo8_12_s9
.balign 64
run_lo8_12_s9:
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
  jal ra, lo8_12_9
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
.globl run_lo8_12_s10
.balign 64
run_lo8_12_s10:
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
  jal ra, lo8_12_10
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
.globl run_lo8_12_s11
.balign 64
run_lo8_12_s11:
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
  jal ra, lo8_12_11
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
lo16_12_0:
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
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, lo16_12_1
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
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
lo16_12_1:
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
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, lo16_12_2
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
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
lo16_12_2:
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
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, lo16_12_3
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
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
lo16_12_3:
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
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, lo16_12_4
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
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
lo16_12_4:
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
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, lo16_12_5
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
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
lo16_12_5:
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
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, lo16_12_6
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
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
lo16_12_6:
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
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, lo16_12_7
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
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
lo16_12_7:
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
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, lo16_12_8
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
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
lo16_12_8:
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
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, lo16_12_9
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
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
lo16_12_9:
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
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, lo16_12_10
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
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
lo16_12_10:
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
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, lo16_12_11
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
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
lo16_12_11:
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
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, lo16_12_0
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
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
.globl run_lo16_12_s0
.balign 64
run_lo16_12_s0:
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
  jal ra, lo16_12_0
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
.globl run_lo16_12_s1
.balign 64
run_lo16_12_s1:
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
  jal ra, lo16_12_1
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
.globl run_lo16_12_s2
.balign 64
run_lo16_12_s2:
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
  jal ra, lo16_12_2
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
.globl run_lo16_12_s3
.balign 64
run_lo16_12_s3:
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
  jal ra, lo16_12_3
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
.globl run_lo16_12_s4
.balign 64
run_lo16_12_s4:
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
  jal ra, lo16_12_4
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
.globl run_lo16_12_s5
.balign 64
run_lo16_12_s5:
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
  jal ra, lo16_12_5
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
.globl run_lo16_12_s6
.balign 64
run_lo16_12_s6:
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
  jal ra, lo16_12_6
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
.globl run_lo16_12_s7
.balign 64
run_lo16_12_s7:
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
  jal ra, lo16_12_7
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
.globl run_lo16_12_s8
.balign 64
run_lo16_12_s8:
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
  jal ra, lo16_12_8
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
.globl run_lo16_12_s9
.balign 64
run_lo16_12_s9:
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
  jal ra, lo16_12_9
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
.globl run_lo16_12_s10
.balign 64
run_lo16_12_s10:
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
  jal ra, lo16_12_10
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
.globl run_lo16_12_s11
.balign 64
run_lo16_12_s11:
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
  jal ra, lo16_12_11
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
lo0_8_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_8_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo0_8_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_8_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo0_8_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_8_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo0_8_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_8_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo0_8_4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_8_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo0_8_5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_8_6
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo0_8_6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_8_7
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 64
lo0_8_7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, lo0_8_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_lo0_8_s0
.balign 64
run_lo0_8_s0:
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
  jal ra, lo0_8_0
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
.globl run_lo0_8_s1
.balign 64
run_lo0_8_s1:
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
  jal ra, lo0_8_1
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
.globl run_lo0_8_s2
.balign 64
run_lo0_8_s2:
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
  jal ra, lo0_8_2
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
.globl run_lo0_8_s3
.balign 64
run_lo0_8_s3:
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
  jal ra, lo0_8_3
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
.globl run_lo0_8_s4
.balign 64
run_lo0_8_s4:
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
  jal ra, lo0_8_4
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
.globl run_lo0_8_s5
.balign 64
run_lo0_8_s5:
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
  jal ra, lo0_8_5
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
.globl run_lo0_8_s6
.balign 64
run_lo0_8_s6:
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
  jal ra, lo0_8_6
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
.globl run_lo0_8_s7
.balign 64
run_lo0_8_s7:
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
  jal ra, lo0_8_7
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
lo8_8_0:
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
  jal ra, lo8_8_1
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
lo8_8_1:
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
  jal ra, lo8_8_2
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
lo8_8_2:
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
  jal ra, lo8_8_3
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
lo8_8_3:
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
  jal ra, lo8_8_4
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
lo8_8_4:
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
  jal ra, lo8_8_5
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
lo8_8_5:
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
  jal ra, lo8_8_6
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
lo8_8_6:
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
  jal ra, lo8_8_7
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
lo8_8_7:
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
  jal ra, lo8_8_0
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
.globl run_lo8_8_s0
.balign 64
run_lo8_8_s0:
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
  jal ra, lo8_8_0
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
.globl run_lo8_8_s1
.balign 64
run_lo8_8_s1:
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
  jal ra, lo8_8_1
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
.globl run_lo8_8_s2
.balign 64
run_lo8_8_s2:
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
  jal ra, lo8_8_2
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
.globl run_lo8_8_s3
.balign 64
run_lo8_8_s3:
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
  jal ra, lo8_8_3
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
.globl run_lo8_8_s4
.balign 64
run_lo8_8_s4:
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
  jal ra, lo8_8_4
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
.globl run_lo8_8_s5
.balign 64
run_lo8_8_s5:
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
  jal ra, lo8_8_5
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
.globl run_lo8_8_s6
.balign 64
run_lo8_8_s6:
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
  jal ra, lo8_8_6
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
.globl run_lo8_8_s7
.balign 64
run_lo8_8_s7:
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
  jal ra, lo8_8_7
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
rp0_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, rp0_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_rp0
.balign 64
run_rp0:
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
  jal ra, rp0_0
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
rp2_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  jal ra, rp2_0
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_rp2
.balign 64
run_rp2:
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
  jal ra, rp2_0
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
rp4_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  nop
  nop
  nop
  nop
  jal ra, rp4_0
  nop
  nop
  nop
  nop
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl run_rp4
.balign 64
run_rp4:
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
  jal ra, rp4_0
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
rp8_0:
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
  jal ra, rp8_0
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
.globl run_rp8
.balign 64
run_rp8:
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
  jal ra, rp8_0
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
rp16_0:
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
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jal ra, rp16_0
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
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
.globl run_rp16
.balign 64
run_rp16:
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
  jal ra, rp16_0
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
.globl spec_pop
.balign 64
spec_pop:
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
  mv s5, a4
  mv s6, a5
  la ra, spec_pop_d0
  ret
  .word 0
.balign 16
spec_pop_d0:
  la ra, spec_pop_d1
  ret
  .word 0
.balign 16
spec_pop_d1:
  la ra, spec_pop_d2
  ret
  .word 0
.balign 16
spec_pop_d2:
  la ra, spec_pop_d3
  ret
  .word 0
.balign 16
spec_pop_d3:
  la ra, spec_pop_d4
  ret
  .word 0
.balign 16
spec_pop_d4:
  la ra, spec_pop_d5
  ret
  .word 0
.balign 16
spec_pop_d5:
  la ra, spec_pop_d6
  ret
  .word 0
.balign 16
spec_pop_d6:
  la ra, spec_pop_d7
  ret
  .word 0
.balign 16
spec_pop_d7:
  la ra, spec_pop_d8
  ret
  .word 0
.balign 16
spec_pop_d8:
  la ra, spec_pop_d9
  ret
  .word 0
.balign 16
spec_pop_d9:
  la ra, spec_pop_d10
  ret
  .word 0
.balign 16
spec_pop_d10:
  la ra, spec_pop_d11
  ret
  .word 0
.balign 16
spec_pop_d11:
  la ra, spec_pop_d12
  ret
  .word 0
.balign 16
spec_pop_d12:
  la ra, spec_pop_d13
  ret
  .word 0
.balign 16
spec_pop_d13:
  la ra, spec_pop_d14
  ret
  .word 0
.balign 16
spec_pop_d14:
  la ra, spec_pop_d15
  ret
  .word 0
.balign 16
spec_pop_d15:
  la ra, spec_pop_d16
  ret
  .word 0
.balign 16
spec_pop_d16:
  la ra, spec_pop_d17
  ret
  .word 0
.balign 16
spec_pop_d17:
  la ra, spec_pop_d18
  ret
  .word 0
.balign 16
spec_pop_d18:
  la ra, spec_pop_d19
  ret
  .word 0
.balign 16
spec_pop_d19:
  la ra, spec_pop_d20
  ret
  .word 0
.balign 16
spec_pop_d20:
  la ra, spec_pop_d21
  ret
  .word 0
.balign 16
spec_pop_d21:
  la ra, spec_pop_d22
  ret
  .word 0
.balign 16
spec_pop_d22:
  la ra, spec_pop_d23
  ret
  .word 0
.balign 16
spec_pop_d23:
  la ra, spec_pop_d24
  ret
  .word 0
.balign 16
spec_pop_d24:
  la ra, spec_pop_d25
  ret
  .word 0
.balign 16
spec_pop_d25:
  la ra, spec_pop_d26
  ret
  .word 0
.balign 16
spec_pop_d26:
  la ra, spec_pop_d27
  ret
  .word 0
.balign 16
spec_pop_d27:
  la ra, spec_pop_d28
  ret
  .word 0
.balign 16
spec_pop_d28:
  la ra, spec_pop_d29
  ret
  .word 0
.balign 16
spec_pop_d29:
  la ra, spec_pop_d30
  ret
  .word 0
.balign 16
spec_pop_d30:
  la ra, spec_pop_d31
  ret
  .word 0
.balign 16
spec_pop_d31:
  la ra, spec_pop_d32
  ret
  .word 0
.balign 16
spec_pop_d32:
  la ra, spec_pop_d33
  ret
  .word 0
.balign 16
spec_pop_d33:
  la ra, spec_pop_d34
  ret
  .word 0
.balign 16
spec_pop_d34:
  la ra, spec_pop_d35
  ret
  .word 0
.balign 16
spec_pop_d35:
  la ra, spec_pop_d36
  ret
  .word 0
.balign 16
spec_pop_d36:
  la ra, spec_pop_d37
  ret
  .word 0
.balign 16
spec_pop_d37:
  la ra, spec_pop_d38
  ret
  .word 0
.balign 16
spec_pop_d38:
  la ra, spec_pop_d39
  ret
  .word 0
.balign 16
spec_pop_d39:
  li s9, 0
  mv s8, s6
  mv s10, s6
  jal ra, spec_pop_Yf
spec_pop_Ypt:
  ld t5, 0(s8)
  bnez s9, spec_pop_out
  li s9, 1
  mv s8, s4
  mv s10, s5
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
  la t1, spec_pop_A
  la t2, spec_pop_B
  sub t2, t2, t1
  mul t2, t2, t4
  add ra, t1, t2
  ret
spec_pop_FT:
  ld t5, 0(s2)
  j spec_pop_out
.balign 64
spec_pop_A:
  ld t5, 0(s3)
  j spec_pop_out
.balign 64
spec_pop_B:
  nop
  j spec_pop_out
.balign 64
spec_pop_Yf:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, spec_pop_Xf
spec_pop_Xpt:
  ld t5, 0(s10)
  bnez s9, spec_pop_out
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
spec_pop_Xf:
  ret
.balign 64
spec_pop_out:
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
