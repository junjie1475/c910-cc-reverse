.option norvc
.option norelax
.text
.balign 64
.globl f0
f0:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f1
f1:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f2
f2:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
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
.globl f3
f3:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
.globl f4
f4:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f5
f5:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f6
f6:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f7
f7:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f8
f8:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f9
f9:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f10
f10:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f11
f11:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f12
f12:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f13
f13:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f14
f14:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f15
f15:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f16
f16:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f17
f17:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f18
f18:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f19
f19:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f20
f20:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f21
f21:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f22
f22:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f23
f23:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f24
f24:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f25
f25:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f26
f26:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f27
f27:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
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
.globl f28
f28:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
.globl f29
f29:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f30
f30:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f31
f31:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f32
f32:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f33
f33:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f34
f34:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f35
f35:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f36
f36:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f37
f37:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f38
f38:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f39
f39:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f40
f40:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f41
f41:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f42
f42:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f43
f43:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f44
f44:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f45
f45:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f46
f46:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f47
f47:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f48
f48:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f49
f49:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f50
f50:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f51
f51:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f52
f52:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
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
.globl f53
f53:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
.globl f54
f54:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f55
f55:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f56
f56:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f57
f57:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f58
f58:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f59
f59:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f60
f60:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 beqz t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 bnez t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 beq zero,zero,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f76
f76:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f77
f77:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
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
.globl f78
f78:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
.globl f79
f79:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f80
f80:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f81
f81:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f82
f82:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f83
f83:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f84
f84:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f85
f85:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f86
f86:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f87
f87:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f88
f88:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f89
f89:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f90
f90:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f91
f91:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f92
f92:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f93
f93:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f94
f94:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f95
f95:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f96
f96:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f97
f97:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f98
f98:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f99
f99:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f100
f100:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f101
f101:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f102
f102:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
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
.globl f103
f103:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
.globl f104
f104:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f105
f105:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f106
f106:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f107
f107:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f108
f108:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f109
f109:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f110
f110:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f111
f111:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f112
f112:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f113
f113:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f114
f114:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f115
f115:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f116
f116:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f117
f117:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f118
f118:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f119
f119:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f120
f120:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f121
f121:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f122
f122:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f123
f123:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f124
f124:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f125
f125:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f126
f126:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f127
f127:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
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
.globl f128
f128:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
.globl f129
f129:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f130
f130:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f131
f131:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f132
f132:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f133
f133:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f134
f134:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f135
f135:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f136
f136:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 bnez t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 beq zero,zero,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 beqz t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 bnez t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f151
f151:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f152
f152:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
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
.globl f153
f153:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
.globl f154
f154:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 beqz t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 bnez t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 beq zero,zero,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 beqz t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 bnez t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 beq zero,zero,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 beqz t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 bnez t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 beq zero,zero,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 beqz t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 bnez t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 beq zero,zero,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f169
f169:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f170
f170:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f171
f171:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f172
f172:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f173
f173:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f174
f174:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f175
f175:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f176
f176:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f177
f177:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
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
.globl f178
f178:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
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
.globl f179
f179:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f180
f180:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f181
f181:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f182
f182:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f183
f183:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f184
f184:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f185
f185:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f186
f186:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f187
f187:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f188
f188:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f189
f189:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f190
f190:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f191
f191:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f192
f192:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f193
f193:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f194
f194:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f195
f195:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f196
f196:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f197
f197:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f198
f198:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f199
f199:
 rdcycle t5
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
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 bne zero,zero,1f
 nop
1:
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f200
f200:
 rdcycle t5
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
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f201
f201:
 rdcycle t5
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
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f202
f202:
 rdcycle t5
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
.globl f203
f203:
 rdcycle t5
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
 beqz t4,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f204
f204:
 rdcycle t5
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
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f205
f205:
 rdcycle t5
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
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f206
f206:
 rdcycle t5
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
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f207
f207:
 rdcycle t5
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
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f208
f208:
 rdcycle t5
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
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f209
f209:
 rdcycle t5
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
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f210
f210:
 rdcycle t5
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
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f211
f211:
 rdcycle t5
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
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f212
f212:
 rdcycle t5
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
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f213
f213:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f214
f214:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f215
f215:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f216
f216:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f217
f217:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f218
f218:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f219
f219:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f220
f220:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f221
f221:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f222
f222:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f223
f223:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f224
f224:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f225
f225:
 rdcycle t5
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
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f226
f226:
 rdcycle t5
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
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f227
f227:
 rdcycle t5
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
.globl f228
f228:
 rdcycle t5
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
 beqz t4,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f229
f229:
 rdcycle t5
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
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f230
f230:
 rdcycle t5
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
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f231
f231:
 rdcycle t5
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
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f232
f232:
 rdcycle t5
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
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f233
f233:
 rdcycle t5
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
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f234
f234:
 rdcycle t5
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
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f235
f235:
 rdcycle t5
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
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f236
f236:
 rdcycle t5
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
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f237
f237:
 rdcycle t5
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
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f238
f238:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f239
f239:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f240
f240:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f241
f241:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f242
f242:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f243
f243:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f244
f244:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f245
f245:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f246
f246:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f247
f247:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f248
f248:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f249
f249:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f250
f250:
 rdcycle t5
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
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f251
f251:
 rdcycle t5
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
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f252
f252:
 rdcycle t5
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
.globl f253
f253:
 rdcycle t5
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
 beqz t4,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f254
f254:
 rdcycle t5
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
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f255
f255:
 rdcycle t5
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
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f256
f256:
 rdcycle t5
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
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f257
f257:
 rdcycle t5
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
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f258
f258:
 rdcycle t5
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
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f259
f259:
 rdcycle t5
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
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f260
f260:
 rdcycle t5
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
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f261
f261:
 rdcycle t5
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
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f262
f262:
 rdcycle t5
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
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f263
f263:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f264
f264:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f265
f265:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f266
f266:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f267
f267:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f268
f268:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f269
f269:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f270
f270:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f271
f271:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f272
f272:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f273
f273:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f274
f274:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f275
f275:
 rdcycle t5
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
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f276
f276:
 rdcycle t5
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
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f277
f277:
 rdcycle t5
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
.globl f278
f278:
 rdcycle t5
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
 beqz t4,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f279
f279:
 rdcycle t5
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
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f280
f280:
 rdcycle t5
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
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f281
f281:
 rdcycle t5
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
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f282
f282:
 rdcycle t5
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
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f283
f283:
 rdcycle t5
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
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f284
f284:
 rdcycle t5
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
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f285
f285:
 rdcycle t5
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
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f286
f286:
 rdcycle t5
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
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f287
f287:
 rdcycle t5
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
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f288
f288:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f289
f289:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f290
f290:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f291
f291:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f292
f292:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f293
f293:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f294
f294:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f295
f295:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f296
f296:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f297
f297:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f298
f298:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f299
f299:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f300
f300:
 rdcycle t5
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
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f301
f301:
 rdcycle t5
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
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f302
f302:
 rdcycle t5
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
.globl f303
f303:
 rdcycle t5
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
 beqz t4,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f304
f304:
 rdcycle t5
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
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f305
f305:
 rdcycle t5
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
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f306
f306:
 rdcycle t5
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
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f307
f307:
 rdcycle t5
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
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f308
f308:
 rdcycle t5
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
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f309
f309:
 rdcycle t5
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
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f310
f310:
 rdcycle t5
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
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f311
f311:
 rdcycle t5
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
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f312
f312:
 rdcycle t5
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
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f313
f313:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f314
f314:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f315
f315:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f316
f316:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f317
f317:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f318
f318:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f319
f319:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f320
f320:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f321
f321:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f322
f322:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f323
f323:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f324
f324:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f325
f325:
 rdcycle t5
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
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f326
f326:
 rdcycle t5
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
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f327
f327:
 rdcycle t5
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
.globl f328
f328:
 rdcycle t5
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
 beqz t4,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f329
f329:
 rdcycle t5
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
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f330
f330:
 rdcycle t5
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
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f331
f331:
 rdcycle t5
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
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f332
f332:
 rdcycle t5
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
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f333
f333:
 rdcycle t5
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
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f334
f334:
 rdcycle t5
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
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f335
f335:
 rdcycle t5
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
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f336
f336:
 rdcycle t5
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
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f337
f337:
 rdcycle t5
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
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f338
f338:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f339
f339:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f340
f340:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f341
f341:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f342
f342:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f343
f343:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f344
f344:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f345
f345:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f346
f346:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f347
f347:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f348
f348:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f349
f349:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f350
f350:
 rdcycle t5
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
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f351
f351:
 rdcycle t5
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
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f352
f352:
 rdcycle t5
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
.globl f353
f353:
 rdcycle t5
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
 beqz t4,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f354
f354:
 rdcycle t5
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
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f355
f355:
 rdcycle t5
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
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f356
f356:
 rdcycle t5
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
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f357
f357:
 rdcycle t5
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
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f358
f358:
 rdcycle t5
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
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f359
f359:
 rdcycle t5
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
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f360
f360:
 rdcycle t5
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
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f361
f361:
 rdcycle t5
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
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f362
f362:
 rdcycle t5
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
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f363
f363:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f364
f364:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f365
f365:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f366
f366:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f367
f367:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f368
f368:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f369
f369:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f370
f370:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f371
f371:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f372
f372:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f373
f373:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f374
f374:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f375
f375:
 rdcycle t5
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
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f376
f376:
 rdcycle t5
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
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f377
f377:
 rdcycle t5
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
.globl f378
f378:
 rdcycle t5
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
 beqz t4,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f379
f379:
 rdcycle t5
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
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f380
f380:
 rdcycle t5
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
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f381
f381:
 rdcycle t5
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
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f382
f382:
 rdcycle t5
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
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f383
f383:
 rdcycle t5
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
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f384
f384:
 rdcycle t5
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
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f385
f385:
 rdcycle t5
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
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f386
f386:
 rdcycle t5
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
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f387
f387:
 rdcycle t5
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
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f388
f388:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f389
f389:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f390
f390:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f391
f391:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f392
f392:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f393
f393:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f394
f394:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f395
f395:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f396
f396:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f397
f397:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beqz t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f398
f398:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bnez t1,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
.balign 64
.globl f399
f399:
 rdcycle t5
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 beq zero,zero,3f
 nop
3:
 addi a0,a0,-1
 bnez a0,0b
 rdcycle t6
 sub a0,t6,t5
 ret
