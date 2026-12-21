.text
.balign 64
.globl ij_a5
ij_a5: li t0,1000
 la a5,2f
1: jr a5
.balign 64
2: addi t0,t0,-1
 bnez t0,1b
 ret
.balign 64
.globl ij_cjr
ij_cjr: li t0,1000
 la a4,2f
1: c.jr a4
.balign 64
2: addi t0,t0,-1
 bnez t0,1b
 ret
.balign 64
.globl ij_cjalr
ij_cjalr: mv t6,ra
 li t0,1000
 la a4,3f
1: c.jalr a4
 addi t0,t0,-1
 bnez t0,1b
 mv ra,t6
 ret
.balign 64
3: ret
.balign 64
.globl ij_dcall
ij_dcall: mv t6,ra
 li t0,1000
1: call 3f
 addi t0,t0,-1
 bnez t0,1b
 mv ra,t6
 ret
.balign 64
3: ret
# jalr with nonzero immediate, rs1 constant
.balign 64
.globl ij_imm
ij_imm: li t0,1000
 la t1,2f
 addi t1,t1,-64
1: jalr x0,64(t1)
.balign 64
2: addi t0,t0,-1
 bnez t0,1b
 ret
# 8 independent jr in a row each constant target, unrolled (per iter 8 jr)
.balign 64
.globl ij_8
ij_8: li t0,125
 la a1,2f
 la a2,3f
 la a3,4f
 la a4,5f
1: jr a1
.balign 64
2: jr a2
.balign 64
3: jr a3
.balign 64
4: jr a4
.balign 64
5: addi t0,t0,-1
 bnez t0,1b
 ret
.balign 64
.globl ij_8d
ij_8d: li t0,125
1: j 2f
.balign 64
2: j 3f
.balign 64
3: j 4f
.balign 64
4: j 5f
.balign 64
5: addi t0,t0,-1
 bnez t0,1b
 ret
