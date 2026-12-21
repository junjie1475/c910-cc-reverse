.option norvc
.option norelax
.text
.balign 64
.globl f0
f0:
 rdcycle t5
 li a2,0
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
.globl f3
f3:
 rdcycle t5
 li a2,0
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
.globl f4
f4:
 rdcycle t5
 li a2,0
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
.globl f5
f5:
 rdcycle t5
 li a2,0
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
.globl f6
f6:
 rdcycle t5
 li a2,0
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
.globl f10
f10:
 rdcycle t5
 li a2,0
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
.globl f11
f11:
 rdcycle t5
 li a2,0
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
.globl f12
f12:
 rdcycle t5
 li a2,0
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
.globl f13
f13:
 rdcycle t5
 li a2,0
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
.globl f14
f14:
 rdcycle t5
 li a2,0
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
.globl f15
f15:
 rdcycle t5
 li a2,0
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
.globl f16
f16:
 rdcycle t5
 li a2,0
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
.globl f17
f17:
 rdcycle t5
 li a2,0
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
.globl f18
f18:
 rdcycle t5
 li a2,0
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
.globl f19
f19:
 rdcycle t5
 li a2,0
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
.globl f20
f20:
 rdcycle t5
 li a2,0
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
.globl f21
f21:
 rdcycle t5
 li a2,0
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
.globl f22
f22:
 rdcycle t5
 li a2,0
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
.globl f23
f23:
 rdcycle t5
 li a2,0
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
.globl f24
f24:
 rdcycle t5
 li a2,0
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
.globl f25
f25:
 rdcycle t5
 li a2,0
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
.globl f26
f26:
 rdcycle t5
 li a2,0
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
.globl f27
f27:
 rdcycle t5
 li a2,0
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
.globl f28
f28:
 rdcycle t5
 li a2,0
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
.globl f29
f29:
 rdcycle t5
 li a2,0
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
.globl f30
f30:
 rdcycle t5
 li a2,0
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
.globl f33
f33:
 rdcycle t5
 li a2,0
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
.globl f34
f34:
 rdcycle t5
 li a2,0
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
.globl f35
f35:
 rdcycle t5
 li a2,0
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
.globl f36
f36:
 rdcycle t5
 li a2,0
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
.globl f37
f37:
 rdcycle t5
 li a2,0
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
.globl f38
f38:
 rdcycle t5
 li a2,0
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
.globl f39
f39:
 rdcycle t5
 li a2,0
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
.globl f40
f40:
 rdcycle t5
 li a2,0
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
.globl f41
f41:
 rdcycle t5
 li a2,0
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
.globl f42
f42:
 rdcycle t5
 li a2,0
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
 nop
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
.globl f43
f43:
 rdcycle t5
 li a2,0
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
 nop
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
.globl f44
f44:
 rdcycle t5
 li a2,0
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
 nop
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
.globl f45
f45:
 rdcycle t5
 li a2,0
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
 nop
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
.globl f46
f46:
 rdcycle t5
 li a2,0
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
 nop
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
.globl f47
f47:
 rdcycle t5
 li a2,0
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
 nop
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
.globl f48
f48:
 rdcycle t5
 li a2,0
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
 nop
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
 nop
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
 nop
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
.globl f52
f52:
 rdcycle t5
 li a2,0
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
.globl f53
f53:
 rdcycle t5
 li a2,0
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
.globl f54
f54:
 rdcycle t5
 li a2,0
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
.globl f55
f55:
 rdcycle t5
 li a2,0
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
.globl f56
f56:
 rdcycle t5
 li a2,0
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
.globl f57
f57:
 rdcycle t5
 li a2,0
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
.globl f58
f58:
 rdcycle t5
 li a2,0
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
.globl f59
f59:
 rdcycle t5
 li a2,0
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
.globl f60
f60:
 rdcycle t5
 li a2,0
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 beqz t1,3f
 nop
3:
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 bnez t1,3f
 nop
3:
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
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
.globl f63
f63:
 rdcycle t5
 li a2,0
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 beqz t4,3f
 nop
3:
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 beqz t1,3f
 nop
3:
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 bnez t1,3f
 nop
3:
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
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
.globl f67
f67:
 rdcycle t5
 li a2,0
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 beqz t4,3f
 nop
3:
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 beqz t1,3f
 nop
3:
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 bnez t1,3f
 nop
3:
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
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
.globl f71
f71:
 rdcycle t5
 li a2,0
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 beqz t4,3f
 nop
3:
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 beqz t1,3f
 nop
3:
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 bnez t1,3f
 nop
3:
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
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
.globl f75
f75:
 rdcycle t5
 li a2,0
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 beqz t4,3f
 nop
3:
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 beqz t1,3f
 nop
3:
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 bnez t1,3f
 nop
3:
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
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
.globl f79
f79:
 rdcycle t5
 li a2,0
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
 beqz t1,2f
 nop
2:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 j 1f
 nop
1:
 beqz t4,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
