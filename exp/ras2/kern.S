.option norvc
.option norelax
.text
.balign 32
ST_desc_ret_2_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_2_c2
ST_desc_ret_2_S1:
  bnez s3, ST_desc_ret_2_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_2_F1:
  la ra, ST_desc_ret_2_D0
  ret
.balign 32
ST_desc_ret_2_c2:
  ret
.globl ST_desc_ret_2
.balign 64
ST_desc_ret_2:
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
ST_desc_ret_2_loop:
  li s3, 0
  jal ra, ST_desc_ret_2_c1
ST_desc_ret_2_D0:
  bnez s3, ST_desc_ret_2_after
  li s3, 1
  la ra, ST_desc_ret_2_S1
  ret
ST_desc_ret_2_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_2_loop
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
.balign 32
ST_desc_j_2_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_2_c2
ST_desc_j_2_S1:
  bnez s3, ST_desc_j_2_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_2_F1:
  la ra, ST_desc_j_2_D0
  j ST_desc_j_2_D0
.balign 32
ST_desc_j_2_c2:
  ret
.globl ST_desc_j_2
.balign 64
ST_desc_j_2:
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
ST_desc_j_2_loop:
  li s3, 0
  jal ra, ST_desc_j_2_c1
ST_desc_j_2_D0:
  bnez s3, ST_desc_j_2_after
  li s3, 1
  la ra, ST_desc_j_2_S1
  j ST_desc_j_2_S1
ST_desc_j_2_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_2_loop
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
.balign 32
ST_desc_ret_3_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_3_c2
ST_desc_ret_3_S1:
  bnez s3, ST_desc_ret_3_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_3_F1:
  la ra, ST_desc_ret_3_D0
  ret
.balign 32
ST_desc_ret_3_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_3_c3
ST_desc_ret_3_S2:
  bnez s3, ST_desc_ret_3_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_3_F2:
  la ra, ST_desc_ret_3_S1
  ret
.balign 32
ST_desc_ret_3_c3:
  ret
.globl ST_desc_ret_3
.balign 64
ST_desc_ret_3:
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
ST_desc_ret_3_loop:
  li s3, 0
  jal ra, ST_desc_ret_3_c1
ST_desc_ret_3_D0:
  bnez s3, ST_desc_ret_3_after
  li s3, 1
  la ra, ST_desc_ret_3_S2
  ret
ST_desc_ret_3_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_3_loop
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
.balign 32
ST_desc_j_3_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_3_c2
ST_desc_j_3_S1:
  bnez s3, ST_desc_j_3_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_3_F1:
  la ra, ST_desc_j_3_D0
  j ST_desc_j_3_D0
.balign 32
ST_desc_j_3_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_3_c3
ST_desc_j_3_S2:
  bnez s3, ST_desc_j_3_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_3_F2:
  la ra, ST_desc_j_3_S1
  j ST_desc_j_3_S1
.balign 32
ST_desc_j_3_c3:
  ret
.globl ST_desc_j_3
.balign 64
ST_desc_j_3:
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
ST_desc_j_3_loop:
  li s3, 0
  jal ra, ST_desc_j_3_c1
ST_desc_j_3_D0:
  bnez s3, ST_desc_j_3_after
  li s3, 1
  la ra, ST_desc_j_3_S2
  j ST_desc_j_3_S2
ST_desc_j_3_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_3_loop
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
.balign 32
ST_desc_ret_4_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_4_c2
ST_desc_ret_4_S1:
  bnez s3, ST_desc_ret_4_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_4_F1:
  la ra, ST_desc_ret_4_D0
  ret
.balign 32
ST_desc_ret_4_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_4_c3
ST_desc_ret_4_S2:
  bnez s3, ST_desc_ret_4_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_4_F2:
  la ra, ST_desc_ret_4_S1
  ret
.balign 32
ST_desc_ret_4_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_4_c4
ST_desc_ret_4_S3:
  bnez s3, ST_desc_ret_4_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_4_F3:
  la ra, ST_desc_ret_4_S2
  ret
.balign 32
ST_desc_ret_4_c4:
  ret
.globl ST_desc_ret_4
.balign 64
ST_desc_ret_4:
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
ST_desc_ret_4_loop:
  li s3, 0
  jal ra, ST_desc_ret_4_c1
ST_desc_ret_4_D0:
  bnez s3, ST_desc_ret_4_after
  li s3, 1
  la ra, ST_desc_ret_4_S3
  ret
ST_desc_ret_4_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_4_loop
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
.balign 32
ST_desc_j_4_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_4_c2
ST_desc_j_4_S1:
  bnez s3, ST_desc_j_4_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_4_F1:
  la ra, ST_desc_j_4_D0
  j ST_desc_j_4_D0
.balign 32
ST_desc_j_4_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_4_c3
ST_desc_j_4_S2:
  bnez s3, ST_desc_j_4_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_4_F2:
  la ra, ST_desc_j_4_S1
  j ST_desc_j_4_S1
.balign 32
ST_desc_j_4_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_4_c4
ST_desc_j_4_S3:
  bnez s3, ST_desc_j_4_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_4_F3:
  la ra, ST_desc_j_4_S2
  j ST_desc_j_4_S2
.balign 32
ST_desc_j_4_c4:
  ret
.globl ST_desc_j_4
.balign 64
ST_desc_j_4:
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
ST_desc_j_4_loop:
  li s3, 0
  jal ra, ST_desc_j_4_c1
ST_desc_j_4_D0:
  bnez s3, ST_desc_j_4_after
  li s3, 1
  la ra, ST_desc_j_4_S3
  j ST_desc_j_4_S3
ST_desc_j_4_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_4_loop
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
.balign 32
ST_desc_ret_5_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_5_c2
ST_desc_ret_5_S1:
  bnez s3, ST_desc_ret_5_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_5_F1:
  la ra, ST_desc_ret_5_D0
  ret
.balign 32
ST_desc_ret_5_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_5_c3
ST_desc_ret_5_S2:
  bnez s3, ST_desc_ret_5_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_5_F2:
  la ra, ST_desc_ret_5_S1
  ret
.balign 32
ST_desc_ret_5_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_5_c4
ST_desc_ret_5_S3:
  bnez s3, ST_desc_ret_5_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_5_F3:
  la ra, ST_desc_ret_5_S2
  ret
.balign 32
ST_desc_ret_5_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_5_c5
ST_desc_ret_5_S4:
  bnez s3, ST_desc_ret_5_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_5_F4:
  la ra, ST_desc_ret_5_S3
  ret
.balign 32
ST_desc_ret_5_c5:
  ret
.globl ST_desc_ret_5
.balign 64
ST_desc_ret_5:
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
ST_desc_ret_5_loop:
  li s3, 0
  jal ra, ST_desc_ret_5_c1
ST_desc_ret_5_D0:
  bnez s3, ST_desc_ret_5_after
  li s3, 1
  la ra, ST_desc_ret_5_S4
  ret
ST_desc_ret_5_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_5_loop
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
.balign 32
ST_desc_j_5_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_5_c2
ST_desc_j_5_S1:
  bnez s3, ST_desc_j_5_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_5_F1:
  la ra, ST_desc_j_5_D0
  j ST_desc_j_5_D0
.balign 32
ST_desc_j_5_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_5_c3
ST_desc_j_5_S2:
  bnez s3, ST_desc_j_5_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_5_F2:
  la ra, ST_desc_j_5_S1
  j ST_desc_j_5_S1
.balign 32
ST_desc_j_5_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_5_c4
ST_desc_j_5_S3:
  bnez s3, ST_desc_j_5_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_5_F3:
  la ra, ST_desc_j_5_S2
  j ST_desc_j_5_S2
.balign 32
ST_desc_j_5_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_5_c5
ST_desc_j_5_S4:
  bnez s3, ST_desc_j_5_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_5_F4:
  la ra, ST_desc_j_5_S3
  j ST_desc_j_5_S3
.balign 32
ST_desc_j_5_c5:
  ret
.globl ST_desc_j_5
.balign 64
ST_desc_j_5:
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
ST_desc_j_5_loop:
  li s3, 0
  jal ra, ST_desc_j_5_c1
ST_desc_j_5_D0:
  bnez s3, ST_desc_j_5_after
  li s3, 1
  la ra, ST_desc_j_5_S4
  j ST_desc_j_5_S4
ST_desc_j_5_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_5_loop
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
.balign 32
ST_desc_ret_6_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_6_c2
ST_desc_ret_6_S1:
  bnez s3, ST_desc_ret_6_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_6_F1:
  la ra, ST_desc_ret_6_D0
  ret
.balign 32
ST_desc_ret_6_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_6_c3
ST_desc_ret_6_S2:
  bnez s3, ST_desc_ret_6_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_6_F2:
  la ra, ST_desc_ret_6_S1
  ret
.balign 32
ST_desc_ret_6_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_6_c4
ST_desc_ret_6_S3:
  bnez s3, ST_desc_ret_6_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_6_F3:
  la ra, ST_desc_ret_6_S2
  ret
.balign 32
ST_desc_ret_6_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_6_c5
ST_desc_ret_6_S4:
  bnez s3, ST_desc_ret_6_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_6_F4:
  la ra, ST_desc_ret_6_S3
  ret
.balign 32
ST_desc_ret_6_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_6_c6
ST_desc_ret_6_S5:
  bnez s3, ST_desc_ret_6_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_6_F5:
  la ra, ST_desc_ret_6_S4
  ret
.balign 32
ST_desc_ret_6_c6:
  ret
.globl ST_desc_ret_6
.balign 64
ST_desc_ret_6:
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
ST_desc_ret_6_loop:
  li s3, 0
  jal ra, ST_desc_ret_6_c1
ST_desc_ret_6_D0:
  bnez s3, ST_desc_ret_6_after
  li s3, 1
  la ra, ST_desc_ret_6_S5
  ret
ST_desc_ret_6_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_6_loop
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
.balign 32
ST_desc_j_6_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_6_c2
ST_desc_j_6_S1:
  bnez s3, ST_desc_j_6_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_6_F1:
  la ra, ST_desc_j_6_D0
  j ST_desc_j_6_D0
.balign 32
ST_desc_j_6_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_6_c3
ST_desc_j_6_S2:
  bnez s3, ST_desc_j_6_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_6_F2:
  la ra, ST_desc_j_6_S1
  j ST_desc_j_6_S1
.balign 32
ST_desc_j_6_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_6_c4
ST_desc_j_6_S3:
  bnez s3, ST_desc_j_6_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_6_F3:
  la ra, ST_desc_j_6_S2
  j ST_desc_j_6_S2
.balign 32
ST_desc_j_6_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_6_c5
ST_desc_j_6_S4:
  bnez s3, ST_desc_j_6_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_6_F4:
  la ra, ST_desc_j_6_S3
  j ST_desc_j_6_S3
.balign 32
ST_desc_j_6_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_6_c6
ST_desc_j_6_S5:
  bnez s3, ST_desc_j_6_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_6_F5:
  la ra, ST_desc_j_6_S4
  j ST_desc_j_6_S4
.balign 32
ST_desc_j_6_c6:
  ret
.globl ST_desc_j_6
.balign 64
ST_desc_j_6:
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
ST_desc_j_6_loop:
  li s3, 0
  jal ra, ST_desc_j_6_c1
ST_desc_j_6_D0:
  bnez s3, ST_desc_j_6_after
  li s3, 1
  la ra, ST_desc_j_6_S5
  j ST_desc_j_6_S5
ST_desc_j_6_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_6_loop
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
.balign 32
ST_desc_ret_7_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_7_c2
ST_desc_ret_7_S1:
  bnez s3, ST_desc_ret_7_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_7_F1:
  la ra, ST_desc_ret_7_D0
  ret
.balign 32
ST_desc_ret_7_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_7_c3
ST_desc_ret_7_S2:
  bnez s3, ST_desc_ret_7_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_7_F2:
  la ra, ST_desc_ret_7_S1
  ret
.balign 32
ST_desc_ret_7_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_7_c4
ST_desc_ret_7_S3:
  bnez s3, ST_desc_ret_7_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_7_F3:
  la ra, ST_desc_ret_7_S2
  ret
.balign 32
ST_desc_ret_7_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_7_c5
ST_desc_ret_7_S4:
  bnez s3, ST_desc_ret_7_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_7_F4:
  la ra, ST_desc_ret_7_S3
  ret
.balign 32
ST_desc_ret_7_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_7_c6
ST_desc_ret_7_S5:
  bnez s3, ST_desc_ret_7_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_7_F5:
  la ra, ST_desc_ret_7_S4
  ret
.balign 32
ST_desc_ret_7_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_7_c7
ST_desc_ret_7_S6:
  bnez s3, ST_desc_ret_7_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_7_F6:
  la ra, ST_desc_ret_7_S5
  ret
.balign 32
ST_desc_ret_7_c7:
  ret
.globl ST_desc_ret_7
.balign 64
ST_desc_ret_7:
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
ST_desc_ret_7_loop:
  li s3, 0
  jal ra, ST_desc_ret_7_c1
ST_desc_ret_7_D0:
  bnez s3, ST_desc_ret_7_after
  li s3, 1
  la ra, ST_desc_ret_7_S6
  ret
ST_desc_ret_7_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_7_loop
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
.balign 32
ST_desc_j_7_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_7_c2
ST_desc_j_7_S1:
  bnez s3, ST_desc_j_7_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_7_F1:
  la ra, ST_desc_j_7_D0
  j ST_desc_j_7_D0
.balign 32
ST_desc_j_7_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_7_c3
ST_desc_j_7_S2:
  bnez s3, ST_desc_j_7_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_7_F2:
  la ra, ST_desc_j_7_S1
  j ST_desc_j_7_S1
.balign 32
ST_desc_j_7_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_7_c4
ST_desc_j_7_S3:
  bnez s3, ST_desc_j_7_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_7_F3:
  la ra, ST_desc_j_7_S2
  j ST_desc_j_7_S2
.balign 32
ST_desc_j_7_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_7_c5
ST_desc_j_7_S4:
  bnez s3, ST_desc_j_7_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_7_F4:
  la ra, ST_desc_j_7_S3
  j ST_desc_j_7_S3
.balign 32
ST_desc_j_7_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_7_c6
ST_desc_j_7_S5:
  bnez s3, ST_desc_j_7_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_7_F5:
  la ra, ST_desc_j_7_S4
  j ST_desc_j_7_S4
.balign 32
ST_desc_j_7_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_7_c7
ST_desc_j_7_S6:
  bnez s3, ST_desc_j_7_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_7_F6:
  la ra, ST_desc_j_7_S5
  j ST_desc_j_7_S5
.balign 32
ST_desc_j_7_c7:
  ret
.globl ST_desc_j_7
.balign 64
ST_desc_j_7:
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
ST_desc_j_7_loop:
  li s3, 0
  jal ra, ST_desc_j_7_c1
ST_desc_j_7_D0:
  bnez s3, ST_desc_j_7_after
  li s3, 1
  la ra, ST_desc_j_7_S6
  j ST_desc_j_7_S6
ST_desc_j_7_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_7_loop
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
.balign 32
ST_desc_ret_8_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_8_c2
ST_desc_ret_8_S1:
  bnez s3, ST_desc_ret_8_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_8_F1:
  la ra, ST_desc_ret_8_D0
  ret
.balign 32
ST_desc_ret_8_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_8_c3
ST_desc_ret_8_S2:
  bnez s3, ST_desc_ret_8_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_8_F2:
  la ra, ST_desc_ret_8_S1
  ret
.balign 32
ST_desc_ret_8_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_8_c4
ST_desc_ret_8_S3:
  bnez s3, ST_desc_ret_8_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_8_F3:
  la ra, ST_desc_ret_8_S2
  ret
.balign 32
ST_desc_ret_8_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_8_c5
ST_desc_ret_8_S4:
  bnez s3, ST_desc_ret_8_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_8_F4:
  la ra, ST_desc_ret_8_S3
  ret
.balign 32
ST_desc_ret_8_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_8_c6
ST_desc_ret_8_S5:
  bnez s3, ST_desc_ret_8_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_8_F5:
  la ra, ST_desc_ret_8_S4
  ret
.balign 32
ST_desc_ret_8_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_8_c7
ST_desc_ret_8_S6:
  bnez s3, ST_desc_ret_8_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_8_F6:
  la ra, ST_desc_ret_8_S5
  ret
.balign 32
ST_desc_ret_8_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_8_c8
ST_desc_ret_8_S7:
  bnez s3, ST_desc_ret_8_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_8_F7:
  la ra, ST_desc_ret_8_S6
  ret
.balign 32
ST_desc_ret_8_c8:
  ret
.globl ST_desc_ret_8
.balign 64
ST_desc_ret_8:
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
ST_desc_ret_8_loop:
  li s3, 0
  jal ra, ST_desc_ret_8_c1
ST_desc_ret_8_D0:
  bnez s3, ST_desc_ret_8_after
  li s3, 1
  la ra, ST_desc_ret_8_S7
  ret
ST_desc_ret_8_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_8_loop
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
.balign 32
ST_desc_j_8_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_8_c2
ST_desc_j_8_S1:
  bnez s3, ST_desc_j_8_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_8_F1:
  la ra, ST_desc_j_8_D0
  j ST_desc_j_8_D0
.balign 32
ST_desc_j_8_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_8_c3
ST_desc_j_8_S2:
  bnez s3, ST_desc_j_8_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_8_F2:
  la ra, ST_desc_j_8_S1
  j ST_desc_j_8_S1
.balign 32
ST_desc_j_8_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_8_c4
ST_desc_j_8_S3:
  bnez s3, ST_desc_j_8_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_8_F3:
  la ra, ST_desc_j_8_S2
  j ST_desc_j_8_S2
.balign 32
ST_desc_j_8_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_8_c5
ST_desc_j_8_S4:
  bnez s3, ST_desc_j_8_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_8_F4:
  la ra, ST_desc_j_8_S3
  j ST_desc_j_8_S3
.balign 32
ST_desc_j_8_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_8_c6
ST_desc_j_8_S5:
  bnez s3, ST_desc_j_8_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_8_F5:
  la ra, ST_desc_j_8_S4
  j ST_desc_j_8_S4
.balign 32
ST_desc_j_8_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_8_c7
ST_desc_j_8_S6:
  bnez s3, ST_desc_j_8_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_8_F6:
  la ra, ST_desc_j_8_S5
  j ST_desc_j_8_S5
.balign 32
ST_desc_j_8_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_8_c8
ST_desc_j_8_S7:
  bnez s3, ST_desc_j_8_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_8_F7:
  la ra, ST_desc_j_8_S6
  j ST_desc_j_8_S6
.balign 32
ST_desc_j_8_c8:
  ret
.globl ST_desc_j_8
.balign 64
ST_desc_j_8:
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
ST_desc_j_8_loop:
  li s3, 0
  jal ra, ST_desc_j_8_c1
ST_desc_j_8_D0:
  bnez s3, ST_desc_j_8_after
  li s3, 1
  la ra, ST_desc_j_8_S7
  j ST_desc_j_8_S7
ST_desc_j_8_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_8_loop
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
.balign 32
ST_desc_ret_9_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_9_c2
ST_desc_ret_9_S1:
  bnez s3, ST_desc_ret_9_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_9_F1:
  la ra, ST_desc_ret_9_D0
  ret
.balign 32
ST_desc_ret_9_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_9_c3
ST_desc_ret_9_S2:
  bnez s3, ST_desc_ret_9_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_9_F2:
  la ra, ST_desc_ret_9_S1
  ret
.balign 32
ST_desc_ret_9_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_9_c4
ST_desc_ret_9_S3:
  bnez s3, ST_desc_ret_9_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_9_F3:
  la ra, ST_desc_ret_9_S2
  ret
.balign 32
ST_desc_ret_9_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_9_c5
ST_desc_ret_9_S4:
  bnez s3, ST_desc_ret_9_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_9_F4:
  la ra, ST_desc_ret_9_S3
  ret
.balign 32
ST_desc_ret_9_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_9_c6
ST_desc_ret_9_S5:
  bnez s3, ST_desc_ret_9_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_9_F5:
  la ra, ST_desc_ret_9_S4
  ret
.balign 32
ST_desc_ret_9_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_9_c7
ST_desc_ret_9_S6:
  bnez s3, ST_desc_ret_9_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_9_F6:
  la ra, ST_desc_ret_9_S5
  ret
.balign 32
ST_desc_ret_9_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_9_c8
ST_desc_ret_9_S7:
  bnez s3, ST_desc_ret_9_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_9_F7:
  la ra, ST_desc_ret_9_S6
  ret
.balign 32
ST_desc_ret_9_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_9_c9
ST_desc_ret_9_S8:
  bnez s3, ST_desc_ret_9_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_9_F8:
  la ra, ST_desc_ret_9_S7
  ret
.balign 32
ST_desc_ret_9_c9:
  ret
.globl ST_desc_ret_9
.balign 64
ST_desc_ret_9:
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
ST_desc_ret_9_loop:
  li s3, 0
  jal ra, ST_desc_ret_9_c1
ST_desc_ret_9_D0:
  bnez s3, ST_desc_ret_9_after
  li s3, 1
  la ra, ST_desc_ret_9_S8
  ret
ST_desc_ret_9_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_9_loop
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
.balign 32
ST_desc_j_9_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_9_c2
ST_desc_j_9_S1:
  bnez s3, ST_desc_j_9_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_9_F1:
  la ra, ST_desc_j_9_D0
  j ST_desc_j_9_D0
.balign 32
ST_desc_j_9_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_9_c3
ST_desc_j_9_S2:
  bnez s3, ST_desc_j_9_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_9_F2:
  la ra, ST_desc_j_9_S1
  j ST_desc_j_9_S1
.balign 32
ST_desc_j_9_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_9_c4
ST_desc_j_9_S3:
  bnez s3, ST_desc_j_9_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_9_F3:
  la ra, ST_desc_j_9_S2
  j ST_desc_j_9_S2
.balign 32
ST_desc_j_9_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_9_c5
ST_desc_j_9_S4:
  bnez s3, ST_desc_j_9_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_9_F4:
  la ra, ST_desc_j_9_S3
  j ST_desc_j_9_S3
.balign 32
ST_desc_j_9_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_9_c6
ST_desc_j_9_S5:
  bnez s3, ST_desc_j_9_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_9_F5:
  la ra, ST_desc_j_9_S4
  j ST_desc_j_9_S4
.balign 32
ST_desc_j_9_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_9_c7
ST_desc_j_9_S6:
  bnez s3, ST_desc_j_9_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_9_F6:
  la ra, ST_desc_j_9_S5
  j ST_desc_j_9_S5
.balign 32
ST_desc_j_9_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_9_c8
ST_desc_j_9_S7:
  bnez s3, ST_desc_j_9_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_9_F7:
  la ra, ST_desc_j_9_S6
  j ST_desc_j_9_S6
.balign 32
ST_desc_j_9_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_9_c9
ST_desc_j_9_S8:
  bnez s3, ST_desc_j_9_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_9_F8:
  la ra, ST_desc_j_9_S7
  j ST_desc_j_9_S7
.balign 32
ST_desc_j_9_c9:
  ret
.globl ST_desc_j_9
.balign 64
ST_desc_j_9:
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
ST_desc_j_9_loop:
  li s3, 0
  jal ra, ST_desc_j_9_c1
ST_desc_j_9_D0:
  bnez s3, ST_desc_j_9_after
  li s3, 1
  la ra, ST_desc_j_9_S8
  j ST_desc_j_9_S8
ST_desc_j_9_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_9_loop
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
.balign 32
ST_desc_ret_10_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_10_c2
ST_desc_ret_10_S1:
  bnez s3, ST_desc_ret_10_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_10_F1:
  la ra, ST_desc_ret_10_D0
  ret
.balign 32
ST_desc_ret_10_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_10_c3
ST_desc_ret_10_S2:
  bnez s3, ST_desc_ret_10_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_10_F2:
  la ra, ST_desc_ret_10_S1
  ret
.balign 32
ST_desc_ret_10_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_10_c4
ST_desc_ret_10_S3:
  bnez s3, ST_desc_ret_10_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_10_F3:
  la ra, ST_desc_ret_10_S2
  ret
.balign 32
ST_desc_ret_10_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_10_c5
ST_desc_ret_10_S4:
  bnez s3, ST_desc_ret_10_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_10_F4:
  la ra, ST_desc_ret_10_S3
  ret
.balign 32
ST_desc_ret_10_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_10_c6
ST_desc_ret_10_S5:
  bnez s3, ST_desc_ret_10_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_10_F5:
  la ra, ST_desc_ret_10_S4
  ret
.balign 32
ST_desc_ret_10_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_10_c7
ST_desc_ret_10_S6:
  bnez s3, ST_desc_ret_10_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_10_F6:
  la ra, ST_desc_ret_10_S5
  ret
.balign 32
ST_desc_ret_10_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_10_c8
ST_desc_ret_10_S7:
  bnez s3, ST_desc_ret_10_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_10_F7:
  la ra, ST_desc_ret_10_S6
  ret
.balign 32
ST_desc_ret_10_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_10_c9
ST_desc_ret_10_S8:
  bnez s3, ST_desc_ret_10_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_10_F8:
  la ra, ST_desc_ret_10_S7
  ret
.balign 32
ST_desc_ret_10_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_10_c10
ST_desc_ret_10_S9:
  bnez s3, ST_desc_ret_10_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_10_F9:
  la ra, ST_desc_ret_10_S8
  ret
.balign 32
ST_desc_ret_10_c10:
  ret
.globl ST_desc_ret_10
.balign 64
ST_desc_ret_10:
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
ST_desc_ret_10_loop:
  li s3, 0
  jal ra, ST_desc_ret_10_c1
ST_desc_ret_10_D0:
  bnez s3, ST_desc_ret_10_after
  li s3, 1
  la ra, ST_desc_ret_10_S9
  ret
ST_desc_ret_10_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_10_loop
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
.balign 32
ST_desc_j_10_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_10_c2
ST_desc_j_10_S1:
  bnez s3, ST_desc_j_10_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_10_F1:
  la ra, ST_desc_j_10_D0
  j ST_desc_j_10_D0
.balign 32
ST_desc_j_10_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_10_c3
ST_desc_j_10_S2:
  bnez s3, ST_desc_j_10_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_10_F2:
  la ra, ST_desc_j_10_S1
  j ST_desc_j_10_S1
.balign 32
ST_desc_j_10_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_10_c4
ST_desc_j_10_S3:
  bnez s3, ST_desc_j_10_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_10_F3:
  la ra, ST_desc_j_10_S2
  j ST_desc_j_10_S2
.balign 32
ST_desc_j_10_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_10_c5
ST_desc_j_10_S4:
  bnez s3, ST_desc_j_10_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_10_F4:
  la ra, ST_desc_j_10_S3
  j ST_desc_j_10_S3
.balign 32
ST_desc_j_10_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_10_c6
ST_desc_j_10_S5:
  bnez s3, ST_desc_j_10_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_10_F5:
  la ra, ST_desc_j_10_S4
  j ST_desc_j_10_S4
.balign 32
ST_desc_j_10_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_10_c7
ST_desc_j_10_S6:
  bnez s3, ST_desc_j_10_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_10_F6:
  la ra, ST_desc_j_10_S5
  j ST_desc_j_10_S5
.balign 32
ST_desc_j_10_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_10_c8
ST_desc_j_10_S7:
  bnez s3, ST_desc_j_10_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_10_F7:
  la ra, ST_desc_j_10_S6
  j ST_desc_j_10_S6
.balign 32
ST_desc_j_10_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_10_c9
ST_desc_j_10_S8:
  bnez s3, ST_desc_j_10_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_10_F8:
  la ra, ST_desc_j_10_S7
  j ST_desc_j_10_S7
.balign 32
ST_desc_j_10_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_10_c10
ST_desc_j_10_S9:
  bnez s3, ST_desc_j_10_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_10_F9:
  la ra, ST_desc_j_10_S8
  j ST_desc_j_10_S8
.balign 32
ST_desc_j_10_c10:
  ret
.globl ST_desc_j_10
.balign 64
ST_desc_j_10:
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
ST_desc_j_10_loop:
  li s3, 0
  jal ra, ST_desc_j_10_c1
ST_desc_j_10_D0:
  bnez s3, ST_desc_j_10_after
  li s3, 1
  la ra, ST_desc_j_10_S9
  j ST_desc_j_10_S9
ST_desc_j_10_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_10_loop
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
.balign 32
ST_desc_ret_11_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_11_c2
ST_desc_ret_11_S1:
  bnez s3, ST_desc_ret_11_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_11_F1:
  la ra, ST_desc_ret_11_D0
  ret
.balign 32
ST_desc_ret_11_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_11_c3
ST_desc_ret_11_S2:
  bnez s3, ST_desc_ret_11_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_11_F2:
  la ra, ST_desc_ret_11_S1
  ret
.balign 32
ST_desc_ret_11_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_11_c4
ST_desc_ret_11_S3:
  bnez s3, ST_desc_ret_11_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_11_F3:
  la ra, ST_desc_ret_11_S2
  ret
.balign 32
ST_desc_ret_11_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_11_c5
ST_desc_ret_11_S4:
  bnez s3, ST_desc_ret_11_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_11_F4:
  la ra, ST_desc_ret_11_S3
  ret
.balign 32
ST_desc_ret_11_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_11_c6
ST_desc_ret_11_S5:
  bnez s3, ST_desc_ret_11_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_11_F5:
  la ra, ST_desc_ret_11_S4
  ret
.balign 32
ST_desc_ret_11_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_11_c7
ST_desc_ret_11_S6:
  bnez s3, ST_desc_ret_11_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_11_F6:
  la ra, ST_desc_ret_11_S5
  ret
.balign 32
ST_desc_ret_11_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_11_c8
ST_desc_ret_11_S7:
  bnez s3, ST_desc_ret_11_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_11_F7:
  la ra, ST_desc_ret_11_S6
  ret
.balign 32
ST_desc_ret_11_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_11_c9
ST_desc_ret_11_S8:
  bnez s3, ST_desc_ret_11_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_11_F8:
  la ra, ST_desc_ret_11_S7
  ret
.balign 32
ST_desc_ret_11_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_11_c10
ST_desc_ret_11_S9:
  bnez s3, ST_desc_ret_11_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_11_F9:
  la ra, ST_desc_ret_11_S8
  ret
.balign 32
ST_desc_ret_11_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_11_c11
ST_desc_ret_11_S10:
  bnez s3, ST_desc_ret_11_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_11_F10:
  la ra, ST_desc_ret_11_S9
  ret
.balign 32
ST_desc_ret_11_c11:
  ret
.globl ST_desc_ret_11
.balign 64
ST_desc_ret_11:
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
ST_desc_ret_11_loop:
  li s3, 0
  jal ra, ST_desc_ret_11_c1
ST_desc_ret_11_D0:
  bnez s3, ST_desc_ret_11_after
  li s3, 1
  la ra, ST_desc_ret_11_S10
  ret
ST_desc_ret_11_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_11_loop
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
.balign 32
ST_desc_j_11_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_11_c2
ST_desc_j_11_S1:
  bnez s3, ST_desc_j_11_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_11_F1:
  la ra, ST_desc_j_11_D0
  j ST_desc_j_11_D0
.balign 32
ST_desc_j_11_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_11_c3
ST_desc_j_11_S2:
  bnez s3, ST_desc_j_11_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_11_F2:
  la ra, ST_desc_j_11_S1
  j ST_desc_j_11_S1
.balign 32
ST_desc_j_11_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_11_c4
ST_desc_j_11_S3:
  bnez s3, ST_desc_j_11_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_11_F3:
  la ra, ST_desc_j_11_S2
  j ST_desc_j_11_S2
.balign 32
ST_desc_j_11_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_11_c5
ST_desc_j_11_S4:
  bnez s3, ST_desc_j_11_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_11_F4:
  la ra, ST_desc_j_11_S3
  j ST_desc_j_11_S3
.balign 32
ST_desc_j_11_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_11_c6
ST_desc_j_11_S5:
  bnez s3, ST_desc_j_11_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_11_F5:
  la ra, ST_desc_j_11_S4
  j ST_desc_j_11_S4
.balign 32
ST_desc_j_11_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_11_c7
ST_desc_j_11_S6:
  bnez s3, ST_desc_j_11_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_11_F6:
  la ra, ST_desc_j_11_S5
  j ST_desc_j_11_S5
.balign 32
ST_desc_j_11_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_11_c8
ST_desc_j_11_S7:
  bnez s3, ST_desc_j_11_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_11_F7:
  la ra, ST_desc_j_11_S6
  j ST_desc_j_11_S6
.balign 32
ST_desc_j_11_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_11_c9
ST_desc_j_11_S8:
  bnez s3, ST_desc_j_11_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_11_F8:
  la ra, ST_desc_j_11_S7
  j ST_desc_j_11_S7
.balign 32
ST_desc_j_11_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_11_c10
ST_desc_j_11_S9:
  bnez s3, ST_desc_j_11_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_11_F9:
  la ra, ST_desc_j_11_S8
  j ST_desc_j_11_S8
.balign 32
ST_desc_j_11_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_11_c11
ST_desc_j_11_S10:
  bnez s3, ST_desc_j_11_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_11_F10:
  la ra, ST_desc_j_11_S9
  j ST_desc_j_11_S9
.balign 32
ST_desc_j_11_c11:
  ret
.globl ST_desc_j_11
.balign 64
ST_desc_j_11:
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
ST_desc_j_11_loop:
  li s3, 0
  jal ra, ST_desc_j_11_c1
ST_desc_j_11_D0:
  bnez s3, ST_desc_j_11_after
  li s3, 1
  la ra, ST_desc_j_11_S10
  j ST_desc_j_11_S10
ST_desc_j_11_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_11_loop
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
.balign 32
ST_desc_ret_12_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_12_c2
ST_desc_ret_12_S1:
  bnez s3, ST_desc_ret_12_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_12_F1:
  la ra, ST_desc_ret_12_D0
  ret
.balign 32
ST_desc_ret_12_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_12_c3
ST_desc_ret_12_S2:
  bnez s3, ST_desc_ret_12_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_12_F2:
  la ra, ST_desc_ret_12_S1
  ret
.balign 32
ST_desc_ret_12_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_12_c4
ST_desc_ret_12_S3:
  bnez s3, ST_desc_ret_12_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_12_F3:
  la ra, ST_desc_ret_12_S2
  ret
.balign 32
ST_desc_ret_12_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_12_c5
ST_desc_ret_12_S4:
  bnez s3, ST_desc_ret_12_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_12_F4:
  la ra, ST_desc_ret_12_S3
  ret
.balign 32
ST_desc_ret_12_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_12_c6
ST_desc_ret_12_S5:
  bnez s3, ST_desc_ret_12_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_12_F5:
  la ra, ST_desc_ret_12_S4
  ret
.balign 32
ST_desc_ret_12_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_12_c7
ST_desc_ret_12_S6:
  bnez s3, ST_desc_ret_12_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_12_F6:
  la ra, ST_desc_ret_12_S5
  ret
.balign 32
ST_desc_ret_12_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_12_c8
ST_desc_ret_12_S7:
  bnez s3, ST_desc_ret_12_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_12_F7:
  la ra, ST_desc_ret_12_S6
  ret
.balign 32
ST_desc_ret_12_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_12_c9
ST_desc_ret_12_S8:
  bnez s3, ST_desc_ret_12_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_12_F8:
  la ra, ST_desc_ret_12_S7
  ret
.balign 32
ST_desc_ret_12_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_12_c10
ST_desc_ret_12_S9:
  bnez s3, ST_desc_ret_12_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_12_F9:
  la ra, ST_desc_ret_12_S8
  ret
.balign 32
ST_desc_ret_12_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_12_c11
ST_desc_ret_12_S10:
  bnez s3, ST_desc_ret_12_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_12_F10:
  la ra, ST_desc_ret_12_S9
  ret
.balign 32
ST_desc_ret_12_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_12_c12
ST_desc_ret_12_S11:
  bnez s3, ST_desc_ret_12_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_12_F11:
  la ra, ST_desc_ret_12_S10
  ret
.balign 32
ST_desc_ret_12_c12:
  ret
.globl ST_desc_ret_12
.balign 64
ST_desc_ret_12:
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
ST_desc_ret_12_loop:
  li s3, 0
  jal ra, ST_desc_ret_12_c1
ST_desc_ret_12_D0:
  bnez s3, ST_desc_ret_12_after
  li s3, 1
  la ra, ST_desc_ret_12_S11
  ret
ST_desc_ret_12_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_12_loop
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
.balign 32
ST_desc_j_12_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_12_c2
ST_desc_j_12_S1:
  bnez s3, ST_desc_j_12_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_12_F1:
  la ra, ST_desc_j_12_D0
  j ST_desc_j_12_D0
.balign 32
ST_desc_j_12_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_12_c3
ST_desc_j_12_S2:
  bnez s3, ST_desc_j_12_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_12_F2:
  la ra, ST_desc_j_12_S1
  j ST_desc_j_12_S1
.balign 32
ST_desc_j_12_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_12_c4
ST_desc_j_12_S3:
  bnez s3, ST_desc_j_12_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_12_F3:
  la ra, ST_desc_j_12_S2
  j ST_desc_j_12_S2
.balign 32
ST_desc_j_12_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_12_c5
ST_desc_j_12_S4:
  bnez s3, ST_desc_j_12_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_12_F4:
  la ra, ST_desc_j_12_S3
  j ST_desc_j_12_S3
.balign 32
ST_desc_j_12_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_12_c6
ST_desc_j_12_S5:
  bnez s3, ST_desc_j_12_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_12_F5:
  la ra, ST_desc_j_12_S4
  j ST_desc_j_12_S4
.balign 32
ST_desc_j_12_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_12_c7
ST_desc_j_12_S6:
  bnez s3, ST_desc_j_12_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_12_F6:
  la ra, ST_desc_j_12_S5
  j ST_desc_j_12_S5
.balign 32
ST_desc_j_12_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_12_c8
ST_desc_j_12_S7:
  bnez s3, ST_desc_j_12_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_12_F7:
  la ra, ST_desc_j_12_S6
  j ST_desc_j_12_S6
.balign 32
ST_desc_j_12_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_12_c9
ST_desc_j_12_S8:
  bnez s3, ST_desc_j_12_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_12_F8:
  la ra, ST_desc_j_12_S7
  j ST_desc_j_12_S7
.balign 32
ST_desc_j_12_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_12_c10
ST_desc_j_12_S9:
  bnez s3, ST_desc_j_12_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_12_F9:
  la ra, ST_desc_j_12_S8
  j ST_desc_j_12_S8
.balign 32
ST_desc_j_12_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_12_c11
ST_desc_j_12_S10:
  bnez s3, ST_desc_j_12_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_12_F10:
  la ra, ST_desc_j_12_S9
  j ST_desc_j_12_S9
.balign 32
ST_desc_j_12_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_12_c12
ST_desc_j_12_S11:
  bnez s3, ST_desc_j_12_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_12_F11:
  la ra, ST_desc_j_12_S10
  j ST_desc_j_12_S10
.balign 32
ST_desc_j_12_c12:
  ret
.globl ST_desc_j_12
.balign 64
ST_desc_j_12:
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
ST_desc_j_12_loop:
  li s3, 0
  jal ra, ST_desc_j_12_c1
ST_desc_j_12_D0:
  bnez s3, ST_desc_j_12_after
  li s3, 1
  la ra, ST_desc_j_12_S11
  j ST_desc_j_12_S11
ST_desc_j_12_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_12_loop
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
.balign 32
ST_desc_ret_13_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_13_c2
ST_desc_ret_13_S1:
  bnez s3, ST_desc_ret_13_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_13_F1:
  la ra, ST_desc_ret_13_D0
  ret
.balign 32
ST_desc_ret_13_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_13_c3
ST_desc_ret_13_S2:
  bnez s3, ST_desc_ret_13_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_13_F2:
  la ra, ST_desc_ret_13_S1
  ret
.balign 32
ST_desc_ret_13_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_13_c4
ST_desc_ret_13_S3:
  bnez s3, ST_desc_ret_13_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_13_F3:
  la ra, ST_desc_ret_13_S2
  ret
.balign 32
ST_desc_ret_13_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_13_c5
ST_desc_ret_13_S4:
  bnez s3, ST_desc_ret_13_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_13_F4:
  la ra, ST_desc_ret_13_S3
  ret
.balign 32
ST_desc_ret_13_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_13_c6
ST_desc_ret_13_S5:
  bnez s3, ST_desc_ret_13_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_13_F5:
  la ra, ST_desc_ret_13_S4
  ret
.balign 32
ST_desc_ret_13_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_13_c7
ST_desc_ret_13_S6:
  bnez s3, ST_desc_ret_13_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_13_F6:
  la ra, ST_desc_ret_13_S5
  ret
.balign 32
ST_desc_ret_13_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_13_c8
ST_desc_ret_13_S7:
  bnez s3, ST_desc_ret_13_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_13_F7:
  la ra, ST_desc_ret_13_S6
  ret
.balign 32
ST_desc_ret_13_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_13_c9
ST_desc_ret_13_S8:
  bnez s3, ST_desc_ret_13_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_13_F8:
  la ra, ST_desc_ret_13_S7
  ret
.balign 32
ST_desc_ret_13_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_13_c10
ST_desc_ret_13_S9:
  bnez s3, ST_desc_ret_13_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_13_F9:
  la ra, ST_desc_ret_13_S8
  ret
.balign 32
ST_desc_ret_13_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_13_c11
ST_desc_ret_13_S10:
  bnez s3, ST_desc_ret_13_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_13_F10:
  la ra, ST_desc_ret_13_S9
  ret
.balign 32
ST_desc_ret_13_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_13_c12
ST_desc_ret_13_S11:
  bnez s3, ST_desc_ret_13_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_13_F11:
  la ra, ST_desc_ret_13_S10
  ret
.balign 32
ST_desc_ret_13_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_13_c13
ST_desc_ret_13_S12:
  bnez s3, ST_desc_ret_13_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_13_F12:
  la ra, ST_desc_ret_13_S11
  ret
.balign 32
ST_desc_ret_13_c13:
  ret
.globl ST_desc_ret_13
.balign 64
ST_desc_ret_13:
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
ST_desc_ret_13_loop:
  li s3, 0
  jal ra, ST_desc_ret_13_c1
ST_desc_ret_13_D0:
  bnez s3, ST_desc_ret_13_after
  li s3, 1
  la ra, ST_desc_ret_13_S12
  ret
ST_desc_ret_13_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_13_loop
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
.balign 32
ST_desc_j_13_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_13_c2
ST_desc_j_13_S1:
  bnez s3, ST_desc_j_13_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_13_F1:
  la ra, ST_desc_j_13_D0
  j ST_desc_j_13_D0
.balign 32
ST_desc_j_13_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_13_c3
ST_desc_j_13_S2:
  bnez s3, ST_desc_j_13_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_13_F2:
  la ra, ST_desc_j_13_S1
  j ST_desc_j_13_S1
.balign 32
ST_desc_j_13_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_13_c4
ST_desc_j_13_S3:
  bnez s3, ST_desc_j_13_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_13_F3:
  la ra, ST_desc_j_13_S2
  j ST_desc_j_13_S2
.balign 32
ST_desc_j_13_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_13_c5
ST_desc_j_13_S4:
  bnez s3, ST_desc_j_13_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_13_F4:
  la ra, ST_desc_j_13_S3
  j ST_desc_j_13_S3
.balign 32
ST_desc_j_13_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_13_c6
ST_desc_j_13_S5:
  bnez s3, ST_desc_j_13_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_13_F5:
  la ra, ST_desc_j_13_S4
  j ST_desc_j_13_S4
.balign 32
ST_desc_j_13_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_13_c7
ST_desc_j_13_S6:
  bnez s3, ST_desc_j_13_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_13_F6:
  la ra, ST_desc_j_13_S5
  j ST_desc_j_13_S5
.balign 32
ST_desc_j_13_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_13_c8
ST_desc_j_13_S7:
  bnez s3, ST_desc_j_13_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_13_F7:
  la ra, ST_desc_j_13_S6
  j ST_desc_j_13_S6
.balign 32
ST_desc_j_13_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_13_c9
ST_desc_j_13_S8:
  bnez s3, ST_desc_j_13_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_13_F8:
  la ra, ST_desc_j_13_S7
  j ST_desc_j_13_S7
.balign 32
ST_desc_j_13_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_13_c10
ST_desc_j_13_S9:
  bnez s3, ST_desc_j_13_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_13_F9:
  la ra, ST_desc_j_13_S8
  j ST_desc_j_13_S8
.balign 32
ST_desc_j_13_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_13_c11
ST_desc_j_13_S10:
  bnez s3, ST_desc_j_13_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_13_F10:
  la ra, ST_desc_j_13_S9
  j ST_desc_j_13_S9
.balign 32
ST_desc_j_13_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_13_c12
ST_desc_j_13_S11:
  bnez s3, ST_desc_j_13_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_13_F11:
  la ra, ST_desc_j_13_S10
  j ST_desc_j_13_S10
.balign 32
ST_desc_j_13_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_13_c13
ST_desc_j_13_S12:
  bnez s3, ST_desc_j_13_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_13_F12:
  la ra, ST_desc_j_13_S11
  j ST_desc_j_13_S11
.balign 32
ST_desc_j_13_c13:
  ret
.globl ST_desc_j_13
.balign 64
ST_desc_j_13:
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
ST_desc_j_13_loop:
  li s3, 0
  jal ra, ST_desc_j_13_c1
ST_desc_j_13_D0:
  bnez s3, ST_desc_j_13_after
  li s3, 1
  la ra, ST_desc_j_13_S12
  j ST_desc_j_13_S12
ST_desc_j_13_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_13_loop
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
.balign 32
ST_desc_ret_14_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_14_c2
ST_desc_ret_14_S1:
  bnez s3, ST_desc_ret_14_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_14_F1:
  la ra, ST_desc_ret_14_D0
  ret
.balign 32
ST_desc_ret_14_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_14_c3
ST_desc_ret_14_S2:
  bnez s3, ST_desc_ret_14_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_14_F2:
  la ra, ST_desc_ret_14_S1
  ret
.balign 32
ST_desc_ret_14_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_14_c4
ST_desc_ret_14_S3:
  bnez s3, ST_desc_ret_14_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_14_F3:
  la ra, ST_desc_ret_14_S2
  ret
.balign 32
ST_desc_ret_14_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_14_c5
ST_desc_ret_14_S4:
  bnez s3, ST_desc_ret_14_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_14_F4:
  la ra, ST_desc_ret_14_S3
  ret
.balign 32
ST_desc_ret_14_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_14_c6
ST_desc_ret_14_S5:
  bnez s3, ST_desc_ret_14_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_14_F5:
  la ra, ST_desc_ret_14_S4
  ret
.balign 32
ST_desc_ret_14_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_14_c7
ST_desc_ret_14_S6:
  bnez s3, ST_desc_ret_14_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_14_F6:
  la ra, ST_desc_ret_14_S5
  ret
.balign 32
ST_desc_ret_14_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_14_c8
ST_desc_ret_14_S7:
  bnez s3, ST_desc_ret_14_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_14_F7:
  la ra, ST_desc_ret_14_S6
  ret
.balign 32
ST_desc_ret_14_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_14_c9
ST_desc_ret_14_S8:
  bnez s3, ST_desc_ret_14_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_14_F8:
  la ra, ST_desc_ret_14_S7
  ret
.balign 32
ST_desc_ret_14_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_14_c10
ST_desc_ret_14_S9:
  bnez s3, ST_desc_ret_14_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_14_F9:
  la ra, ST_desc_ret_14_S8
  ret
.balign 32
ST_desc_ret_14_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_14_c11
ST_desc_ret_14_S10:
  bnez s3, ST_desc_ret_14_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_14_F10:
  la ra, ST_desc_ret_14_S9
  ret
.balign 32
ST_desc_ret_14_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_14_c12
ST_desc_ret_14_S11:
  bnez s3, ST_desc_ret_14_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_14_F11:
  la ra, ST_desc_ret_14_S10
  ret
.balign 32
ST_desc_ret_14_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_14_c13
ST_desc_ret_14_S12:
  bnez s3, ST_desc_ret_14_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_14_F12:
  la ra, ST_desc_ret_14_S11
  ret
.balign 32
ST_desc_ret_14_c13:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_14_c14
ST_desc_ret_14_S13:
  bnez s3, ST_desc_ret_14_F13
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_14_F13:
  la ra, ST_desc_ret_14_S12
  ret
.balign 32
ST_desc_ret_14_c14:
  ret
.globl ST_desc_ret_14
.balign 64
ST_desc_ret_14:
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
ST_desc_ret_14_loop:
  li s3, 0
  jal ra, ST_desc_ret_14_c1
ST_desc_ret_14_D0:
  bnez s3, ST_desc_ret_14_after
  li s3, 1
  la ra, ST_desc_ret_14_S13
  ret
ST_desc_ret_14_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_14_loop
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
.balign 32
ST_desc_j_14_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_14_c2
ST_desc_j_14_S1:
  bnez s3, ST_desc_j_14_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_14_F1:
  la ra, ST_desc_j_14_D0
  j ST_desc_j_14_D0
.balign 32
ST_desc_j_14_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_14_c3
ST_desc_j_14_S2:
  bnez s3, ST_desc_j_14_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_14_F2:
  la ra, ST_desc_j_14_S1
  j ST_desc_j_14_S1
.balign 32
ST_desc_j_14_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_14_c4
ST_desc_j_14_S3:
  bnez s3, ST_desc_j_14_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_14_F3:
  la ra, ST_desc_j_14_S2
  j ST_desc_j_14_S2
.balign 32
ST_desc_j_14_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_14_c5
ST_desc_j_14_S4:
  bnez s3, ST_desc_j_14_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_14_F4:
  la ra, ST_desc_j_14_S3
  j ST_desc_j_14_S3
.balign 32
ST_desc_j_14_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_14_c6
ST_desc_j_14_S5:
  bnez s3, ST_desc_j_14_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_14_F5:
  la ra, ST_desc_j_14_S4
  j ST_desc_j_14_S4
.balign 32
ST_desc_j_14_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_14_c7
ST_desc_j_14_S6:
  bnez s3, ST_desc_j_14_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_14_F6:
  la ra, ST_desc_j_14_S5
  j ST_desc_j_14_S5
.balign 32
ST_desc_j_14_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_14_c8
ST_desc_j_14_S7:
  bnez s3, ST_desc_j_14_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_14_F7:
  la ra, ST_desc_j_14_S6
  j ST_desc_j_14_S6
.balign 32
ST_desc_j_14_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_14_c9
ST_desc_j_14_S8:
  bnez s3, ST_desc_j_14_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_14_F8:
  la ra, ST_desc_j_14_S7
  j ST_desc_j_14_S7
.balign 32
ST_desc_j_14_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_14_c10
ST_desc_j_14_S9:
  bnez s3, ST_desc_j_14_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_14_F9:
  la ra, ST_desc_j_14_S8
  j ST_desc_j_14_S8
.balign 32
ST_desc_j_14_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_14_c11
ST_desc_j_14_S10:
  bnez s3, ST_desc_j_14_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_14_F10:
  la ra, ST_desc_j_14_S9
  j ST_desc_j_14_S9
.balign 32
ST_desc_j_14_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_14_c12
ST_desc_j_14_S11:
  bnez s3, ST_desc_j_14_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_14_F11:
  la ra, ST_desc_j_14_S10
  j ST_desc_j_14_S10
.balign 32
ST_desc_j_14_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_14_c13
ST_desc_j_14_S12:
  bnez s3, ST_desc_j_14_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_14_F12:
  la ra, ST_desc_j_14_S11
  j ST_desc_j_14_S11
.balign 32
ST_desc_j_14_c13:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_14_c14
ST_desc_j_14_S13:
  bnez s3, ST_desc_j_14_F13
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_14_F13:
  la ra, ST_desc_j_14_S12
  j ST_desc_j_14_S12
.balign 32
ST_desc_j_14_c14:
  ret
.globl ST_desc_j_14
.balign 64
ST_desc_j_14:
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
ST_desc_j_14_loop:
  li s3, 0
  jal ra, ST_desc_j_14_c1
ST_desc_j_14_D0:
  bnez s3, ST_desc_j_14_after
  li s3, 1
  la ra, ST_desc_j_14_S13
  j ST_desc_j_14_S13
ST_desc_j_14_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_14_loop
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
.balign 32
ST_desc_ret_15_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_15_c2
ST_desc_ret_15_S1:
  bnez s3, ST_desc_ret_15_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_15_F1:
  la ra, ST_desc_ret_15_D0
  ret
.balign 32
ST_desc_ret_15_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_15_c3
ST_desc_ret_15_S2:
  bnez s3, ST_desc_ret_15_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_15_F2:
  la ra, ST_desc_ret_15_S1
  ret
.balign 32
ST_desc_ret_15_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_15_c4
ST_desc_ret_15_S3:
  bnez s3, ST_desc_ret_15_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_15_F3:
  la ra, ST_desc_ret_15_S2
  ret
.balign 32
ST_desc_ret_15_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_15_c5
ST_desc_ret_15_S4:
  bnez s3, ST_desc_ret_15_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_15_F4:
  la ra, ST_desc_ret_15_S3
  ret
.balign 32
ST_desc_ret_15_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_15_c6
ST_desc_ret_15_S5:
  bnez s3, ST_desc_ret_15_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_15_F5:
  la ra, ST_desc_ret_15_S4
  ret
.balign 32
ST_desc_ret_15_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_15_c7
ST_desc_ret_15_S6:
  bnez s3, ST_desc_ret_15_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_15_F6:
  la ra, ST_desc_ret_15_S5
  ret
.balign 32
ST_desc_ret_15_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_15_c8
ST_desc_ret_15_S7:
  bnez s3, ST_desc_ret_15_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_15_F7:
  la ra, ST_desc_ret_15_S6
  ret
.balign 32
ST_desc_ret_15_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_15_c9
ST_desc_ret_15_S8:
  bnez s3, ST_desc_ret_15_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_15_F8:
  la ra, ST_desc_ret_15_S7
  ret
.balign 32
ST_desc_ret_15_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_15_c10
ST_desc_ret_15_S9:
  bnez s3, ST_desc_ret_15_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_15_F9:
  la ra, ST_desc_ret_15_S8
  ret
.balign 32
ST_desc_ret_15_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_15_c11
ST_desc_ret_15_S10:
  bnez s3, ST_desc_ret_15_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_15_F10:
  la ra, ST_desc_ret_15_S9
  ret
.balign 32
ST_desc_ret_15_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_15_c12
ST_desc_ret_15_S11:
  bnez s3, ST_desc_ret_15_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_15_F11:
  la ra, ST_desc_ret_15_S10
  ret
.balign 32
ST_desc_ret_15_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_15_c13
ST_desc_ret_15_S12:
  bnez s3, ST_desc_ret_15_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_15_F12:
  la ra, ST_desc_ret_15_S11
  ret
.balign 32
ST_desc_ret_15_c13:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_15_c14
ST_desc_ret_15_S13:
  bnez s3, ST_desc_ret_15_F13
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_15_F13:
  la ra, ST_desc_ret_15_S12
  ret
.balign 32
ST_desc_ret_15_c14:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_15_c15
ST_desc_ret_15_S14:
  bnez s3, ST_desc_ret_15_F14
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_15_F14:
  la ra, ST_desc_ret_15_S13
  ret
.balign 32
ST_desc_ret_15_c15:
  ret
.globl ST_desc_ret_15
.balign 64
ST_desc_ret_15:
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
ST_desc_ret_15_loop:
  li s3, 0
  jal ra, ST_desc_ret_15_c1
ST_desc_ret_15_D0:
  bnez s3, ST_desc_ret_15_after
  li s3, 1
  la ra, ST_desc_ret_15_S14
  ret
ST_desc_ret_15_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_15_loop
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
.balign 32
ST_desc_j_15_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_15_c2
ST_desc_j_15_S1:
  bnez s3, ST_desc_j_15_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_15_F1:
  la ra, ST_desc_j_15_D0
  j ST_desc_j_15_D0
.balign 32
ST_desc_j_15_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_15_c3
ST_desc_j_15_S2:
  bnez s3, ST_desc_j_15_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_15_F2:
  la ra, ST_desc_j_15_S1
  j ST_desc_j_15_S1
.balign 32
ST_desc_j_15_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_15_c4
ST_desc_j_15_S3:
  bnez s3, ST_desc_j_15_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_15_F3:
  la ra, ST_desc_j_15_S2
  j ST_desc_j_15_S2
.balign 32
ST_desc_j_15_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_15_c5
ST_desc_j_15_S4:
  bnez s3, ST_desc_j_15_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_15_F4:
  la ra, ST_desc_j_15_S3
  j ST_desc_j_15_S3
.balign 32
ST_desc_j_15_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_15_c6
ST_desc_j_15_S5:
  bnez s3, ST_desc_j_15_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_15_F5:
  la ra, ST_desc_j_15_S4
  j ST_desc_j_15_S4
.balign 32
ST_desc_j_15_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_15_c7
ST_desc_j_15_S6:
  bnez s3, ST_desc_j_15_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_15_F6:
  la ra, ST_desc_j_15_S5
  j ST_desc_j_15_S5
.balign 32
ST_desc_j_15_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_15_c8
ST_desc_j_15_S7:
  bnez s3, ST_desc_j_15_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_15_F7:
  la ra, ST_desc_j_15_S6
  j ST_desc_j_15_S6
.balign 32
ST_desc_j_15_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_15_c9
ST_desc_j_15_S8:
  bnez s3, ST_desc_j_15_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_15_F8:
  la ra, ST_desc_j_15_S7
  j ST_desc_j_15_S7
.balign 32
ST_desc_j_15_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_15_c10
ST_desc_j_15_S9:
  bnez s3, ST_desc_j_15_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_15_F9:
  la ra, ST_desc_j_15_S8
  j ST_desc_j_15_S8
.balign 32
ST_desc_j_15_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_15_c11
ST_desc_j_15_S10:
  bnez s3, ST_desc_j_15_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_15_F10:
  la ra, ST_desc_j_15_S9
  j ST_desc_j_15_S9
.balign 32
ST_desc_j_15_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_15_c12
ST_desc_j_15_S11:
  bnez s3, ST_desc_j_15_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_15_F11:
  la ra, ST_desc_j_15_S10
  j ST_desc_j_15_S10
.balign 32
ST_desc_j_15_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_15_c13
ST_desc_j_15_S12:
  bnez s3, ST_desc_j_15_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_15_F12:
  la ra, ST_desc_j_15_S11
  j ST_desc_j_15_S11
.balign 32
ST_desc_j_15_c13:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_15_c14
ST_desc_j_15_S13:
  bnez s3, ST_desc_j_15_F13
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_15_F13:
  la ra, ST_desc_j_15_S12
  j ST_desc_j_15_S12
.balign 32
ST_desc_j_15_c14:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_15_c15
ST_desc_j_15_S14:
  bnez s3, ST_desc_j_15_F14
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_15_F14:
  la ra, ST_desc_j_15_S13
  j ST_desc_j_15_S13
.balign 32
ST_desc_j_15_c15:
  ret
.globl ST_desc_j_15
.balign 64
ST_desc_j_15:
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
ST_desc_j_15_loop:
  li s3, 0
  jal ra, ST_desc_j_15_c1
ST_desc_j_15_D0:
  bnez s3, ST_desc_j_15_after
  li s3, 1
  la ra, ST_desc_j_15_S14
  j ST_desc_j_15_S14
ST_desc_j_15_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_15_loop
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
.balign 32
ST_desc_ret_16_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_16_c2
ST_desc_ret_16_S1:
  bnez s3, ST_desc_ret_16_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_16_F1:
  la ra, ST_desc_ret_16_D0
  ret
.balign 32
ST_desc_ret_16_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_16_c3
ST_desc_ret_16_S2:
  bnez s3, ST_desc_ret_16_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_16_F2:
  la ra, ST_desc_ret_16_S1
  ret
.balign 32
ST_desc_ret_16_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_16_c4
ST_desc_ret_16_S3:
  bnez s3, ST_desc_ret_16_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_16_F3:
  la ra, ST_desc_ret_16_S2
  ret
.balign 32
ST_desc_ret_16_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_16_c5
ST_desc_ret_16_S4:
  bnez s3, ST_desc_ret_16_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_16_F4:
  la ra, ST_desc_ret_16_S3
  ret
.balign 32
ST_desc_ret_16_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_16_c6
ST_desc_ret_16_S5:
  bnez s3, ST_desc_ret_16_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_16_F5:
  la ra, ST_desc_ret_16_S4
  ret
.balign 32
ST_desc_ret_16_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_16_c7
ST_desc_ret_16_S6:
  bnez s3, ST_desc_ret_16_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_16_F6:
  la ra, ST_desc_ret_16_S5
  ret
.balign 32
ST_desc_ret_16_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_16_c8
ST_desc_ret_16_S7:
  bnez s3, ST_desc_ret_16_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_16_F7:
  la ra, ST_desc_ret_16_S6
  ret
.balign 32
ST_desc_ret_16_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_16_c9
ST_desc_ret_16_S8:
  bnez s3, ST_desc_ret_16_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_16_F8:
  la ra, ST_desc_ret_16_S7
  ret
.balign 32
ST_desc_ret_16_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_16_c10
ST_desc_ret_16_S9:
  bnez s3, ST_desc_ret_16_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_16_F9:
  la ra, ST_desc_ret_16_S8
  ret
.balign 32
ST_desc_ret_16_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_16_c11
ST_desc_ret_16_S10:
  bnez s3, ST_desc_ret_16_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_16_F10:
  la ra, ST_desc_ret_16_S9
  ret
.balign 32
ST_desc_ret_16_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_16_c12
ST_desc_ret_16_S11:
  bnez s3, ST_desc_ret_16_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_16_F11:
  la ra, ST_desc_ret_16_S10
  ret
.balign 32
ST_desc_ret_16_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_16_c13
ST_desc_ret_16_S12:
  bnez s3, ST_desc_ret_16_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_16_F12:
  la ra, ST_desc_ret_16_S11
  ret
.balign 32
ST_desc_ret_16_c13:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_16_c14
ST_desc_ret_16_S13:
  bnez s3, ST_desc_ret_16_F13
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_16_F13:
  la ra, ST_desc_ret_16_S12
  ret
.balign 32
ST_desc_ret_16_c14:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_16_c15
ST_desc_ret_16_S14:
  bnez s3, ST_desc_ret_16_F14
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_16_F14:
  la ra, ST_desc_ret_16_S13
  ret
.balign 32
ST_desc_ret_16_c15:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_16_c16
ST_desc_ret_16_S15:
  bnez s3, ST_desc_ret_16_F15
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_16_F15:
  la ra, ST_desc_ret_16_S14
  ret
.balign 32
ST_desc_ret_16_c16:
  ret
.globl ST_desc_ret_16
.balign 64
ST_desc_ret_16:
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
ST_desc_ret_16_loop:
  li s3, 0
  jal ra, ST_desc_ret_16_c1
ST_desc_ret_16_D0:
  bnez s3, ST_desc_ret_16_after
  li s3, 1
  la ra, ST_desc_ret_16_S15
  ret
ST_desc_ret_16_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_16_loop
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
.balign 32
ST_desc_j_16_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_16_c2
ST_desc_j_16_S1:
  bnez s3, ST_desc_j_16_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_16_F1:
  la ra, ST_desc_j_16_D0
  j ST_desc_j_16_D0
.balign 32
ST_desc_j_16_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_16_c3
ST_desc_j_16_S2:
  bnez s3, ST_desc_j_16_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_16_F2:
  la ra, ST_desc_j_16_S1
  j ST_desc_j_16_S1
.balign 32
ST_desc_j_16_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_16_c4
ST_desc_j_16_S3:
  bnez s3, ST_desc_j_16_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_16_F3:
  la ra, ST_desc_j_16_S2
  j ST_desc_j_16_S2
.balign 32
ST_desc_j_16_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_16_c5
ST_desc_j_16_S4:
  bnez s3, ST_desc_j_16_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_16_F4:
  la ra, ST_desc_j_16_S3
  j ST_desc_j_16_S3
.balign 32
ST_desc_j_16_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_16_c6
ST_desc_j_16_S5:
  bnez s3, ST_desc_j_16_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_16_F5:
  la ra, ST_desc_j_16_S4
  j ST_desc_j_16_S4
.balign 32
ST_desc_j_16_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_16_c7
ST_desc_j_16_S6:
  bnez s3, ST_desc_j_16_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_16_F6:
  la ra, ST_desc_j_16_S5
  j ST_desc_j_16_S5
.balign 32
ST_desc_j_16_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_16_c8
ST_desc_j_16_S7:
  bnez s3, ST_desc_j_16_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_16_F7:
  la ra, ST_desc_j_16_S6
  j ST_desc_j_16_S6
.balign 32
ST_desc_j_16_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_16_c9
ST_desc_j_16_S8:
  bnez s3, ST_desc_j_16_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_16_F8:
  la ra, ST_desc_j_16_S7
  j ST_desc_j_16_S7
.balign 32
ST_desc_j_16_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_16_c10
ST_desc_j_16_S9:
  bnez s3, ST_desc_j_16_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_16_F9:
  la ra, ST_desc_j_16_S8
  j ST_desc_j_16_S8
.balign 32
ST_desc_j_16_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_16_c11
ST_desc_j_16_S10:
  bnez s3, ST_desc_j_16_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_16_F10:
  la ra, ST_desc_j_16_S9
  j ST_desc_j_16_S9
.balign 32
ST_desc_j_16_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_16_c12
ST_desc_j_16_S11:
  bnez s3, ST_desc_j_16_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_16_F11:
  la ra, ST_desc_j_16_S10
  j ST_desc_j_16_S10
.balign 32
ST_desc_j_16_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_16_c13
ST_desc_j_16_S12:
  bnez s3, ST_desc_j_16_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_16_F12:
  la ra, ST_desc_j_16_S11
  j ST_desc_j_16_S11
.balign 32
ST_desc_j_16_c13:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_16_c14
ST_desc_j_16_S13:
  bnez s3, ST_desc_j_16_F13
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_16_F13:
  la ra, ST_desc_j_16_S12
  j ST_desc_j_16_S12
.balign 32
ST_desc_j_16_c14:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_16_c15
ST_desc_j_16_S14:
  bnez s3, ST_desc_j_16_F14
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_16_F14:
  la ra, ST_desc_j_16_S13
  j ST_desc_j_16_S13
.balign 32
ST_desc_j_16_c15:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_16_c16
ST_desc_j_16_S15:
  bnez s3, ST_desc_j_16_F15
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_16_F15:
  la ra, ST_desc_j_16_S14
  j ST_desc_j_16_S14
.balign 32
ST_desc_j_16_c16:
  ret
.globl ST_desc_j_16
.balign 64
ST_desc_j_16:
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
ST_desc_j_16_loop:
  li s3, 0
  jal ra, ST_desc_j_16_c1
ST_desc_j_16_D0:
  bnez s3, ST_desc_j_16_after
  li s3, 1
  la ra, ST_desc_j_16_S15
  j ST_desc_j_16_S15
ST_desc_j_16_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_16_loop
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
.balign 32
ST_desc_ret_17_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_17_c2
ST_desc_ret_17_S1:
  bnez s3, ST_desc_ret_17_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_17_F1:
  la ra, ST_desc_ret_17_D0
  ret
.balign 32
ST_desc_ret_17_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_17_c3
ST_desc_ret_17_S2:
  bnez s3, ST_desc_ret_17_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_17_F2:
  la ra, ST_desc_ret_17_S1
  ret
.balign 32
ST_desc_ret_17_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_17_c4
ST_desc_ret_17_S3:
  bnez s3, ST_desc_ret_17_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_17_F3:
  la ra, ST_desc_ret_17_S2
  ret
.balign 32
ST_desc_ret_17_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_17_c5
ST_desc_ret_17_S4:
  bnez s3, ST_desc_ret_17_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_17_F4:
  la ra, ST_desc_ret_17_S3
  ret
.balign 32
ST_desc_ret_17_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_17_c6
ST_desc_ret_17_S5:
  bnez s3, ST_desc_ret_17_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_17_F5:
  la ra, ST_desc_ret_17_S4
  ret
.balign 32
ST_desc_ret_17_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_17_c7
ST_desc_ret_17_S6:
  bnez s3, ST_desc_ret_17_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_17_F6:
  la ra, ST_desc_ret_17_S5
  ret
.balign 32
ST_desc_ret_17_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_17_c8
ST_desc_ret_17_S7:
  bnez s3, ST_desc_ret_17_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_17_F7:
  la ra, ST_desc_ret_17_S6
  ret
.balign 32
ST_desc_ret_17_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_17_c9
ST_desc_ret_17_S8:
  bnez s3, ST_desc_ret_17_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_17_F8:
  la ra, ST_desc_ret_17_S7
  ret
.balign 32
ST_desc_ret_17_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_17_c10
ST_desc_ret_17_S9:
  bnez s3, ST_desc_ret_17_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_17_F9:
  la ra, ST_desc_ret_17_S8
  ret
.balign 32
ST_desc_ret_17_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_17_c11
ST_desc_ret_17_S10:
  bnez s3, ST_desc_ret_17_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_17_F10:
  la ra, ST_desc_ret_17_S9
  ret
.balign 32
ST_desc_ret_17_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_17_c12
ST_desc_ret_17_S11:
  bnez s3, ST_desc_ret_17_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_17_F11:
  la ra, ST_desc_ret_17_S10
  ret
.balign 32
ST_desc_ret_17_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_17_c13
ST_desc_ret_17_S12:
  bnez s3, ST_desc_ret_17_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_17_F12:
  la ra, ST_desc_ret_17_S11
  ret
.balign 32
ST_desc_ret_17_c13:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_17_c14
ST_desc_ret_17_S13:
  bnez s3, ST_desc_ret_17_F13
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_17_F13:
  la ra, ST_desc_ret_17_S12
  ret
.balign 32
ST_desc_ret_17_c14:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_17_c15
ST_desc_ret_17_S14:
  bnez s3, ST_desc_ret_17_F14
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_17_F14:
  la ra, ST_desc_ret_17_S13
  ret
.balign 32
ST_desc_ret_17_c15:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_17_c16
ST_desc_ret_17_S15:
  bnez s3, ST_desc_ret_17_F15
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_17_F15:
  la ra, ST_desc_ret_17_S14
  ret
.balign 32
ST_desc_ret_17_c16:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_17_c17
ST_desc_ret_17_S16:
  bnez s3, ST_desc_ret_17_F16
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_17_F16:
  la ra, ST_desc_ret_17_S15
  ret
.balign 32
ST_desc_ret_17_c17:
  ret
.globl ST_desc_ret_17
.balign 64
ST_desc_ret_17:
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
ST_desc_ret_17_loop:
  li s3, 0
  jal ra, ST_desc_ret_17_c1
ST_desc_ret_17_D0:
  bnez s3, ST_desc_ret_17_after
  li s3, 1
  la ra, ST_desc_ret_17_S16
  ret
ST_desc_ret_17_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_17_loop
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
.balign 32
ST_desc_j_17_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_17_c2
ST_desc_j_17_S1:
  bnez s3, ST_desc_j_17_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_17_F1:
  la ra, ST_desc_j_17_D0
  j ST_desc_j_17_D0
.balign 32
ST_desc_j_17_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_17_c3
ST_desc_j_17_S2:
  bnez s3, ST_desc_j_17_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_17_F2:
  la ra, ST_desc_j_17_S1
  j ST_desc_j_17_S1
.balign 32
ST_desc_j_17_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_17_c4
ST_desc_j_17_S3:
  bnez s3, ST_desc_j_17_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_17_F3:
  la ra, ST_desc_j_17_S2
  j ST_desc_j_17_S2
.balign 32
ST_desc_j_17_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_17_c5
ST_desc_j_17_S4:
  bnez s3, ST_desc_j_17_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_17_F4:
  la ra, ST_desc_j_17_S3
  j ST_desc_j_17_S3
.balign 32
ST_desc_j_17_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_17_c6
ST_desc_j_17_S5:
  bnez s3, ST_desc_j_17_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_17_F5:
  la ra, ST_desc_j_17_S4
  j ST_desc_j_17_S4
.balign 32
ST_desc_j_17_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_17_c7
ST_desc_j_17_S6:
  bnez s3, ST_desc_j_17_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_17_F6:
  la ra, ST_desc_j_17_S5
  j ST_desc_j_17_S5
.balign 32
ST_desc_j_17_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_17_c8
ST_desc_j_17_S7:
  bnez s3, ST_desc_j_17_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_17_F7:
  la ra, ST_desc_j_17_S6
  j ST_desc_j_17_S6
.balign 32
ST_desc_j_17_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_17_c9
ST_desc_j_17_S8:
  bnez s3, ST_desc_j_17_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_17_F8:
  la ra, ST_desc_j_17_S7
  j ST_desc_j_17_S7
.balign 32
ST_desc_j_17_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_17_c10
ST_desc_j_17_S9:
  bnez s3, ST_desc_j_17_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_17_F9:
  la ra, ST_desc_j_17_S8
  j ST_desc_j_17_S8
.balign 32
ST_desc_j_17_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_17_c11
ST_desc_j_17_S10:
  bnez s3, ST_desc_j_17_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_17_F10:
  la ra, ST_desc_j_17_S9
  j ST_desc_j_17_S9
.balign 32
ST_desc_j_17_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_17_c12
ST_desc_j_17_S11:
  bnez s3, ST_desc_j_17_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_17_F11:
  la ra, ST_desc_j_17_S10
  j ST_desc_j_17_S10
.balign 32
ST_desc_j_17_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_17_c13
ST_desc_j_17_S12:
  bnez s3, ST_desc_j_17_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_17_F12:
  la ra, ST_desc_j_17_S11
  j ST_desc_j_17_S11
.balign 32
ST_desc_j_17_c13:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_17_c14
ST_desc_j_17_S13:
  bnez s3, ST_desc_j_17_F13
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_17_F13:
  la ra, ST_desc_j_17_S12
  j ST_desc_j_17_S12
.balign 32
ST_desc_j_17_c14:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_17_c15
ST_desc_j_17_S14:
  bnez s3, ST_desc_j_17_F14
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_17_F14:
  la ra, ST_desc_j_17_S13
  j ST_desc_j_17_S13
.balign 32
ST_desc_j_17_c15:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_17_c16
ST_desc_j_17_S15:
  bnez s3, ST_desc_j_17_F15
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_17_F15:
  la ra, ST_desc_j_17_S14
  j ST_desc_j_17_S14
.balign 32
ST_desc_j_17_c16:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_17_c17
ST_desc_j_17_S16:
  bnez s3, ST_desc_j_17_F16
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_17_F16:
  la ra, ST_desc_j_17_S15
  j ST_desc_j_17_S15
.balign 32
ST_desc_j_17_c17:
  ret
.globl ST_desc_j_17
.balign 64
ST_desc_j_17:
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
ST_desc_j_17_loop:
  li s3, 0
  jal ra, ST_desc_j_17_c1
ST_desc_j_17_D0:
  bnez s3, ST_desc_j_17_after
  li s3, 1
  la ra, ST_desc_j_17_S16
  j ST_desc_j_17_S16
ST_desc_j_17_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_17_loop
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
.balign 32
ST_desc_ret_18_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_18_c2
ST_desc_ret_18_S1:
  bnez s3, ST_desc_ret_18_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_18_F1:
  la ra, ST_desc_ret_18_D0
  ret
.balign 32
ST_desc_ret_18_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_18_c3
ST_desc_ret_18_S2:
  bnez s3, ST_desc_ret_18_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_18_F2:
  la ra, ST_desc_ret_18_S1
  ret
.balign 32
ST_desc_ret_18_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_18_c4
ST_desc_ret_18_S3:
  bnez s3, ST_desc_ret_18_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_18_F3:
  la ra, ST_desc_ret_18_S2
  ret
.balign 32
ST_desc_ret_18_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_18_c5
ST_desc_ret_18_S4:
  bnez s3, ST_desc_ret_18_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_18_F4:
  la ra, ST_desc_ret_18_S3
  ret
.balign 32
ST_desc_ret_18_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_18_c6
ST_desc_ret_18_S5:
  bnez s3, ST_desc_ret_18_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_18_F5:
  la ra, ST_desc_ret_18_S4
  ret
.balign 32
ST_desc_ret_18_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_18_c7
ST_desc_ret_18_S6:
  bnez s3, ST_desc_ret_18_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_18_F6:
  la ra, ST_desc_ret_18_S5
  ret
.balign 32
ST_desc_ret_18_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_18_c8
ST_desc_ret_18_S7:
  bnez s3, ST_desc_ret_18_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_18_F7:
  la ra, ST_desc_ret_18_S6
  ret
.balign 32
ST_desc_ret_18_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_18_c9
ST_desc_ret_18_S8:
  bnez s3, ST_desc_ret_18_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_18_F8:
  la ra, ST_desc_ret_18_S7
  ret
.balign 32
ST_desc_ret_18_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_18_c10
ST_desc_ret_18_S9:
  bnez s3, ST_desc_ret_18_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_18_F9:
  la ra, ST_desc_ret_18_S8
  ret
.balign 32
ST_desc_ret_18_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_18_c11
ST_desc_ret_18_S10:
  bnez s3, ST_desc_ret_18_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_18_F10:
  la ra, ST_desc_ret_18_S9
  ret
.balign 32
ST_desc_ret_18_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_18_c12
ST_desc_ret_18_S11:
  bnez s3, ST_desc_ret_18_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_18_F11:
  la ra, ST_desc_ret_18_S10
  ret
.balign 32
ST_desc_ret_18_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_18_c13
ST_desc_ret_18_S12:
  bnez s3, ST_desc_ret_18_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_18_F12:
  la ra, ST_desc_ret_18_S11
  ret
.balign 32
ST_desc_ret_18_c13:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_18_c14
ST_desc_ret_18_S13:
  bnez s3, ST_desc_ret_18_F13
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_18_F13:
  la ra, ST_desc_ret_18_S12
  ret
.balign 32
ST_desc_ret_18_c14:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_18_c15
ST_desc_ret_18_S14:
  bnez s3, ST_desc_ret_18_F14
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_18_F14:
  la ra, ST_desc_ret_18_S13
  ret
.balign 32
ST_desc_ret_18_c15:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_18_c16
ST_desc_ret_18_S15:
  bnez s3, ST_desc_ret_18_F15
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_18_F15:
  la ra, ST_desc_ret_18_S14
  ret
.balign 32
ST_desc_ret_18_c16:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_18_c17
ST_desc_ret_18_S16:
  bnez s3, ST_desc_ret_18_F16
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_18_F16:
  la ra, ST_desc_ret_18_S15
  ret
.balign 32
ST_desc_ret_18_c17:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_18_c18
ST_desc_ret_18_S17:
  bnez s3, ST_desc_ret_18_F17
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_18_F17:
  la ra, ST_desc_ret_18_S16
  ret
.balign 32
ST_desc_ret_18_c18:
  ret
.globl ST_desc_ret_18
.balign 64
ST_desc_ret_18:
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
ST_desc_ret_18_loop:
  li s3, 0
  jal ra, ST_desc_ret_18_c1
ST_desc_ret_18_D0:
  bnez s3, ST_desc_ret_18_after
  li s3, 1
  la ra, ST_desc_ret_18_S17
  ret
ST_desc_ret_18_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_18_loop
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
.balign 32
ST_desc_j_18_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_18_c2
ST_desc_j_18_S1:
  bnez s3, ST_desc_j_18_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_18_F1:
  la ra, ST_desc_j_18_D0
  j ST_desc_j_18_D0
.balign 32
ST_desc_j_18_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_18_c3
ST_desc_j_18_S2:
  bnez s3, ST_desc_j_18_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_18_F2:
  la ra, ST_desc_j_18_S1
  j ST_desc_j_18_S1
.balign 32
ST_desc_j_18_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_18_c4
ST_desc_j_18_S3:
  bnez s3, ST_desc_j_18_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_18_F3:
  la ra, ST_desc_j_18_S2
  j ST_desc_j_18_S2
.balign 32
ST_desc_j_18_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_18_c5
ST_desc_j_18_S4:
  bnez s3, ST_desc_j_18_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_18_F4:
  la ra, ST_desc_j_18_S3
  j ST_desc_j_18_S3
.balign 32
ST_desc_j_18_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_18_c6
ST_desc_j_18_S5:
  bnez s3, ST_desc_j_18_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_18_F5:
  la ra, ST_desc_j_18_S4
  j ST_desc_j_18_S4
.balign 32
ST_desc_j_18_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_18_c7
ST_desc_j_18_S6:
  bnez s3, ST_desc_j_18_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_18_F6:
  la ra, ST_desc_j_18_S5
  j ST_desc_j_18_S5
.balign 32
ST_desc_j_18_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_18_c8
ST_desc_j_18_S7:
  bnez s3, ST_desc_j_18_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_18_F7:
  la ra, ST_desc_j_18_S6
  j ST_desc_j_18_S6
.balign 32
ST_desc_j_18_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_18_c9
ST_desc_j_18_S8:
  bnez s3, ST_desc_j_18_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_18_F8:
  la ra, ST_desc_j_18_S7
  j ST_desc_j_18_S7
.balign 32
ST_desc_j_18_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_18_c10
ST_desc_j_18_S9:
  bnez s3, ST_desc_j_18_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_18_F9:
  la ra, ST_desc_j_18_S8
  j ST_desc_j_18_S8
.balign 32
ST_desc_j_18_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_18_c11
ST_desc_j_18_S10:
  bnez s3, ST_desc_j_18_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_18_F10:
  la ra, ST_desc_j_18_S9
  j ST_desc_j_18_S9
.balign 32
ST_desc_j_18_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_18_c12
ST_desc_j_18_S11:
  bnez s3, ST_desc_j_18_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_18_F11:
  la ra, ST_desc_j_18_S10
  j ST_desc_j_18_S10
.balign 32
ST_desc_j_18_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_18_c13
ST_desc_j_18_S12:
  bnez s3, ST_desc_j_18_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_18_F12:
  la ra, ST_desc_j_18_S11
  j ST_desc_j_18_S11
.balign 32
ST_desc_j_18_c13:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_18_c14
ST_desc_j_18_S13:
  bnez s3, ST_desc_j_18_F13
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_18_F13:
  la ra, ST_desc_j_18_S12
  j ST_desc_j_18_S12
.balign 32
ST_desc_j_18_c14:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_18_c15
ST_desc_j_18_S14:
  bnez s3, ST_desc_j_18_F14
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_18_F14:
  la ra, ST_desc_j_18_S13
  j ST_desc_j_18_S13
.balign 32
ST_desc_j_18_c15:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_18_c16
ST_desc_j_18_S15:
  bnez s3, ST_desc_j_18_F15
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_18_F15:
  la ra, ST_desc_j_18_S14
  j ST_desc_j_18_S14
.balign 32
ST_desc_j_18_c16:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_18_c17
ST_desc_j_18_S16:
  bnez s3, ST_desc_j_18_F16
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_18_F16:
  la ra, ST_desc_j_18_S15
  j ST_desc_j_18_S15
.balign 32
ST_desc_j_18_c17:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_18_c18
ST_desc_j_18_S17:
  bnez s3, ST_desc_j_18_F17
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_18_F17:
  la ra, ST_desc_j_18_S16
  j ST_desc_j_18_S16
.balign 32
ST_desc_j_18_c18:
  ret
.globl ST_desc_j_18
.balign 64
ST_desc_j_18:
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
ST_desc_j_18_loop:
  li s3, 0
  jal ra, ST_desc_j_18_c1
ST_desc_j_18_D0:
  bnez s3, ST_desc_j_18_after
  li s3, 1
  la ra, ST_desc_j_18_S17
  j ST_desc_j_18_S17
ST_desc_j_18_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_18_loop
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
.balign 32
ST_desc_ret_19_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_19_c2
ST_desc_ret_19_S1:
  bnez s3, ST_desc_ret_19_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_19_F1:
  la ra, ST_desc_ret_19_D0
  ret
.balign 32
ST_desc_ret_19_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_19_c3
ST_desc_ret_19_S2:
  bnez s3, ST_desc_ret_19_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_19_F2:
  la ra, ST_desc_ret_19_S1
  ret
.balign 32
ST_desc_ret_19_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_19_c4
ST_desc_ret_19_S3:
  bnez s3, ST_desc_ret_19_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_19_F3:
  la ra, ST_desc_ret_19_S2
  ret
.balign 32
ST_desc_ret_19_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_19_c5
ST_desc_ret_19_S4:
  bnez s3, ST_desc_ret_19_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_19_F4:
  la ra, ST_desc_ret_19_S3
  ret
.balign 32
ST_desc_ret_19_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_19_c6
ST_desc_ret_19_S5:
  bnez s3, ST_desc_ret_19_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_19_F5:
  la ra, ST_desc_ret_19_S4
  ret
.balign 32
ST_desc_ret_19_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_19_c7
ST_desc_ret_19_S6:
  bnez s3, ST_desc_ret_19_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_19_F6:
  la ra, ST_desc_ret_19_S5
  ret
.balign 32
ST_desc_ret_19_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_19_c8
ST_desc_ret_19_S7:
  bnez s3, ST_desc_ret_19_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_19_F7:
  la ra, ST_desc_ret_19_S6
  ret
.balign 32
ST_desc_ret_19_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_19_c9
ST_desc_ret_19_S8:
  bnez s3, ST_desc_ret_19_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_19_F8:
  la ra, ST_desc_ret_19_S7
  ret
.balign 32
ST_desc_ret_19_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_19_c10
ST_desc_ret_19_S9:
  bnez s3, ST_desc_ret_19_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_19_F9:
  la ra, ST_desc_ret_19_S8
  ret
.balign 32
ST_desc_ret_19_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_19_c11
ST_desc_ret_19_S10:
  bnez s3, ST_desc_ret_19_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_19_F10:
  la ra, ST_desc_ret_19_S9
  ret
.balign 32
ST_desc_ret_19_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_19_c12
ST_desc_ret_19_S11:
  bnez s3, ST_desc_ret_19_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_19_F11:
  la ra, ST_desc_ret_19_S10
  ret
.balign 32
ST_desc_ret_19_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_19_c13
ST_desc_ret_19_S12:
  bnez s3, ST_desc_ret_19_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_19_F12:
  la ra, ST_desc_ret_19_S11
  ret
.balign 32
ST_desc_ret_19_c13:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_19_c14
ST_desc_ret_19_S13:
  bnez s3, ST_desc_ret_19_F13
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_19_F13:
  la ra, ST_desc_ret_19_S12
  ret
.balign 32
ST_desc_ret_19_c14:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_19_c15
ST_desc_ret_19_S14:
  bnez s3, ST_desc_ret_19_F14
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_19_F14:
  la ra, ST_desc_ret_19_S13
  ret
.balign 32
ST_desc_ret_19_c15:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_19_c16
ST_desc_ret_19_S15:
  bnez s3, ST_desc_ret_19_F15
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_19_F15:
  la ra, ST_desc_ret_19_S14
  ret
.balign 32
ST_desc_ret_19_c16:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_19_c17
ST_desc_ret_19_S16:
  bnez s3, ST_desc_ret_19_F16
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_19_F16:
  la ra, ST_desc_ret_19_S15
  ret
.balign 32
ST_desc_ret_19_c17:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_19_c18
ST_desc_ret_19_S17:
  bnez s3, ST_desc_ret_19_F17
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_19_F17:
  la ra, ST_desc_ret_19_S16
  ret
.balign 32
ST_desc_ret_19_c18:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_19_c19
ST_desc_ret_19_S18:
  bnez s3, ST_desc_ret_19_F18
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_19_F18:
  la ra, ST_desc_ret_19_S17
  ret
.balign 32
ST_desc_ret_19_c19:
  ret
.globl ST_desc_ret_19
.balign 64
ST_desc_ret_19:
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
ST_desc_ret_19_loop:
  li s3, 0
  jal ra, ST_desc_ret_19_c1
ST_desc_ret_19_D0:
  bnez s3, ST_desc_ret_19_after
  li s3, 1
  la ra, ST_desc_ret_19_S18
  ret
ST_desc_ret_19_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_19_loop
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
.balign 32
ST_desc_j_19_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_19_c2
ST_desc_j_19_S1:
  bnez s3, ST_desc_j_19_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_19_F1:
  la ra, ST_desc_j_19_D0
  j ST_desc_j_19_D0
.balign 32
ST_desc_j_19_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_19_c3
ST_desc_j_19_S2:
  bnez s3, ST_desc_j_19_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_19_F2:
  la ra, ST_desc_j_19_S1
  j ST_desc_j_19_S1
.balign 32
ST_desc_j_19_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_19_c4
ST_desc_j_19_S3:
  bnez s3, ST_desc_j_19_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_19_F3:
  la ra, ST_desc_j_19_S2
  j ST_desc_j_19_S2
.balign 32
ST_desc_j_19_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_19_c5
ST_desc_j_19_S4:
  bnez s3, ST_desc_j_19_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_19_F4:
  la ra, ST_desc_j_19_S3
  j ST_desc_j_19_S3
.balign 32
ST_desc_j_19_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_19_c6
ST_desc_j_19_S5:
  bnez s3, ST_desc_j_19_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_19_F5:
  la ra, ST_desc_j_19_S4
  j ST_desc_j_19_S4
.balign 32
ST_desc_j_19_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_19_c7
ST_desc_j_19_S6:
  bnez s3, ST_desc_j_19_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_19_F6:
  la ra, ST_desc_j_19_S5
  j ST_desc_j_19_S5
.balign 32
ST_desc_j_19_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_19_c8
ST_desc_j_19_S7:
  bnez s3, ST_desc_j_19_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_19_F7:
  la ra, ST_desc_j_19_S6
  j ST_desc_j_19_S6
.balign 32
ST_desc_j_19_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_19_c9
ST_desc_j_19_S8:
  bnez s3, ST_desc_j_19_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_19_F8:
  la ra, ST_desc_j_19_S7
  j ST_desc_j_19_S7
.balign 32
ST_desc_j_19_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_19_c10
ST_desc_j_19_S9:
  bnez s3, ST_desc_j_19_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_19_F9:
  la ra, ST_desc_j_19_S8
  j ST_desc_j_19_S8
.balign 32
ST_desc_j_19_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_19_c11
ST_desc_j_19_S10:
  bnez s3, ST_desc_j_19_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_19_F10:
  la ra, ST_desc_j_19_S9
  j ST_desc_j_19_S9
.balign 32
ST_desc_j_19_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_19_c12
ST_desc_j_19_S11:
  bnez s3, ST_desc_j_19_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_19_F11:
  la ra, ST_desc_j_19_S10
  j ST_desc_j_19_S10
.balign 32
ST_desc_j_19_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_19_c13
ST_desc_j_19_S12:
  bnez s3, ST_desc_j_19_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_19_F12:
  la ra, ST_desc_j_19_S11
  j ST_desc_j_19_S11
.balign 32
ST_desc_j_19_c13:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_19_c14
ST_desc_j_19_S13:
  bnez s3, ST_desc_j_19_F13
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_19_F13:
  la ra, ST_desc_j_19_S12
  j ST_desc_j_19_S12
.balign 32
ST_desc_j_19_c14:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_19_c15
ST_desc_j_19_S14:
  bnez s3, ST_desc_j_19_F14
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_19_F14:
  la ra, ST_desc_j_19_S13
  j ST_desc_j_19_S13
.balign 32
ST_desc_j_19_c15:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_19_c16
ST_desc_j_19_S15:
  bnez s3, ST_desc_j_19_F15
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_19_F15:
  la ra, ST_desc_j_19_S14
  j ST_desc_j_19_S14
.balign 32
ST_desc_j_19_c16:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_19_c17
ST_desc_j_19_S16:
  bnez s3, ST_desc_j_19_F16
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_19_F16:
  la ra, ST_desc_j_19_S15
  j ST_desc_j_19_S15
.balign 32
ST_desc_j_19_c17:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_19_c18
ST_desc_j_19_S17:
  bnez s3, ST_desc_j_19_F17
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_19_F17:
  la ra, ST_desc_j_19_S16
  j ST_desc_j_19_S16
.balign 32
ST_desc_j_19_c18:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_19_c19
ST_desc_j_19_S18:
  bnez s3, ST_desc_j_19_F18
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_19_F18:
  la ra, ST_desc_j_19_S17
  j ST_desc_j_19_S17
.balign 32
ST_desc_j_19_c19:
  ret
.globl ST_desc_j_19
.balign 64
ST_desc_j_19:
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
ST_desc_j_19_loop:
  li s3, 0
  jal ra, ST_desc_j_19_c1
ST_desc_j_19_D0:
  bnez s3, ST_desc_j_19_after
  li s3, 1
  la ra, ST_desc_j_19_S18
  j ST_desc_j_19_S18
ST_desc_j_19_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_19_loop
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
.balign 32
ST_desc_ret_20_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c2
ST_desc_ret_20_S1:
  bnez s3, ST_desc_ret_20_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F1:
  la ra, ST_desc_ret_20_D0
  ret
.balign 32
ST_desc_ret_20_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c3
ST_desc_ret_20_S2:
  bnez s3, ST_desc_ret_20_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F2:
  la ra, ST_desc_ret_20_S1
  ret
.balign 32
ST_desc_ret_20_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c4
ST_desc_ret_20_S3:
  bnez s3, ST_desc_ret_20_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F3:
  la ra, ST_desc_ret_20_S2
  ret
.balign 32
ST_desc_ret_20_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c5
ST_desc_ret_20_S4:
  bnez s3, ST_desc_ret_20_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F4:
  la ra, ST_desc_ret_20_S3
  ret
.balign 32
ST_desc_ret_20_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c6
ST_desc_ret_20_S5:
  bnez s3, ST_desc_ret_20_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F5:
  la ra, ST_desc_ret_20_S4
  ret
.balign 32
ST_desc_ret_20_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c7
ST_desc_ret_20_S6:
  bnez s3, ST_desc_ret_20_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F6:
  la ra, ST_desc_ret_20_S5
  ret
.balign 32
ST_desc_ret_20_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c8
ST_desc_ret_20_S7:
  bnez s3, ST_desc_ret_20_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F7:
  la ra, ST_desc_ret_20_S6
  ret
.balign 32
ST_desc_ret_20_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c9
ST_desc_ret_20_S8:
  bnez s3, ST_desc_ret_20_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F8:
  la ra, ST_desc_ret_20_S7
  ret
.balign 32
ST_desc_ret_20_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c10
ST_desc_ret_20_S9:
  bnez s3, ST_desc_ret_20_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F9:
  la ra, ST_desc_ret_20_S8
  ret
.balign 32
ST_desc_ret_20_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c11
ST_desc_ret_20_S10:
  bnez s3, ST_desc_ret_20_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F10:
  la ra, ST_desc_ret_20_S9
  ret
.balign 32
ST_desc_ret_20_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c12
ST_desc_ret_20_S11:
  bnez s3, ST_desc_ret_20_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F11:
  la ra, ST_desc_ret_20_S10
  ret
.balign 32
ST_desc_ret_20_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c13
ST_desc_ret_20_S12:
  bnez s3, ST_desc_ret_20_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F12:
  la ra, ST_desc_ret_20_S11
  ret
.balign 32
ST_desc_ret_20_c13:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c14
ST_desc_ret_20_S13:
  bnez s3, ST_desc_ret_20_F13
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F13:
  la ra, ST_desc_ret_20_S12
  ret
.balign 32
ST_desc_ret_20_c14:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c15
ST_desc_ret_20_S14:
  bnez s3, ST_desc_ret_20_F14
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F14:
  la ra, ST_desc_ret_20_S13
  ret
.balign 32
ST_desc_ret_20_c15:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c16
ST_desc_ret_20_S15:
  bnez s3, ST_desc_ret_20_F15
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F15:
  la ra, ST_desc_ret_20_S14
  ret
.balign 32
ST_desc_ret_20_c16:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c17
ST_desc_ret_20_S16:
  bnez s3, ST_desc_ret_20_F16
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F16:
  la ra, ST_desc_ret_20_S15
  ret
.balign 32
ST_desc_ret_20_c17:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c18
ST_desc_ret_20_S17:
  bnez s3, ST_desc_ret_20_F17
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F17:
  la ra, ST_desc_ret_20_S16
  ret
.balign 32
ST_desc_ret_20_c18:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c19
ST_desc_ret_20_S18:
  bnez s3, ST_desc_ret_20_F18
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F18:
  la ra, ST_desc_ret_20_S17
  ret
.balign 32
ST_desc_ret_20_c19:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_ret_20_c20
ST_desc_ret_20_S19:
  bnez s3, ST_desc_ret_20_F19
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_ret_20_F19:
  la ra, ST_desc_ret_20_S18
  ret
.balign 32
ST_desc_ret_20_c20:
  ret
.globl ST_desc_ret_20
.balign 64
ST_desc_ret_20:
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
ST_desc_ret_20_loop:
  li s3, 0
  jal ra, ST_desc_ret_20_c1
ST_desc_ret_20_D0:
  bnez s3, ST_desc_ret_20_after
  li s3, 1
  la ra, ST_desc_ret_20_S19
  ret
ST_desc_ret_20_after:
  addi s0, s0, -1
  bnez s0, ST_desc_ret_20_loop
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
.balign 32
ST_desc_j_20_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c2
ST_desc_j_20_S1:
  bnez s3, ST_desc_j_20_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F1:
  la ra, ST_desc_j_20_D0
  j ST_desc_j_20_D0
.balign 32
ST_desc_j_20_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c3
ST_desc_j_20_S2:
  bnez s3, ST_desc_j_20_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F2:
  la ra, ST_desc_j_20_S1
  j ST_desc_j_20_S1
.balign 32
ST_desc_j_20_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c4
ST_desc_j_20_S3:
  bnez s3, ST_desc_j_20_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F3:
  la ra, ST_desc_j_20_S2
  j ST_desc_j_20_S2
.balign 32
ST_desc_j_20_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c5
ST_desc_j_20_S4:
  bnez s3, ST_desc_j_20_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F4:
  la ra, ST_desc_j_20_S3
  j ST_desc_j_20_S3
.balign 32
ST_desc_j_20_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c6
ST_desc_j_20_S5:
  bnez s3, ST_desc_j_20_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F5:
  la ra, ST_desc_j_20_S4
  j ST_desc_j_20_S4
.balign 32
ST_desc_j_20_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c7
ST_desc_j_20_S6:
  bnez s3, ST_desc_j_20_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F6:
  la ra, ST_desc_j_20_S5
  j ST_desc_j_20_S5
.balign 32
ST_desc_j_20_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c8
ST_desc_j_20_S7:
  bnez s3, ST_desc_j_20_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F7:
  la ra, ST_desc_j_20_S6
  j ST_desc_j_20_S6
.balign 32
ST_desc_j_20_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c9
ST_desc_j_20_S8:
  bnez s3, ST_desc_j_20_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F8:
  la ra, ST_desc_j_20_S7
  j ST_desc_j_20_S7
.balign 32
ST_desc_j_20_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c10
ST_desc_j_20_S9:
  bnez s3, ST_desc_j_20_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F9:
  la ra, ST_desc_j_20_S8
  j ST_desc_j_20_S8
.balign 32
ST_desc_j_20_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c11
ST_desc_j_20_S10:
  bnez s3, ST_desc_j_20_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F10:
  la ra, ST_desc_j_20_S9
  j ST_desc_j_20_S9
.balign 32
ST_desc_j_20_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c12
ST_desc_j_20_S11:
  bnez s3, ST_desc_j_20_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F11:
  la ra, ST_desc_j_20_S10
  j ST_desc_j_20_S10
.balign 32
ST_desc_j_20_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c13
ST_desc_j_20_S12:
  bnez s3, ST_desc_j_20_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F12:
  la ra, ST_desc_j_20_S11
  j ST_desc_j_20_S11
.balign 32
ST_desc_j_20_c13:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c14
ST_desc_j_20_S13:
  bnez s3, ST_desc_j_20_F13
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F13:
  la ra, ST_desc_j_20_S12
  j ST_desc_j_20_S12
.balign 32
ST_desc_j_20_c14:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c15
ST_desc_j_20_S14:
  bnez s3, ST_desc_j_20_F14
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F14:
  la ra, ST_desc_j_20_S13
  j ST_desc_j_20_S13
.balign 32
ST_desc_j_20_c15:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c16
ST_desc_j_20_S15:
  bnez s3, ST_desc_j_20_F15
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F15:
  la ra, ST_desc_j_20_S14
  j ST_desc_j_20_S14
.balign 32
ST_desc_j_20_c16:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c17
ST_desc_j_20_S16:
  bnez s3, ST_desc_j_20_F16
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F16:
  la ra, ST_desc_j_20_S15
  j ST_desc_j_20_S15
.balign 32
ST_desc_j_20_c17:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c18
ST_desc_j_20_S17:
  bnez s3, ST_desc_j_20_F17
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F17:
  la ra, ST_desc_j_20_S16
  j ST_desc_j_20_S16
.balign 32
ST_desc_j_20_c18:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c19
ST_desc_j_20_S18:
  bnez s3, ST_desc_j_20_F18
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F18:
  la ra, ST_desc_j_20_S17
  j ST_desc_j_20_S17
.balign 32
ST_desc_j_20_c19:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_desc_j_20_c20
ST_desc_j_20_S19:
  bnez s3, ST_desc_j_20_F19
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_desc_j_20_F19:
  la ra, ST_desc_j_20_S18
  j ST_desc_j_20_S18
.balign 32
ST_desc_j_20_c20:
  ret
.globl ST_desc_j_20
.balign 64
ST_desc_j_20:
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
ST_desc_j_20_loop:
  li s3, 0
  jal ra, ST_desc_j_20_c1
ST_desc_j_20_D0:
  bnez s3, ST_desc_j_20_after
  li s3, 1
  la ra, ST_desc_j_20_S19
  j ST_desc_j_20_S19
ST_desc_j_20_after:
  addi s0, s0, -1
  bnez s0, ST_desc_j_20_loop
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
.balign 32
ST_asc_ret_8_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_8_c2
ST_asc_ret_8_S1:
  bnez s3, ST_asc_ret_8_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_8_F1:
  la ra, ST_asc_ret_8_S2
  ret
.balign 32
ST_asc_ret_8_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_8_c3
ST_asc_ret_8_S2:
  bnez s3, ST_asc_ret_8_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_8_F2:
  la ra, ST_asc_ret_8_S3
  ret
.balign 32
ST_asc_ret_8_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_8_c4
ST_asc_ret_8_S3:
  bnez s3, ST_asc_ret_8_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_8_F3:
  la ra, ST_asc_ret_8_S4
  ret
.balign 32
ST_asc_ret_8_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_8_c5
ST_asc_ret_8_S4:
  bnez s3, ST_asc_ret_8_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_8_F4:
  la ra, ST_asc_ret_8_S5
  ret
.balign 32
ST_asc_ret_8_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_8_c6
ST_asc_ret_8_S5:
  bnez s3, ST_asc_ret_8_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_8_F5:
  la ra, ST_asc_ret_8_S6
  ret
.balign 32
ST_asc_ret_8_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_8_c7
ST_asc_ret_8_S6:
  bnez s3, ST_asc_ret_8_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_8_F6:
  la ra, ST_asc_ret_8_S7
  ret
.balign 32
ST_asc_ret_8_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_8_c8
ST_asc_ret_8_S7:
  bnez s3, ST_asc_ret_8_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_8_F7:
  la ra, ST_asc_ret_8_D0
  ret
.balign 32
ST_asc_ret_8_c8:
  ret
.globl ST_asc_ret_8
.balign 64
ST_asc_ret_8:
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
ST_asc_ret_8_loop:
  li s3, 0
  jal ra, ST_asc_ret_8_c1
ST_asc_ret_8_D0:
  bnez s3, ST_asc_ret_8_after
  li s3, 1
  la ra, ST_asc_ret_8_S1
  ret
ST_asc_ret_8_after:
  addi s0, s0, -1
  bnez s0, ST_asc_ret_8_loop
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
.balign 32
ST_asc_j_8_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_8_c2
ST_asc_j_8_S1:
  bnez s3, ST_asc_j_8_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_8_F1:
  la ra, ST_asc_j_8_S2
  j ST_asc_j_8_S2
.balign 32
ST_asc_j_8_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_8_c3
ST_asc_j_8_S2:
  bnez s3, ST_asc_j_8_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_8_F2:
  la ra, ST_asc_j_8_S3
  j ST_asc_j_8_S3
.balign 32
ST_asc_j_8_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_8_c4
ST_asc_j_8_S3:
  bnez s3, ST_asc_j_8_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_8_F3:
  la ra, ST_asc_j_8_S4
  j ST_asc_j_8_S4
.balign 32
ST_asc_j_8_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_8_c5
ST_asc_j_8_S4:
  bnez s3, ST_asc_j_8_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_8_F4:
  la ra, ST_asc_j_8_S5
  j ST_asc_j_8_S5
.balign 32
ST_asc_j_8_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_8_c6
ST_asc_j_8_S5:
  bnez s3, ST_asc_j_8_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_8_F5:
  la ra, ST_asc_j_8_S6
  j ST_asc_j_8_S6
.balign 32
ST_asc_j_8_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_8_c7
ST_asc_j_8_S6:
  bnez s3, ST_asc_j_8_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_8_F6:
  la ra, ST_asc_j_8_S7
  j ST_asc_j_8_S7
.balign 32
ST_asc_j_8_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_8_c8
ST_asc_j_8_S7:
  bnez s3, ST_asc_j_8_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_8_F7:
  la ra, ST_asc_j_8_D0
  j ST_asc_j_8_D0
.balign 32
ST_asc_j_8_c8:
  ret
.globl ST_asc_j_8
.balign 64
ST_asc_j_8:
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
ST_asc_j_8_loop:
  li s3, 0
  jal ra, ST_asc_j_8_c1
ST_asc_j_8_D0:
  bnez s3, ST_asc_j_8_after
  li s3, 1
  la ra, ST_asc_j_8_S1
  j ST_asc_j_8_S1
ST_asc_j_8_after:
  addi s0, s0, -1
  bnez s0, ST_asc_j_8_loop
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
.balign 32
ST_asc_ret_11_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_11_c2
ST_asc_ret_11_S1:
  bnez s3, ST_asc_ret_11_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_11_F1:
  la ra, ST_asc_ret_11_S2
  ret
.balign 32
ST_asc_ret_11_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_11_c3
ST_asc_ret_11_S2:
  bnez s3, ST_asc_ret_11_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_11_F2:
  la ra, ST_asc_ret_11_S3
  ret
.balign 32
ST_asc_ret_11_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_11_c4
ST_asc_ret_11_S3:
  bnez s3, ST_asc_ret_11_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_11_F3:
  la ra, ST_asc_ret_11_S4
  ret
.balign 32
ST_asc_ret_11_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_11_c5
ST_asc_ret_11_S4:
  bnez s3, ST_asc_ret_11_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_11_F4:
  la ra, ST_asc_ret_11_S5
  ret
.balign 32
ST_asc_ret_11_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_11_c6
ST_asc_ret_11_S5:
  bnez s3, ST_asc_ret_11_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_11_F5:
  la ra, ST_asc_ret_11_S6
  ret
.balign 32
ST_asc_ret_11_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_11_c7
ST_asc_ret_11_S6:
  bnez s3, ST_asc_ret_11_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_11_F6:
  la ra, ST_asc_ret_11_S7
  ret
.balign 32
ST_asc_ret_11_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_11_c8
ST_asc_ret_11_S7:
  bnez s3, ST_asc_ret_11_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_11_F7:
  la ra, ST_asc_ret_11_S8
  ret
.balign 32
ST_asc_ret_11_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_11_c9
ST_asc_ret_11_S8:
  bnez s3, ST_asc_ret_11_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_11_F8:
  la ra, ST_asc_ret_11_S9
  ret
.balign 32
ST_asc_ret_11_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_11_c10
ST_asc_ret_11_S9:
  bnez s3, ST_asc_ret_11_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_11_F9:
  la ra, ST_asc_ret_11_S10
  ret
.balign 32
ST_asc_ret_11_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_11_c11
ST_asc_ret_11_S10:
  bnez s3, ST_asc_ret_11_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_11_F10:
  la ra, ST_asc_ret_11_D0
  ret
.balign 32
ST_asc_ret_11_c11:
  ret
.globl ST_asc_ret_11
.balign 64
ST_asc_ret_11:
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
ST_asc_ret_11_loop:
  li s3, 0
  jal ra, ST_asc_ret_11_c1
ST_asc_ret_11_D0:
  bnez s3, ST_asc_ret_11_after
  li s3, 1
  la ra, ST_asc_ret_11_S1
  ret
ST_asc_ret_11_after:
  addi s0, s0, -1
  bnez s0, ST_asc_ret_11_loop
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
.balign 32
ST_asc_j_11_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_11_c2
ST_asc_j_11_S1:
  bnez s3, ST_asc_j_11_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_11_F1:
  la ra, ST_asc_j_11_S2
  j ST_asc_j_11_S2
.balign 32
ST_asc_j_11_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_11_c3
ST_asc_j_11_S2:
  bnez s3, ST_asc_j_11_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_11_F2:
  la ra, ST_asc_j_11_S3
  j ST_asc_j_11_S3
.balign 32
ST_asc_j_11_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_11_c4
ST_asc_j_11_S3:
  bnez s3, ST_asc_j_11_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_11_F3:
  la ra, ST_asc_j_11_S4
  j ST_asc_j_11_S4
.balign 32
ST_asc_j_11_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_11_c5
ST_asc_j_11_S4:
  bnez s3, ST_asc_j_11_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_11_F4:
  la ra, ST_asc_j_11_S5
  j ST_asc_j_11_S5
.balign 32
ST_asc_j_11_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_11_c6
ST_asc_j_11_S5:
  bnez s3, ST_asc_j_11_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_11_F5:
  la ra, ST_asc_j_11_S6
  j ST_asc_j_11_S6
.balign 32
ST_asc_j_11_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_11_c7
ST_asc_j_11_S6:
  bnez s3, ST_asc_j_11_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_11_F6:
  la ra, ST_asc_j_11_S7
  j ST_asc_j_11_S7
.balign 32
ST_asc_j_11_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_11_c8
ST_asc_j_11_S7:
  bnez s3, ST_asc_j_11_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_11_F7:
  la ra, ST_asc_j_11_S8
  j ST_asc_j_11_S8
.balign 32
ST_asc_j_11_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_11_c9
ST_asc_j_11_S8:
  bnez s3, ST_asc_j_11_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_11_F8:
  la ra, ST_asc_j_11_S9
  j ST_asc_j_11_S9
.balign 32
ST_asc_j_11_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_11_c10
ST_asc_j_11_S9:
  bnez s3, ST_asc_j_11_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_11_F9:
  la ra, ST_asc_j_11_S10
  j ST_asc_j_11_S10
.balign 32
ST_asc_j_11_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_11_c11
ST_asc_j_11_S10:
  bnez s3, ST_asc_j_11_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_11_F10:
  la ra, ST_asc_j_11_D0
  j ST_asc_j_11_D0
.balign 32
ST_asc_j_11_c11:
  ret
.globl ST_asc_j_11
.balign 64
ST_asc_j_11:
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
ST_asc_j_11_loop:
  li s3, 0
  jal ra, ST_asc_j_11_c1
ST_asc_j_11_D0:
  bnez s3, ST_asc_j_11_after
  li s3, 1
  la ra, ST_asc_j_11_S1
  j ST_asc_j_11_S1
ST_asc_j_11_after:
  addi s0, s0, -1
  bnez s0, ST_asc_j_11_loop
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
.balign 32
ST_asc_ret_12_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_12_c2
ST_asc_ret_12_S1:
  bnez s3, ST_asc_ret_12_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_12_F1:
  la ra, ST_asc_ret_12_S2
  ret
.balign 32
ST_asc_ret_12_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_12_c3
ST_asc_ret_12_S2:
  bnez s3, ST_asc_ret_12_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_12_F2:
  la ra, ST_asc_ret_12_S3
  ret
.balign 32
ST_asc_ret_12_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_12_c4
ST_asc_ret_12_S3:
  bnez s3, ST_asc_ret_12_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_12_F3:
  la ra, ST_asc_ret_12_S4
  ret
.balign 32
ST_asc_ret_12_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_12_c5
ST_asc_ret_12_S4:
  bnez s3, ST_asc_ret_12_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_12_F4:
  la ra, ST_asc_ret_12_S5
  ret
.balign 32
ST_asc_ret_12_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_12_c6
ST_asc_ret_12_S5:
  bnez s3, ST_asc_ret_12_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_12_F5:
  la ra, ST_asc_ret_12_S6
  ret
.balign 32
ST_asc_ret_12_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_12_c7
ST_asc_ret_12_S6:
  bnez s3, ST_asc_ret_12_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_12_F6:
  la ra, ST_asc_ret_12_S7
  ret
.balign 32
ST_asc_ret_12_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_12_c8
ST_asc_ret_12_S7:
  bnez s3, ST_asc_ret_12_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_12_F7:
  la ra, ST_asc_ret_12_S8
  ret
.balign 32
ST_asc_ret_12_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_12_c9
ST_asc_ret_12_S8:
  bnez s3, ST_asc_ret_12_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_12_F8:
  la ra, ST_asc_ret_12_S9
  ret
.balign 32
ST_asc_ret_12_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_12_c10
ST_asc_ret_12_S9:
  bnez s3, ST_asc_ret_12_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_12_F9:
  la ra, ST_asc_ret_12_S10
  ret
.balign 32
ST_asc_ret_12_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_12_c11
ST_asc_ret_12_S10:
  bnez s3, ST_asc_ret_12_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_12_F10:
  la ra, ST_asc_ret_12_S11
  ret
.balign 32
ST_asc_ret_12_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_12_c12
ST_asc_ret_12_S11:
  bnez s3, ST_asc_ret_12_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_12_F11:
  la ra, ST_asc_ret_12_D0
  ret
.balign 32
ST_asc_ret_12_c12:
  ret
.globl ST_asc_ret_12
.balign 64
ST_asc_ret_12:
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
ST_asc_ret_12_loop:
  li s3, 0
  jal ra, ST_asc_ret_12_c1
ST_asc_ret_12_D0:
  bnez s3, ST_asc_ret_12_after
  li s3, 1
  la ra, ST_asc_ret_12_S1
  ret
ST_asc_ret_12_after:
  addi s0, s0, -1
  bnez s0, ST_asc_ret_12_loop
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
.balign 32
ST_asc_j_12_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_12_c2
ST_asc_j_12_S1:
  bnez s3, ST_asc_j_12_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_12_F1:
  la ra, ST_asc_j_12_S2
  j ST_asc_j_12_S2
.balign 32
ST_asc_j_12_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_12_c3
ST_asc_j_12_S2:
  bnez s3, ST_asc_j_12_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_12_F2:
  la ra, ST_asc_j_12_S3
  j ST_asc_j_12_S3
.balign 32
ST_asc_j_12_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_12_c4
ST_asc_j_12_S3:
  bnez s3, ST_asc_j_12_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_12_F3:
  la ra, ST_asc_j_12_S4
  j ST_asc_j_12_S4
.balign 32
ST_asc_j_12_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_12_c5
ST_asc_j_12_S4:
  bnez s3, ST_asc_j_12_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_12_F4:
  la ra, ST_asc_j_12_S5
  j ST_asc_j_12_S5
.balign 32
ST_asc_j_12_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_12_c6
ST_asc_j_12_S5:
  bnez s3, ST_asc_j_12_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_12_F5:
  la ra, ST_asc_j_12_S6
  j ST_asc_j_12_S6
.balign 32
ST_asc_j_12_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_12_c7
ST_asc_j_12_S6:
  bnez s3, ST_asc_j_12_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_12_F6:
  la ra, ST_asc_j_12_S7
  j ST_asc_j_12_S7
.balign 32
ST_asc_j_12_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_12_c8
ST_asc_j_12_S7:
  bnez s3, ST_asc_j_12_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_12_F7:
  la ra, ST_asc_j_12_S8
  j ST_asc_j_12_S8
.balign 32
ST_asc_j_12_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_12_c9
ST_asc_j_12_S8:
  bnez s3, ST_asc_j_12_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_12_F8:
  la ra, ST_asc_j_12_S9
  j ST_asc_j_12_S9
.balign 32
ST_asc_j_12_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_12_c10
ST_asc_j_12_S9:
  bnez s3, ST_asc_j_12_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_12_F9:
  la ra, ST_asc_j_12_S10
  j ST_asc_j_12_S10
.balign 32
ST_asc_j_12_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_12_c11
ST_asc_j_12_S10:
  bnez s3, ST_asc_j_12_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_12_F10:
  la ra, ST_asc_j_12_S11
  j ST_asc_j_12_S11
.balign 32
ST_asc_j_12_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_12_c12
ST_asc_j_12_S11:
  bnez s3, ST_asc_j_12_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_12_F11:
  la ra, ST_asc_j_12_D0
  j ST_asc_j_12_D0
.balign 32
ST_asc_j_12_c12:
  ret
.globl ST_asc_j_12
.balign 64
ST_asc_j_12:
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
ST_asc_j_12_loop:
  li s3, 0
  jal ra, ST_asc_j_12_c1
ST_asc_j_12_D0:
  bnez s3, ST_asc_j_12_after
  li s3, 1
  la ra, ST_asc_j_12_S1
  j ST_asc_j_12_S1
ST_asc_j_12_after:
  addi s0, s0, -1
  bnez s0, ST_asc_j_12_loop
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
.balign 32
ST_asc_ret_13_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_13_c2
ST_asc_ret_13_S1:
  bnez s3, ST_asc_ret_13_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_13_F1:
  la ra, ST_asc_ret_13_S2
  ret
.balign 32
ST_asc_ret_13_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_13_c3
ST_asc_ret_13_S2:
  bnez s3, ST_asc_ret_13_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_13_F2:
  la ra, ST_asc_ret_13_S3
  ret
.balign 32
ST_asc_ret_13_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_13_c4
ST_asc_ret_13_S3:
  bnez s3, ST_asc_ret_13_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_13_F3:
  la ra, ST_asc_ret_13_S4
  ret
.balign 32
ST_asc_ret_13_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_13_c5
ST_asc_ret_13_S4:
  bnez s3, ST_asc_ret_13_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_13_F4:
  la ra, ST_asc_ret_13_S5
  ret
.balign 32
ST_asc_ret_13_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_13_c6
ST_asc_ret_13_S5:
  bnez s3, ST_asc_ret_13_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_13_F5:
  la ra, ST_asc_ret_13_S6
  ret
.balign 32
ST_asc_ret_13_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_13_c7
ST_asc_ret_13_S6:
  bnez s3, ST_asc_ret_13_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_13_F6:
  la ra, ST_asc_ret_13_S7
  ret
.balign 32
ST_asc_ret_13_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_13_c8
ST_asc_ret_13_S7:
  bnez s3, ST_asc_ret_13_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_13_F7:
  la ra, ST_asc_ret_13_S8
  ret
.balign 32
ST_asc_ret_13_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_13_c9
ST_asc_ret_13_S8:
  bnez s3, ST_asc_ret_13_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_13_F8:
  la ra, ST_asc_ret_13_S9
  ret
.balign 32
ST_asc_ret_13_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_13_c10
ST_asc_ret_13_S9:
  bnez s3, ST_asc_ret_13_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_13_F9:
  la ra, ST_asc_ret_13_S10
  ret
.balign 32
ST_asc_ret_13_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_13_c11
ST_asc_ret_13_S10:
  bnez s3, ST_asc_ret_13_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_13_F10:
  la ra, ST_asc_ret_13_S11
  ret
.balign 32
ST_asc_ret_13_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_13_c12
ST_asc_ret_13_S11:
  bnez s3, ST_asc_ret_13_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_13_F11:
  la ra, ST_asc_ret_13_S12
  ret
.balign 32
ST_asc_ret_13_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_13_c13
ST_asc_ret_13_S12:
  bnez s3, ST_asc_ret_13_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_13_F12:
  la ra, ST_asc_ret_13_D0
  ret
.balign 32
ST_asc_ret_13_c13:
  ret
.globl ST_asc_ret_13
.balign 64
ST_asc_ret_13:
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
ST_asc_ret_13_loop:
  li s3, 0
  jal ra, ST_asc_ret_13_c1
ST_asc_ret_13_D0:
  bnez s3, ST_asc_ret_13_after
  li s3, 1
  la ra, ST_asc_ret_13_S1
  ret
ST_asc_ret_13_after:
  addi s0, s0, -1
  bnez s0, ST_asc_ret_13_loop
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
.balign 32
ST_asc_j_13_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_13_c2
ST_asc_j_13_S1:
  bnez s3, ST_asc_j_13_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_13_F1:
  la ra, ST_asc_j_13_S2
  j ST_asc_j_13_S2
.balign 32
ST_asc_j_13_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_13_c3
ST_asc_j_13_S2:
  bnez s3, ST_asc_j_13_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_13_F2:
  la ra, ST_asc_j_13_S3
  j ST_asc_j_13_S3
.balign 32
ST_asc_j_13_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_13_c4
ST_asc_j_13_S3:
  bnez s3, ST_asc_j_13_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_13_F3:
  la ra, ST_asc_j_13_S4
  j ST_asc_j_13_S4
.balign 32
ST_asc_j_13_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_13_c5
ST_asc_j_13_S4:
  bnez s3, ST_asc_j_13_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_13_F4:
  la ra, ST_asc_j_13_S5
  j ST_asc_j_13_S5
.balign 32
ST_asc_j_13_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_13_c6
ST_asc_j_13_S5:
  bnez s3, ST_asc_j_13_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_13_F5:
  la ra, ST_asc_j_13_S6
  j ST_asc_j_13_S6
.balign 32
ST_asc_j_13_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_13_c7
ST_asc_j_13_S6:
  bnez s3, ST_asc_j_13_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_13_F6:
  la ra, ST_asc_j_13_S7
  j ST_asc_j_13_S7
.balign 32
ST_asc_j_13_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_13_c8
ST_asc_j_13_S7:
  bnez s3, ST_asc_j_13_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_13_F7:
  la ra, ST_asc_j_13_S8
  j ST_asc_j_13_S8
.balign 32
ST_asc_j_13_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_13_c9
ST_asc_j_13_S8:
  bnez s3, ST_asc_j_13_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_13_F8:
  la ra, ST_asc_j_13_S9
  j ST_asc_j_13_S9
.balign 32
ST_asc_j_13_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_13_c10
ST_asc_j_13_S9:
  bnez s3, ST_asc_j_13_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_13_F9:
  la ra, ST_asc_j_13_S10
  j ST_asc_j_13_S10
.balign 32
ST_asc_j_13_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_13_c11
ST_asc_j_13_S10:
  bnez s3, ST_asc_j_13_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_13_F10:
  la ra, ST_asc_j_13_S11
  j ST_asc_j_13_S11
.balign 32
ST_asc_j_13_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_13_c12
ST_asc_j_13_S11:
  bnez s3, ST_asc_j_13_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_13_F11:
  la ra, ST_asc_j_13_S12
  j ST_asc_j_13_S12
.balign 32
ST_asc_j_13_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_13_c13
ST_asc_j_13_S12:
  bnez s3, ST_asc_j_13_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_13_F12:
  la ra, ST_asc_j_13_D0
  j ST_asc_j_13_D0
.balign 32
ST_asc_j_13_c13:
  ret
.globl ST_asc_j_13
.balign 64
ST_asc_j_13:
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
ST_asc_j_13_loop:
  li s3, 0
  jal ra, ST_asc_j_13_c1
ST_asc_j_13_D0:
  bnez s3, ST_asc_j_13_after
  li s3, 1
  la ra, ST_asc_j_13_S1
  j ST_asc_j_13_S1
ST_asc_j_13_after:
  addi s0, s0, -1
  bnez s0, ST_asc_j_13_loop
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
.balign 32
ST_asc_ret_16_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_16_c2
ST_asc_ret_16_S1:
  bnez s3, ST_asc_ret_16_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_16_F1:
  la ra, ST_asc_ret_16_S2
  ret
.balign 32
ST_asc_ret_16_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_16_c3
ST_asc_ret_16_S2:
  bnez s3, ST_asc_ret_16_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_16_F2:
  la ra, ST_asc_ret_16_S3
  ret
.balign 32
ST_asc_ret_16_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_16_c4
ST_asc_ret_16_S3:
  bnez s3, ST_asc_ret_16_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_16_F3:
  la ra, ST_asc_ret_16_S4
  ret
.balign 32
ST_asc_ret_16_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_16_c5
ST_asc_ret_16_S4:
  bnez s3, ST_asc_ret_16_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_16_F4:
  la ra, ST_asc_ret_16_S5
  ret
.balign 32
ST_asc_ret_16_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_16_c6
ST_asc_ret_16_S5:
  bnez s3, ST_asc_ret_16_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_16_F5:
  la ra, ST_asc_ret_16_S6
  ret
.balign 32
ST_asc_ret_16_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_16_c7
ST_asc_ret_16_S6:
  bnez s3, ST_asc_ret_16_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_16_F6:
  la ra, ST_asc_ret_16_S7
  ret
.balign 32
ST_asc_ret_16_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_16_c8
ST_asc_ret_16_S7:
  bnez s3, ST_asc_ret_16_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_16_F7:
  la ra, ST_asc_ret_16_S8
  ret
.balign 32
ST_asc_ret_16_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_16_c9
ST_asc_ret_16_S8:
  bnez s3, ST_asc_ret_16_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_16_F8:
  la ra, ST_asc_ret_16_S9
  ret
.balign 32
ST_asc_ret_16_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_16_c10
ST_asc_ret_16_S9:
  bnez s3, ST_asc_ret_16_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_16_F9:
  la ra, ST_asc_ret_16_S10
  ret
.balign 32
ST_asc_ret_16_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_16_c11
ST_asc_ret_16_S10:
  bnez s3, ST_asc_ret_16_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_16_F10:
  la ra, ST_asc_ret_16_S11
  ret
.balign 32
ST_asc_ret_16_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_16_c12
ST_asc_ret_16_S11:
  bnez s3, ST_asc_ret_16_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_16_F11:
  la ra, ST_asc_ret_16_S12
  ret
.balign 32
ST_asc_ret_16_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_16_c13
ST_asc_ret_16_S12:
  bnez s3, ST_asc_ret_16_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_16_F12:
  la ra, ST_asc_ret_16_S13
  ret
.balign 32
ST_asc_ret_16_c13:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_16_c14
ST_asc_ret_16_S13:
  bnez s3, ST_asc_ret_16_F13
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_16_F13:
  la ra, ST_asc_ret_16_S14
  ret
.balign 32
ST_asc_ret_16_c14:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_16_c15
ST_asc_ret_16_S14:
  bnez s3, ST_asc_ret_16_F14
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_16_F14:
  la ra, ST_asc_ret_16_S15
  ret
.balign 32
ST_asc_ret_16_c15:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_ret_16_c16
ST_asc_ret_16_S15:
  bnez s3, ST_asc_ret_16_F15
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_ret_16_F15:
  la ra, ST_asc_ret_16_D0
  ret
.balign 32
ST_asc_ret_16_c16:
  ret
.globl ST_asc_ret_16
.balign 64
ST_asc_ret_16:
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
ST_asc_ret_16_loop:
  li s3, 0
  jal ra, ST_asc_ret_16_c1
ST_asc_ret_16_D0:
  bnez s3, ST_asc_ret_16_after
  li s3, 1
  la ra, ST_asc_ret_16_S1
  ret
ST_asc_ret_16_after:
  addi s0, s0, -1
  bnez s0, ST_asc_ret_16_loop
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
.balign 32
ST_asc_j_16_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_16_c2
ST_asc_j_16_S1:
  bnez s3, ST_asc_j_16_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_16_F1:
  la ra, ST_asc_j_16_S2
  j ST_asc_j_16_S2
.balign 32
ST_asc_j_16_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_16_c3
ST_asc_j_16_S2:
  bnez s3, ST_asc_j_16_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_16_F2:
  la ra, ST_asc_j_16_S3
  j ST_asc_j_16_S3
.balign 32
ST_asc_j_16_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_16_c4
ST_asc_j_16_S3:
  bnez s3, ST_asc_j_16_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_16_F3:
  la ra, ST_asc_j_16_S4
  j ST_asc_j_16_S4
.balign 32
ST_asc_j_16_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_16_c5
ST_asc_j_16_S4:
  bnez s3, ST_asc_j_16_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_16_F4:
  la ra, ST_asc_j_16_S5
  j ST_asc_j_16_S5
.balign 32
ST_asc_j_16_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_16_c6
ST_asc_j_16_S5:
  bnez s3, ST_asc_j_16_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_16_F5:
  la ra, ST_asc_j_16_S6
  j ST_asc_j_16_S6
.balign 32
ST_asc_j_16_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_16_c7
ST_asc_j_16_S6:
  bnez s3, ST_asc_j_16_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_16_F6:
  la ra, ST_asc_j_16_S7
  j ST_asc_j_16_S7
.balign 32
ST_asc_j_16_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_16_c8
ST_asc_j_16_S7:
  bnez s3, ST_asc_j_16_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_16_F7:
  la ra, ST_asc_j_16_S8
  j ST_asc_j_16_S8
.balign 32
ST_asc_j_16_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_16_c9
ST_asc_j_16_S8:
  bnez s3, ST_asc_j_16_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_16_F8:
  la ra, ST_asc_j_16_S9
  j ST_asc_j_16_S9
.balign 32
ST_asc_j_16_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_16_c10
ST_asc_j_16_S9:
  bnez s3, ST_asc_j_16_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_16_F9:
  la ra, ST_asc_j_16_S10
  j ST_asc_j_16_S10
.balign 32
ST_asc_j_16_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_16_c11
ST_asc_j_16_S10:
  bnez s3, ST_asc_j_16_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_16_F10:
  la ra, ST_asc_j_16_S11
  j ST_asc_j_16_S11
.balign 32
ST_asc_j_16_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_16_c12
ST_asc_j_16_S11:
  bnez s3, ST_asc_j_16_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_16_F11:
  la ra, ST_asc_j_16_S12
  j ST_asc_j_16_S12
.balign 32
ST_asc_j_16_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_16_c13
ST_asc_j_16_S12:
  bnez s3, ST_asc_j_16_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_16_F12:
  la ra, ST_asc_j_16_S13
  j ST_asc_j_16_S13
.balign 32
ST_asc_j_16_c13:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_16_c14
ST_asc_j_16_S13:
  bnez s3, ST_asc_j_16_F13
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_16_F13:
  la ra, ST_asc_j_16_S14
  j ST_asc_j_16_S14
.balign 32
ST_asc_j_16_c14:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_16_c15
ST_asc_j_16_S14:
  bnez s3, ST_asc_j_16_F14
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_16_F14:
  la ra, ST_asc_j_16_S15
  j ST_asc_j_16_S15
.balign 32
ST_asc_j_16_c15:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, ST_asc_j_16_c16
ST_asc_j_16_S15:
  bnez s3, ST_asc_j_16_F15
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
ST_asc_j_16_F15:
  la ra, ST_asc_j_16_D0
  j ST_asc_j_16_D0
.balign 32
ST_asc_j_16_c16:
  ret
.globl ST_asc_j_16
.balign 64
ST_asc_j_16:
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
ST_asc_j_16_loop:
  li s3, 0
  jal ra, ST_asc_j_16_c1
ST_asc_j_16_D0:
  bnez s3, ST_asc_j_16_after
  li s3, 1
  la ra, ST_asc_j_16_S1
  j ST_asc_j_16_S1
ST_asc_j_16_after:
  addi s0, s0, -1
  bnez s0, ST_asc_j_16_loop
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
.globl UQ1_ret
.balign 64
UQ1_ret:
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
UQ1_ret_loop:
.balign 64
  la ra, UQ1_ret_0_t
  ret
  .word 0
  .word 0
  .word 0
UQ1_ret_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UQ1_ret_loop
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
.globl UQ1_j
.balign 64
UQ1_j:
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
UQ1_j_loop:
.balign 64
  la ra, UQ1_j_0_t
  j UQ1_j_0_t
  .word 0
  .word 0
  .word 0
UQ1_j_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UQ1_j_loop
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
.globl UQ1_jr
.balign 64
UQ1_jr:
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
UQ1_jr_loop:
.balign 64
  la t1, UQ1_jr_0_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ1_jr_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UQ1_jr_loop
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
.globl UQ2_ret
.balign 64
UQ2_ret:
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
UQ2_ret_loop:
.balign 64
  la ra, UQ2_ret_0_t
  ret
  .word 0
  .word 0
  .word 0
UQ2_ret_0_t:
  nop
.balign 64
  la ra, UQ2_ret_1_t
  ret
  .word 0
  .word 0
  .word 0
UQ2_ret_1_t:
  nop
  addi s0, s0, -1
  bnez s0, UQ2_ret_loop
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
.globl UQ2_j
.balign 64
UQ2_j:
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
UQ2_j_loop:
.balign 64
  la ra, UQ2_j_0_t
  j UQ2_j_0_t
  .word 0
  .word 0
  .word 0
UQ2_j_0_t:
  nop
.balign 64
  la ra, UQ2_j_1_t
  j UQ2_j_1_t
  .word 0
  .word 0
  .word 0
UQ2_j_1_t:
  nop
  addi s0, s0, -1
  bnez s0, UQ2_j_loop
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
.globl UQ2_jr
.balign 64
UQ2_jr:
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
UQ2_jr_loop:
.balign 64
  la t1, UQ2_jr_0_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ2_jr_0_t:
  nop
.balign 64
  la t1, UQ2_jr_1_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ2_jr_1_t:
  nop
  addi s0, s0, -1
  bnez s0, UQ2_jr_loop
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
.globl UQ4_ret
.balign 64
UQ4_ret:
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
UQ4_ret_loop:
.balign 64
  la ra, UQ4_ret_0_t
  ret
  .word 0
  .word 0
  .word 0
UQ4_ret_0_t:
  nop
.balign 64
  la ra, UQ4_ret_1_t
  ret
  .word 0
  .word 0
  .word 0
UQ4_ret_1_t:
  nop
.balign 64
  la ra, UQ4_ret_2_t
  ret
  .word 0
  .word 0
  .word 0
UQ4_ret_2_t:
  nop
.balign 64
  la ra, UQ4_ret_3_t
  ret
  .word 0
  .word 0
  .word 0
UQ4_ret_3_t:
  nop
  addi s0, s0, -1
  bnez s0, UQ4_ret_loop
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
.globl UQ4_j
.balign 64
UQ4_j:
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
UQ4_j_loop:
.balign 64
  la ra, UQ4_j_0_t
  j UQ4_j_0_t
  .word 0
  .word 0
  .word 0
UQ4_j_0_t:
  nop
.balign 64
  la ra, UQ4_j_1_t
  j UQ4_j_1_t
  .word 0
  .word 0
  .word 0
UQ4_j_1_t:
  nop
.balign 64
  la ra, UQ4_j_2_t
  j UQ4_j_2_t
  .word 0
  .word 0
  .word 0
UQ4_j_2_t:
  nop
.balign 64
  la ra, UQ4_j_3_t
  j UQ4_j_3_t
  .word 0
  .word 0
  .word 0
UQ4_j_3_t:
  nop
  addi s0, s0, -1
  bnez s0, UQ4_j_loop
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
.globl UQ4_jr
.balign 64
UQ4_jr:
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
UQ4_jr_loop:
.balign 64
  la t1, UQ4_jr_0_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ4_jr_0_t:
  nop
.balign 64
  la t1, UQ4_jr_1_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ4_jr_1_t:
  nop
.balign 64
  la t1, UQ4_jr_2_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ4_jr_2_t:
  nop
.balign 64
  la t1, UQ4_jr_3_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ4_jr_3_t:
  nop
  addi s0, s0, -1
  bnez s0, UQ4_jr_loop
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
.globl UQ16_ret
.balign 64
UQ16_ret:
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
UQ16_ret_loop:
.balign 64
  la ra, UQ16_ret_0_t
  ret
  .word 0
  .word 0
  .word 0
UQ16_ret_0_t:
  nop
.balign 64
  la ra, UQ16_ret_1_t
  ret
  .word 0
  .word 0
  .word 0
UQ16_ret_1_t:
  nop
.balign 64
  la ra, UQ16_ret_2_t
  ret
  .word 0
  .word 0
  .word 0
UQ16_ret_2_t:
  nop
.balign 64
  la ra, UQ16_ret_3_t
  ret
  .word 0
  .word 0
  .word 0
UQ16_ret_3_t:
  nop
.balign 64
  la ra, UQ16_ret_4_t
  ret
  .word 0
  .word 0
  .word 0
UQ16_ret_4_t:
  nop
.balign 64
  la ra, UQ16_ret_5_t
  ret
  .word 0
  .word 0
  .word 0
UQ16_ret_5_t:
  nop
.balign 64
  la ra, UQ16_ret_6_t
  ret
  .word 0
  .word 0
  .word 0
UQ16_ret_6_t:
  nop
.balign 64
  la ra, UQ16_ret_7_t
  ret
  .word 0
  .word 0
  .word 0
UQ16_ret_7_t:
  nop
.balign 64
  la ra, UQ16_ret_8_t
  ret
  .word 0
  .word 0
  .word 0
UQ16_ret_8_t:
  nop
.balign 64
  la ra, UQ16_ret_9_t
  ret
  .word 0
  .word 0
  .word 0
UQ16_ret_9_t:
  nop
.balign 64
  la ra, UQ16_ret_10_t
  ret
  .word 0
  .word 0
  .word 0
UQ16_ret_10_t:
  nop
.balign 64
  la ra, UQ16_ret_11_t
  ret
  .word 0
  .word 0
  .word 0
UQ16_ret_11_t:
  nop
.balign 64
  la ra, UQ16_ret_12_t
  ret
  .word 0
  .word 0
  .word 0
UQ16_ret_12_t:
  nop
.balign 64
  la ra, UQ16_ret_13_t
  ret
  .word 0
  .word 0
  .word 0
UQ16_ret_13_t:
  nop
.balign 64
  la ra, UQ16_ret_14_t
  ret
  .word 0
  .word 0
  .word 0
UQ16_ret_14_t:
  nop
.balign 64
  la ra, UQ16_ret_15_t
  ret
  .word 0
  .word 0
  .word 0
UQ16_ret_15_t:
  nop
  addi s0, s0, -1
  bnez s0, UQ16_ret_loop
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
.globl UQ16_j
.balign 64
UQ16_j:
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
UQ16_j_loop:
.balign 64
  la ra, UQ16_j_0_t
  j UQ16_j_0_t
  .word 0
  .word 0
  .word 0
UQ16_j_0_t:
  nop
.balign 64
  la ra, UQ16_j_1_t
  j UQ16_j_1_t
  .word 0
  .word 0
  .word 0
UQ16_j_1_t:
  nop
.balign 64
  la ra, UQ16_j_2_t
  j UQ16_j_2_t
  .word 0
  .word 0
  .word 0
UQ16_j_2_t:
  nop
.balign 64
  la ra, UQ16_j_3_t
  j UQ16_j_3_t
  .word 0
  .word 0
  .word 0
UQ16_j_3_t:
  nop
.balign 64
  la ra, UQ16_j_4_t
  j UQ16_j_4_t
  .word 0
  .word 0
  .word 0
UQ16_j_4_t:
  nop
.balign 64
  la ra, UQ16_j_5_t
  j UQ16_j_5_t
  .word 0
  .word 0
  .word 0
UQ16_j_5_t:
  nop
.balign 64
  la ra, UQ16_j_6_t
  j UQ16_j_6_t
  .word 0
  .word 0
  .word 0
UQ16_j_6_t:
  nop
.balign 64
  la ra, UQ16_j_7_t
  j UQ16_j_7_t
  .word 0
  .word 0
  .word 0
UQ16_j_7_t:
  nop
.balign 64
  la ra, UQ16_j_8_t
  j UQ16_j_8_t
  .word 0
  .word 0
  .word 0
UQ16_j_8_t:
  nop
.balign 64
  la ra, UQ16_j_9_t
  j UQ16_j_9_t
  .word 0
  .word 0
  .word 0
UQ16_j_9_t:
  nop
.balign 64
  la ra, UQ16_j_10_t
  j UQ16_j_10_t
  .word 0
  .word 0
  .word 0
UQ16_j_10_t:
  nop
.balign 64
  la ra, UQ16_j_11_t
  j UQ16_j_11_t
  .word 0
  .word 0
  .word 0
UQ16_j_11_t:
  nop
.balign 64
  la ra, UQ16_j_12_t
  j UQ16_j_12_t
  .word 0
  .word 0
  .word 0
UQ16_j_12_t:
  nop
.balign 64
  la ra, UQ16_j_13_t
  j UQ16_j_13_t
  .word 0
  .word 0
  .word 0
UQ16_j_13_t:
  nop
.balign 64
  la ra, UQ16_j_14_t
  j UQ16_j_14_t
  .word 0
  .word 0
  .word 0
UQ16_j_14_t:
  nop
.balign 64
  la ra, UQ16_j_15_t
  j UQ16_j_15_t
  .word 0
  .word 0
  .word 0
UQ16_j_15_t:
  nop
  addi s0, s0, -1
  bnez s0, UQ16_j_loop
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
.globl UQ16_jr
.balign 64
UQ16_jr:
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
UQ16_jr_loop:
.balign 64
  la t1, UQ16_jr_0_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ16_jr_0_t:
  nop
.balign 64
  la t1, UQ16_jr_1_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ16_jr_1_t:
  nop
.balign 64
  la t1, UQ16_jr_2_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ16_jr_2_t:
  nop
.balign 64
  la t1, UQ16_jr_3_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ16_jr_3_t:
  nop
.balign 64
  la t1, UQ16_jr_4_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ16_jr_4_t:
  nop
.balign 64
  la t1, UQ16_jr_5_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ16_jr_5_t:
  nop
.balign 64
  la t1, UQ16_jr_6_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ16_jr_6_t:
  nop
.balign 64
  la t1, UQ16_jr_7_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ16_jr_7_t:
  nop
.balign 64
  la t1, UQ16_jr_8_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ16_jr_8_t:
  nop
.balign 64
  la t1, UQ16_jr_9_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ16_jr_9_t:
  nop
.balign 64
  la t1, UQ16_jr_10_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ16_jr_10_t:
  nop
.balign 64
  la t1, UQ16_jr_11_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ16_jr_11_t:
  nop
.balign 64
  la t1, UQ16_jr_12_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ16_jr_12_t:
  nop
.balign 64
  la t1, UQ16_jr_13_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ16_jr_13_t:
  nop
.balign 64
  la t1, UQ16_jr_14_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ16_jr_14_t:
  nop
.balign 64
  la t1, UQ16_jr_15_t
  jr t1
  .word 0
  .word 0
  .word 0
UQ16_jr_15_t:
  nop
  addi s0, s0, -1
  bnez s0, UQ16_jr_loop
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
.globl UH16_ret
.balign 64
UH16_ret:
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
UH16_ret_loop:
.balign 64
  bnez zero, UH16_ret_0_h0
  nop
UH16_ret_0_h0:
  bnez zero, UH16_ret_0_h1
  nop
UH16_ret_0_h1:
  bnez zero, UH16_ret_0_h2
  nop
UH16_ret_0_h2:
  bnez zero, UH16_ret_0_h3
  nop
UH16_ret_0_h3:
  la ra, UH16_ret_0_t
  ret
  .word 0
  .word 0
  .word 0
UH16_ret_0_t:
  nop
.balign 64
  beqz zero, UH16_ret_1_h0
  nop
UH16_ret_1_h0:
  bnez zero, UH16_ret_1_h1
  nop
UH16_ret_1_h1:
  bnez zero, UH16_ret_1_h2
  nop
UH16_ret_1_h2:
  bnez zero, UH16_ret_1_h3
  nop
UH16_ret_1_h3:
  la ra, UH16_ret_1_t
  ret
  .word 0
  .word 0
  .word 0
UH16_ret_1_t:
  nop
.balign 64
  bnez zero, UH16_ret_2_h0
  nop
UH16_ret_2_h0:
  beqz zero, UH16_ret_2_h1
  nop
UH16_ret_2_h1:
  bnez zero, UH16_ret_2_h2
  nop
UH16_ret_2_h2:
  bnez zero, UH16_ret_2_h3
  nop
UH16_ret_2_h3:
  la ra, UH16_ret_2_t
  ret
  .word 0
  .word 0
  .word 0
UH16_ret_2_t:
  nop
.balign 64
  beqz zero, UH16_ret_3_h0
  nop
UH16_ret_3_h0:
  beqz zero, UH16_ret_3_h1
  nop
UH16_ret_3_h1:
  bnez zero, UH16_ret_3_h2
  nop
UH16_ret_3_h2:
  bnez zero, UH16_ret_3_h3
  nop
UH16_ret_3_h3:
  la ra, UH16_ret_3_t
  ret
  .word 0
  .word 0
  .word 0
UH16_ret_3_t:
  nop
.balign 64
  bnez zero, UH16_ret_4_h0
  nop
UH16_ret_4_h0:
  bnez zero, UH16_ret_4_h1
  nop
UH16_ret_4_h1:
  beqz zero, UH16_ret_4_h2
  nop
UH16_ret_4_h2:
  bnez zero, UH16_ret_4_h3
  nop
UH16_ret_4_h3:
  la ra, UH16_ret_4_t
  ret
  .word 0
  .word 0
  .word 0
UH16_ret_4_t:
  nop
.balign 64
  beqz zero, UH16_ret_5_h0
  nop
UH16_ret_5_h0:
  bnez zero, UH16_ret_5_h1
  nop
UH16_ret_5_h1:
  beqz zero, UH16_ret_5_h2
  nop
UH16_ret_5_h2:
  bnez zero, UH16_ret_5_h3
  nop
UH16_ret_5_h3:
  la ra, UH16_ret_5_t
  ret
  .word 0
  .word 0
  .word 0
UH16_ret_5_t:
  nop
.balign 64
  bnez zero, UH16_ret_6_h0
  nop
UH16_ret_6_h0:
  beqz zero, UH16_ret_6_h1
  nop
UH16_ret_6_h1:
  beqz zero, UH16_ret_6_h2
  nop
UH16_ret_6_h2:
  bnez zero, UH16_ret_6_h3
  nop
UH16_ret_6_h3:
  la ra, UH16_ret_6_t
  ret
  .word 0
  .word 0
  .word 0
UH16_ret_6_t:
  nop
.balign 64
  beqz zero, UH16_ret_7_h0
  nop
UH16_ret_7_h0:
  beqz zero, UH16_ret_7_h1
  nop
UH16_ret_7_h1:
  beqz zero, UH16_ret_7_h2
  nop
UH16_ret_7_h2:
  bnez zero, UH16_ret_7_h3
  nop
UH16_ret_7_h3:
  la ra, UH16_ret_7_t
  ret
  .word 0
  .word 0
  .word 0
UH16_ret_7_t:
  nop
.balign 64
  bnez zero, UH16_ret_8_h0
  nop
UH16_ret_8_h0:
  bnez zero, UH16_ret_8_h1
  nop
UH16_ret_8_h1:
  bnez zero, UH16_ret_8_h2
  nop
UH16_ret_8_h2:
  beqz zero, UH16_ret_8_h3
  nop
UH16_ret_8_h3:
  la ra, UH16_ret_8_t
  ret
  .word 0
  .word 0
  .word 0
UH16_ret_8_t:
  nop
.balign 64
  beqz zero, UH16_ret_9_h0
  nop
UH16_ret_9_h0:
  bnez zero, UH16_ret_9_h1
  nop
UH16_ret_9_h1:
  bnez zero, UH16_ret_9_h2
  nop
UH16_ret_9_h2:
  beqz zero, UH16_ret_9_h3
  nop
UH16_ret_9_h3:
  la ra, UH16_ret_9_t
  ret
  .word 0
  .word 0
  .word 0
UH16_ret_9_t:
  nop
.balign 64
  bnez zero, UH16_ret_10_h0
  nop
UH16_ret_10_h0:
  beqz zero, UH16_ret_10_h1
  nop
UH16_ret_10_h1:
  bnez zero, UH16_ret_10_h2
  nop
UH16_ret_10_h2:
  beqz zero, UH16_ret_10_h3
  nop
UH16_ret_10_h3:
  la ra, UH16_ret_10_t
  ret
  .word 0
  .word 0
  .word 0
UH16_ret_10_t:
  nop
.balign 64
  beqz zero, UH16_ret_11_h0
  nop
UH16_ret_11_h0:
  beqz zero, UH16_ret_11_h1
  nop
UH16_ret_11_h1:
  bnez zero, UH16_ret_11_h2
  nop
UH16_ret_11_h2:
  beqz zero, UH16_ret_11_h3
  nop
UH16_ret_11_h3:
  la ra, UH16_ret_11_t
  ret
  .word 0
  .word 0
  .word 0
UH16_ret_11_t:
  nop
.balign 64
  bnez zero, UH16_ret_12_h0
  nop
UH16_ret_12_h0:
  bnez zero, UH16_ret_12_h1
  nop
UH16_ret_12_h1:
  beqz zero, UH16_ret_12_h2
  nop
UH16_ret_12_h2:
  beqz zero, UH16_ret_12_h3
  nop
UH16_ret_12_h3:
  la ra, UH16_ret_12_t
  ret
  .word 0
  .word 0
  .word 0
UH16_ret_12_t:
  nop
.balign 64
  beqz zero, UH16_ret_13_h0
  nop
UH16_ret_13_h0:
  bnez zero, UH16_ret_13_h1
  nop
UH16_ret_13_h1:
  beqz zero, UH16_ret_13_h2
  nop
UH16_ret_13_h2:
  beqz zero, UH16_ret_13_h3
  nop
UH16_ret_13_h3:
  la ra, UH16_ret_13_t
  ret
  .word 0
  .word 0
  .word 0
UH16_ret_13_t:
  nop
.balign 64
  bnez zero, UH16_ret_14_h0
  nop
UH16_ret_14_h0:
  beqz zero, UH16_ret_14_h1
  nop
UH16_ret_14_h1:
  beqz zero, UH16_ret_14_h2
  nop
UH16_ret_14_h2:
  beqz zero, UH16_ret_14_h3
  nop
UH16_ret_14_h3:
  la ra, UH16_ret_14_t
  ret
  .word 0
  .word 0
  .word 0
UH16_ret_14_t:
  nop
.balign 64
  beqz zero, UH16_ret_15_h0
  nop
UH16_ret_15_h0:
  beqz zero, UH16_ret_15_h1
  nop
UH16_ret_15_h1:
  beqz zero, UH16_ret_15_h2
  nop
UH16_ret_15_h2:
  beqz zero, UH16_ret_15_h3
  nop
UH16_ret_15_h3:
  la ra, UH16_ret_15_t
  ret
  .word 0
  .word 0
  .word 0
UH16_ret_15_t:
  nop
  addi s0, s0, -1
  bnez s0, UH16_ret_loop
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
.globl UH16_j
.balign 64
UH16_j:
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
UH16_j_loop:
.balign 64
  bnez zero, UH16_j_0_h0
  nop
UH16_j_0_h0:
  bnez zero, UH16_j_0_h1
  nop
UH16_j_0_h1:
  bnez zero, UH16_j_0_h2
  nop
UH16_j_0_h2:
  bnez zero, UH16_j_0_h3
  nop
UH16_j_0_h3:
  la ra, UH16_j_0_t
  j UH16_j_0_t
  .word 0
  .word 0
  .word 0
UH16_j_0_t:
  nop
.balign 64
  beqz zero, UH16_j_1_h0
  nop
UH16_j_1_h0:
  bnez zero, UH16_j_1_h1
  nop
UH16_j_1_h1:
  bnez zero, UH16_j_1_h2
  nop
UH16_j_1_h2:
  bnez zero, UH16_j_1_h3
  nop
UH16_j_1_h3:
  la ra, UH16_j_1_t
  j UH16_j_1_t
  .word 0
  .word 0
  .word 0
UH16_j_1_t:
  nop
.balign 64
  bnez zero, UH16_j_2_h0
  nop
UH16_j_2_h0:
  beqz zero, UH16_j_2_h1
  nop
UH16_j_2_h1:
  bnez zero, UH16_j_2_h2
  nop
UH16_j_2_h2:
  bnez zero, UH16_j_2_h3
  nop
UH16_j_2_h3:
  la ra, UH16_j_2_t
  j UH16_j_2_t
  .word 0
  .word 0
  .word 0
UH16_j_2_t:
  nop
.balign 64
  beqz zero, UH16_j_3_h0
  nop
UH16_j_3_h0:
  beqz zero, UH16_j_3_h1
  nop
UH16_j_3_h1:
  bnez zero, UH16_j_3_h2
  nop
UH16_j_3_h2:
  bnez zero, UH16_j_3_h3
  nop
UH16_j_3_h3:
  la ra, UH16_j_3_t
  j UH16_j_3_t
  .word 0
  .word 0
  .word 0
UH16_j_3_t:
  nop
.balign 64
  bnez zero, UH16_j_4_h0
  nop
UH16_j_4_h0:
  bnez zero, UH16_j_4_h1
  nop
UH16_j_4_h1:
  beqz zero, UH16_j_4_h2
  nop
UH16_j_4_h2:
  bnez zero, UH16_j_4_h3
  nop
UH16_j_4_h3:
  la ra, UH16_j_4_t
  j UH16_j_4_t
  .word 0
  .word 0
  .word 0
UH16_j_4_t:
  nop
.balign 64
  beqz zero, UH16_j_5_h0
  nop
UH16_j_5_h0:
  bnez zero, UH16_j_5_h1
  nop
UH16_j_5_h1:
  beqz zero, UH16_j_5_h2
  nop
UH16_j_5_h2:
  bnez zero, UH16_j_5_h3
  nop
UH16_j_5_h3:
  la ra, UH16_j_5_t
  j UH16_j_5_t
  .word 0
  .word 0
  .word 0
UH16_j_5_t:
  nop
.balign 64
  bnez zero, UH16_j_6_h0
  nop
UH16_j_6_h0:
  beqz zero, UH16_j_6_h1
  nop
UH16_j_6_h1:
  beqz zero, UH16_j_6_h2
  nop
UH16_j_6_h2:
  bnez zero, UH16_j_6_h3
  nop
UH16_j_6_h3:
  la ra, UH16_j_6_t
  j UH16_j_6_t
  .word 0
  .word 0
  .word 0
UH16_j_6_t:
  nop
.balign 64
  beqz zero, UH16_j_7_h0
  nop
UH16_j_7_h0:
  beqz zero, UH16_j_7_h1
  nop
UH16_j_7_h1:
  beqz zero, UH16_j_7_h2
  nop
UH16_j_7_h2:
  bnez zero, UH16_j_7_h3
  nop
UH16_j_7_h3:
  la ra, UH16_j_7_t
  j UH16_j_7_t
  .word 0
  .word 0
  .word 0
UH16_j_7_t:
  nop
.balign 64
  bnez zero, UH16_j_8_h0
  nop
UH16_j_8_h0:
  bnez zero, UH16_j_8_h1
  nop
UH16_j_8_h1:
  bnez zero, UH16_j_8_h2
  nop
UH16_j_8_h2:
  beqz zero, UH16_j_8_h3
  nop
UH16_j_8_h3:
  la ra, UH16_j_8_t
  j UH16_j_8_t
  .word 0
  .word 0
  .word 0
UH16_j_8_t:
  nop
.balign 64
  beqz zero, UH16_j_9_h0
  nop
UH16_j_9_h0:
  bnez zero, UH16_j_9_h1
  nop
UH16_j_9_h1:
  bnez zero, UH16_j_9_h2
  nop
UH16_j_9_h2:
  beqz zero, UH16_j_9_h3
  nop
UH16_j_9_h3:
  la ra, UH16_j_9_t
  j UH16_j_9_t
  .word 0
  .word 0
  .word 0
UH16_j_9_t:
  nop
.balign 64
  bnez zero, UH16_j_10_h0
  nop
UH16_j_10_h0:
  beqz zero, UH16_j_10_h1
  nop
UH16_j_10_h1:
  bnez zero, UH16_j_10_h2
  nop
UH16_j_10_h2:
  beqz zero, UH16_j_10_h3
  nop
UH16_j_10_h3:
  la ra, UH16_j_10_t
  j UH16_j_10_t
  .word 0
  .word 0
  .word 0
UH16_j_10_t:
  nop
.balign 64
  beqz zero, UH16_j_11_h0
  nop
UH16_j_11_h0:
  beqz zero, UH16_j_11_h1
  nop
UH16_j_11_h1:
  bnez zero, UH16_j_11_h2
  nop
UH16_j_11_h2:
  beqz zero, UH16_j_11_h3
  nop
UH16_j_11_h3:
  la ra, UH16_j_11_t
  j UH16_j_11_t
  .word 0
  .word 0
  .word 0
UH16_j_11_t:
  nop
.balign 64
  bnez zero, UH16_j_12_h0
  nop
UH16_j_12_h0:
  bnez zero, UH16_j_12_h1
  nop
UH16_j_12_h1:
  beqz zero, UH16_j_12_h2
  nop
UH16_j_12_h2:
  beqz zero, UH16_j_12_h3
  nop
UH16_j_12_h3:
  la ra, UH16_j_12_t
  j UH16_j_12_t
  .word 0
  .word 0
  .word 0
UH16_j_12_t:
  nop
.balign 64
  beqz zero, UH16_j_13_h0
  nop
UH16_j_13_h0:
  bnez zero, UH16_j_13_h1
  nop
UH16_j_13_h1:
  beqz zero, UH16_j_13_h2
  nop
UH16_j_13_h2:
  beqz zero, UH16_j_13_h3
  nop
UH16_j_13_h3:
  la ra, UH16_j_13_t
  j UH16_j_13_t
  .word 0
  .word 0
  .word 0
UH16_j_13_t:
  nop
.balign 64
  bnez zero, UH16_j_14_h0
  nop
UH16_j_14_h0:
  beqz zero, UH16_j_14_h1
  nop
UH16_j_14_h1:
  beqz zero, UH16_j_14_h2
  nop
UH16_j_14_h2:
  beqz zero, UH16_j_14_h3
  nop
UH16_j_14_h3:
  la ra, UH16_j_14_t
  j UH16_j_14_t
  .word 0
  .word 0
  .word 0
UH16_j_14_t:
  nop
.balign 64
  beqz zero, UH16_j_15_h0
  nop
UH16_j_15_h0:
  beqz zero, UH16_j_15_h1
  nop
UH16_j_15_h1:
  beqz zero, UH16_j_15_h2
  nop
UH16_j_15_h2:
  beqz zero, UH16_j_15_h3
  nop
UH16_j_15_h3:
  la ra, UH16_j_15_t
  j UH16_j_15_t
  .word 0
  .word 0
  .word 0
UH16_j_15_t:
  nop
  addi s0, s0, -1
  bnez s0, UH16_j_loop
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
.globl UH16_jr
.balign 64
UH16_jr:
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
UH16_jr_loop:
.balign 64
  bnez zero, UH16_jr_0_h0
  nop
UH16_jr_0_h0:
  bnez zero, UH16_jr_0_h1
  nop
UH16_jr_0_h1:
  bnez zero, UH16_jr_0_h2
  nop
UH16_jr_0_h2:
  bnez zero, UH16_jr_0_h3
  nop
UH16_jr_0_h3:
  la t1, UH16_jr_0_t
  jr t1
  .word 0
  .word 0
  .word 0
UH16_jr_0_t:
  nop
.balign 64
  beqz zero, UH16_jr_1_h0
  nop
UH16_jr_1_h0:
  bnez zero, UH16_jr_1_h1
  nop
UH16_jr_1_h1:
  bnez zero, UH16_jr_1_h2
  nop
UH16_jr_1_h2:
  bnez zero, UH16_jr_1_h3
  nop
UH16_jr_1_h3:
  la t1, UH16_jr_1_t
  jr t1
  .word 0
  .word 0
  .word 0
UH16_jr_1_t:
  nop
.balign 64
  bnez zero, UH16_jr_2_h0
  nop
UH16_jr_2_h0:
  beqz zero, UH16_jr_2_h1
  nop
UH16_jr_2_h1:
  bnez zero, UH16_jr_2_h2
  nop
UH16_jr_2_h2:
  bnez zero, UH16_jr_2_h3
  nop
UH16_jr_2_h3:
  la t1, UH16_jr_2_t
  jr t1
  .word 0
  .word 0
  .word 0
UH16_jr_2_t:
  nop
.balign 64
  beqz zero, UH16_jr_3_h0
  nop
UH16_jr_3_h0:
  beqz zero, UH16_jr_3_h1
  nop
UH16_jr_3_h1:
  bnez zero, UH16_jr_3_h2
  nop
UH16_jr_3_h2:
  bnez zero, UH16_jr_3_h3
  nop
UH16_jr_3_h3:
  la t1, UH16_jr_3_t
  jr t1
  .word 0
  .word 0
  .word 0
UH16_jr_3_t:
  nop
.balign 64
  bnez zero, UH16_jr_4_h0
  nop
UH16_jr_4_h0:
  bnez zero, UH16_jr_4_h1
  nop
UH16_jr_4_h1:
  beqz zero, UH16_jr_4_h2
  nop
UH16_jr_4_h2:
  bnez zero, UH16_jr_4_h3
  nop
UH16_jr_4_h3:
  la t1, UH16_jr_4_t
  jr t1
  .word 0
  .word 0
  .word 0
UH16_jr_4_t:
  nop
.balign 64
  beqz zero, UH16_jr_5_h0
  nop
UH16_jr_5_h0:
  bnez zero, UH16_jr_5_h1
  nop
UH16_jr_5_h1:
  beqz zero, UH16_jr_5_h2
  nop
UH16_jr_5_h2:
  bnez zero, UH16_jr_5_h3
  nop
UH16_jr_5_h3:
  la t1, UH16_jr_5_t
  jr t1
  .word 0
  .word 0
  .word 0
UH16_jr_5_t:
  nop
.balign 64
  bnez zero, UH16_jr_6_h0
  nop
UH16_jr_6_h0:
  beqz zero, UH16_jr_6_h1
  nop
UH16_jr_6_h1:
  beqz zero, UH16_jr_6_h2
  nop
UH16_jr_6_h2:
  bnez zero, UH16_jr_6_h3
  nop
UH16_jr_6_h3:
  la t1, UH16_jr_6_t
  jr t1
  .word 0
  .word 0
  .word 0
UH16_jr_6_t:
  nop
.balign 64
  beqz zero, UH16_jr_7_h0
  nop
UH16_jr_7_h0:
  beqz zero, UH16_jr_7_h1
  nop
UH16_jr_7_h1:
  beqz zero, UH16_jr_7_h2
  nop
UH16_jr_7_h2:
  bnez zero, UH16_jr_7_h3
  nop
UH16_jr_7_h3:
  la t1, UH16_jr_7_t
  jr t1
  .word 0
  .word 0
  .word 0
UH16_jr_7_t:
  nop
.balign 64
  bnez zero, UH16_jr_8_h0
  nop
UH16_jr_8_h0:
  bnez zero, UH16_jr_8_h1
  nop
UH16_jr_8_h1:
  bnez zero, UH16_jr_8_h2
  nop
UH16_jr_8_h2:
  beqz zero, UH16_jr_8_h3
  nop
UH16_jr_8_h3:
  la t1, UH16_jr_8_t
  jr t1
  .word 0
  .word 0
  .word 0
UH16_jr_8_t:
  nop
.balign 64
  beqz zero, UH16_jr_9_h0
  nop
UH16_jr_9_h0:
  bnez zero, UH16_jr_9_h1
  nop
UH16_jr_9_h1:
  bnez zero, UH16_jr_9_h2
  nop
UH16_jr_9_h2:
  beqz zero, UH16_jr_9_h3
  nop
UH16_jr_9_h3:
  la t1, UH16_jr_9_t
  jr t1
  .word 0
  .word 0
  .word 0
UH16_jr_9_t:
  nop
.balign 64
  bnez zero, UH16_jr_10_h0
  nop
UH16_jr_10_h0:
  beqz zero, UH16_jr_10_h1
  nop
UH16_jr_10_h1:
  bnez zero, UH16_jr_10_h2
  nop
UH16_jr_10_h2:
  beqz zero, UH16_jr_10_h3
  nop
UH16_jr_10_h3:
  la t1, UH16_jr_10_t
  jr t1
  .word 0
  .word 0
  .word 0
UH16_jr_10_t:
  nop
.balign 64
  beqz zero, UH16_jr_11_h0
  nop
UH16_jr_11_h0:
  beqz zero, UH16_jr_11_h1
  nop
UH16_jr_11_h1:
  bnez zero, UH16_jr_11_h2
  nop
UH16_jr_11_h2:
  beqz zero, UH16_jr_11_h3
  nop
UH16_jr_11_h3:
  la t1, UH16_jr_11_t
  jr t1
  .word 0
  .word 0
  .word 0
UH16_jr_11_t:
  nop
.balign 64
  bnez zero, UH16_jr_12_h0
  nop
UH16_jr_12_h0:
  bnez zero, UH16_jr_12_h1
  nop
UH16_jr_12_h1:
  beqz zero, UH16_jr_12_h2
  nop
UH16_jr_12_h2:
  beqz zero, UH16_jr_12_h3
  nop
UH16_jr_12_h3:
  la t1, UH16_jr_12_t
  jr t1
  .word 0
  .word 0
  .word 0
UH16_jr_12_t:
  nop
.balign 64
  beqz zero, UH16_jr_13_h0
  nop
UH16_jr_13_h0:
  bnez zero, UH16_jr_13_h1
  nop
UH16_jr_13_h1:
  beqz zero, UH16_jr_13_h2
  nop
UH16_jr_13_h2:
  beqz zero, UH16_jr_13_h3
  nop
UH16_jr_13_h3:
  la t1, UH16_jr_13_t
  jr t1
  .word 0
  .word 0
  .word 0
UH16_jr_13_t:
  nop
.balign 64
  bnez zero, UH16_jr_14_h0
  nop
UH16_jr_14_h0:
  beqz zero, UH16_jr_14_h1
  nop
UH16_jr_14_h1:
  beqz zero, UH16_jr_14_h2
  nop
UH16_jr_14_h2:
  beqz zero, UH16_jr_14_h3
  nop
UH16_jr_14_h3:
  la t1, UH16_jr_14_t
  jr t1
  .word 0
  .word 0
  .word 0
UH16_jr_14_t:
  nop
.balign 64
  beqz zero, UH16_jr_15_h0
  nop
UH16_jr_15_h0:
  beqz zero, UH16_jr_15_h1
  nop
UH16_jr_15_h1:
  beqz zero, UH16_jr_15_h2
  nop
UH16_jr_15_h2:
  beqz zero, UH16_jr_15_h3
  nop
UH16_jr_15_h3:
  la t1, UH16_jr_15_t
  jr t1
  .word 0
  .word 0
  .word 0
UH16_jr_15_t:
  nop
  addi s0, s0, -1
  bnez s0, UH16_jr_loop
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
.globl UQ1ft_ret
.balign 64
UQ1ft_ret:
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
UQ1ft_ret_loop:
.balign 64
  la ra, UQ1ft_ret_0_t
  ret
UQ1ft_ret_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UQ1ft_ret_loop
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
.globl UQ1ft_j
.balign 64
UQ1ft_j:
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
UQ1ft_j_loop:
.balign 64
  la ra, UQ1ft_j_0_t
  j UQ1ft_j_0_t
UQ1ft_j_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UQ1ft_j_loop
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
.globl UQ1ft_jr
.balign 64
UQ1ft_jr:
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
UQ1ft_jr_loop:
.balign 64
  la t1, UQ1ft_jr_0_t
  jr t1
UQ1ft_jr_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UQ1ft_jr_loop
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
.balign 32
r1_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r1_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl ring1_run
.balign 64
ring1_run:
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
  jal ra, r1_0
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
.balign 32
r2_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r2_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r2_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r2_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl ring2_run
.balign 64
ring2_run:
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
  jal ra, r2_0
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
.balign 32
r3_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r3_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r3_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r3_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r3_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r3_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl ring3_run
.balign 64
ring3_run:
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
  jal ra, r3_0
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
.balign 32
r4_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r4_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r4_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r4_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r4_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r4_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r4_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r4_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl ring4_run
.balign 64
ring4_run:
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
  jal ra, r4_0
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
.balign 32
r5_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r5_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r5_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r5_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r5_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r5_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r5_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r5_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r5_4:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r5_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl ring5_run
.balign 64
ring5_run:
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
  jal ra, r5_0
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
.balign 32
r6_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r6_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r6_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r6_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r6_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r6_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r6_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r6_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r6_4:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r6_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r6_5:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r6_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl ring6_run
.balign 64
ring6_run:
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
  jal ra, r6_0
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
.balign 32
r7_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r7_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r7_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r7_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r7_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r7_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r7_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r7_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r7_4:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r7_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r7_5:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r7_6
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r7_6:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r7_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl ring7_run
.balign 64
ring7_run:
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
  jal ra, r7_0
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
.balign 32
r8_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r8_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r8_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r8_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r8_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r8_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r8_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r8_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r8_4:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r8_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r8_5:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r8_6
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r8_6:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r8_7
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r8_7:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r8_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl ring8_run
.balign 64
ring8_run:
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
  jal ra, r8_0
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
.balign 32
r9_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r9_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r9_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r9_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r9_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r9_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r9_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r9_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r9_4:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r9_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r9_5:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r9_6
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r9_6:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r9_7
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r9_7:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r9_8
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r9_8:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r9_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl ring9_run
.balign 64
ring9_run:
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
  jal ra, r9_0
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
.balign 32
r11_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r11_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r11_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r11_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r11_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r11_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r11_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r11_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r11_4:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r11_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r11_5:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r11_6
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r11_6:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r11_7
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r11_7:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r11_8
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r11_8:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r11_9
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r11_9:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r11_10
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r11_10:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r11_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl ring11_run
.balign 64
ring11_run:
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
  jal ra, r11_0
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
.balign 32
r12_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r12_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r12_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r12_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r12_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r12_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r12_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r12_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r12_4:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r12_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r12_5:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r12_6
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r12_6:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r12_7
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r12_7:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r12_8
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r12_8:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r12_9
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r12_9:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r12_10
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r12_10:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r12_11
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r12_11:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r12_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl ring12_run
.balign 64
ring12_run:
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
  jal ra, r12_0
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
.balign 32
r13_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r13_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r13_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r13_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r13_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r13_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r13_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r13_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r13_4:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r13_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r13_5:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r13_6
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r13_6:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r13_7
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r13_7:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r13_8
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r13_8:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r13_9
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r13_9:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r13_10
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r13_10:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r13_11
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r13_11:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r13_12
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r13_12:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r13_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl ring13_run
.balign 64
ring13_run:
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
  jal ra, r13_0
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
.balign 32
r24_0:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_1:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_2:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_3:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_4:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_5:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_6
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_6:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_7
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_7:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_8
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_8:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_9
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_9:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_10
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_10:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_11
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_11:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_12
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_12:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_13
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_13:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_14
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_14:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_15
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_15:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_16
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_16:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_17
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_17:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_18
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_18:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_19
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_19:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_20
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_20:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_21
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_21:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_22
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_22:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_23
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
r24_23:
  addi a2, a2, -1
  beqz a2, 1f
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, r24_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl ring24_run
.balign 64
ring24_run:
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
  jal ra, r24_0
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
