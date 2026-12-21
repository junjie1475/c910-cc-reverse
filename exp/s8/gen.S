.option norvc
.option norelax
.text
.balign 64
.globl f0
f0:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f1
f1:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f2
f2:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f3
f3:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t4,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t4,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f4
f4:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f5
f5:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f6
f6:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f7
f7:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f8
f8:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f9
f9:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f10
f10:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f11
f11:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f12
f12:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f13
f13:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f14
f14:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f15
f15:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f16
f16:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f17
f17:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f18
f18:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f19
f19:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f20
f20:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f21
f21:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f22
f22:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f23
f23:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f24
f24:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f25
f25:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f26
f26:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f27
f27:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f28
f28:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f29
f29:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f30
f30:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f31
f31:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f32
f32:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f33
f33:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f34
f34:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f35
f35:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f36
f36:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f37
f37:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f38
f38:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f39
f39:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f40
f40:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f41
f41:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f42
f42:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f43
f43:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f44
f44:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f45
f45:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f46
f46:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f47
f47:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f48
f48:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f49
f49:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f50
f50:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f51
f51:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f52
f52:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f53
f53:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f54
f54:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f55
f55:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f56
f56:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f57
f57:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f58
f58:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f59
f59:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f60
f60:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f61
f61:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f62
f62:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f63
f63:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f64
f64:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f65
f65:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f66
f66:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f67
f67:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f68
f68:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f69
f69:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f70
f70:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f71
f71:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f72
f72:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f73
f73:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f74
f74:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f75
f75:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f76
f76:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f77
f77:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f78
f78:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f79
f79:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f80
f80:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f81
f81:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f82
f82:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f83
f83:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f84
f84:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f85
f85:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f86
f86:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f87
f87:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f88
f88:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f89
f89:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f90
f90:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f91
f91:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f92
f92:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f93
f93:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f94
f94:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f95
f95:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f96
f96:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f97
f97:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f98
f98:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f99
f99:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f100
f100:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f101
f101:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f102
f102:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f103
f103:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f104
f104:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f105
f105:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f106
f106:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f107
f107:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f108
f108:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f109
f109:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f110
f110:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f111
f111:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f112
f112:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f113
f113:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f114
f114:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f115
f115:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f116
f116:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f117
f117:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f118
f118:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f119
f119:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f120
f120:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f121
f121:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f122
f122:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f123
f123:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f124
f124:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f125
f125:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f126
f126:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f127
f127:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f128
f128:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f129
f129:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f130
f130:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f131
f131:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f132
f132:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f133
f133:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f134
f134:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bnez t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f135
f135:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 xori a2,a2,1
 bnez a2,7f
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
 j 8f
7:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beqz t1,2f
 nop
2:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beqz t1,3f
 nop
3:
8:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f136
f136:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f137
f137:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f138
f138:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f139
f139:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f140
f140:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f141
f141:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f142
f142:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f143
f143:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f144
f144:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f145
f145:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f146
f146:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f147
f147:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 beq zero,zero,1f
 nop
1:
 bne zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f148
f148:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,2
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beqz a3,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f149
f149:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,2
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f150
f150:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,2
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beqz t4,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f151
f151:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,3
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beqz a3,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f152
f152:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,3
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f153
f153:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,3
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beqz t4,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f154
f154:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,4
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beqz a3,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f155
f155:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,4
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f156
f156:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,4
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beqz t4,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f157
f157:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,6
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beqz a3,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f158
f158:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,6
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f159
f159:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,6
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beqz t4,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f160
f160:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,8
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beqz a3,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f161
f161:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,8
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f162
f162:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,8
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beqz t4,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f163
f163:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,12
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beqz a3,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f164
f164:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,12
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f165
f165:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,12
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beqz t4,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f166
f166:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,16
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beqz a3,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f167
f167:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,16
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f168
f168:
 rdcycle t5
 li a2,0
 li a3,0
0:
 slli t0,a1,13
 xor a1,a1,t0
 srli t0,a1,7
 xor a1,a1,t0
 slli t0,a1,17
 xor a1,a1,t0
 andi t1,a1,1
 srli t4,a1,2
 andi t4,t4,1
 srli t0,a1,3
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,4
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,5
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,6
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,7
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,8
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,9
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,10
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,11
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,12
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,13
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,14
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,15
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 srli t0,a1,16
 andi t0,t0,1
 beqz t0,2f
 nop
2:
 addi a3,a3,1
 li t6,16
 xor t0,a3,t6
 snez t0,t0
 neg t0,t0
 and a3,a3,t0
 beqz t4,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
