.option norvc
.text
.balign 64
.globl k0
k0:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k0_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k0_loop
  mv a0, a5
  ret
.balign 64
.globl k1
k1:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k1_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k1_loop
  mv a0, a5
  ret
.balign 64
.globl k2
k2:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k2_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k2_loop
  mv a0, a5
  ret
.balign 64
.globl k3
k3:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k3_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k3_loop
  mv a0, a5
  ret
.balign 64
.globl k4
k4:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k4_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k4_loop
  mv a0, a5
  ret
.balign 64
.globl k5
k5:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k5_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k5_loop
  mv a0, a5
  ret
.balign 64
.globl k6
k6:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k6_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k6_loop
  mv a0, a5
  ret
.balign 64
.globl k7
k7:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k7_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k7_loop
  mv a0, a5
  ret
.balign 64
.globl k8
k8:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k8_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k8_loop
  mv a0, a5
  ret
.balign 64
.globl k9
k9:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k9_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k9_loop
  mv a0, a5
  ret
.balign 64
.globl k10
k10:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k10_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k10_loop
  mv a0, a5
  ret
.balign 64
.globl k11
k11:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k11_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k11_loop
  mv a0, a5
  ret
.balign 64
.globl k12
k12:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k12_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k12_loop
  mv a0, a5
  ret
.balign 64
.globl k13
k13:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k13_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k13_loop
  mv a0, a5
  ret
.balign 64
.globl k14
k14:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k14_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k14_loop
  mv a0, a5
  ret
.balign 64
.globl k15
k15:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k15_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k15_loop
  mv a0, a5
  ret
.balign 64
.globl k16
k16:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k16_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k16_loop
  mv a0, a5
  ret
.balign 64
.globl k17
k17:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k17_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k17_loop
  mv a0, a5
  ret
.balign 64
.globl k18
k18:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k18_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k18_loop
  mv a0, a5
  ret
.balign 64
.globl k19
k19:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k19_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k19_loop
  mv a0, a5
  ret
.balign 64
.globl k20
k20:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k20_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k20_loop
  mv a0, a5
  ret
.balign 64
.globl k21
k21:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k21_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k21_loop
  mv a0, a5
  ret
.balign 64
.globl k22
k22:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k22_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k22_loop
  mv a0, a5
  ret
.balign 64
.globl k23
k23:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k23_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k23_loop
  mv a0, a5
  ret
.balign 64
.globl k24
k24:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k24_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k24_loop
  mv a0, a5
  ret
.balign 64
.globl k25
k25:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k25_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k25_loop
  mv a0, a5
  ret
.balign 64
.globl k26
k26:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k26_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k26_loop
  mv a0, a5
  ret
.balign 64
.globl k27
k27:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k27_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k27_loop
  mv a0, a5
  ret
.balign 64
.globl k28
k28:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k28_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k28_loop
  mv a0, a5
  ret
.balign 64
.globl k29
k29:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k29_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k29_loop
  mv a0, a5
  ret
.balign 64
.globl k30
k30:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k30_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k30_loop
  mv a0, a5
  ret
.balign 64
.globl k31
k31:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k31_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k31_loop
  mv a0, a5
  ret
.balign 64
.globl k32
k32:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k32_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k32_loop
  mv a0, a5
  ret
.balign 64
.globl k33
k33:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k33_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k33_loop
  mv a0, a5
  ret
.balign 64
.globl k34
k34:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k34_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k34_loop
  mv a0, a5
  ret
.balign 64
.globl k35
k35:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k35_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k35_loop
  mv a0, a5
  ret
.balign 64
.globl k36
k36:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k36_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k36_loop
  mv a0, a5
  ret
.balign 64
.globl k37
k37:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k37_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k37_loop
  mv a0, a5
  ret
.balign 64
.globl k38
k38:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k38_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k38_loop
  mv a0, a5
  ret
.balign 64
.globl k39
k39:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k39_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k39_loop
  mv a0, a5
  ret
.balign 64
.globl k40
k40:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k40_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k40_loop
  mv a0, a5
  ret
.balign 64
.globl k41
k41:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k41_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k41_loop
  mv a0, a5
  ret
.balign 64
.globl k42
k42:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k42_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k42_loop
  mv a0, a5
  ret
.balign 64
.globl k43
k43:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k43_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k43_loop
  mv a0, a5
  ret
.balign 64
.globl k44
k44:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k44_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k44_loop
  mv a0, a5
  ret
.balign 64
.globl k45
k45:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k45_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k45_loop
  mv a0, a5
  ret
.balign 64
.globl k46
k46:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k46_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k46_loop
  mv a0, a5
  ret
.balign 64
.globl k47
k47:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k47_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k47_loop
  mv a0, a5
  ret
.balign 64
.globl k48
k48:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k48_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k48_loop
  mv a0, a5
  ret
.balign 64
.globl k49
k49:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k49_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k49_loop
  mv a0, a5
  ret
.balign 64
.globl k50
k50:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k50_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k50_loop
  mv a0, a5
  ret
.balign 64
.globl k51
k51:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k51_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k51_loop
  mv a0, a5
  ret
.balign 64
.globl k52
k52:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k52_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k52_loop
  mv a0, a5
  ret
.balign 64
.globl k53
k53:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k53_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k53_loop
  mv a0, a5
  ret
.balign 64
.globl k54
k54:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k54_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k54_loop
  mv a0, a5
  ret
.balign 64
.globl k55
k55:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k55_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k55_loop
  mv a0, a5
  ret
.balign 64
.globl k56
k56:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k56_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k56_loop
  mv a0, a5
  ret
.balign 64
.globl k57
k57:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k57_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k57_loop
  mv a0, a5
  ret
.balign 64
.globl k58
k58:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k58_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k58_loop
  mv a0, a5
  ret
.balign 64
.globl k59
k59:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k59_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k59_loop
  mv a0, a5
  ret
.balign 64
.globl k60
k60:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k60_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k60_loop
  mv a0, a5
  ret
.balign 64
.globl k61
k61:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k61_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k61_loop
  mv a0, a5
  ret
.balign 64
.globl k62
k62:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k62_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k62_loop
  mv a0, a5
  ret
.balign 64
.globl k63
k63:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k63_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k63_loop
  mv a0, a5
  ret
.balign 64
.globl k64
k64:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k64_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k64_loop
  mv a0, a5
  ret
.balign 64
.globl k65
k65:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k65_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k65_loop
  mv a0, a5
  ret
.balign 64
.globl k66
k66:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k66_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k66_loop
  mv a0, a5
  ret
.balign 64
.globl k67
k67:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k67_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k67_loop
  mv a0, a5
  ret
.balign 64
.globl k68
k68:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k68_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k68_loop
  mv a0, a5
  ret
.balign 64
.globl k69
k69:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k69_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k69_loop
  mv a0, a5
  ret
.balign 64
.globl k70
k70:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k70_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k70_loop
  mv a0, a5
  ret
.balign 64
.globl k71
k71:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k71_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k71_loop
  mv a0, a5
  ret
.balign 64
.globl k72
k72:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k72_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k72_loop
  mv a0, a5
  ret
.balign 64
.globl k73
k73:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k73_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k73_loop
  mv a0, a5
  ret
.balign 64
.globl k74
k74:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k74_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k74_loop
  mv a0, a5
  ret
.balign 64
.globl k75
k75:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k75_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k75_loop
  mv a0, a5
  ret
.balign 64
.globl k76
k76:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k76_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k76_loop
  mv a0, a5
  ret
.balign 64
.globl k77
k77:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k77_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k77_loop
  mv a0, a5
  ret
.balign 64
.globl k78
k78:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k78_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k78_loop
  mv a0, a5
  ret
.balign 64
.globl k79
k79:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k79_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k79_loop
  mv a0, a5
  ret
.balign 64
.globl k80
k80:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k80_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k80_loop
  mv a0, a5
  ret
.balign 64
.globl k81
k81:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k81_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k81_loop
  mv a0, a5
  ret
.balign 64
.globl k82
k82:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k82_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k82_loop
  mv a0, a5
  ret
.balign 64
.globl k83
k83:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k83_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k83_loop
  mv a0, a5
  ret
.balign 64
.globl k84
k84:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k84_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k84_loop
  mv a0, a5
  ret
.balign 64
.globl k85
k85:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k85_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k85_loop
  mv a0, a5
  ret
.balign 64
.globl k86
k86:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k86_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k86_loop
  mv a0, a5
  ret
.balign 64
.globl k87
k87:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k87_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k87_loop
  mv a0, a5
  ret
.balign 64
.globl k88
k88:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k88_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k88_loop
  mv a0, a5
  ret
.balign 64
.globl k89
k89:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k89_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k89_loop
  mv a0, a5
  ret
.balign 64
.globl k90
k90:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k90_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k90_loop
  mv a0, a5
  ret
.balign 64
.globl k91
k91:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k91_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k91_loop
  mv a0, a5
  ret
.balign 64
.globl k92
k92:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k92_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k92_loop
  mv a0, a5
  ret
.balign 64
.globl k93
k93:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k93_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k93_loop
  mv a0, a5
  ret
.balign 64
.globl k94
k94:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k94_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k94_loop
  mv a0, a5
  ret
.balign 64
.globl k95
k95:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k95_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k95_loop
  mv a0, a5
  ret
.balign 64
.globl k96
k96:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k96_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k96_loop
  mv a0, a5
  ret
.balign 64
.globl k97
k97:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k97_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k97_loop
  mv a0, a5
  ret
.balign 64
.globl k98
k98:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k98_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k98_loop
  mv a0, a5
  ret
.balign 64
.globl k99
k99:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k99_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k99_loop
  mv a0, a5
  ret
.balign 64
.globl k100
k100:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k100_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k100_loop
  mv a0, a5
  ret
.balign 64
.globl k101
k101:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k101_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k101_loop
  mv a0, a5
  ret
.balign 64
.globl k102
k102:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k102_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k102_loop
  mv a0, a5
  ret
.balign 64
.globl k103
k103:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k103_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k103_loop
  mv a0, a5
  ret
.balign 64
.globl k104
k104:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k104_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k104_loop
  mv a0, a5
  ret
.balign 64
.globl k105
k105:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k105_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k105_loop
  mv a0, a5
  ret
.balign 64
.globl k106
k106:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k106_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k106_loop
  mv a0, a5
  ret
.balign 64
.globl k107
k107:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k107_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k107_loop
  mv a0, a5
  ret
.balign 64
.globl k108
k108:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k108_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k108_loop
  mv a0, a5
  ret
.balign 64
.globl k109
k109:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k109_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k109_loop
  mv a0, a5
  ret
.balign 64
.globl k110
k110:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k110_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k110_loop
  mv a0, a5
  ret
.balign 64
.globl k111
k111:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k111_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k111_loop
  mv a0, a5
  ret
.balign 64
.globl k112
k112:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k112_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k112_loop
  mv a0, a5
  ret
.balign 64
.globl k113
k113:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k113_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k113_loop
  mv a0, a5
  ret
.balign 64
.globl k114
k114:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k114_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k114_loop
  mv a0, a5
  ret
.balign 64
.globl k115
k115:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k115_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k115_loop
  mv a0, a5
  ret
.balign 64
.globl k116
k116:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k116_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k116_loop
  mv a0, a5
  ret
.balign 64
.globl k117
k117:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k117_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k117_loop
  mv a0, a5
  ret
.balign 64
.globl k118
k118:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k118_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k118_loop
  mv a0, a5
  ret
.balign 64
.globl k119
k119:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k119_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k119_loop
  mv a0, a5
  ret
.balign 64
.globl k120
k120:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k120_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k120_loop
  mv a0, a5
  ret
.balign 64
.globl k121
k121:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k121_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k121_loop
  mv a0, a5
  ret
.balign 64
.globl k122
k122:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k122_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k122_loop
  mv a0, a5
  ret
.balign 64
.globl k123
k123:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k123_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k123_loop
  mv a0, a5
  ret
.balign 64
.globl k124
k124:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k124_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k124_loop
  mv a0, a5
  ret
.balign 64
.globl k125
k125:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k125_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k125_loop
  mv a0, a5
  ret
.balign 64
.globl k126
k126:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k126_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k126_loop
  mv a0, a5
  ret
.balign 64
.globl k127
k127:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k127_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k127_loop
  mv a0, a5
  ret
.balign 64
.globl k128
k128:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k128_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k128_loop
  mv a0, a5
  ret
.balign 64
.globl k129
k129:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k129_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k129_loop
  mv a0, a5
  ret
.balign 64
.globl k130
k130:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k130_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k130_loop
  mv a0, a5
  ret
.balign 64
.globl k131
k131:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k131_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k131_loop
  mv a0, a5
  ret
.balign 64
.globl k132
k132:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k132_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k132_loop
  mv a0, a5
  ret
.balign 64
.globl k133
k133:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k133_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k133_loop
  mv a0, a5
  ret
.balign 64
.globl k134
k134:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k134_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k134_loop
  mv a0, a5
  ret
.balign 64
.globl k135
k135:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k135_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k135_loop
  mv a0, a5
  ret
.balign 64
.globl k136
k136:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k136_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k136_loop
  mv a0, a5
  ret
.balign 64
.globl k137
k137:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k137_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k137_loop
  mv a0, a5
  ret
.balign 64
.globl k138
k138:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k138_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k138_loop
  mv a0, a5
  ret
.balign 64
.globl k139
k139:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k139_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k139_loop
  mv a0, a5
  ret
.balign 64
.globl k140
k140:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k140_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k140_loop
  mv a0, a5
  ret
.balign 64
.globl k141
k141:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k141_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k141_loop
  mv a0, a5
  ret
.balign 64
.globl k142
k142:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k142_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k142_loop
  mv a0, a5
  ret
.balign 64
.globl k143
k143:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k143_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k143_loop
  mv a0, a5
  ret
.balign 64
.globl k144
k144:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k144_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k144_loop
  mv a0, a5
  ret
.balign 64
.globl k145
k145:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k145_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k145_loop
  mv a0, a5
  ret
.balign 64
.globl k146
k146:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k146_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k146_loop
  mv a0, a5
  ret
.balign 64
.globl k147
k147:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k147_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k147_loop
  mv a0, a5
  ret
.balign 64
.globl k148
k148:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k148_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k148_loop
  mv a0, a5
  ret
.balign 64
.globl k149
k149:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k149_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k149_loop
  mv a0, a5
  ret
.balign 64
.globl k150
k150:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k150_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k150_loop
  mv a0, a5
  ret
.balign 64
.globl k151
k151:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k151_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k151_loop
  mv a0, a5
  ret
.balign 64
.globl k152
k152:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k152_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k152_loop
  mv a0, a5
  ret
.balign 64
.globl k153
k153:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k153_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k153_loop
  mv a0, a5
  ret
.balign 64
.globl k154
k154:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k154_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k154_loop
  mv a0, a5
  ret
.balign 64
.globl k155
k155:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k155_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k155_loop
  mv a0, a5
  ret
.balign 64
.globl k156
k156:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k156_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k156_loop
  mv a0, a5
  ret
.balign 64
.globl k157
k157:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k157_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k157_loop
  mv a0, a5
  ret
.balign 64
.globl k158
k158:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k158_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k158_loop
  mv a0, a5
  ret
.balign 64
.globl k159
k159:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k159_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k159_loop
  mv a0, a5
  ret
.balign 64
.globl k160
k160:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k160_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k160_loop
  mv a0, a5
  ret
.balign 64
.globl k161
k161:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k161_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k161_loop
  mv a0, a5
  ret
.balign 64
.globl k162
k162:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k162_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k162_loop
  mv a0, a5
  ret
.balign 64
.globl k163
k163:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k163_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k163_loop
  mv a0, a5
  ret
.balign 64
.globl k164
k164:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k164_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k164_loop
  mv a0, a5
  ret
.balign 64
.globl k165
k165:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k165_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k165_loop
  mv a0, a5
  ret
.balign 64
.globl k166
k166:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k166_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k166_loop
  mv a0, a5
  ret
.balign 64
.globl k167
k167:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k167_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k167_loop
  mv a0, a5
  ret
.balign 64
.globl k168
k168:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k168_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k168_loop
  mv a0, a5
  ret
.balign 64
.globl k169
k169:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k169_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k169_loop
  mv a0, a5
  ret
.balign 64
.globl k170
k170:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k170_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k170_loop
  mv a0, a5
  ret
.balign 64
.globl k171
k171:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k171_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k171_loop
  mv a0, a5
  ret
.balign 64
.globl k172
k172:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k172_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k172_loop
  mv a0, a5
  ret
.balign 64
.globl k173
k173:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k173_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k173_loop
  mv a0, a5
  ret
.balign 64
.globl k174
k174:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k174_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k174_loop
  mv a0, a5
  ret
.balign 64
.globl k175
k175:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k175_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k175_loop
  mv a0, a5
  ret
.balign 64
.globl k176
k176:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k176_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k176_loop
  mv a0, a5
  ret
.balign 64
.globl k177
k177:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k177_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  bnez t6, 1f
  nop
1:
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k177_loop
  mv a0, a5
  ret
.balign 64
.globl k178
k178:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k178_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k178_loop
  mv a0, a5
  ret
.balign 64
.globl k179
k179:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k179_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k179_loop
  mv a0, a5
  ret
.balign 64
.globl k180
k180:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k180_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k180_loop
  mv a0, a5
  ret
.balign 64
.globl k181
k181:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k181_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k181_loop
  mv a0, a5
  ret
.balign 64
.globl k182
k182:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k182_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k182_loop
  mv a0, a5
  ret
.balign 64
.globl k183
k183:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k183_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k183_loop
  mv a0, a5
  ret
.balign 64
.globl k184
k184:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k184_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k184_loop
  mv a0, a5
  ret
.balign 64
.globl k185
k185:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k185_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k185_loop
  mv a0, a5
  ret
.balign 64
.globl k186
k186:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k186_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k186_loop
  mv a0, a5
  ret
.balign 64
.globl k187
k187:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k187_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k187_loop
  mv a0, a5
  ret
.balign 64
.globl k188
k188:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k188_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k188_loop
  mv a0, a5
  ret
.balign 64
.globl k189
k189:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k189_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k189_loop
  mv a0, a5
  ret
.balign 64
.globl k190
k190:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k190_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k190_loop
  mv a0, a5
  ret
.balign 64
.globl k191
k191:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k191_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k191_loop
  mv a0, a5
  ret
.balign 64
.globl k192
k192:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k192_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k192_loop
  mv a0, a5
  ret
.balign 64
.globl k193
k193:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k193_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k193_loop
  mv a0, a5
  ret
.balign 64
.globl k194
k194:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k194_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k194_loop
  mv a0, a5
  ret
.balign 64
.globl k195
k195:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k195_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k195_loop
  mv a0, a5
  ret
.balign 64
.globl k196
k196:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k196_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k196_loop
  mv a0, a5
  ret
.balign 64
.globl k197
k197:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k197_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k197_loop
  mv a0, a5
  ret
.balign 64
.globl k198
k198:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k198_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k198_loop
  mv a0, a5
  ret
.balign 64
.globl k199
k199:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k199_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k199_loop
  mv a0, a5
  ret
.balign 64
.globl k200
k200:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k200_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k200_loop
  mv a0, a5
  ret
.balign 64
.globl k201
k201:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k201_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k201_loop
  mv a0, a5
  ret
.balign 64
.globl k202
k202:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k202_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k202_loop
  mv a0, a5
  ret
.balign 64
.globl k203
k203:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k203_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k203_loop
  mv a0, a5
  ret
.balign 64
.globl k204
k204:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k204_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k204_loop
  mv a0, a5
  ret
.balign 64
.globl k205
k205:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k205_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k205_loop
  mv a0, a5
  ret
.balign 64
.globl k206
k206:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k206_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k206_loop
  mv a0, a5
  ret
.balign 64
.globl k207
k207:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k207_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k207_loop
  mv a0, a5
  ret
.balign 64
.globl k208
k208:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k208_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k208_loop
  mv a0, a5
  ret
.balign 64
.globl k209
k209:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k209_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k209_loop
  mv a0, a5
  ret
.balign 64
.globl k210
k210:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k210_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k210_loop
  mv a0, a5
  ret
.balign 64
.globl k211
k211:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k211_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k211_loop
  mv a0, a5
  ret
.balign 64
.globl k212
k212:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k212_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k212_loop
  mv a0, a5
  ret
.balign 64
.globl k213
k213:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k213_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k213_loop
  mv a0, a5
  ret
.balign 64
.globl k214
k214:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k214_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t1, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k214_loop
  mv a0, a5
  ret
.balign 64
.globl k215
k215:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k215_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t1, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k215_loop
  mv a0, a5
  ret
.balign 64
.globl k216
k216:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k216_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t1, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k216_loop
  mv a0, a5
  ret
.balign 64
.globl k217
k217:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k217_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, k217_loop
  mv a0, a5
  ret
.balign 64
.globl k218
k218:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k218_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  addi a1, a1, -1
  bnez a1, k218_loop
  mv a0, a5
  ret
.balign 64
.globl k219
k219:
  li t6, 0
  li a3, 0
  li a5, 0
.balign 64
k219_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  beqz t0, 1f
  addi a5, a5, 1
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  beqz t6, 1f
  nop
1:
  addi a1, a1, -1
  bnez a1, k219_loop
  mv a0, a5
  ret
