.option norvc
.option norelax
.text
.globl UF1_laN_ret
.balign 64
UF1_laN_ret:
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
  la s5, UF1_laN_ret_0_t
UF1_laN_ret_loop:
.balign 64
  la ra, UF1_laN_ret_0_t
  ret
  .word 0
  .word 0
  .word 0
UF1_laN_ret_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UF1_laN_ret_loop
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
.globl UF1_laN_jr
.balign 64
UF1_laN_jr:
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
  la s5, UF1_laN_jr_0_t
UF1_laN_jr_loop:
.balign 64
  la t1, UF1_laN_jr_0_t
  jr t1
  .word 0
  .word 0
  .word 0
UF1_laN_jr_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UF1_laN_jr_loop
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
.globl UF1_laN_j
.balign 64
UF1_laN_j:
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
  la s5, UF1_laN_j_0_t
UF1_laN_j_loop:
.balign 64
  la ra, UF1_laN_j_0_t
  j UF1_laN_j_0_t
  .word 0
  .word 0
  .word 0
UF1_laN_j_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UF1_laN_j_loop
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
.globl UF1_laF_ret
.balign 64
UF1_laF_ret:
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
  la s5, UF1_laF_ret_0_t
UF1_laF_ret_loop:
.balign 64
  la ra, UF1_laF_ret_0_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF1_laF_ret_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UF1_laF_ret_loop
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
.globl UF1_laF_jr
.balign 64
UF1_laF_jr:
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
  la s5, UF1_laF_jr_0_t
UF1_laF_jr_loop:
.balign 64
  la t1, UF1_laF_jr_0_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF1_laF_jr_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UF1_laF_jr_loop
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
.globl UF1_laF_j
.balign 64
UF1_laF_j:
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
  la s5, UF1_laF_j_0_t
UF1_laF_j_loop:
.balign 64
  la ra, UF1_laF_j_0_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF1_laF_j_0_t
  .word 0
  .word 0
  .word 0
UF1_laF_j_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UF1_laF_j_loop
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
.section .data
.balign 8
UF1_ldN_ret_tab:
  .dword UF1_ldN_ret_0_t
.text
.globl UF1_ldN_ret
.balign 64
UF1_ldN_ret:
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
  la s6, UF1_ldN_ret_tab
  la s5, UF1_ldN_ret_0_t
UF1_ldN_ret_loop:
.balign 64
  ld ra, 0(s6)
  ret
  .word 0
  .word 0
  .word 0
UF1_ldN_ret_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UF1_ldN_ret_loop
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
.section .data
.balign 8
UF1_ldN_jr_tab:
  .dword UF1_ldN_jr_0_t
.text
.globl UF1_ldN_jr
.balign 64
UF1_ldN_jr:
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
  la s6, UF1_ldN_jr_tab
  la s5, UF1_ldN_jr_0_t
UF1_ldN_jr_loop:
.balign 64
  ld t1, 0(s6)
  jr t1
  .word 0
  .word 0
  .word 0
UF1_ldN_jr_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UF1_ldN_jr_loop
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
.section .data
.balign 8
UF1_ldN_j_tab:
  .dword UF1_ldN_j_0_t
.text
.globl UF1_ldN_j
.balign 64
UF1_ldN_j:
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
  la s6, UF1_ldN_j_tab
  la s5, UF1_ldN_j_0_t
UF1_ldN_j_loop:
.balign 64
  ld ra, 0(s6)
  j UF1_ldN_j_0_t
  .word 0
  .word 0
  .word 0
UF1_ldN_j_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UF1_ldN_j_loop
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
.section .data
.balign 8
UF1_ldF_ret_tab:
  .dword UF1_ldF_ret_0_t
.text
.globl UF1_ldF_ret
.balign 64
UF1_ldF_ret:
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
  la s6, UF1_ldF_ret_tab
  la s5, UF1_ldF_ret_0_t
UF1_ldF_ret_loop:
.balign 64
  ld ra, 0(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF1_ldF_ret_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UF1_ldF_ret_loop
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
.section .data
.balign 8
UF1_ldF_jr_tab:
  .dword UF1_ldF_jr_0_t
.text
.globl UF1_ldF_jr
.balign 64
UF1_ldF_jr:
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
  la s6, UF1_ldF_jr_tab
  la s5, UF1_ldF_jr_0_t
UF1_ldF_jr_loop:
.balign 64
  ld t1, 0(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF1_ldF_jr_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UF1_ldF_jr_loop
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
.section .data
.balign 8
UF1_ldF_j_tab:
  .dword UF1_ldF_j_0_t
.text
.globl UF1_ldF_j
.balign 64
UF1_ldF_j:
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
  la s6, UF1_ldF_j_tab
  la s5, UF1_ldF_j_0_t
UF1_ldF_j_loop:
.balign 64
  ld ra, 0(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF1_ldF_j_0_t
  .word 0
  .word 0
  .word 0
UF1_ldF_j_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UF1_ldF_j_loop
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
.globl UF1_sreg_ret
.balign 64
UF1_sreg_ret:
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
  la s5, UF1_sreg_ret_0_t
UF1_sreg_ret_loop:
.balign 64
  mv ra, s5
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF1_sreg_ret_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UF1_sreg_ret_loop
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
.globl UF1_sreg_jr
.balign 64
UF1_sreg_jr:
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
  la s5, UF1_sreg_jr_0_t
UF1_sreg_jr_loop:
.balign 64
  mv t1, s5
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF1_sreg_jr_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UF1_sreg_jr_loop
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
.globl UF1_sreg_j
.balign 64
UF1_sreg_j:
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
  la s5, UF1_sreg_j_0_t
UF1_sreg_j_loop:
.balign 64
  mv ra, s5
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF1_sreg_j_0_t
  .word 0
  .word 0
  .word 0
UF1_sreg_j_0_t:
  nop
  addi s0, s0, -1
  bnez s0, UF1_sreg_j_loop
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
.globl UF16_laN_ret
.balign 64
UF16_laN_ret:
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
  la s5, UF16_laN_ret_0_t
UF16_laN_ret_loop:
.balign 64
  la ra, UF16_laN_ret_0_t
  ret
  .word 0
  .word 0
  .word 0
UF16_laN_ret_0_t:
  nop
.balign 64
  la ra, UF16_laN_ret_1_t
  ret
  .word 0
  .word 0
  .word 0
UF16_laN_ret_1_t:
  nop
.balign 64
  la ra, UF16_laN_ret_2_t
  ret
  .word 0
  .word 0
  .word 0
UF16_laN_ret_2_t:
  nop
.balign 64
  la ra, UF16_laN_ret_3_t
  ret
  .word 0
  .word 0
  .word 0
UF16_laN_ret_3_t:
  nop
.balign 64
  la ra, UF16_laN_ret_4_t
  ret
  .word 0
  .word 0
  .word 0
UF16_laN_ret_4_t:
  nop
.balign 64
  la ra, UF16_laN_ret_5_t
  ret
  .word 0
  .word 0
  .word 0
UF16_laN_ret_5_t:
  nop
.balign 64
  la ra, UF16_laN_ret_6_t
  ret
  .word 0
  .word 0
  .word 0
UF16_laN_ret_6_t:
  nop
.balign 64
  la ra, UF16_laN_ret_7_t
  ret
  .word 0
  .word 0
  .word 0
UF16_laN_ret_7_t:
  nop
.balign 64
  la ra, UF16_laN_ret_8_t
  ret
  .word 0
  .word 0
  .word 0
UF16_laN_ret_8_t:
  nop
.balign 64
  la ra, UF16_laN_ret_9_t
  ret
  .word 0
  .word 0
  .word 0
UF16_laN_ret_9_t:
  nop
.balign 64
  la ra, UF16_laN_ret_10_t
  ret
  .word 0
  .word 0
  .word 0
UF16_laN_ret_10_t:
  nop
.balign 64
  la ra, UF16_laN_ret_11_t
  ret
  .word 0
  .word 0
  .word 0
UF16_laN_ret_11_t:
  nop
.balign 64
  la ra, UF16_laN_ret_12_t
  ret
  .word 0
  .word 0
  .word 0
UF16_laN_ret_12_t:
  nop
.balign 64
  la ra, UF16_laN_ret_13_t
  ret
  .word 0
  .word 0
  .word 0
UF16_laN_ret_13_t:
  nop
.balign 64
  la ra, UF16_laN_ret_14_t
  ret
  .word 0
  .word 0
  .word 0
UF16_laN_ret_14_t:
  nop
.balign 64
  la ra, UF16_laN_ret_15_t
  ret
  .word 0
  .word 0
  .word 0
UF16_laN_ret_15_t:
  nop
  addi s0, s0, -1
  bnez s0, UF16_laN_ret_loop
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
.globl UF16_laN_jr
.balign 64
UF16_laN_jr:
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
  la s5, UF16_laN_jr_0_t
UF16_laN_jr_loop:
.balign 64
  la t1, UF16_laN_jr_0_t
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laN_jr_0_t:
  nop
.balign 64
  la t1, UF16_laN_jr_1_t
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laN_jr_1_t:
  nop
.balign 64
  la t1, UF16_laN_jr_2_t
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laN_jr_2_t:
  nop
.balign 64
  la t1, UF16_laN_jr_3_t
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laN_jr_3_t:
  nop
.balign 64
  la t1, UF16_laN_jr_4_t
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laN_jr_4_t:
  nop
.balign 64
  la t1, UF16_laN_jr_5_t
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laN_jr_5_t:
  nop
.balign 64
  la t1, UF16_laN_jr_6_t
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laN_jr_6_t:
  nop
.balign 64
  la t1, UF16_laN_jr_7_t
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laN_jr_7_t:
  nop
.balign 64
  la t1, UF16_laN_jr_8_t
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laN_jr_8_t:
  nop
.balign 64
  la t1, UF16_laN_jr_9_t
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laN_jr_9_t:
  nop
.balign 64
  la t1, UF16_laN_jr_10_t
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laN_jr_10_t:
  nop
.balign 64
  la t1, UF16_laN_jr_11_t
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laN_jr_11_t:
  nop
.balign 64
  la t1, UF16_laN_jr_12_t
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laN_jr_12_t:
  nop
.balign 64
  la t1, UF16_laN_jr_13_t
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laN_jr_13_t:
  nop
.balign 64
  la t1, UF16_laN_jr_14_t
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laN_jr_14_t:
  nop
.balign 64
  la t1, UF16_laN_jr_15_t
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laN_jr_15_t:
  nop
  addi s0, s0, -1
  bnez s0, UF16_laN_jr_loop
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
.globl UF16_laN_j
.balign 64
UF16_laN_j:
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
  la s5, UF16_laN_j_0_t
UF16_laN_j_loop:
.balign 64
  la ra, UF16_laN_j_0_t
  j UF16_laN_j_0_t
  .word 0
  .word 0
  .word 0
UF16_laN_j_0_t:
  nop
.balign 64
  la ra, UF16_laN_j_1_t
  j UF16_laN_j_1_t
  .word 0
  .word 0
  .word 0
UF16_laN_j_1_t:
  nop
.balign 64
  la ra, UF16_laN_j_2_t
  j UF16_laN_j_2_t
  .word 0
  .word 0
  .word 0
UF16_laN_j_2_t:
  nop
.balign 64
  la ra, UF16_laN_j_3_t
  j UF16_laN_j_3_t
  .word 0
  .word 0
  .word 0
UF16_laN_j_3_t:
  nop
.balign 64
  la ra, UF16_laN_j_4_t
  j UF16_laN_j_4_t
  .word 0
  .word 0
  .word 0
UF16_laN_j_4_t:
  nop
.balign 64
  la ra, UF16_laN_j_5_t
  j UF16_laN_j_5_t
  .word 0
  .word 0
  .word 0
UF16_laN_j_5_t:
  nop
.balign 64
  la ra, UF16_laN_j_6_t
  j UF16_laN_j_6_t
  .word 0
  .word 0
  .word 0
UF16_laN_j_6_t:
  nop
.balign 64
  la ra, UF16_laN_j_7_t
  j UF16_laN_j_7_t
  .word 0
  .word 0
  .word 0
UF16_laN_j_7_t:
  nop
.balign 64
  la ra, UF16_laN_j_8_t
  j UF16_laN_j_8_t
  .word 0
  .word 0
  .word 0
UF16_laN_j_8_t:
  nop
.balign 64
  la ra, UF16_laN_j_9_t
  j UF16_laN_j_9_t
  .word 0
  .word 0
  .word 0
UF16_laN_j_9_t:
  nop
.balign 64
  la ra, UF16_laN_j_10_t
  j UF16_laN_j_10_t
  .word 0
  .word 0
  .word 0
UF16_laN_j_10_t:
  nop
.balign 64
  la ra, UF16_laN_j_11_t
  j UF16_laN_j_11_t
  .word 0
  .word 0
  .word 0
UF16_laN_j_11_t:
  nop
.balign 64
  la ra, UF16_laN_j_12_t
  j UF16_laN_j_12_t
  .word 0
  .word 0
  .word 0
UF16_laN_j_12_t:
  nop
.balign 64
  la ra, UF16_laN_j_13_t
  j UF16_laN_j_13_t
  .word 0
  .word 0
  .word 0
UF16_laN_j_13_t:
  nop
.balign 64
  la ra, UF16_laN_j_14_t
  j UF16_laN_j_14_t
  .word 0
  .word 0
  .word 0
UF16_laN_j_14_t:
  nop
.balign 64
  la ra, UF16_laN_j_15_t
  j UF16_laN_j_15_t
  .word 0
  .word 0
  .word 0
UF16_laN_j_15_t:
  nop
  addi s0, s0, -1
  bnez s0, UF16_laN_j_loop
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
.globl UF16_laF_ret
.balign 64
UF16_laF_ret:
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
  la s5, UF16_laF_ret_0_t
UF16_laF_ret_loop:
.balign 64
  la ra, UF16_laF_ret_0_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_laF_ret_0_t:
  nop
.balign 64
  la ra, UF16_laF_ret_1_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_laF_ret_1_t:
  nop
.balign 64
  la ra, UF16_laF_ret_2_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_laF_ret_2_t:
  nop
.balign 64
  la ra, UF16_laF_ret_3_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_laF_ret_3_t:
  nop
.balign 64
  la ra, UF16_laF_ret_4_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_laF_ret_4_t:
  nop
.balign 64
  la ra, UF16_laF_ret_5_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_laF_ret_5_t:
  nop
.balign 64
  la ra, UF16_laF_ret_6_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_laF_ret_6_t:
  nop
.balign 64
  la ra, UF16_laF_ret_7_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_laF_ret_7_t:
  nop
.balign 64
  la ra, UF16_laF_ret_8_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_laF_ret_8_t:
  nop
.balign 64
  la ra, UF16_laF_ret_9_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_laF_ret_9_t:
  nop
.balign 64
  la ra, UF16_laF_ret_10_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_laF_ret_10_t:
  nop
.balign 64
  la ra, UF16_laF_ret_11_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_laF_ret_11_t:
  nop
.balign 64
  la ra, UF16_laF_ret_12_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_laF_ret_12_t:
  nop
.balign 64
  la ra, UF16_laF_ret_13_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_laF_ret_13_t:
  nop
.balign 64
  la ra, UF16_laF_ret_14_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_laF_ret_14_t:
  nop
.balign 64
  la ra, UF16_laF_ret_15_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_laF_ret_15_t:
  nop
  addi s0, s0, -1
  bnez s0, UF16_laF_ret_loop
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
.globl UF16_laF_jr
.balign 64
UF16_laF_jr:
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
  la s5, UF16_laF_jr_0_t
UF16_laF_jr_loop:
.balign 64
  la t1, UF16_laF_jr_0_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laF_jr_0_t:
  nop
.balign 64
  la t1, UF16_laF_jr_1_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laF_jr_1_t:
  nop
.balign 64
  la t1, UF16_laF_jr_2_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laF_jr_2_t:
  nop
.balign 64
  la t1, UF16_laF_jr_3_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laF_jr_3_t:
  nop
.balign 64
  la t1, UF16_laF_jr_4_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laF_jr_4_t:
  nop
.balign 64
  la t1, UF16_laF_jr_5_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laF_jr_5_t:
  nop
.balign 64
  la t1, UF16_laF_jr_6_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laF_jr_6_t:
  nop
.balign 64
  la t1, UF16_laF_jr_7_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laF_jr_7_t:
  nop
.balign 64
  la t1, UF16_laF_jr_8_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laF_jr_8_t:
  nop
.balign 64
  la t1, UF16_laF_jr_9_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laF_jr_9_t:
  nop
.balign 64
  la t1, UF16_laF_jr_10_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laF_jr_10_t:
  nop
.balign 64
  la t1, UF16_laF_jr_11_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laF_jr_11_t:
  nop
.balign 64
  la t1, UF16_laF_jr_12_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laF_jr_12_t:
  nop
.balign 64
  la t1, UF16_laF_jr_13_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laF_jr_13_t:
  nop
.balign 64
  la t1, UF16_laF_jr_14_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laF_jr_14_t:
  nop
.balign 64
  la t1, UF16_laF_jr_15_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_laF_jr_15_t:
  nop
  addi s0, s0, -1
  bnez s0, UF16_laF_jr_loop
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
.globl UF16_laF_j
.balign 64
UF16_laF_j:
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
  la s5, UF16_laF_j_0_t
UF16_laF_j_loop:
.balign 64
  la ra, UF16_laF_j_0_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_laF_j_0_t
  .word 0
  .word 0
  .word 0
UF16_laF_j_0_t:
  nop
.balign 64
  la ra, UF16_laF_j_1_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_laF_j_1_t
  .word 0
  .word 0
  .word 0
UF16_laF_j_1_t:
  nop
.balign 64
  la ra, UF16_laF_j_2_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_laF_j_2_t
  .word 0
  .word 0
  .word 0
UF16_laF_j_2_t:
  nop
.balign 64
  la ra, UF16_laF_j_3_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_laF_j_3_t
  .word 0
  .word 0
  .word 0
UF16_laF_j_3_t:
  nop
.balign 64
  la ra, UF16_laF_j_4_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_laF_j_4_t
  .word 0
  .word 0
  .word 0
UF16_laF_j_4_t:
  nop
.balign 64
  la ra, UF16_laF_j_5_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_laF_j_5_t
  .word 0
  .word 0
  .word 0
UF16_laF_j_5_t:
  nop
.balign 64
  la ra, UF16_laF_j_6_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_laF_j_6_t
  .word 0
  .word 0
  .word 0
UF16_laF_j_6_t:
  nop
.balign 64
  la ra, UF16_laF_j_7_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_laF_j_7_t
  .word 0
  .word 0
  .word 0
UF16_laF_j_7_t:
  nop
.balign 64
  la ra, UF16_laF_j_8_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_laF_j_8_t
  .word 0
  .word 0
  .word 0
UF16_laF_j_8_t:
  nop
.balign 64
  la ra, UF16_laF_j_9_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_laF_j_9_t
  .word 0
  .word 0
  .word 0
UF16_laF_j_9_t:
  nop
.balign 64
  la ra, UF16_laF_j_10_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_laF_j_10_t
  .word 0
  .word 0
  .word 0
UF16_laF_j_10_t:
  nop
.balign 64
  la ra, UF16_laF_j_11_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_laF_j_11_t
  .word 0
  .word 0
  .word 0
UF16_laF_j_11_t:
  nop
.balign 64
  la ra, UF16_laF_j_12_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_laF_j_12_t
  .word 0
  .word 0
  .word 0
UF16_laF_j_12_t:
  nop
.balign 64
  la ra, UF16_laF_j_13_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_laF_j_13_t
  .word 0
  .word 0
  .word 0
UF16_laF_j_13_t:
  nop
.balign 64
  la ra, UF16_laF_j_14_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_laF_j_14_t
  .word 0
  .word 0
  .word 0
UF16_laF_j_14_t:
  nop
.balign 64
  la ra, UF16_laF_j_15_t
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_laF_j_15_t
  .word 0
  .word 0
  .word 0
UF16_laF_j_15_t:
  nop
  addi s0, s0, -1
  bnez s0, UF16_laF_j_loop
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
.section .data
.balign 8
UF16_ldN_ret_tab:
  .dword UF16_ldN_ret_0_t
  .dword UF16_ldN_ret_1_t
  .dword UF16_ldN_ret_2_t
  .dword UF16_ldN_ret_3_t
  .dword UF16_ldN_ret_4_t
  .dword UF16_ldN_ret_5_t
  .dword UF16_ldN_ret_6_t
  .dword UF16_ldN_ret_7_t
  .dword UF16_ldN_ret_8_t
  .dword UF16_ldN_ret_9_t
  .dword UF16_ldN_ret_10_t
  .dword UF16_ldN_ret_11_t
  .dword UF16_ldN_ret_12_t
  .dword UF16_ldN_ret_13_t
  .dword UF16_ldN_ret_14_t
  .dword UF16_ldN_ret_15_t
.text
.globl UF16_ldN_ret
.balign 64
UF16_ldN_ret:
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
  la s6, UF16_ldN_ret_tab
  la s5, UF16_ldN_ret_0_t
UF16_ldN_ret_loop:
.balign 64
  ld ra, 0(s6)
  ret
  .word 0
  .word 0
  .word 0
UF16_ldN_ret_0_t:
  nop
.balign 64
  ld ra, 8(s6)
  ret
  .word 0
  .word 0
  .word 0
UF16_ldN_ret_1_t:
  nop
.balign 64
  ld ra, 16(s6)
  ret
  .word 0
  .word 0
  .word 0
UF16_ldN_ret_2_t:
  nop
.balign 64
  ld ra, 24(s6)
  ret
  .word 0
  .word 0
  .word 0
UF16_ldN_ret_3_t:
  nop
.balign 64
  ld ra, 32(s6)
  ret
  .word 0
  .word 0
  .word 0
UF16_ldN_ret_4_t:
  nop
.balign 64
  ld ra, 40(s6)
  ret
  .word 0
  .word 0
  .word 0
UF16_ldN_ret_5_t:
  nop
.balign 64
  ld ra, 48(s6)
  ret
  .word 0
  .word 0
  .word 0
UF16_ldN_ret_6_t:
  nop
.balign 64
  ld ra, 56(s6)
  ret
  .word 0
  .word 0
  .word 0
UF16_ldN_ret_7_t:
  nop
.balign 64
  ld ra, 64(s6)
  ret
  .word 0
  .word 0
  .word 0
UF16_ldN_ret_8_t:
  nop
.balign 64
  ld ra, 72(s6)
  ret
  .word 0
  .word 0
  .word 0
UF16_ldN_ret_9_t:
  nop
.balign 64
  ld ra, 80(s6)
  ret
  .word 0
  .word 0
  .word 0
UF16_ldN_ret_10_t:
  nop
.balign 64
  ld ra, 88(s6)
  ret
  .word 0
  .word 0
  .word 0
UF16_ldN_ret_11_t:
  nop
.balign 64
  ld ra, 96(s6)
  ret
  .word 0
  .word 0
  .word 0
UF16_ldN_ret_12_t:
  nop
.balign 64
  ld ra, 104(s6)
  ret
  .word 0
  .word 0
  .word 0
UF16_ldN_ret_13_t:
  nop
.balign 64
  ld ra, 112(s6)
  ret
  .word 0
  .word 0
  .word 0
UF16_ldN_ret_14_t:
  nop
.balign 64
  ld ra, 120(s6)
  ret
  .word 0
  .word 0
  .word 0
UF16_ldN_ret_15_t:
  nop
  addi s0, s0, -1
  bnez s0, UF16_ldN_ret_loop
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
.section .data
.balign 8
UF16_ldN_jr_tab:
  .dword UF16_ldN_jr_0_t
  .dword UF16_ldN_jr_1_t
  .dword UF16_ldN_jr_2_t
  .dword UF16_ldN_jr_3_t
  .dword UF16_ldN_jr_4_t
  .dword UF16_ldN_jr_5_t
  .dword UF16_ldN_jr_6_t
  .dword UF16_ldN_jr_7_t
  .dword UF16_ldN_jr_8_t
  .dword UF16_ldN_jr_9_t
  .dword UF16_ldN_jr_10_t
  .dword UF16_ldN_jr_11_t
  .dword UF16_ldN_jr_12_t
  .dword UF16_ldN_jr_13_t
  .dword UF16_ldN_jr_14_t
  .dword UF16_ldN_jr_15_t
.text
.globl UF16_ldN_jr
.balign 64
UF16_ldN_jr:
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
  la s6, UF16_ldN_jr_tab
  la s5, UF16_ldN_jr_0_t
UF16_ldN_jr_loop:
.balign 64
  ld t1, 0(s6)
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldN_jr_0_t:
  nop
.balign 64
  ld t1, 8(s6)
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldN_jr_1_t:
  nop
.balign 64
  ld t1, 16(s6)
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldN_jr_2_t:
  nop
.balign 64
  ld t1, 24(s6)
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldN_jr_3_t:
  nop
.balign 64
  ld t1, 32(s6)
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldN_jr_4_t:
  nop
.balign 64
  ld t1, 40(s6)
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldN_jr_5_t:
  nop
.balign 64
  ld t1, 48(s6)
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldN_jr_6_t:
  nop
.balign 64
  ld t1, 56(s6)
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldN_jr_7_t:
  nop
.balign 64
  ld t1, 64(s6)
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldN_jr_8_t:
  nop
.balign 64
  ld t1, 72(s6)
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldN_jr_9_t:
  nop
.balign 64
  ld t1, 80(s6)
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldN_jr_10_t:
  nop
.balign 64
  ld t1, 88(s6)
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldN_jr_11_t:
  nop
.balign 64
  ld t1, 96(s6)
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldN_jr_12_t:
  nop
.balign 64
  ld t1, 104(s6)
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldN_jr_13_t:
  nop
.balign 64
  ld t1, 112(s6)
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldN_jr_14_t:
  nop
.balign 64
  ld t1, 120(s6)
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldN_jr_15_t:
  nop
  addi s0, s0, -1
  bnez s0, UF16_ldN_jr_loop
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
.section .data
.balign 8
UF16_ldN_j_tab:
  .dword UF16_ldN_j_0_t
  .dword UF16_ldN_j_1_t
  .dword UF16_ldN_j_2_t
  .dword UF16_ldN_j_3_t
  .dword UF16_ldN_j_4_t
  .dword UF16_ldN_j_5_t
  .dword UF16_ldN_j_6_t
  .dword UF16_ldN_j_7_t
  .dword UF16_ldN_j_8_t
  .dword UF16_ldN_j_9_t
  .dword UF16_ldN_j_10_t
  .dword UF16_ldN_j_11_t
  .dword UF16_ldN_j_12_t
  .dword UF16_ldN_j_13_t
  .dword UF16_ldN_j_14_t
  .dword UF16_ldN_j_15_t
.text
.globl UF16_ldN_j
.balign 64
UF16_ldN_j:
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
  la s6, UF16_ldN_j_tab
  la s5, UF16_ldN_j_0_t
UF16_ldN_j_loop:
.balign 64
  ld ra, 0(s6)
  j UF16_ldN_j_0_t
  .word 0
  .word 0
  .word 0
UF16_ldN_j_0_t:
  nop
.balign 64
  ld ra, 8(s6)
  j UF16_ldN_j_1_t
  .word 0
  .word 0
  .word 0
UF16_ldN_j_1_t:
  nop
.balign 64
  ld ra, 16(s6)
  j UF16_ldN_j_2_t
  .word 0
  .word 0
  .word 0
UF16_ldN_j_2_t:
  nop
.balign 64
  ld ra, 24(s6)
  j UF16_ldN_j_3_t
  .word 0
  .word 0
  .word 0
UF16_ldN_j_3_t:
  nop
.balign 64
  ld ra, 32(s6)
  j UF16_ldN_j_4_t
  .word 0
  .word 0
  .word 0
UF16_ldN_j_4_t:
  nop
.balign 64
  ld ra, 40(s6)
  j UF16_ldN_j_5_t
  .word 0
  .word 0
  .word 0
UF16_ldN_j_5_t:
  nop
.balign 64
  ld ra, 48(s6)
  j UF16_ldN_j_6_t
  .word 0
  .word 0
  .word 0
UF16_ldN_j_6_t:
  nop
.balign 64
  ld ra, 56(s6)
  j UF16_ldN_j_7_t
  .word 0
  .word 0
  .word 0
UF16_ldN_j_7_t:
  nop
.balign 64
  ld ra, 64(s6)
  j UF16_ldN_j_8_t
  .word 0
  .word 0
  .word 0
UF16_ldN_j_8_t:
  nop
.balign 64
  ld ra, 72(s6)
  j UF16_ldN_j_9_t
  .word 0
  .word 0
  .word 0
UF16_ldN_j_9_t:
  nop
.balign 64
  ld ra, 80(s6)
  j UF16_ldN_j_10_t
  .word 0
  .word 0
  .word 0
UF16_ldN_j_10_t:
  nop
.balign 64
  ld ra, 88(s6)
  j UF16_ldN_j_11_t
  .word 0
  .word 0
  .word 0
UF16_ldN_j_11_t:
  nop
.balign 64
  ld ra, 96(s6)
  j UF16_ldN_j_12_t
  .word 0
  .word 0
  .word 0
UF16_ldN_j_12_t:
  nop
.balign 64
  ld ra, 104(s6)
  j UF16_ldN_j_13_t
  .word 0
  .word 0
  .word 0
UF16_ldN_j_13_t:
  nop
.balign 64
  ld ra, 112(s6)
  j UF16_ldN_j_14_t
  .word 0
  .word 0
  .word 0
UF16_ldN_j_14_t:
  nop
.balign 64
  ld ra, 120(s6)
  j UF16_ldN_j_15_t
  .word 0
  .word 0
  .word 0
UF16_ldN_j_15_t:
  nop
  addi s0, s0, -1
  bnez s0, UF16_ldN_j_loop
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
.section .data
.balign 8
UF16_ldF_ret_tab:
  .dword UF16_ldF_ret_0_t
  .dword UF16_ldF_ret_1_t
  .dword UF16_ldF_ret_2_t
  .dword UF16_ldF_ret_3_t
  .dword UF16_ldF_ret_4_t
  .dword UF16_ldF_ret_5_t
  .dword UF16_ldF_ret_6_t
  .dword UF16_ldF_ret_7_t
  .dword UF16_ldF_ret_8_t
  .dword UF16_ldF_ret_9_t
  .dword UF16_ldF_ret_10_t
  .dword UF16_ldF_ret_11_t
  .dword UF16_ldF_ret_12_t
  .dword UF16_ldF_ret_13_t
  .dword UF16_ldF_ret_14_t
  .dword UF16_ldF_ret_15_t
.text
.globl UF16_ldF_ret
.balign 64
UF16_ldF_ret:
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
  la s6, UF16_ldF_ret_tab
  la s5, UF16_ldF_ret_0_t
UF16_ldF_ret_loop:
.balign 64
  ld ra, 0(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_ldF_ret_0_t:
  nop
.balign 64
  ld ra, 8(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_ldF_ret_1_t:
  nop
.balign 64
  ld ra, 16(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_ldF_ret_2_t:
  nop
.balign 64
  ld ra, 24(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_ldF_ret_3_t:
  nop
.balign 64
  ld ra, 32(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_ldF_ret_4_t:
  nop
.balign 64
  ld ra, 40(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_ldF_ret_5_t:
  nop
.balign 64
  ld ra, 48(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_ldF_ret_6_t:
  nop
.balign 64
  ld ra, 56(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_ldF_ret_7_t:
  nop
.balign 64
  ld ra, 64(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_ldF_ret_8_t:
  nop
.balign 64
  ld ra, 72(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_ldF_ret_9_t:
  nop
.balign 64
  ld ra, 80(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_ldF_ret_10_t:
  nop
.balign 64
  ld ra, 88(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_ldF_ret_11_t:
  nop
.balign 64
  ld ra, 96(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_ldF_ret_12_t:
  nop
.balign 64
  ld ra, 104(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_ldF_ret_13_t:
  nop
.balign 64
  ld ra, 112(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_ldF_ret_14_t:
  nop
.balign 64
  ld ra, 120(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
  .word 0
  .word 0
  .word 0
UF16_ldF_ret_15_t:
  nop
  addi s0, s0, -1
  bnez s0, UF16_ldF_ret_loop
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
.section .data
.balign 8
UF16_ldF_jr_tab:
  .dword UF16_ldF_jr_0_t
  .dword UF16_ldF_jr_1_t
  .dword UF16_ldF_jr_2_t
  .dword UF16_ldF_jr_3_t
  .dword UF16_ldF_jr_4_t
  .dword UF16_ldF_jr_5_t
  .dword UF16_ldF_jr_6_t
  .dword UF16_ldF_jr_7_t
  .dword UF16_ldF_jr_8_t
  .dword UF16_ldF_jr_9_t
  .dword UF16_ldF_jr_10_t
  .dword UF16_ldF_jr_11_t
  .dword UF16_ldF_jr_12_t
  .dword UF16_ldF_jr_13_t
  .dword UF16_ldF_jr_14_t
  .dword UF16_ldF_jr_15_t
.text
.globl UF16_ldF_jr
.balign 64
UF16_ldF_jr:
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
  la s6, UF16_ldF_jr_tab
  la s5, UF16_ldF_jr_0_t
UF16_ldF_jr_loop:
.balign 64
  ld t1, 0(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldF_jr_0_t:
  nop
.balign 64
  ld t1, 8(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldF_jr_1_t:
  nop
.balign 64
  ld t1, 16(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldF_jr_2_t:
  nop
.balign 64
  ld t1, 24(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldF_jr_3_t:
  nop
.balign 64
  ld t1, 32(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldF_jr_4_t:
  nop
.balign 64
  ld t1, 40(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldF_jr_5_t:
  nop
.balign 64
  ld t1, 48(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldF_jr_6_t:
  nop
.balign 64
  ld t1, 56(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldF_jr_7_t:
  nop
.balign 64
  ld t1, 64(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldF_jr_8_t:
  nop
.balign 64
  ld t1, 72(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldF_jr_9_t:
  nop
.balign 64
  ld t1, 80(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldF_jr_10_t:
  nop
.balign 64
  ld t1, 88(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldF_jr_11_t:
  nop
.balign 64
  ld t1, 96(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldF_jr_12_t:
  nop
.balign 64
  ld t1, 104(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldF_jr_13_t:
  nop
.balign 64
  ld t1, 112(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldF_jr_14_t:
  nop
.balign 64
  ld t1, 120(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  jr t1
  .word 0
  .word 0
  .word 0
UF16_ldF_jr_15_t:
  nop
  addi s0, s0, -1
  bnez s0, UF16_ldF_jr_loop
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
.section .data
.balign 8
UF16_ldF_j_tab:
  .dword UF16_ldF_j_0_t
  .dword UF16_ldF_j_1_t
  .dword UF16_ldF_j_2_t
  .dword UF16_ldF_j_3_t
  .dword UF16_ldF_j_4_t
  .dword UF16_ldF_j_5_t
  .dword UF16_ldF_j_6_t
  .dword UF16_ldF_j_7_t
  .dword UF16_ldF_j_8_t
  .dword UF16_ldF_j_9_t
  .dword UF16_ldF_j_10_t
  .dword UF16_ldF_j_11_t
  .dword UF16_ldF_j_12_t
  .dword UF16_ldF_j_13_t
  .dword UF16_ldF_j_14_t
  .dword UF16_ldF_j_15_t
.text
.globl UF16_ldF_j
.balign 64
UF16_ldF_j:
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
  la s6, UF16_ldF_j_tab
  la s5, UF16_ldF_j_0_t
UF16_ldF_j_loop:
.balign 64
  ld ra, 0(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_ldF_j_0_t
  .word 0
  .word 0
  .word 0
UF16_ldF_j_0_t:
  nop
.balign 64
  ld ra, 8(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_ldF_j_1_t
  .word 0
  .word 0
  .word 0
UF16_ldF_j_1_t:
  nop
.balign 64
  ld ra, 16(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_ldF_j_2_t
  .word 0
  .word 0
  .word 0
UF16_ldF_j_2_t:
  nop
.balign 64
  ld ra, 24(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_ldF_j_3_t
  .word 0
  .word 0
  .word 0
UF16_ldF_j_3_t:
  nop
.balign 64
  ld ra, 32(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_ldF_j_4_t
  .word 0
  .word 0
  .word 0
UF16_ldF_j_4_t:
  nop
.balign 64
  ld ra, 40(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_ldF_j_5_t
  .word 0
  .word 0
  .word 0
UF16_ldF_j_5_t:
  nop
.balign 64
  ld ra, 48(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_ldF_j_6_t
  .word 0
  .word 0
  .word 0
UF16_ldF_j_6_t:
  nop
.balign 64
  ld ra, 56(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_ldF_j_7_t
  .word 0
  .word 0
  .word 0
UF16_ldF_j_7_t:
  nop
.balign 64
  ld ra, 64(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_ldF_j_8_t
  .word 0
  .word 0
  .word 0
UF16_ldF_j_8_t:
  nop
.balign 64
  ld ra, 72(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_ldF_j_9_t
  .word 0
  .word 0
  .word 0
UF16_ldF_j_9_t:
  nop
.balign 64
  ld ra, 80(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_ldF_j_10_t
  .word 0
  .word 0
  .word 0
UF16_ldF_j_10_t:
  nop
.balign 64
  ld ra, 88(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_ldF_j_11_t
  .word 0
  .word 0
  .word 0
UF16_ldF_j_11_t:
  nop
.balign 64
  ld ra, 96(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_ldF_j_12_t
  .word 0
  .word 0
  .word 0
UF16_ldF_j_12_t:
  nop
.balign 64
  ld ra, 104(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_ldF_j_13_t
  .word 0
  .word 0
  .word 0
UF16_ldF_j_13_t:
  nop
.balign 64
  ld ra, 112(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_ldF_j_14_t
  .word 0
  .word 0
  .word 0
UF16_ldF_j_14_t:
  nop
.balign 64
  ld ra, 120(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j UF16_ldF_j_15_t
  .word 0
  .word 0
  .word 0
UF16_ldF_j_15_t:
  nop
  addi s0, s0, -1
  bnez s0, UF16_ldF_j_loop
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
.globl VC_none_ret
.balign 64
VC_none_ret:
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
  la s5, VC_none_ret_0_t
VC_none_ret_loop:
.balign 64
  jal ra, VC_none_ret_0_f
VC_none_ret_0_R:
  j VC_none_ret_0_t
VC_none_ret_0_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_none_ret_0_t:
  nop
.balign 64
  jal ra, VC_none_ret_1_f
VC_none_ret_1_R:
  j VC_none_ret_1_t
VC_none_ret_1_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_none_ret_1_t:
  nop
.balign 64
  jal ra, VC_none_ret_2_f
VC_none_ret_2_R:
  j VC_none_ret_2_t
VC_none_ret_2_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_none_ret_2_t:
  nop
.balign 64
  jal ra, VC_none_ret_3_f
VC_none_ret_3_R:
  j VC_none_ret_3_t
VC_none_ret_3_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_none_ret_3_t:
  nop
.balign 64
  jal ra, VC_none_ret_4_f
VC_none_ret_4_R:
  j VC_none_ret_4_t
VC_none_ret_4_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_none_ret_4_t:
  nop
.balign 64
  jal ra, VC_none_ret_5_f
VC_none_ret_5_R:
  j VC_none_ret_5_t
VC_none_ret_5_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_none_ret_5_t:
  nop
.balign 64
  jal ra, VC_none_ret_6_f
VC_none_ret_6_R:
  j VC_none_ret_6_t
VC_none_ret_6_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_none_ret_6_t:
  nop
.balign 64
  jal ra, VC_none_ret_7_f
VC_none_ret_7_R:
  j VC_none_ret_7_t
VC_none_ret_7_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_none_ret_7_t:
  nop
.balign 64
  jal ra, VC_none_ret_8_f
VC_none_ret_8_R:
  j VC_none_ret_8_t
VC_none_ret_8_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_none_ret_8_t:
  nop
.balign 64
  jal ra, VC_none_ret_9_f
VC_none_ret_9_R:
  j VC_none_ret_9_t
VC_none_ret_9_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_none_ret_9_t:
  nop
.balign 64
  jal ra, VC_none_ret_10_f
VC_none_ret_10_R:
  j VC_none_ret_10_t
VC_none_ret_10_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_none_ret_10_t:
  nop
.balign 64
  jal ra, VC_none_ret_11_f
VC_none_ret_11_R:
  j VC_none_ret_11_t
VC_none_ret_11_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_none_ret_11_t:
  nop
.balign 64
  jal ra, VC_none_ret_12_f
VC_none_ret_12_R:
  j VC_none_ret_12_t
VC_none_ret_12_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_none_ret_12_t:
  nop
.balign 64
  jal ra, VC_none_ret_13_f
VC_none_ret_13_R:
  j VC_none_ret_13_t
VC_none_ret_13_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_none_ret_13_t:
  nop
.balign 64
  jal ra, VC_none_ret_14_f
VC_none_ret_14_R:
  j VC_none_ret_14_t
VC_none_ret_14_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_none_ret_14_t:
  nop
.balign 64
  jal ra, VC_none_ret_15_f
VC_none_ret_15_R:
  j VC_none_ret_15_t
VC_none_ret_15_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_none_ret_15_t:
  nop
  addi s0, s0, -1
  bnez s0, VC_none_ret_loop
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
.globl VC_none_j
.balign 64
VC_none_j:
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
  la s5, VC_none_j_0_t
VC_none_j_loop:
.balign 64
  jal ra, VC_none_j_0_f
VC_none_j_0_R:
  j VC_none_j_0_t
VC_none_j_0_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_none_j_0_R
VC_none_j_0_t:
  nop
.balign 64
  jal ra, VC_none_j_1_f
VC_none_j_1_R:
  j VC_none_j_1_t
VC_none_j_1_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_none_j_1_R
VC_none_j_1_t:
  nop
.balign 64
  jal ra, VC_none_j_2_f
VC_none_j_2_R:
  j VC_none_j_2_t
VC_none_j_2_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_none_j_2_R
VC_none_j_2_t:
  nop
.balign 64
  jal ra, VC_none_j_3_f
VC_none_j_3_R:
  j VC_none_j_3_t
VC_none_j_3_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_none_j_3_R
VC_none_j_3_t:
  nop
.balign 64
  jal ra, VC_none_j_4_f
VC_none_j_4_R:
  j VC_none_j_4_t
VC_none_j_4_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_none_j_4_R
VC_none_j_4_t:
  nop
.balign 64
  jal ra, VC_none_j_5_f
VC_none_j_5_R:
  j VC_none_j_5_t
VC_none_j_5_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_none_j_5_R
VC_none_j_5_t:
  nop
.balign 64
  jal ra, VC_none_j_6_f
VC_none_j_6_R:
  j VC_none_j_6_t
VC_none_j_6_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_none_j_6_R
VC_none_j_6_t:
  nop
.balign 64
  jal ra, VC_none_j_7_f
VC_none_j_7_R:
  j VC_none_j_7_t
VC_none_j_7_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_none_j_7_R
VC_none_j_7_t:
  nop
.balign 64
  jal ra, VC_none_j_8_f
VC_none_j_8_R:
  j VC_none_j_8_t
VC_none_j_8_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_none_j_8_R
VC_none_j_8_t:
  nop
.balign 64
  jal ra, VC_none_j_9_f
VC_none_j_9_R:
  j VC_none_j_9_t
VC_none_j_9_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_none_j_9_R
VC_none_j_9_t:
  nop
.balign 64
  jal ra, VC_none_j_10_f
VC_none_j_10_R:
  j VC_none_j_10_t
VC_none_j_10_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_none_j_10_R
VC_none_j_10_t:
  nop
.balign 64
  jal ra, VC_none_j_11_f
VC_none_j_11_R:
  j VC_none_j_11_t
VC_none_j_11_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_none_j_11_R
VC_none_j_11_t:
  nop
.balign 64
  jal ra, VC_none_j_12_f
VC_none_j_12_R:
  j VC_none_j_12_t
VC_none_j_12_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_none_j_12_R
VC_none_j_12_t:
  nop
.balign 64
  jal ra, VC_none_j_13_f
VC_none_j_13_R:
  j VC_none_j_13_t
VC_none_j_13_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_none_j_13_R
VC_none_j_13_t:
  nop
.balign 64
  jal ra, VC_none_j_14_f
VC_none_j_14_R:
  j VC_none_j_14_t
VC_none_j_14_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_none_j_14_R
VC_none_j_14_t:
  nop
.balign 64
  jal ra, VC_none_j_15_f
VC_none_j_15_R:
  j VC_none_j_15_t
VC_none_j_15_f:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_none_j_15_R
VC_none_j_15_t:
  nop
  addi s0, s0, -1
  bnez s0, VC_none_j_loop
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
.globl VC_la_ret
.balign 64
VC_la_ret:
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
  la s5, VC_la_ret_0_t
VC_la_ret_loop:
.balign 64
  jal ra, VC_la_ret_0_f
VC_la_ret_0_R:
  j VC_la_ret_0_t
VC_la_ret_0_f:
  la ra, VC_la_ret_0_R
  ret
VC_la_ret_0_t:
  nop
.balign 64
  jal ra, VC_la_ret_1_f
VC_la_ret_1_R:
  j VC_la_ret_1_t
VC_la_ret_1_f:
  la ra, VC_la_ret_1_R
  ret
VC_la_ret_1_t:
  nop
.balign 64
  jal ra, VC_la_ret_2_f
VC_la_ret_2_R:
  j VC_la_ret_2_t
VC_la_ret_2_f:
  la ra, VC_la_ret_2_R
  ret
VC_la_ret_2_t:
  nop
.balign 64
  jal ra, VC_la_ret_3_f
VC_la_ret_3_R:
  j VC_la_ret_3_t
VC_la_ret_3_f:
  la ra, VC_la_ret_3_R
  ret
VC_la_ret_3_t:
  nop
.balign 64
  jal ra, VC_la_ret_4_f
VC_la_ret_4_R:
  j VC_la_ret_4_t
VC_la_ret_4_f:
  la ra, VC_la_ret_4_R
  ret
VC_la_ret_4_t:
  nop
.balign 64
  jal ra, VC_la_ret_5_f
VC_la_ret_5_R:
  j VC_la_ret_5_t
VC_la_ret_5_f:
  la ra, VC_la_ret_5_R
  ret
VC_la_ret_5_t:
  nop
.balign 64
  jal ra, VC_la_ret_6_f
VC_la_ret_6_R:
  j VC_la_ret_6_t
VC_la_ret_6_f:
  la ra, VC_la_ret_6_R
  ret
VC_la_ret_6_t:
  nop
.balign 64
  jal ra, VC_la_ret_7_f
VC_la_ret_7_R:
  j VC_la_ret_7_t
VC_la_ret_7_f:
  la ra, VC_la_ret_7_R
  ret
VC_la_ret_7_t:
  nop
.balign 64
  jal ra, VC_la_ret_8_f
VC_la_ret_8_R:
  j VC_la_ret_8_t
VC_la_ret_8_f:
  la ra, VC_la_ret_8_R
  ret
VC_la_ret_8_t:
  nop
.balign 64
  jal ra, VC_la_ret_9_f
VC_la_ret_9_R:
  j VC_la_ret_9_t
VC_la_ret_9_f:
  la ra, VC_la_ret_9_R
  ret
VC_la_ret_9_t:
  nop
.balign 64
  jal ra, VC_la_ret_10_f
VC_la_ret_10_R:
  j VC_la_ret_10_t
VC_la_ret_10_f:
  la ra, VC_la_ret_10_R
  ret
VC_la_ret_10_t:
  nop
.balign 64
  jal ra, VC_la_ret_11_f
VC_la_ret_11_R:
  j VC_la_ret_11_t
VC_la_ret_11_f:
  la ra, VC_la_ret_11_R
  ret
VC_la_ret_11_t:
  nop
.balign 64
  jal ra, VC_la_ret_12_f
VC_la_ret_12_R:
  j VC_la_ret_12_t
VC_la_ret_12_f:
  la ra, VC_la_ret_12_R
  ret
VC_la_ret_12_t:
  nop
.balign 64
  jal ra, VC_la_ret_13_f
VC_la_ret_13_R:
  j VC_la_ret_13_t
VC_la_ret_13_f:
  la ra, VC_la_ret_13_R
  ret
VC_la_ret_13_t:
  nop
.balign 64
  jal ra, VC_la_ret_14_f
VC_la_ret_14_R:
  j VC_la_ret_14_t
VC_la_ret_14_f:
  la ra, VC_la_ret_14_R
  ret
VC_la_ret_14_t:
  nop
.balign 64
  jal ra, VC_la_ret_15_f
VC_la_ret_15_R:
  j VC_la_ret_15_t
VC_la_ret_15_f:
  la ra, VC_la_ret_15_R
  ret
VC_la_ret_15_t:
  nop
  addi s0, s0, -1
  bnez s0, VC_la_ret_loop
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
.globl VC_la_j
.balign 64
VC_la_j:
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
  la s5, VC_la_j_0_t
VC_la_j_loop:
.balign 64
  jal ra, VC_la_j_0_f
VC_la_j_0_R:
  j VC_la_j_0_t
VC_la_j_0_f:
  la ra, VC_la_j_0_R
  j VC_la_j_0_R
VC_la_j_0_t:
  nop
.balign 64
  jal ra, VC_la_j_1_f
VC_la_j_1_R:
  j VC_la_j_1_t
VC_la_j_1_f:
  la ra, VC_la_j_1_R
  j VC_la_j_1_R
VC_la_j_1_t:
  nop
.balign 64
  jal ra, VC_la_j_2_f
VC_la_j_2_R:
  j VC_la_j_2_t
VC_la_j_2_f:
  la ra, VC_la_j_2_R
  j VC_la_j_2_R
VC_la_j_2_t:
  nop
.balign 64
  jal ra, VC_la_j_3_f
VC_la_j_3_R:
  j VC_la_j_3_t
VC_la_j_3_f:
  la ra, VC_la_j_3_R
  j VC_la_j_3_R
VC_la_j_3_t:
  nop
.balign 64
  jal ra, VC_la_j_4_f
VC_la_j_4_R:
  j VC_la_j_4_t
VC_la_j_4_f:
  la ra, VC_la_j_4_R
  j VC_la_j_4_R
VC_la_j_4_t:
  nop
.balign 64
  jal ra, VC_la_j_5_f
VC_la_j_5_R:
  j VC_la_j_5_t
VC_la_j_5_f:
  la ra, VC_la_j_5_R
  j VC_la_j_5_R
VC_la_j_5_t:
  nop
.balign 64
  jal ra, VC_la_j_6_f
VC_la_j_6_R:
  j VC_la_j_6_t
VC_la_j_6_f:
  la ra, VC_la_j_6_R
  j VC_la_j_6_R
VC_la_j_6_t:
  nop
.balign 64
  jal ra, VC_la_j_7_f
VC_la_j_7_R:
  j VC_la_j_7_t
VC_la_j_7_f:
  la ra, VC_la_j_7_R
  j VC_la_j_7_R
VC_la_j_7_t:
  nop
.balign 64
  jal ra, VC_la_j_8_f
VC_la_j_8_R:
  j VC_la_j_8_t
VC_la_j_8_f:
  la ra, VC_la_j_8_R
  j VC_la_j_8_R
VC_la_j_8_t:
  nop
.balign 64
  jal ra, VC_la_j_9_f
VC_la_j_9_R:
  j VC_la_j_9_t
VC_la_j_9_f:
  la ra, VC_la_j_9_R
  j VC_la_j_9_R
VC_la_j_9_t:
  nop
.balign 64
  jal ra, VC_la_j_10_f
VC_la_j_10_R:
  j VC_la_j_10_t
VC_la_j_10_f:
  la ra, VC_la_j_10_R
  j VC_la_j_10_R
VC_la_j_10_t:
  nop
.balign 64
  jal ra, VC_la_j_11_f
VC_la_j_11_R:
  j VC_la_j_11_t
VC_la_j_11_f:
  la ra, VC_la_j_11_R
  j VC_la_j_11_R
VC_la_j_11_t:
  nop
.balign 64
  jal ra, VC_la_j_12_f
VC_la_j_12_R:
  j VC_la_j_12_t
VC_la_j_12_f:
  la ra, VC_la_j_12_R
  j VC_la_j_12_R
VC_la_j_12_t:
  nop
.balign 64
  jal ra, VC_la_j_13_f
VC_la_j_13_R:
  j VC_la_j_13_t
VC_la_j_13_f:
  la ra, VC_la_j_13_R
  j VC_la_j_13_R
VC_la_j_13_t:
  nop
.balign 64
  jal ra, VC_la_j_14_f
VC_la_j_14_R:
  j VC_la_j_14_t
VC_la_j_14_f:
  la ra, VC_la_j_14_R
  j VC_la_j_14_R
VC_la_j_14_t:
  nop
.balign 64
  jal ra, VC_la_j_15_f
VC_la_j_15_R:
  j VC_la_j_15_t
VC_la_j_15_f:
  la ra, VC_la_j_15_R
  j VC_la_j_15_R
VC_la_j_15_t:
  nop
  addi s0, s0, -1
  bnez s0, VC_la_j_loop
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
.globl VC_laF_ret
.balign 64
VC_laF_ret:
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
  la s5, VC_laF_ret_0_t
VC_laF_ret_loop:
.balign 64
  jal ra, VC_laF_ret_0_f
VC_laF_ret_0_R:
  j VC_laF_ret_0_t
VC_laF_ret_0_f:
  la ra, VC_laF_ret_0_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_laF_ret_0_t:
  nop
.balign 64
  jal ra, VC_laF_ret_1_f
VC_laF_ret_1_R:
  j VC_laF_ret_1_t
VC_laF_ret_1_f:
  la ra, VC_laF_ret_1_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_laF_ret_1_t:
  nop
.balign 64
  jal ra, VC_laF_ret_2_f
VC_laF_ret_2_R:
  j VC_laF_ret_2_t
VC_laF_ret_2_f:
  la ra, VC_laF_ret_2_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_laF_ret_2_t:
  nop
.balign 64
  jal ra, VC_laF_ret_3_f
VC_laF_ret_3_R:
  j VC_laF_ret_3_t
VC_laF_ret_3_f:
  la ra, VC_laF_ret_3_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_laF_ret_3_t:
  nop
.balign 64
  jal ra, VC_laF_ret_4_f
VC_laF_ret_4_R:
  j VC_laF_ret_4_t
VC_laF_ret_4_f:
  la ra, VC_laF_ret_4_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_laF_ret_4_t:
  nop
.balign 64
  jal ra, VC_laF_ret_5_f
VC_laF_ret_5_R:
  j VC_laF_ret_5_t
VC_laF_ret_5_f:
  la ra, VC_laF_ret_5_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_laF_ret_5_t:
  nop
.balign 64
  jal ra, VC_laF_ret_6_f
VC_laF_ret_6_R:
  j VC_laF_ret_6_t
VC_laF_ret_6_f:
  la ra, VC_laF_ret_6_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_laF_ret_6_t:
  nop
.balign 64
  jal ra, VC_laF_ret_7_f
VC_laF_ret_7_R:
  j VC_laF_ret_7_t
VC_laF_ret_7_f:
  la ra, VC_laF_ret_7_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_laF_ret_7_t:
  nop
.balign 64
  jal ra, VC_laF_ret_8_f
VC_laF_ret_8_R:
  j VC_laF_ret_8_t
VC_laF_ret_8_f:
  la ra, VC_laF_ret_8_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_laF_ret_8_t:
  nop
.balign 64
  jal ra, VC_laF_ret_9_f
VC_laF_ret_9_R:
  j VC_laF_ret_9_t
VC_laF_ret_9_f:
  la ra, VC_laF_ret_9_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_laF_ret_9_t:
  nop
.balign 64
  jal ra, VC_laF_ret_10_f
VC_laF_ret_10_R:
  j VC_laF_ret_10_t
VC_laF_ret_10_f:
  la ra, VC_laF_ret_10_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_laF_ret_10_t:
  nop
.balign 64
  jal ra, VC_laF_ret_11_f
VC_laF_ret_11_R:
  j VC_laF_ret_11_t
VC_laF_ret_11_f:
  la ra, VC_laF_ret_11_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_laF_ret_11_t:
  nop
.balign 64
  jal ra, VC_laF_ret_12_f
VC_laF_ret_12_R:
  j VC_laF_ret_12_t
VC_laF_ret_12_f:
  la ra, VC_laF_ret_12_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_laF_ret_12_t:
  nop
.balign 64
  jal ra, VC_laF_ret_13_f
VC_laF_ret_13_R:
  j VC_laF_ret_13_t
VC_laF_ret_13_f:
  la ra, VC_laF_ret_13_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_laF_ret_13_t:
  nop
.balign 64
  jal ra, VC_laF_ret_14_f
VC_laF_ret_14_R:
  j VC_laF_ret_14_t
VC_laF_ret_14_f:
  la ra, VC_laF_ret_14_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_laF_ret_14_t:
  nop
.balign 64
  jal ra, VC_laF_ret_15_f
VC_laF_ret_15_R:
  j VC_laF_ret_15_t
VC_laF_ret_15_f:
  la ra, VC_laF_ret_15_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
VC_laF_ret_15_t:
  nop
  addi s0, s0, -1
  bnez s0, VC_laF_ret_loop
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
.globl VC_laF_j
.balign 64
VC_laF_j:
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
  la s5, VC_laF_j_0_t
VC_laF_j_loop:
.balign 64
  jal ra, VC_laF_j_0_f
VC_laF_j_0_R:
  j VC_laF_j_0_t
VC_laF_j_0_f:
  la ra, VC_laF_j_0_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_laF_j_0_R
VC_laF_j_0_t:
  nop
.balign 64
  jal ra, VC_laF_j_1_f
VC_laF_j_1_R:
  j VC_laF_j_1_t
VC_laF_j_1_f:
  la ra, VC_laF_j_1_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_laF_j_1_R
VC_laF_j_1_t:
  nop
.balign 64
  jal ra, VC_laF_j_2_f
VC_laF_j_2_R:
  j VC_laF_j_2_t
VC_laF_j_2_f:
  la ra, VC_laF_j_2_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_laF_j_2_R
VC_laF_j_2_t:
  nop
.balign 64
  jal ra, VC_laF_j_3_f
VC_laF_j_3_R:
  j VC_laF_j_3_t
VC_laF_j_3_f:
  la ra, VC_laF_j_3_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_laF_j_3_R
VC_laF_j_3_t:
  nop
.balign 64
  jal ra, VC_laF_j_4_f
VC_laF_j_4_R:
  j VC_laF_j_4_t
VC_laF_j_4_f:
  la ra, VC_laF_j_4_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_laF_j_4_R
VC_laF_j_4_t:
  nop
.balign 64
  jal ra, VC_laF_j_5_f
VC_laF_j_5_R:
  j VC_laF_j_5_t
VC_laF_j_5_f:
  la ra, VC_laF_j_5_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_laF_j_5_R
VC_laF_j_5_t:
  nop
.balign 64
  jal ra, VC_laF_j_6_f
VC_laF_j_6_R:
  j VC_laF_j_6_t
VC_laF_j_6_f:
  la ra, VC_laF_j_6_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_laF_j_6_R
VC_laF_j_6_t:
  nop
.balign 64
  jal ra, VC_laF_j_7_f
VC_laF_j_7_R:
  j VC_laF_j_7_t
VC_laF_j_7_f:
  la ra, VC_laF_j_7_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_laF_j_7_R
VC_laF_j_7_t:
  nop
.balign 64
  jal ra, VC_laF_j_8_f
VC_laF_j_8_R:
  j VC_laF_j_8_t
VC_laF_j_8_f:
  la ra, VC_laF_j_8_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_laF_j_8_R
VC_laF_j_8_t:
  nop
.balign 64
  jal ra, VC_laF_j_9_f
VC_laF_j_9_R:
  j VC_laF_j_9_t
VC_laF_j_9_f:
  la ra, VC_laF_j_9_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_laF_j_9_R
VC_laF_j_9_t:
  nop
.balign 64
  jal ra, VC_laF_j_10_f
VC_laF_j_10_R:
  j VC_laF_j_10_t
VC_laF_j_10_f:
  la ra, VC_laF_j_10_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_laF_j_10_R
VC_laF_j_10_t:
  nop
.balign 64
  jal ra, VC_laF_j_11_f
VC_laF_j_11_R:
  j VC_laF_j_11_t
VC_laF_j_11_f:
  la ra, VC_laF_j_11_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_laF_j_11_R
VC_laF_j_11_t:
  nop
.balign 64
  jal ra, VC_laF_j_12_f
VC_laF_j_12_R:
  j VC_laF_j_12_t
VC_laF_j_12_f:
  la ra, VC_laF_j_12_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_laF_j_12_R
VC_laF_j_12_t:
  nop
.balign 64
  jal ra, VC_laF_j_13_f
VC_laF_j_13_R:
  j VC_laF_j_13_t
VC_laF_j_13_f:
  la ra, VC_laF_j_13_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_laF_j_13_R
VC_laF_j_13_t:
  nop
.balign 64
  jal ra, VC_laF_j_14_f
VC_laF_j_14_R:
  j VC_laF_j_14_t
VC_laF_j_14_f:
  la ra, VC_laF_j_14_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_laF_j_14_R
VC_laF_j_14_t:
  nop
.balign 64
  jal ra, VC_laF_j_15_f
VC_laF_j_15_R:
  j VC_laF_j_15_t
VC_laF_j_15_f:
  la ra, VC_laF_j_15_R
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j VC_laF_j_15_R
VC_laF_j_15_t:
  nop
  addi s0, s0, -1
  bnez s0, VC_laF_j_loop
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
.section .data
.balign 8
STld_ret_8_tab:
  .dword STld_ret_8_S7
  .dword STld_ret_8_S6
  .dword STld_ret_8_S5
  .dword STld_ret_8_S4
  .dword STld_ret_8_S3
  .dword STld_ret_8_S2
  .dword STld_ret_8_S1
  .dword STld_ret_8_D0
.text
.balign 32
STld_ret_8_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_8_c2
STld_ret_8_S1:
  bnez s3, STld_ret_8_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_8_F1:
  ld ra, 56(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_8_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_8_c3
STld_ret_8_S2:
  bnez s3, STld_ret_8_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_8_F2:
  ld ra, 48(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_8_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_8_c4
STld_ret_8_S3:
  bnez s3, STld_ret_8_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_8_F3:
  ld ra, 40(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_8_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_8_c5
STld_ret_8_S4:
  bnez s3, STld_ret_8_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_8_F4:
  ld ra, 32(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_8_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_8_c6
STld_ret_8_S5:
  bnez s3, STld_ret_8_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_8_F5:
  ld ra, 24(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_8_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_8_c7
STld_ret_8_S6:
  bnez s3, STld_ret_8_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_8_F6:
  ld ra, 16(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_8_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_8_c8
STld_ret_8_S7:
  bnez s3, STld_ret_8_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_8_F7:
  ld ra, 8(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_8_c8:
  ret
.globl STld_ret_8
.balign 64
STld_ret_8:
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
  la s6, STld_ret_8_tab
STld_ret_8_loop:
  li s3, 0
  jal ra, STld_ret_8_c1
STld_ret_8_D0:
  bnez s3, STld_ret_8_after
  li s3, 1
  ld ra, 0(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
STld_ret_8_after:
  addi s0, s0, -1
  bnez s0, STld_ret_8_loop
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
.section .data
.balign 8
STld_j_8_tab:
  .dword STld_j_8_S7
  .dword STld_j_8_S6
  .dword STld_j_8_S5
  .dword STld_j_8_S4
  .dword STld_j_8_S3
  .dword STld_j_8_S2
  .dword STld_j_8_S1
  .dword STld_j_8_D0
.text
.balign 32
STld_j_8_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_8_c2
STld_j_8_S1:
  bnez s3, STld_j_8_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_8_F1:
  ld ra, 56(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_8_D0
.balign 32
STld_j_8_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_8_c3
STld_j_8_S2:
  bnez s3, STld_j_8_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_8_F2:
  ld ra, 48(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_8_S1
.balign 32
STld_j_8_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_8_c4
STld_j_8_S3:
  bnez s3, STld_j_8_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_8_F3:
  ld ra, 40(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_8_S2
.balign 32
STld_j_8_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_8_c5
STld_j_8_S4:
  bnez s3, STld_j_8_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_8_F4:
  ld ra, 32(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_8_S3
.balign 32
STld_j_8_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_8_c6
STld_j_8_S5:
  bnez s3, STld_j_8_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_8_F5:
  ld ra, 24(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_8_S4
.balign 32
STld_j_8_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_8_c7
STld_j_8_S6:
  bnez s3, STld_j_8_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_8_F6:
  ld ra, 16(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_8_S5
.balign 32
STld_j_8_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_8_c8
STld_j_8_S7:
  bnez s3, STld_j_8_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_8_F7:
  ld ra, 8(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_8_S6
.balign 32
STld_j_8_c8:
  ret
.globl STld_j_8
.balign 64
STld_j_8:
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
  la s6, STld_j_8_tab
STld_j_8_loop:
  li s3, 0
  jal ra, STld_j_8_c1
STld_j_8_D0:
  bnez s3, STld_j_8_after
  li s3, 1
  ld ra, 0(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_8_S7
STld_j_8_after:
  addi s0, s0, -1
  bnez s0, STld_j_8_loop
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
.section .data
.balign 8
STld_ret_11_tab:
  .dword STld_ret_11_S10
  .dword STld_ret_11_S9
  .dword STld_ret_11_S8
  .dword STld_ret_11_S7
  .dword STld_ret_11_S6
  .dword STld_ret_11_S5
  .dword STld_ret_11_S4
  .dword STld_ret_11_S3
  .dword STld_ret_11_S2
  .dword STld_ret_11_S1
  .dword STld_ret_11_D0
.text
.balign 32
STld_ret_11_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_11_c2
STld_ret_11_S1:
  bnez s3, STld_ret_11_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_11_F1:
  ld ra, 80(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_11_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_11_c3
STld_ret_11_S2:
  bnez s3, STld_ret_11_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_11_F2:
  ld ra, 72(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_11_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_11_c4
STld_ret_11_S3:
  bnez s3, STld_ret_11_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_11_F3:
  ld ra, 64(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_11_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_11_c5
STld_ret_11_S4:
  bnez s3, STld_ret_11_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_11_F4:
  ld ra, 56(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_11_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_11_c6
STld_ret_11_S5:
  bnez s3, STld_ret_11_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_11_F5:
  ld ra, 48(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_11_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_11_c7
STld_ret_11_S6:
  bnez s3, STld_ret_11_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_11_F6:
  ld ra, 40(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_11_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_11_c8
STld_ret_11_S7:
  bnez s3, STld_ret_11_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_11_F7:
  ld ra, 32(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_11_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_11_c9
STld_ret_11_S8:
  bnez s3, STld_ret_11_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_11_F8:
  ld ra, 24(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_11_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_11_c10
STld_ret_11_S9:
  bnez s3, STld_ret_11_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_11_F9:
  ld ra, 16(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_11_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_11_c11
STld_ret_11_S10:
  bnez s3, STld_ret_11_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_11_F10:
  ld ra, 8(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_11_c11:
  ret
.globl STld_ret_11
.balign 64
STld_ret_11:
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
  la s6, STld_ret_11_tab
STld_ret_11_loop:
  li s3, 0
  jal ra, STld_ret_11_c1
STld_ret_11_D0:
  bnez s3, STld_ret_11_after
  li s3, 1
  ld ra, 0(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
STld_ret_11_after:
  addi s0, s0, -1
  bnez s0, STld_ret_11_loop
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
.section .data
.balign 8
STld_j_11_tab:
  .dword STld_j_11_S10
  .dword STld_j_11_S9
  .dword STld_j_11_S8
  .dword STld_j_11_S7
  .dword STld_j_11_S6
  .dword STld_j_11_S5
  .dword STld_j_11_S4
  .dword STld_j_11_S3
  .dword STld_j_11_S2
  .dword STld_j_11_S1
  .dword STld_j_11_D0
.text
.balign 32
STld_j_11_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_11_c2
STld_j_11_S1:
  bnez s3, STld_j_11_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_11_F1:
  ld ra, 80(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_11_D0
.balign 32
STld_j_11_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_11_c3
STld_j_11_S2:
  bnez s3, STld_j_11_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_11_F2:
  ld ra, 72(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_11_S1
.balign 32
STld_j_11_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_11_c4
STld_j_11_S3:
  bnez s3, STld_j_11_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_11_F3:
  ld ra, 64(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_11_S2
.balign 32
STld_j_11_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_11_c5
STld_j_11_S4:
  bnez s3, STld_j_11_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_11_F4:
  ld ra, 56(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_11_S3
.balign 32
STld_j_11_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_11_c6
STld_j_11_S5:
  bnez s3, STld_j_11_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_11_F5:
  ld ra, 48(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_11_S4
.balign 32
STld_j_11_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_11_c7
STld_j_11_S6:
  bnez s3, STld_j_11_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_11_F6:
  ld ra, 40(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_11_S5
.balign 32
STld_j_11_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_11_c8
STld_j_11_S7:
  bnez s3, STld_j_11_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_11_F7:
  ld ra, 32(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_11_S6
.balign 32
STld_j_11_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_11_c9
STld_j_11_S8:
  bnez s3, STld_j_11_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_11_F8:
  ld ra, 24(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_11_S7
.balign 32
STld_j_11_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_11_c10
STld_j_11_S9:
  bnez s3, STld_j_11_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_11_F9:
  ld ra, 16(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_11_S8
.balign 32
STld_j_11_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_11_c11
STld_j_11_S10:
  bnez s3, STld_j_11_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_11_F10:
  ld ra, 8(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_11_S9
.balign 32
STld_j_11_c11:
  ret
.globl STld_j_11
.balign 64
STld_j_11:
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
  la s6, STld_j_11_tab
STld_j_11_loop:
  li s3, 0
  jal ra, STld_j_11_c1
STld_j_11_D0:
  bnez s3, STld_j_11_after
  li s3, 1
  ld ra, 0(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_11_S10
STld_j_11_after:
  addi s0, s0, -1
  bnez s0, STld_j_11_loop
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
.section .data
.balign 8
STld_ret_12_tab:
  .dword STld_ret_12_S11
  .dword STld_ret_12_S10
  .dword STld_ret_12_S9
  .dword STld_ret_12_S8
  .dword STld_ret_12_S7
  .dword STld_ret_12_S6
  .dword STld_ret_12_S5
  .dword STld_ret_12_S4
  .dword STld_ret_12_S3
  .dword STld_ret_12_S2
  .dword STld_ret_12_S1
  .dword STld_ret_12_D0
.text
.balign 32
STld_ret_12_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_12_c2
STld_ret_12_S1:
  bnez s3, STld_ret_12_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_12_F1:
  ld ra, 88(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_12_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_12_c3
STld_ret_12_S2:
  bnez s3, STld_ret_12_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_12_F2:
  ld ra, 80(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_12_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_12_c4
STld_ret_12_S3:
  bnez s3, STld_ret_12_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_12_F3:
  ld ra, 72(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_12_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_12_c5
STld_ret_12_S4:
  bnez s3, STld_ret_12_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_12_F4:
  ld ra, 64(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_12_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_12_c6
STld_ret_12_S5:
  bnez s3, STld_ret_12_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_12_F5:
  ld ra, 56(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_12_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_12_c7
STld_ret_12_S6:
  bnez s3, STld_ret_12_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_12_F6:
  ld ra, 48(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_12_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_12_c8
STld_ret_12_S7:
  bnez s3, STld_ret_12_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_12_F7:
  ld ra, 40(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_12_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_12_c9
STld_ret_12_S8:
  bnez s3, STld_ret_12_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_12_F8:
  ld ra, 32(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_12_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_12_c10
STld_ret_12_S9:
  bnez s3, STld_ret_12_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_12_F9:
  ld ra, 24(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_12_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_12_c11
STld_ret_12_S10:
  bnez s3, STld_ret_12_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_12_F10:
  ld ra, 16(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_12_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_12_c12
STld_ret_12_S11:
  bnez s3, STld_ret_12_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_12_F11:
  ld ra, 8(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_12_c12:
  ret
.globl STld_ret_12
.balign 64
STld_ret_12:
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
  la s6, STld_ret_12_tab
STld_ret_12_loop:
  li s3, 0
  jal ra, STld_ret_12_c1
STld_ret_12_D0:
  bnez s3, STld_ret_12_after
  li s3, 1
  ld ra, 0(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
STld_ret_12_after:
  addi s0, s0, -1
  bnez s0, STld_ret_12_loop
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
.section .data
.balign 8
STld_j_12_tab:
  .dword STld_j_12_S11
  .dword STld_j_12_S10
  .dword STld_j_12_S9
  .dword STld_j_12_S8
  .dword STld_j_12_S7
  .dword STld_j_12_S6
  .dword STld_j_12_S5
  .dword STld_j_12_S4
  .dword STld_j_12_S3
  .dword STld_j_12_S2
  .dword STld_j_12_S1
  .dword STld_j_12_D0
.text
.balign 32
STld_j_12_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_12_c2
STld_j_12_S1:
  bnez s3, STld_j_12_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_12_F1:
  ld ra, 88(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_12_D0
.balign 32
STld_j_12_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_12_c3
STld_j_12_S2:
  bnez s3, STld_j_12_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_12_F2:
  ld ra, 80(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_12_S1
.balign 32
STld_j_12_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_12_c4
STld_j_12_S3:
  bnez s3, STld_j_12_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_12_F3:
  ld ra, 72(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_12_S2
.balign 32
STld_j_12_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_12_c5
STld_j_12_S4:
  bnez s3, STld_j_12_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_12_F4:
  ld ra, 64(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_12_S3
.balign 32
STld_j_12_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_12_c6
STld_j_12_S5:
  bnez s3, STld_j_12_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_12_F5:
  ld ra, 56(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_12_S4
.balign 32
STld_j_12_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_12_c7
STld_j_12_S6:
  bnez s3, STld_j_12_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_12_F6:
  ld ra, 48(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_12_S5
.balign 32
STld_j_12_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_12_c8
STld_j_12_S7:
  bnez s3, STld_j_12_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_12_F7:
  ld ra, 40(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_12_S6
.balign 32
STld_j_12_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_12_c9
STld_j_12_S8:
  bnez s3, STld_j_12_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_12_F8:
  ld ra, 32(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_12_S7
.balign 32
STld_j_12_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_12_c10
STld_j_12_S9:
  bnez s3, STld_j_12_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_12_F9:
  ld ra, 24(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_12_S8
.balign 32
STld_j_12_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_12_c11
STld_j_12_S10:
  bnez s3, STld_j_12_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_12_F10:
  ld ra, 16(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_12_S9
.balign 32
STld_j_12_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_12_c12
STld_j_12_S11:
  bnez s3, STld_j_12_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_12_F11:
  ld ra, 8(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_12_S10
.balign 32
STld_j_12_c12:
  ret
.globl STld_j_12
.balign 64
STld_j_12:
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
  la s6, STld_j_12_tab
STld_j_12_loop:
  li s3, 0
  jal ra, STld_j_12_c1
STld_j_12_D0:
  bnez s3, STld_j_12_after
  li s3, 1
  ld ra, 0(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_12_S11
STld_j_12_after:
  addi s0, s0, -1
  bnez s0, STld_j_12_loop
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
.section .data
.balign 8
STld_ret_13_tab:
  .dword STld_ret_13_S12
  .dword STld_ret_13_S11
  .dword STld_ret_13_S10
  .dword STld_ret_13_S9
  .dword STld_ret_13_S8
  .dword STld_ret_13_S7
  .dword STld_ret_13_S6
  .dword STld_ret_13_S5
  .dword STld_ret_13_S4
  .dword STld_ret_13_S3
  .dword STld_ret_13_S2
  .dword STld_ret_13_S1
  .dword STld_ret_13_D0
.text
.balign 32
STld_ret_13_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_13_c2
STld_ret_13_S1:
  bnez s3, STld_ret_13_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_13_F1:
  ld ra, 96(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_13_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_13_c3
STld_ret_13_S2:
  bnez s3, STld_ret_13_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_13_F2:
  ld ra, 88(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_13_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_13_c4
STld_ret_13_S3:
  bnez s3, STld_ret_13_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_13_F3:
  ld ra, 80(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_13_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_13_c5
STld_ret_13_S4:
  bnez s3, STld_ret_13_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_13_F4:
  ld ra, 72(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_13_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_13_c6
STld_ret_13_S5:
  bnez s3, STld_ret_13_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_13_F5:
  ld ra, 64(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_13_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_13_c7
STld_ret_13_S6:
  bnez s3, STld_ret_13_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_13_F6:
  ld ra, 56(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_13_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_13_c8
STld_ret_13_S7:
  bnez s3, STld_ret_13_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_13_F7:
  ld ra, 48(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_13_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_13_c9
STld_ret_13_S8:
  bnez s3, STld_ret_13_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_13_F8:
  ld ra, 40(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_13_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_13_c10
STld_ret_13_S9:
  bnez s3, STld_ret_13_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_13_F9:
  ld ra, 32(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_13_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_13_c11
STld_ret_13_S10:
  bnez s3, STld_ret_13_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_13_F10:
  ld ra, 24(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_13_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_13_c12
STld_ret_13_S11:
  bnez s3, STld_ret_13_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_13_F11:
  ld ra, 16(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_13_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_ret_13_c13
STld_ret_13_S12:
  bnez s3, STld_ret_13_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_ret_13_F12:
  ld ra, 8(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
.balign 32
STld_ret_13_c13:
  ret
.globl STld_ret_13
.balign 64
STld_ret_13:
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
  la s6, STld_ret_13_tab
STld_ret_13_loop:
  li s3, 0
  jal ra, STld_ret_13_c1
STld_ret_13_D0:
  bnez s3, STld_ret_13_after
  li s3, 1
  ld ra, 0(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  ret
STld_ret_13_after:
  addi s0, s0, -1
  bnez s0, STld_ret_13_loop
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
.section .data
.balign 8
STld_j_13_tab:
  .dword STld_j_13_S12
  .dword STld_j_13_S11
  .dword STld_j_13_S10
  .dword STld_j_13_S9
  .dword STld_j_13_S8
  .dword STld_j_13_S7
  .dword STld_j_13_S6
  .dword STld_j_13_S5
  .dword STld_j_13_S4
  .dword STld_j_13_S3
  .dword STld_j_13_S2
  .dword STld_j_13_S1
  .dword STld_j_13_D0
.text
.balign 32
STld_j_13_c1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_13_c2
STld_j_13_S1:
  bnez s3, STld_j_13_F1
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_13_F1:
  ld ra, 96(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_13_D0
.balign 32
STld_j_13_c2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_13_c3
STld_j_13_S2:
  bnez s3, STld_j_13_F2
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_13_F2:
  ld ra, 88(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_13_S1
.balign 32
STld_j_13_c3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_13_c4
STld_j_13_S3:
  bnez s3, STld_j_13_F3
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_13_F3:
  ld ra, 80(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_13_S2
.balign 32
STld_j_13_c4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_13_c5
STld_j_13_S4:
  bnez s3, STld_j_13_F4
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_13_F4:
  ld ra, 72(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_13_S3
.balign 32
STld_j_13_c5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_13_c6
STld_j_13_S5:
  bnez s3, STld_j_13_F5
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_13_F5:
  ld ra, 64(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_13_S4
.balign 32
STld_j_13_c6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_13_c7
STld_j_13_S6:
  bnez s3, STld_j_13_F6
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_13_F6:
  ld ra, 56(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_13_S5
.balign 32
STld_j_13_c7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_13_c8
STld_j_13_S7:
  bnez s3, STld_j_13_F7
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_13_F7:
  ld ra, 48(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_13_S6
.balign 32
STld_j_13_c8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_13_c9
STld_j_13_S8:
  bnez s3, STld_j_13_F8
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_13_F8:
  ld ra, 40(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_13_S7
.balign 32
STld_j_13_c9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_13_c10
STld_j_13_S9:
  bnez s3, STld_j_13_F9
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_13_F9:
  ld ra, 32(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_13_S8
.balign 32
STld_j_13_c10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_13_c11
STld_j_13_S10:
  bnez s3, STld_j_13_F10
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_13_F10:
  ld ra, 24(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_13_S9
.balign 32
STld_j_13_c11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_13_c12
STld_j_13_S11:
  bnez s3, STld_j_13_F11
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_13_F11:
  ld ra, 16(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_13_S10
.balign 32
STld_j_13_c12:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, STld_j_13_c13
STld_j_13_S12:
  bnez s3, STld_j_13_F12
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
STld_j_13_F12:
  ld ra, 8(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_13_S11
.balign 32
STld_j_13_c13:
  ret
.globl STld_j_13
.balign 64
STld_j_13:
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
  la s6, STld_j_13_tab
STld_j_13_loop:
  li s3, 0
  jal ra, STld_j_13_c1
STld_j_13_D0:
  bnez s3, STld_j_13_after
  li s3, 1
  ld ra, 0(s6)
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  j STld_j_13_S12
STld_j_13_after:
  addi s0, s0, -1
  bnez s0, STld_j_13_loop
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
l1_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l1_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl lap1_run
.balign 64
lap1_run:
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
  jal ra, l1_0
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
l2_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l2_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l2_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l2_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl lap2_run
.balign 64
lap2_run:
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
  jal ra, l2_0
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
l3_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l3_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l3_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l3_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l3_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l3_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl lap3_run
.balign 64
lap3_run:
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
  jal ra, l3_0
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
l4_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l4_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l4_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l4_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l4_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l4_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l4_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l4_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl lap4_run
.balign 64
lap4_run:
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
  jal ra, l4_0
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
l5_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l5_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l5_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l5_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l5_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l5_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l5_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l5_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l5_4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l5_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl lap5_run
.balign 64
lap5_run:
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
  jal ra, l5_0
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
l6_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l6_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l6_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l6_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l6_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l6_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l6_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l6_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l6_4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l6_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l6_5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l6_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl lap6_run
.balign 64
lap6_run:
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
  jal ra, l6_0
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
l8_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l8_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l8_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l8_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l8_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l8_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l8_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l8_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l8_4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l8_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l8_5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l8_6
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l8_6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l8_7
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l8_7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l8_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl lap8_run
.balign 64
lap8_run:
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
  jal ra, l8_0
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
l12_0:
  beqz a2, 1f
  addi a2, a2, -1
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l12_1
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l12_1:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l12_2
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l12_2:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l12_3
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l12_3:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l12_4
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l12_4:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l12_5
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l12_5:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l12_6
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l12_6:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l12_7
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l12_7:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l12_8
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l12_8:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l12_9
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l12_9:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l12_10
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l12_10:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l12_11
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.balign 32
l12_11:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, l12_0
  ld ra, 8(sp)
  addi sp, sp, 16
1:
  ret
.globl lap12_run
.balign 64
lap12_run:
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
  jal ra, l12_0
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
