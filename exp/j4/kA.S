.option norvc
.text
.balign 64
.globl ka0
ka0:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka0_loop
.balign 64
ka0_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka0_loop
  mv a0, a5
  ret
.balign 64
.globl ka1
ka1:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka1_loop
.balign 64
ka1_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka1_loop
  mv a0, a5
  ret
.balign 64
.globl ka2
ka2:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka2_loop
.balign 64
ka2_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka2_loop
  mv a0, a5
  ret
.balign 64
.globl ka3
ka3:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka3_loop
.balign 64
ka3_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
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
  bnez a1, ka3_loop
  mv a0, a5
  ret
.balign 64
.globl ka4
ka4:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka4_loop
.balign 64
ka4_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka4_loop
  mv a0, a5
  ret
.balign 64
.globl ka5
ka5:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka5_loop
.balign 64
ka5_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka5_loop
  mv a0, a5
  ret
.balign 64
.globl ka6
ka6:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka6_loop
.balign 64
ka6_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  bnez a1, ka6_loop
  mv a0, a5
  ret
.balign 64
.globl ka7
ka7:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka7_loop
.balign 64
ka7_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka7_loop
  mv a0, a5
  ret
.balign 64
.globl ka8
ka8:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka8_loop
.balign 64
ka8_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka8_loop
  mv a0, a5
  ret
.balign 64
.globl ka9
ka9:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka9_loop
.balign 64
ka9_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka9_loop
  mv a0, a5
  ret
.balign 64
.globl ka10
ka10:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka10_loop
.balign 64
ka10_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka10_loop
  mv a0, a5
  ret
.balign 64
.globl ka11
ka11:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka11_loop
.balign 64
ka11_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka11_loop
  mv a0, a5
  ret
.balign 64
.globl ka12
ka12:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka12_loop
.balign 64
ka12_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  bnez a1, ka12_loop
  mv a0, a5
  ret
.balign 64
.globl ka13
ka13:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka13_loop
.balign 64
ka13_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka13_loop
  mv a0, a5
  ret
.balign 64
.globl ka14
ka14:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka14_loop
.balign 64
ka14_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka14_loop
  mv a0, a5
  ret
.balign 64
.globl ka15
ka15:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka15_loop
.balign 64
ka15_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka15_loop
  mv a0, a5
  ret
.balign 64
.globl ka16
ka16:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka16_loop
.balign 64
ka16_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka16_loop
  mv a0, a5
  ret
.balign 64
.globl ka17
ka17:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka17_loop
.balign 64
ka17_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka17_loop
  mv a0, a5
  ret
.balign 64
.globl ka18
ka18:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka18_loop
.balign 64
ka18_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka18_loop
  mv a0, a5
  ret
.balign 64
.globl ka19
ka19:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka19_loop
.balign 64
ka19_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka19_loop
  mv a0, a5
  ret
.balign 64
.globl ka20
ka20:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka20_loop
.balign 64
ka20_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka20_loop
  mv a0, a5
  ret
.balign 64
.globl ka21
ka21:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka21_loop
.balign 64
ka21_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka21_loop
  mv a0, a5
  ret
.balign 64
.globl ka22
ka22:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka22_loop
.balign 64
ka22_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka22_loop
  mv a0, a5
  ret
.balign 64
.globl ka23
ka23:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka23_loop
.balign 64
ka23_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka23_loop
  mv a0, a5
  ret
.balign 64
.globl ka24
ka24:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka24_loop
.balign 64
ka24_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  bnez a1, ka24_loop
  mv a0, a5
  ret
.balign 64
.globl ka25
ka25:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka25_loop
.balign 64
ka25_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka25_loop
  mv a0, a5
  ret
.balign 64
.globl ka26
ka26:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka26_loop
.balign 64
ka26_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka26_loop
  mv a0, a5
  ret
.balign 64
.globl ka27
ka27:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka27_loop
.balign 64
ka27_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka27_loop
  mv a0, a5
  ret
.balign 64
.globl ka28
ka28:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka28_loop
.balign 64
ka28_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka28_loop
  mv a0, a5
  ret
.balign 64
.globl ka29
ka29:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka29_loop
.balign 64
ka29_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka29_loop
  mv a0, a5
  ret
.balign 64
.globl ka30
ka30:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka30_loop
.balign 64
ka30_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka30_loop
  mv a0, a5
  ret
.balign 64
.globl ka31
ka31:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka31_loop
.balign 64
ka31_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka31_loop
  mv a0, a5
  ret
.balign 64
.globl ka32
ka32:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka32_loop
.balign 64
ka32_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka32_loop
  mv a0, a5
  ret
.balign 64
.globl ka33
ka33:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka33_loop
.balign 64
ka33_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka33_loop
  mv a0, a5
  ret
.balign 64
.globl ka34
ka34:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka34_loop
.balign 64
ka34_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka34_loop
  mv a0, a5
  ret
.balign 64
.globl ka35
ka35:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka35_loop
.balign 64
ka35_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka35_loop
  mv a0, a5
  ret
.balign 64
.globl ka36
ka36:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka36_loop
.balign 64
ka36_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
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
  bnez a1, ka36_loop
  mv a0, a5
  ret
.balign 64
.globl ka37
ka37:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka37_loop
.balign 64
ka37_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka37_loop
  mv a0, a5
  ret
.balign 64
.globl ka38
ka38:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka38_loop
.balign 64
ka38_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka38_loop
  mv a0, a5
  ret
.balign 64
.globl ka39
ka39:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka39_loop
.balign 64
ka39_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  bnez a1, ka39_loop
  mv a0, a5
  ret
.balign 64
.globl ka40
ka40:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka40_loop
.balign 64
ka40_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka40_loop
  mv a0, a5
  ret
.balign 64
.globl ka41
ka41:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka41_loop
.balign 64
ka41_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka41_loop
  mv a0, a5
  ret
.balign 64
.globl ka42
ka42:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka42_loop
.balign 64
ka42_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka42_loop
  mv a0, a5
  ret
.balign 64
.globl ka43
ka43:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka43_loop
.balign 64
ka43_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka43_loop
  mv a0, a5
  ret
.balign 64
.globl ka44
ka44:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka44_loop
.balign 64
ka44_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka44_loop
  mv a0, a5
  ret
.balign 64
.globl ka45
ka45:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka45_loop
.balign 64
ka45_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  bnez a1, ka45_loop
  mv a0, a5
  ret
.balign 64
.globl ka46
ka46:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka46_loop
.balign 64
ka46_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka46_loop
  mv a0, a5
  ret
.balign 64
.globl ka47
ka47:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka47_loop
.balign 64
ka47_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka47_loop
  mv a0, a5
  ret
.balign 64
.globl ka48
ka48:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka48_loop
.balign 64
ka48_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka48_loop
  mv a0, a5
  ret
.balign 64
.globl ka49
ka49:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka49_loop
.balign 64
ka49_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka49_loop
  mv a0, a5
  ret
.balign 64
.globl ka50
ka50:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka50_loop
.balign 64
ka50_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka50_loop
  mv a0, a5
  ret
.balign 64
.globl ka51
ka51:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka51_loop
.balign 64
ka51_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka51_loop
  mv a0, a5
  ret
.balign 64
.globl ka52
ka52:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka52_loop
.balign 64
ka52_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka52_loop
  mv a0, a5
  ret
.balign 64
.globl ka53
ka53:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka53_loop
.balign 64
ka53_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka53_loop
  mv a0, a5
  ret
.balign 64
.globl ka54
ka54:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka54_loop
.balign 64
ka54_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka54_loop
  mv a0, a5
  ret
.balign 64
.globl ka55
ka55:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka55_loop
.balign 64
ka55_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka55_loop
  mv a0, a5
  ret
.balign 64
.globl ka56
ka56:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka56_loop
.balign 64
ka56_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka56_loop
  mv a0, a5
  ret
.balign 64
.globl ka57
ka57:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka57_loop
.balign 64
ka57_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  bnez a1, ka57_loop
  mv a0, a5
  ret
.balign 64
.globl ka58
ka58:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka58_loop
.balign 64
ka58_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka58_loop
  mv a0, a5
  ret
.balign 64
.globl ka59
ka59:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka59_loop
.balign 64
ka59_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka59_loop
  mv a0, a5
  ret
.balign 64
.globl ka60
ka60:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka60_loop
.balign 64
ka60_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka60_loop
  mv a0, a5
  ret
.balign 64
.globl ka61
ka61:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka61_loop
.balign 64
ka61_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka61_loop
  mv a0, a5
  ret
.balign 64
.globl ka62
ka62:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka62_loop
.balign 64
ka62_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka62_loop
  mv a0, a5
  ret
.balign 64
.globl ka63
ka63:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka63_loop
.balign 64
ka63_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka63_loop
  mv a0, a5
  ret
.balign 64
.globl ka64
ka64:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka64_loop
.balign 64
ka64_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka64_loop
  mv a0, a5
  ret
.balign 64
.globl ka65
ka65:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka65_loop
.balign 64
ka65_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka65_loop
  mv a0, a5
  ret
.balign 64
.globl ka66
ka66:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka66_loop
.balign 64
ka66_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka66_loop
  mv a0, a5
  ret
.balign 64
.globl ka67
ka67:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka67_loop
.balign 64
ka67_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka67_loop
  mv a0, a5
  ret
.balign 64
.globl ka68
ka68:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka68_loop
.balign 64
ka68_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka68_loop
  mv a0, a5
  ret
.balign 64
.globl ka69
ka69:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka69_loop
.balign 64
ka69_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka69_loop
  mv a0, a5
  ret
.balign 64
.globl ka70
ka70:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka70_loop
.balign 64
ka70_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka70_loop
  mv a0, a5
  ret
.balign 64
.globl ka71
ka71:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka71_loop
.balign 64
ka71_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka71_loop
  mv a0, a5
  ret
.balign 64
.globl ka72
ka72:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka72_loop
.balign 64
ka72_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  bnez a1, ka72_loop
  mv a0, a5
  ret
.balign 64
.globl ka73
ka73:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka73_loop
.balign 64
ka73_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka73_loop
  mv a0, a5
  ret
.balign 64
.globl ka74
ka74:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka74_loop
.balign 64
ka74_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka74_loop
  mv a0, a5
  ret
.balign 64
.globl ka75
ka75:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka75_loop
.balign 64
ka75_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka75_loop
  mv a0, a5
  ret
.balign 64
.globl ka76
ka76:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka76_loop
.balign 64
ka76_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka76_loop
  mv a0, a5
  ret
.balign 64
.globl ka77
ka77:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka77_loop
.balign 64
ka77_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka77_loop
  mv a0, a5
  ret
.balign 64
.globl ka78
ka78:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka78_loop
.balign 64
ka78_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka78_loop
  mv a0, a5
  ret
.balign 64
.globl ka79
ka79:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka79_loop
.balign 64
ka79_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka79_loop
  mv a0, a5
  ret
.balign 64
.globl ka80
ka80:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka80_loop
.balign 64
ka80_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka80_loop
  mv a0, a5
  ret
.balign 64
.globl ka81
ka81:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka81_loop
.balign 64
ka81_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka81_loop
  mv a0, a5
  ret
.balign 64
.globl ka82
ka82:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka82_loop
.balign 64
ka82_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka82_loop
  mv a0, a5
  ret
.balign 64
.globl ka83
ka83:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka83_loop
.balign 64
ka83_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka83_loop
  mv a0, a5
  ret
.balign 64
.globl ka84
ka84:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka84_loop
.balign 64
ka84_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka84_loop
  mv a0, a5
  ret
.balign 64
.globl ka85
ka85:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka85_loop
.balign 64
ka85_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka85_loop
  mv a0, a5
  ret
.balign 64
.globl ka86
ka86:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka86_loop
.balign 64
ka86_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka86_loop
  mv a0, a5
  ret
.balign 64
.globl ka87
ka87:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka87_loop
.balign 64
ka87_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka87_loop
  mv a0, a5
  ret
.balign 64
.globl ka88
ka88:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka88_loop
.balign 64
ka88_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka88_loop
  mv a0, a5
  ret
.balign 64
.globl ka89
ka89:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka89_loop
.balign 64
ka89_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka89_loop
  mv a0, a5
  ret
.balign 64
.globl ka90
ka90:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka90_loop
.balign 64
ka90_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka90_loop
  mv a0, a5
  ret
.balign 64
.globl ka91
ka91:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka91_loop
.balign 64
ka91_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka91_loop
  mv a0, a5
  ret
.balign 64
.globl ka92
ka92:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka92_loop
.balign 64
ka92_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka92_loop
  mv a0, a5
  ret
.balign 64
.globl ka93
ka93:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka93_loop
.balign 64
ka93_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka93_loop
  mv a0, a5
  ret
.balign 64
.globl ka94
ka94:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka94_loop
.balign 64
ka94_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka94_loop
  mv a0, a5
  ret
.balign 64
.globl ka95
ka95:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka95_loop
.balign 64
ka95_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka95_loop
  mv a0, a5
  ret
.balign 64
.globl ka96
ka96:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka96_loop
.balign 64
ka96_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka96_loop
  mv a0, a5
  ret
.balign 64
.globl ka97
ka97:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka97_loop
.balign 64
ka97_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka97_loop
  mv a0, a5
  ret
.balign 64
.globl ka98
ka98:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka98_loop
.balign 64
ka98_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t1, 1f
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka98_loop
  mv a0, a5
  ret
.balign 64
.globl ka99
ka99:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka99_loop
.balign 64
ka99_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka99_loop
  mv a0, a5
  ret
.balign 64
.globl ka100
ka100:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka100_loop
.balign 64
ka100_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka100_loop
  mv a0, a5
  ret
.balign 64
.globl ka101
ka101:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka101_loop
.balign 64
ka101_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka101_loop
  mv a0, a5
  ret
.balign 64
.globl ka102
ka102:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka102_loop
.balign 64
ka102_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka102_loop
  mv a0, a5
  ret
.balign 64
.globl ka103
ka103:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka103_loop
.balign 64
ka103_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka103_loop
  mv a0, a5
  ret
.balign 64
.globl ka104
ka104:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka104_loop
.balign 64
ka104_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka104_loop
  mv a0, a5
  ret
.balign 64
.globl ka105
ka105:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka105_loop
.balign 64
ka105_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka105_loop
  mv a0, a5
  ret
.balign 64
.globl ka106
ka106:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka106_loop
.balign 64
ka106_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka106_loop
  mv a0, a5
  ret
.balign 64
.globl ka107
ka107:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka107_loop
.balign 64
ka107_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka107_loop
  mv a0, a5
  ret
.balign 64
.globl ka108
ka108:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka108_loop
.balign 64
ka108_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka108_loop
  mv a0, a5
  ret
.balign 64
.globl ka109
ka109:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka109_loop
.balign 64
ka109_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka109_loop
  mv a0, a5
  ret
.balign 64
.globl ka110
ka110:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka110_loop
.balign 64
ka110_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka110_loop
  mv a0, a5
  ret
.balign 64
.globl ka111
ka111:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka111_loop
.balign 64
ka111_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka111_loop
  mv a0, a5
  ret
.balign 64
.globl ka112
ka112:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka112_loop
.balign 64
ka112_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka112_loop
  mv a0, a5
  ret
.balign 64
.globl ka113
ka113:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka113_loop
.balign 64
ka113_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka113_loop
  mv a0, a5
  ret
.balign 64
.globl ka114
ka114:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka114_loop
.balign 64
ka114_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka114_loop
  mv a0, a5
  ret
.balign 64
.globl ka115
ka115:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka115_loop
.balign 64
ka115_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka115_loop
  mv a0, a5
  ret
.balign 64
.globl ka116
ka116:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka116_loop
.balign 64
ka116_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka116_loop
  mv a0, a5
  ret
.balign 64
.globl ka117
ka117:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka117_loop
.balign 64
ka117_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka117_loop
  mv a0, a5
  ret
.balign 64
.globl ka118
ka118:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka118_loop
.balign 64
ka118_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka118_loop
  mv a0, a5
  ret
.balign 64
.globl ka119
ka119:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka119_loop
.balign 64
ka119_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka119_loop
  mv a0, a5
  ret
.balign 64
.globl ka120
ka120:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka120_loop
.balign 64
ka120_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka120_loop
  mv a0, a5
  ret
.balign 64
.globl ka121
ka121:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka121_loop
.balign 64
ka121_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka121_loop
  mv a0, a5
  ret
.balign 64
.globl ka122
ka122:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka122_loop
.balign 64
ka122_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka122_loop
  mv a0, a5
  ret
.balign 64
.globl ka123
ka123:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka123_loop
.balign 64
ka123_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka123_loop
  mv a0, a5
  ret
.balign 64
.globl ka124
ka124:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka124_loop
.balign 64
ka124_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka124_loop
  mv a0, a5
  ret
.balign 64
.globl ka125
ka125:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka125_loop
.balign 64
ka125_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  bnez a1, ka125_loop
  mv a0, a5
  ret
.balign 64
.globl ka126
ka126:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka126_loop
.balign 64
ka126_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka126_loop
  mv a0, a5
  ret
.balign 64
.globl ka127
ka127:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka127_loop
.balign 64
ka127_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka127_loop
  mv a0, a5
  ret
.balign 64
.globl ka128
ka128:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka128_loop
.balign 64
ka128_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka128_loop
  mv a0, a5
  ret
.balign 64
.globl ka129
ka129:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka129_loop
.balign 64
ka129_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka129_loop
  mv a0, a5
  ret
.balign 64
.globl ka130
ka130:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka130_loop
.balign 64
ka130_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka130_loop
  mv a0, a5
  ret
.balign 64
.globl ka131
ka131:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka131_loop
.balign 64
ka131_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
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
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  j 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka131_loop
  mv a0, a5
  ret
