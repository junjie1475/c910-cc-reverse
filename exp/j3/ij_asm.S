.text
# all: 1000 iterations
.balign 64
.globl ij_direct
ij_direct: li t0,1000
1: j 2f
.balign 64
2: addi t0,t0,-1
 bnez t0,1b
 ret
.balign 64
.globl ij_const
ij_const: li t0,1000
 la t1,2f
1: jr t1
.balign 64
2: addi t0,t0,-1
 bnez t0,1b
 ret
.balign 64
.globl ij_call
ij_call: mv t6,ra
 li t0,1000
 la t1,3f
1: jalr ra,0(t1)
 addi t0,t0,-1
 bnez t0,1b
 mv ra,t6
 ret
.balign 64
3: ret
.balign 64
.globl ij_alt
ij_alt: li t0,1000
 la t1,2f
 la t2,4f
 xor t3,t1,t2
1: jr t1
.balign 64
2: xor t1,t1,t3
 addi t0,t0,-1
 bnez t0,1b
 ret
.balign 64
4: xor t1,t1,t3
 addi t0,t0,-1
 bnez t0,1b
 ret
# ld-dependent constant target (target loaded from memory each iteration, a0=ptr to target)
.balign 64
.globl ij_ldconst
ij_ldconst: li t0,1000
 la t1,2f
 sd t1,0(a0)
1: ld t1,0(a0)
 jr t1
.balign 64
2: addi t0,t0,-1
 bnez t0,1b
 ret
# alternating with period-4 pattern AABB
.balign 64
.globl ij_alt4
ij_alt4: li t0,1000
 la t1,2f
 la t2,4f
 xor t3,t1,t2
 li t4,0
1: jr t1
.balign 64
2: addi t4,t4,1
 andi t5,t4,1
 neg t5,t5
 and t5,t5,t3
 xor t1,t1,t5
 addi t0,t0,-1
 bnez t0,1b
 ret
.balign 64
4: addi t4,t4,1
 andi t5,t4,1
 neg t5,t5
 and t5,t5,t3
 xor t1,t1,t5
 addi t0,t0,-1
 bnez t0,1b
 ret
