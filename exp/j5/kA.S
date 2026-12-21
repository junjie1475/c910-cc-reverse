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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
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
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka131_loop
  mv a0, a5
  ret
.balign 64
.globl ka132
ka132:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka132_loop
.balign 64
ka132_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka132_loop
  mv a0, a5
  ret
.balign 64
.globl ka133
ka133:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka133_loop
.balign 64
ka133_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka133_loop
  mv a0, a5
  ret
.balign 64
.globl ka134
ka134:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka134_loop
.balign 64
ka134_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka134_loop
  mv a0, a5
  ret
.balign 64
.globl ka135
ka135:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka135_loop
.balign 64
ka135_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka135_loop
  mv a0, a5
  ret
.balign 64
.globl ka136
ka136:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka136_loop
.balign 64
ka136_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka136_loop
  mv a0, a5
  ret
.balign 64
.globl ka137
ka137:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka137_loop
.balign 64
ka137_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka137_loop
  mv a0, a5
  ret
.balign 64
.globl ka138
ka138:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka138_loop
.balign 64
ka138_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka138_loop
  mv a0, a5
  ret
.balign 64
.globl ka139
ka139:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka139_loop
.balign 64
ka139_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka139_loop
  mv a0, a5
  ret
.balign 64
.globl ka140
ka140:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka140_loop
.balign 64
ka140_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka140_loop
  mv a0, a5
  ret
.balign 64
.globl ka141
ka141:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka141_loop
.balign 64
ka141_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka141_loop
  mv a0, a5
  ret
.balign 64
.globl ka142
ka142:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka142_loop
.balign 64
ka142_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka142_loop
  mv a0, a5
  ret
.balign 64
.globl ka143
ka143:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka143_loop
.balign 64
ka143_loop:
  add t5, a0, a3
  lbu t0, 0(t5)
  lbu t1, 1(t5)
  addi a3, a3, 2
  and a3, a3, a2
  xor t2, t0, t1
  and t3, t0, t1
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  nop
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka143_loop
  mv a0, a5
  ret
.balign 64
.globl ka144
ka144:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka144_loop
.balign 64
ka144_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka144_loop
  mv a0, a5
  ret
.balign 64
.globl ka145
ka145:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka145_loop
.balign 64
ka145_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka145_loop
  mv a0, a5
  ret
.balign 64
.globl ka146
ka146:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka146_loop
.balign 64
ka146_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka146_loop
  mv a0, a5
  ret
.balign 64
.globl ka147
ka147:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka147_loop
.balign 64
ka147_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka147_loop
  mv a0, a5
  ret
.balign 64
.globl ka148
ka148:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka148_loop
.balign 64
ka148_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka148_loop
  mv a0, a5
  ret
.balign 64
.globl ka149
ka149:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka149_loop
.balign 64
ka149_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka149_loop
  mv a0, a5
  ret
.balign 64
.globl ka150
ka150:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka150_loop
.balign 64
ka150_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka150_loop
  mv a0, a5
  ret
.balign 64
.globl ka151
ka151:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka151_loop
.balign 64
ka151_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka151_loop
  mv a0, a5
  ret
.balign 64
.globl ka152
ka152:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka152_loop
.balign 64
ka152_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka152_loop
  mv a0, a5
  ret
.balign 64
.globl ka153
ka153:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka153_loop
.balign 64
ka153_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka153_loop
  mv a0, a5
  ret
.balign 64
.globl ka154
ka154:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka154_loop
.balign 64
ka154_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka154_loop
  mv a0, a5
  ret
.balign 64
.globl ka155
ka155:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka155_loop
.balign 64
ka155_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka155_loop
  mv a0, a5
  ret
.balign 64
.globl ka156
ka156:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka156_loop
.balign 64
ka156_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka156_loop
  mv a0, a5
  ret
.balign 64
.globl ka157
ka157:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka157_loop
.balign 64
ka157_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka157_loop
  mv a0, a5
  ret
.balign 64
.globl ka158
ka158:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka158_loop
.balign 64
ka158_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka158_loop
  mv a0, a5
  ret
.balign 64
.globl ka159
ka159:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka159_loop
.balign 64
ka159_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka159_loop
  mv a0, a5
  ret
.balign 64
.globl ka160
ka160:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka160_loop
.balign 64
ka160_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka160_loop
  mv a0, a5
  ret
.balign 64
.globl ka161
ka161:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka161_loop
.balign 64
ka161_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka161_loop
  mv a0, a5
  ret
.balign 64
.globl ka162
ka162:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka162_loop
.balign 64
ka162_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka162_loop
  mv a0, a5
  ret
.balign 64
.globl ka163
ka163:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka163_loop
.balign 64
ka163_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka163_loop
  mv a0, a5
  ret
.balign 64
.globl ka164
ka164:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka164_loop
.balign 64
ka164_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka164_loop
  mv a0, a5
  ret
.balign 64
.globl ka165
ka165:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka165_loop
.balign 64
ka165_loop:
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
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka165_loop
  mv a0, a5
  ret
.balign 64
.globl ka166
ka166:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka166_loop
.balign 64
ka166_loop:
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
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka166_loop
  mv a0, a5
  ret
.balign 64
.globl ka167
ka167:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka167_loop
.balign 64
ka167_loop:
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
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  beqz t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka167_loop
  mv a0, a5
  ret
.balign 64
.globl ka168
ka168:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka168_loop
.balign 64
ka168_loop:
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
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka168_loop
  mv a0, a5
  ret
.balign 64
.globl ka169
ka169:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka169_loop
.balign 64
ka169_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka169_loop
  mv a0, a5
  ret
.balign 64
.globl ka170
ka170:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka170_loop
.balign 64
ka170_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka170_loop
  mv a0, a5
  ret
.balign 64
.globl ka171
ka171:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka171_loop
.balign 64
ka171_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka171_loop
  mv a0, a5
  ret
.balign 64
.globl ka172
ka172:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka172_loop
.balign 64
ka172_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka172_loop
  mv a0, a5
  ret
.balign 64
.globl ka173
ka173:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka173_loop
.balign 64
ka173_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka173_loop
  mv a0, a5
  ret
.balign 64
.globl ka174
ka174:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka174_loop
.balign 64
ka174_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka174_loop
  mv a0, a5
  ret
.balign 64
.globl ka175
ka175:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka175_loop
.balign 64
ka175_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka175_loop
  mv a0, a5
  ret
.balign 64
.globl ka176
ka176:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka176_loop
.balign 64
ka176_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka176_loop
  mv a0, a5
  ret
.balign 64
.globl ka177
ka177:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka177_loop
.balign 64
ka177_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka177_loop
  mv a0, a5
  ret
.balign 64
.globl ka178
ka178:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka178_loop
.balign 64
ka178_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka178_loop
  mv a0, a5
  ret
.balign 64
.globl ka179
ka179:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka179_loop
.balign 64
ka179_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka179_loop
  mv a0, a5
  ret
.balign 64
.globl ka180
ka180:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka180_loop
.balign 64
ka180_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka180_loop
  mv a0, a5
  ret
.balign 64
.globl ka181
ka181:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka181_loop
.balign 64
ka181_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka181_loop
  mv a0, a5
  ret
.balign 64
.globl ka182
ka182:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka182_loop
.balign 64
ka182_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka182_loop
  mv a0, a5
  ret
.balign 64
.globl ka183
ka183:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka183_loop
.balign 64
ka183_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka183_loop
  mv a0, a5
  ret
.balign 64
.globl ka184
ka184:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka184_loop
.balign 64
ka184_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka184_loop
  mv a0, a5
  ret
.balign 64
.globl ka185
ka185:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka185_loop
.balign 64
ka185_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka185_loop
  mv a0, a5
  ret
.balign 64
.globl ka186
ka186:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka186_loop
.balign 64
ka186_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka186_loop
  mv a0, a5
  ret
.balign 64
.globl ka187
ka187:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka187_loop
.balign 64
ka187_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka187_loop
  mv a0, a5
  ret
.balign 64
.globl ka188
ka188:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka188_loop
.balign 64
ka188_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka188_loop
  mv a0, a5
  ret
.balign 64
.globl ka189
ka189:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka189_loop
.balign 64
ka189_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka189_loop
  mv a0, a5
  ret
.balign 64
.globl ka190
ka190:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka190_loop
.balign 64
ka190_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka190_loop
  mv a0, a5
  ret
.balign 64
.globl ka191
ka191:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka191_loop
.balign 64
ka191_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  nop
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka191_loop
  mv a0, a5
  ret
.balign 64
.globl ka192
ka192:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka192_loop
.balign 64
ka192_loop:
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka192_loop
  mv a0, a5
  ret
.balign 64
.globl ka193
ka193:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka193_loop
.balign 64
ka193_loop:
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka193_loop
  mv a0, a5
  ret
.balign 64
.globl ka194
ka194:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka194_loop
.balign 64
ka194_loop:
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka194_loop
  mv a0, a5
  ret
.balign 64
.globl ka195
ka195:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka195_loop
.balign 64
ka195_loop:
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka195_loop
  mv a0, a5
  ret
.balign 64
.globl ka196
ka196:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka196_loop
.balign 64
ka196_loop:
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka196_loop
  mv a0, a5
  ret
.balign 64
.globl ka197
ka197:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka197_loop
.balign 64
ka197_loop:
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
  beqz t0, 1f
  addi a5, a5, 1
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka197_loop
  mv a0, a5
  ret
.balign 64
.globl ka198
ka198:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka198_loop
.balign 64
ka198_loop:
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
  bnez a1, ka198_loop
  mv a0, a5
  ret
.balign 64
.globl ka199
ka199:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka199_loop
.balign 64
ka199_loop:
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
  bnez a1, ka199_loop
  mv a0, a5
  ret
.balign 64
.globl ka200
ka200:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka200_loop
.balign 64
ka200_loop:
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
  bnez a1, ka200_loop
  mv a0, a5
  ret
.balign 64
.globl ka201
ka201:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka201_loop
.balign 64
ka201_loop:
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
  bnez a1, ka201_loop
  mv a0, a5
  ret
.balign 64
.globl ka202
ka202:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka202_loop
.balign 64
ka202_loop:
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
  bnez a1, ka202_loop
  mv a0, a5
  ret
.balign 64
.globl ka203
ka203:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka203_loop
.balign 64
ka203_loop:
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
  bnez a1, ka203_loop
  mv a0, a5
  ret
.balign 64
.globl ka204
ka204:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka204_loop
.balign 64
ka204_loop:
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
  bnez a1, ka204_loop
  mv a0, a5
  ret
.balign 64
.globl ka205
ka205:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka205_loop
.balign 64
ka205_loop:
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
  bnez a1, ka205_loop
  mv a0, a5
  ret
.balign 64
.globl ka206
ka206:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka206_loop
.balign 64
ka206_loop:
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
  bnez a1, ka206_loop
  mv a0, a5
  ret
.balign 64
.globl ka207
ka207:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka207_loop
.balign 64
ka207_loop:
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
  bnez a1, ka207_loop
  mv a0, a5
  ret
.balign 64
.globl ka208
ka208:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka208_loop
.balign 64
ka208_loop:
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
  bnez a1, ka208_loop
  mv a0, a5
  ret
.balign 64
.globl ka209
ka209:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka209_loop
.balign 64
ka209_loop:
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
  bnez a1, ka209_loop
  mv a0, a5
  ret
.balign 64
.globl ka210
ka210:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka210_loop
.balign 64
ka210_loop:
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
  bnez a1, ka210_loop
  mv a0, a5
  ret
.balign 64
.globl ka211
ka211:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka211_loop
.balign 64
ka211_loop:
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
  bnez a1, ka211_loop
  mv a0, a5
  ret
.balign 64
.globl ka212
ka212:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka212_loop
.balign 64
ka212_loop:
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
  bnez a1, ka212_loop
  mv a0, a5
  ret
.balign 64
.globl ka213
ka213:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka213_loop
.balign 64
ka213_loop:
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
  bnez a1, ka213_loop
  mv a0, a5
  ret
.balign 64
.globl ka214
ka214:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka214_loop
.balign 64
ka214_loop:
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
  bnez a1, ka214_loop
  mv a0, a5
  ret
.balign 64
.globl ka215
ka215:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka215_loop
.balign 64
ka215_loop:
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
  bnez a1, ka215_loop
  mv a0, a5
  ret
.balign 64
.globl ka216
ka216:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka216_loop
.balign 64
ka216_loop:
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
  bnez a1, ka216_loop
  mv a0, a5
  ret
.balign 64
.globl ka217
ka217:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka217_loop
.balign 64
ka217_loop:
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
  bnez a1, ka217_loop
  mv a0, a5
  ret
.balign 64
.globl ka218
ka218:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka218_loop
.balign 64
ka218_loop:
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
  bnez a1, ka218_loop
  mv a0, a5
  ret
.balign 64
.globl ka219
ka219:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka219_loop
.balign 64
ka219_loop:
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
  bnez a1, ka219_loop
  mv a0, a5
  ret
.balign 64
.globl ka220
ka220:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka220_loop
.balign 64
ka220_loop:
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
  bnez a1, ka220_loop
  mv a0, a5
  ret
.balign 64
.globl ka221
ka221:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka221_loop
.balign 64
ka221_loop:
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
  bnez a1, ka221_loop
  mv a0, a5
  ret
.balign 64
.globl ka222
ka222:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka222_loop
.balign 64
ka222_loop:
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
  bnez a1, ka222_loop
  mv a0, a5
  ret
.balign 64
.globl ka223
ka223:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka223_loop
.balign 64
ka223_loop:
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
  bnez a1, ka223_loop
  mv a0, a5
  ret
.balign 64
.globl ka224
ka224:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka224_loop
.balign 64
ka224_loop:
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
  bnez a1, ka224_loop
  mv a0, a5
  ret
.balign 64
.globl ka225
ka225:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka225_loop
.balign 64
ka225_loop:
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
  bnez a1, ka225_loop
  mv a0, a5
  ret
.balign 64
.globl ka226
ka226:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka226_loop
.balign 64
ka226_loop:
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
  bnez a1, ka226_loop
  mv a0, a5
  ret
.balign 64
.globl ka227
ka227:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka227_loop
.balign 64
ka227_loop:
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
  bnez a1, ka227_loop
  mv a0, a5
  ret
.balign 64
.globl ka228
ka228:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka228_loop
.balign 64
ka228_loop:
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
  bnez a1, ka228_loop
  mv a0, a5
  ret
.balign 64
.globl ka229
ka229:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka229_loop
.balign 64
ka229_loop:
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
  bnez a1, ka229_loop
  mv a0, a5
  ret
.balign 64
.globl ka230
ka230:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka230_loop
.balign 64
ka230_loop:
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
  bnez a1, ka230_loop
  mv a0, a5
  ret
.balign 64
.globl ka231
ka231:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka231_loop
.balign 64
ka231_loop:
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
  bnez a1, ka231_loop
  mv a0, a5
  ret
.balign 64
.globl ka232
ka232:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka232_loop
.balign 64
ka232_loop:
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
  bnez a1, ka232_loop
  mv a0, a5
  ret
.balign 64
.globl ka233
ka233:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka233_loop
.balign 64
ka233_loop:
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
  bnez a1, ka233_loop
  mv a0, a5
  ret
.balign 64
.globl ka234
ka234:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka234_loop
.balign 64
ka234_loop:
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
  bnez a1, ka234_loop
  mv a0, a5
  ret
.balign 64
.globl ka235
ka235:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka235_loop
.balign 64
ka235_loop:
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
  bnez a1, ka235_loop
  mv a0, a5
  ret
.balign 64
.globl ka236
ka236:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka236_loop
.balign 64
ka236_loop:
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
  bnez a1, ka236_loop
  mv a0, a5
  ret
.balign 64
.globl ka237
ka237:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka237_loop
.balign 64
ka237_loop:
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
  bnez a1, ka237_loop
  mv a0, a5
  ret
.balign 64
.globl ka238
ka238:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka238_loop
.balign 64
ka238_loop:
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
  bnez a1, ka238_loop
  mv a0, a5
  ret
.balign 64
.globl ka239
ka239:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka239_loop
.balign 64
ka239_loop:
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
  bnez a1, ka239_loop
  mv a0, a5
  ret
.balign 64
.globl ka240
ka240:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka240_loop
.balign 64
ka240_loop:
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
  bnez a1, ka240_loop
  mv a0, a5
  ret
.balign 64
.globl ka241
ka241:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka241_loop
.balign 64
ka241_loop:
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
  bnez a1, ka241_loop
  mv a0, a5
  ret
.balign 64
.globl ka242
ka242:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka242_loop
.balign 64
ka242_loop:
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
  bnez a1, ka242_loop
  mv a0, a5
  ret
.balign 64
.globl ka243
ka243:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka243_loop
.balign 64
ka243_loop:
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
  bnez a1, ka243_loop
  mv a0, a5
  ret
.balign 64
.globl ka244
ka244:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka244_loop
.balign 64
ka244_loop:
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
  bnez a1, ka244_loop
  mv a0, a5
  ret
.balign 64
.globl ka245
ka245:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka245_loop
.balign 64
ka245_loop:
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
  bnez a1, ka245_loop
  mv a0, a5
  ret
.balign 64
.globl ka246
ka246:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka246_loop
.balign 64
ka246_loop:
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
  bnez a1, ka246_loop
  mv a0, a5
  ret
.balign 64
.globl ka247
ka247:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka247_loop
.balign 64
ka247_loop:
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
  bnez a1, ka247_loop
  mv a0, a5
  ret
.balign 64
.globl ka248
ka248:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka248_loop
.balign 64
ka248_loop:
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
  bnez a1, ka248_loop
  mv a0, a5
  ret
.balign 64
.globl ka249
ka249:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka249_loop
.balign 64
ka249_loop:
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
  bnez a1, ka249_loop
  mv a0, a5
  ret
.balign 64
.globl ka250
ka250:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka250_loop
.balign 64
ka250_loop:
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
  bnez a1, ka250_loop
  mv a0, a5
  ret
.balign 64
.globl ka251
ka251:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka251_loop
.balign 64
ka251_loop:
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
  bnez a1, ka251_loop
  mv a0, a5
  ret
.balign 64
.globl ka252
ka252:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka252_loop
.balign 64
ka252_loop:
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
  bnez a1, ka252_loop
  mv a0, a5
  ret
.balign 64
.globl ka253
ka253:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka253_loop
.balign 64
ka253_loop:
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
  bnez a1, ka253_loop
  mv a0, a5
  ret
.balign 64
.globl ka254
ka254:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka254_loop
.balign 64
ka254_loop:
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
  bnez a1, ka254_loop
  mv a0, a5
  ret
.balign 64
.globl ka255
ka255:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka255_loop
.balign 64
ka255_loop:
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
  bnez a1, ka255_loop
  mv a0, a5
  ret
.balign 64
.globl ka256
ka256:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka256_loop
.balign 64
ka256_loop:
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
  bnez a1, ka256_loop
  mv a0, a5
  ret
.balign 64
.globl ka257
ka257:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka257_loop
.balign 64
ka257_loop:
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
  bnez a1, ka257_loop
  mv a0, a5
  ret
.balign 64
.globl ka258
ka258:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka258_loop
.balign 64
ka258_loop:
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
  bnez a1, ka258_loop
  mv a0, a5
  ret
.balign 64
.globl ka259
ka259:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka259_loop
.balign 64
ka259_loop:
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
  bnez a1, ka259_loop
  mv a0, a5
  ret
.balign 64
.globl ka260
ka260:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka260_loop
.balign 64
ka260_loop:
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
  bnez a1, ka260_loop
  mv a0, a5
  ret
.balign 64
.globl ka261
ka261:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka261_loop
.balign 64
ka261_loop:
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
  bnez a1, ka261_loop
  mv a0, a5
  ret
.balign 64
.globl ka262
ka262:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka262_loop
.balign 64
ka262_loop:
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
  bnez a1, ka262_loop
  mv a0, a5
  ret
.balign 64
.globl ka263
ka263:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka263_loop
.balign 64
ka263_loop:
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
  bnez a1, ka263_loop
  mv a0, a5
  ret
.balign 64
.globl ka264
ka264:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka264_loop
.balign 64
ka264_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka264_loop
  mv a0, a5
  ret
.balign 64
.globl ka265
ka265:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka265_loop
.balign 64
ka265_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka265_loop
  mv a0, a5
  ret
.balign 64
.globl ka266
ka266:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka266_loop
.balign 64
ka266_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka266_loop
  mv a0, a5
  ret
.balign 64
.globl ka267
ka267:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka267_loop
.balign 64
ka267_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka267_loop
  mv a0, a5
  ret
.balign 64
.globl ka268
ka268:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka268_loop
.balign 64
ka268_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka268_loop
  mv a0, a5
  ret
.balign 64
.globl ka269
ka269:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka269_loop
.balign 64
ka269_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka269_loop
  mv a0, a5
  ret
.balign 64
.globl ka270
ka270:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka270_loop
.balign 64
ka270_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka270_loop
  mv a0, a5
  ret
.balign 64
.globl ka271
ka271:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka271_loop
.balign 64
ka271_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka271_loop
  mv a0, a5
  ret
.balign 64
.globl ka272
ka272:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka272_loop
.balign 64
ka272_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka272_loop
  mv a0, a5
  ret
.balign 64
.globl ka273
ka273:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka273_loop
.balign 64
ka273_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka273_loop
  mv a0, a5
  ret
.balign 64
.globl ka274
ka274:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka274_loop
.balign 64
ka274_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka274_loop
  mv a0, a5
  ret
.balign 64
.globl ka275
ka275:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka275_loop
.balign 64
ka275_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka275_loop
  mv a0, a5
  ret
.balign 64
.globl ka276
ka276:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka276_loop
.balign 64
ka276_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka276_loop
  mv a0, a5
  ret
.balign 64
.globl ka277
ka277:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka277_loop
.balign 64
ka277_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka277_loop
  mv a0, a5
  ret
.balign 64
.globl ka278
ka278:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka278_loop
.balign 64
ka278_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka278_loop
  mv a0, a5
  ret
.balign 64
.globl ka279
ka279:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka279_loop
.balign 64
ka279_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka279_loop
  mv a0, a5
  ret
.balign 64
.globl ka280
ka280:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka280_loop
.balign 64
ka280_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka280_loop
  mv a0, a5
  ret
.balign 64
.globl ka281
ka281:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka281_loop
.balign 64
ka281_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka281_loop
  mv a0, a5
  ret
.balign 64
.globl ka282
ka282:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka282_loop
.balign 64
ka282_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka282_loop
  mv a0, a5
  ret
.balign 64
.globl ka283
ka283:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka283_loop
.balign 64
ka283_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka283_loop
  mv a0, a5
  ret
.balign 64
.globl ka284
ka284:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka284_loop
.balign 64
ka284_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka284_loop
  mv a0, a5
  ret
.balign 64
.globl ka285
ka285:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka285_loop
.balign 64
ka285_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka285_loop
  mv a0, a5
  ret
.balign 64
.globl ka286
ka286:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka286_loop
.balign 64
ka286_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka286_loop
  mv a0, a5
  ret
.balign 64
.globl ka287
ka287:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka287_loop
.balign 64
ka287_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka287_loop
  mv a0, a5
  ret
.balign 64
.globl ka288
ka288:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka288_loop
.balign 64
ka288_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka288_loop
  mv a0, a5
  ret
.balign 64
.globl ka289
ka289:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka289_loop
.balign 64
ka289_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka289_loop
  mv a0, a5
  ret
.balign 64
.globl ka290
ka290:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka290_loop
.balign 64
ka290_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka290_loop
  mv a0, a5
  ret
.balign 64
.globl ka291
ka291:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka291_loop
.balign 64
ka291_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka291_loop
  mv a0, a5
  ret
.balign 64
.globl ka292
ka292:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka292_loop
.balign 64
ka292_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka292_loop
  mv a0, a5
  ret
.balign 64
.globl ka293
ka293:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka293_loop
.balign 64
ka293_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka293_loop
  mv a0, a5
  ret
.balign 64
.globl ka294
ka294:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka294_loop
.balign 64
ka294_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka294_loop
  mv a0, a5
  ret
.balign 64
.globl ka295
ka295:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka295_loop
.balign 64
ka295_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka295_loop
  mv a0, a5
  ret
.balign 64
.globl ka296
ka296:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka296_loop
.balign 64
ka296_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka296_loop
  mv a0, a5
  ret
.balign 64
.globl ka297
ka297:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka297_loop
.balign 64
ka297_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t0, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka297_loop
  mv a0, a5
  ret
.balign 64
.globl ka298
ka298:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka298_loop
.balign 64
ka298_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka298_loop
  mv a0, a5
  ret
.balign 64
.globl ka299
ka299:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka299_loop
.balign 64
ka299_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka299_loop
  mv a0, a5
  ret
.balign 64
.globl ka300
ka300:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka300_loop
.balign 64
ka300_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  bnez a1, ka300_loop
  mv a0, a5
  ret
.balign 64
.globl ka301
ka301:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka301_loop
.balign 64
ka301_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka301_loop
  mv a0, a5
  ret
.balign 64
.globl ka302
ka302:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka302_loop
.balign 64
ka302_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka302_loop
  mv a0, a5
  ret
.balign 64
.globl ka303
ka303:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka303_loop
.balign 64
ka303_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  bnez a1, ka303_loop
  mv a0, a5
  ret
.balign 64
.globl ka304
ka304:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka304_loop
.balign 64
ka304_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka304_loop
  mv a0, a5
  ret
.balign 64
.globl ka305
ka305:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka305_loop
.balign 64
ka305_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka305_loop
  mv a0, a5
  ret
.balign 64
.globl ka306
ka306:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka306_loop
.balign 64
ka306_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  bnez a1, ka306_loop
  mv a0, a5
  ret
.balign 64
.globl ka307
ka307:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka307_loop
.balign 64
ka307_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka307_loop
  mv a0, a5
  ret
.balign 64
.globl ka308
ka308:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka308_loop
.balign 64
ka308_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka308_loop
  mv a0, a5
  ret
.balign 64
.globl ka309
ka309:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka309_loop
.balign 64
ka309_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  bnez a1, ka309_loop
  mv a0, a5
  ret
.balign 64
.globl ka310
ka310:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka310_loop
.balign 64
ka310_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka310_loop
  mv a0, a5
  ret
.balign 64
.globl ka311
ka311:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka311_loop
.balign 64
ka311_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka311_loop
  mv a0, a5
  ret
.balign 64
.globl ka312
ka312:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka312_loop
.balign 64
ka312_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  bnez a1, ka312_loop
  mv a0, a5
  ret
.balign 64
.globl ka313
ka313:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka313_loop
.balign 64
ka313_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka313_loop
  mv a0, a5
  ret
.balign 64
.globl ka314
ka314:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka314_loop
.balign 64
ka314_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka314_loop
  mv a0, a5
  ret
.balign 64
.globl ka315
ka315:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka315_loop
.balign 64
ka315_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  bnez a1, ka315_loop
  mv a0, a5
  ret
.balign 64
.globl ka316
ka316:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka316_loop
.balign 64
ka316_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka316_loop
  mv a0, a5
  ret
.balign 64
.globl ka317
ka317:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka317_loop
.balign 64
ka317_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka317_loop
  mv a0, a5
  ret
.balign 64
.globl ka318
ka318:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka318_loop
.balign 64
ka318_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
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
  bnez a1, ka318_loop
  mv a0, a5
  ret
.balign 64
.globl ka319
ka319:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka319_loop
.balign 64
ka319_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka319_loop
  mv a0, a5
  ret
.balign 64
.globl ka320
ka320:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka320_loop
.balign 64
ka320_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka320_loop
  mv a0, a5
  ret
.balign 64
.globl ka321
ka321:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka321_loop
.balign 64
ka321_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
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
  bnez a1, ka321_loop
  mv a0, a5
  ret
.balign 64
.globl ka322
ka322:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka322_loop
.balign 64
ka322_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka322_loop
  mv a0, a5
  ret
.balign 64
.globl ka323
ka323:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka323_loop
.balign 64
ka323_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka323_loop
  mv a0, a5
  ret
.balign 64
.globl ka324
ka324:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka324_loop
.balign 64
ka324_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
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
  bnez a1, ka324_loop
  mv a0, a5
  ret
.balign 64
.globl ka325
ka325:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka325_loop
.balign 64
ka325_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka325_loop
  mv a0, a5
  ret
.balign 64
.globl ka326
ka326:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka326_loop
.balign 64
ka326_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka326_loop
  mv a0, a5
  ret
.balign 64
.globl ka327
ka327:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka327_loop
.balign 64
ka327_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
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
  bnez a1, ka327_loop
  mv a0, a5
  ret
.balign 64
.globl ka328
ka328:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka328_loop
.balign 64
ka328_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka328_loop
  mv a0, a5
  ret
.balign 64
.globl ka329
ka329:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka329_loop
.balign 64
ka329_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka329_loop
  mv a0, a5
  ret
.balign 64
.globl ka330
ka330:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka330_loop
.balign 64
ka330_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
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
  bnez a1, ka330_loop
  mv a0, a5
  ret
.balign 64
.globl ka331
ka331:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka331_loop
.balign 64
ka331_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka331_loop
  mv a0, a5
  ret
.balign 64
.globl ka332
ka332:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka332_loop
.balign 64
ka332_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka332_loop
  mv a0, a5
  ret
.balign 64
.globl ka333
ka333:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka333_loop
.balign 64
ka333_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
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
  bnez a1, ka333_loop
  mv a0, a5
  ret
.balign 64
.globl ka334
ka334:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka334_loop
.balign 64
ka334_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t2, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka334_loop
  mv a0, a5
  ret
.balign 64
.globl ka335
ka335:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka335_loop
.balign 64
ka335_loop:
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
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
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
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  bnez t6, 1f
  nop
1:
  .balign 32
  beqz t3, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka335_loop
  mv a0, a5
  ret
.balign 64
.globl ka336
ka336:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka336_loop
.balign 64
ka336_loop:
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
  beqz t1, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka336_loop
  mv a0, a5
  ret
.balign 64
.globl ka337
ka337:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka337_loop
.balign 64
ka337_loop:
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
  beqz t1, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka337_loop
  mv a0, a5
  ret
.balign 64
.globl ka338
ka338:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka338_loop
.balign 64
ka338_loop:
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
  beqz t1, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka338_loop
  mv a0, a5
  ret
.balign 64
.globl ka339
ka339:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka339_loop
.balign 64
ka339_loop:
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
  beqz t1, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka339_loop
  mv a0, a5
  ret
.balign 64
.globl ka340
ka340:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka340_loop
.balign 64
ka340_loop:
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
  beqz t1, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka340_loop
  mv a0, a5
  ret
.balign 64
.globl ka341
ka341:
  li t6, 0
  li a3, 0
  li a5, 0
  j ka341_loop
.balign 64
ka341_loop:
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
  beqz t1, 1f
  addi a5, a5, 1
1:
  addi a1, a1, -1
  bnez a1, ka341_loop
  mv a0, a5
  ret
