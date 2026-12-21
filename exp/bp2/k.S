.option norvc
.text
.balign 4096
.globl s_ret_0
s_ret_0:
mv a6,ra
la a5,8f
la a7,6f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
jr t3
.balign 16
8:
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
6: j 7f
nop
5:
nop
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
nop
7: addi a1,a1,-1
bnez a1,1b
jr a6
.balign 4096
.globl s_jr_0
s_jr_0:
mv a6,ra
la a5,8f
la a7,6f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
jr t3
.balign 16
8:
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
6: j 7f
nop
5:
nop
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
nop
7: addi a1,a1,-1
bnez a1,1b
jr a6
.balign 4096
.globl s_retmis_0
s_retmis_0:
mv a6,ra
la a5,8f
la a7,6f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
jr t3
.balign 16
8:
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
6: j 7f
nop
5:
mv ra,a7
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
nop
7: addi a1,a1,-1
bnez a1,1b
jr a6
.balign 4096
.globl s_ret_1
s_ret_1:
mv a6,ra
la a5,8f
la a7,6f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
jr t3
.balign 16
8:
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
6: j 7f
nop
5:
la t1,20f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
20:
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
40:
nop
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
nop
7: addi a1,a1,-1
bnez a1,1b
jr a6
.balign 4096
.globl s_jr_1
s_jr_1:
mv a6,ra
la a5,8f
la a7,6f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
jr t3
.balign 16
8:
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
6: j 7f
nop
5:
la t1,20f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
20:
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
40:
nop
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
nop
7: addi a1,a1,-1
bnez a1,1b
jr a6
.balign 4096
.globl s_retmis_1
s_retmis_1:
mv a6,ra
la a5,8f
la a7,6f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
jr t3
.balign 16
8:
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
6: j 7f
nop
5:
la t1,20f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
20:
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
40:
mv ra,a7
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
nop
7: addi a1,a1,-1
bnez a1,1b
jr a6
.balign 4096
.globl s_ret_2
s_ret_2:
mv a6,ra
la a5,8f
la a7,6f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
jr t3
.balign 16
8:
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
6: j 7f
nop
5:
la t1,20f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
20:
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
40:
la t1,21f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
21:
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
41:
nop
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
nop
7: addi a1,a1,-1
bnez a1,1b
jr a6
.balign 4096
.globl s_jr_2
s_jr_2:
mv a6,ra
la a5,8f
la a7,6f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
jr t3
.balign 16
8:
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
6: j 7f
nop
5:
la t1,20f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
20:
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
40:
la t1,21f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
21:
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
41:
nop
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
nop
7: addi a1,a1,-1
bnez a1,1b
jr a6
.balign 4096
.globl s_retmis_2
s_retmis_2:
mv a6,ra
la a5,8f
la a7,6f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
jr t3
.balign 16
8:
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
6: j 7f
nop
5:
la t1,20f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
20:
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
40:
la t1,21f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
21:
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
41:
mv ra,a7
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
nop
7: addi a1,a1,-1
bnez a1,1b
jr a6
.balign 4096
.globl s_ret_3
s_ret_3:
mv a6,ra
la a5,8f
la a7,6f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
jr t3
.balign 16
8:
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
6: j 7f
nop
5:
la t1,20f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
20:
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
40:
la t1,21f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
21:
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
41:
la t1,22f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
22:
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
42:
nop
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
nop
7: addi a1,a1,-1
bnez a1,1b
jr a6
.balign 4096
.globl s_jr_3
s_jr_3:
mv a6,ra
la a5,8f
la a7,6f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
jr t3
.balign 16
8:
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
6: j 7f
nop
5:
la t1,20f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
20:
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
40:
la t1,21f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
21:
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
41:
la t1,22f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
22:
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
42:
nop
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
nop
7: addi a1,a1,-1
bnez a1,1b
jr a6
.balign 4096
.globl s_retmis_3
s_retmis_3:
mv a6,ra
la a5,8f
la a7,6f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
jr t3
.balign 16
8:
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
6: j 7f
nop
5:
la t1,20f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
20:
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
40:
la t1,21f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
21:
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
41:
la t1,22f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
22:
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
42:
mv ra,a7
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
nop
7: addi a1,a1,-1
bnez a1,1b
jr a6
.balign 4096
.globl s_ret_4
s_ret_4:
mv a6,ra
la a5,8f
la a7,6f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
jr t3
.balign 16
8:
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
6: j 7f
nop
5:
la t1,20f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
20:
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
40:
la t1,21f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
21:
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
41:
la t1,22f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
22:
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
42:
la t1,23f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
23:
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
43:
nop
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
nop
7: addi a1,a1,-1
bnez a1,1b
jr a6
.balign 4096
.globl s_jr_4
s_jr_4:
mv a6,ra
la a5,8f
la a7,6f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
jr t3
.balign 16
8:
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
6: j 7f
nop
5:
la t1,20f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
20:
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
40:
la t1,21f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
21:
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
41:
la t1,22f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
22:
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
42:
la t1,23f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
23:
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
43:
nop
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
nop
7: addi a1,a1,-1
bnez a1,1b
jr a6
.balign 4096
.globl s_retmis_4
s_retmis_4:
mv a6,ra
la a5,8f
la a7,6f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
jr t3
.balign 16
8:
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
6: j 7f
nop
5:
la t1,20f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
20:
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
40:
la t1,21f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
21:
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
41:
la t1,22f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
22:
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
42:
la t1,23f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
23:
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
43:
mv ra,a7
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
nop
7: addi a1,a1,-1
bnez a1,1b
jr a6
.balign 4096
.globl s_ret_6
s_ret_6:
mv a6,ra
la a5,8f
la a7,6f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
jr t3
.balign 16
8:
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
6: j 7f
nop
5:
la t1,20f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
20:
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
40:
la t1,21f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
21:
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
41:
la t1,22f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
22:
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
42:
la t1,23f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
23:
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
43:
la t1,24f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
24:
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
44:
la t1,25f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
25:
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
45:
nop
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
nop
7: addi a1,a1,-1
bnez a1,1b
jr a6
.balign 4096
.globl s_jr_6
s_jr_6:
mv a6,ra
la a5,8f
la a7,6f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
jr t3
.balign 16
8:
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
jal t4,5f
j 7f
nop
nop
6: j 7f
nop
5:
la t1,20f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
20:
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
40:
la t1,21f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
21:
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
41:
la t1,22f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
22:
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
42:
la t1,23f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
23:
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
43:
la t1,24f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
24:
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
44:
la t1,25f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
25:
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
45:
nop
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
nop
7: addi a1,a1,-1
bnez a1,1b
jr a6
.balign 4096
.globl s_retmis_6
s_retmis_6:
mv a6,ra
la a5,8f
la a7,6f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
jr t3
.balign 16
8:
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
jal ra,5f
j 7f
nop
nop
6: j 7f
nop
5:
la t1,20f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
20:
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
j 40f
nop
nop
nop
40:
la t1,21f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
21:
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
j 41f
nop
nop
nop
41:
la t1,22f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
22:
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
j 42f
nop
nop
nop
42:
la t1,23f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
23:
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
j 43f
nop
nop
nop
43:
la t1,24f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
24:
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
j 44f
nop
nop
nop
44:
la t1,25f
ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,t1
jr t3
.balign 16
25:
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
j 45f
nop
nop
nop
45:
mv ra,a7
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
nop
7: addi a1,a1,-1
bnez a1,1b
jr a6
.balign 4096
.globl n_ret_1
n_ret_1:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_1
n_jr_1:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_2
n_ret_2:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_2
n_jr_2:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_3
n_ret_3:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_3
n_jr_3:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_4
n_ret_4:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_4
n_jr_4:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_6
n_ret_6:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_6
n_jr_6:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_7
n_ret_7:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_7
n_jr_7:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_8
n_ret_8:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_8
n_jr_8:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_9
n_ret_9:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_9
n_jr_9:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_10
n_ret_10:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_10
n_jr_10:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_12
n_ret_12:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_12
n_jr_12:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_14
n_ret_14:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
jal ra,112f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
112: addi sp,sp,-16
sd ra,0(sp)
jal ra,113f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
113: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_14
n_jr_14:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
jal t4,112f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
112: addi sp,sp,-16
sd t4,0(sp)
jal t4,113f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
113: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_15
n_ret_15:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
jal ra,112f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
112: addi sp,sp,-16
sd ra,0(sp)
jal ra,113f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
113: addi sp,sp,-16
sd ra,0(sp)
jal ra,114f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
114: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_15
n_jr_15:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
jal t4,112f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
112: addi sp,sp,-16
sd t4,0(sp)
jal t4,113f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
113: addi sp,sp,-16
sd t4,0(sp)
jal t4,114f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
114: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_16
n_ret_16:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
jal ra,112f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
112: addi sp,sp,-16
sd ra,0(sp)
jal ra,113f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
113: addi sp,sp,-16
sd ra,0(sp)
jal ra,114f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
114: addi sp,sp,-16
sd ra,0(sp)
jal ra,115f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
115: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_16
n_jr_16:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
jal t4,112f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
112: addi sp,sp,-16
sd t4,0(sp)
jal t4,113f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
113: addi sp,sp,-16
sd t4,0(sp)
jal t4,114f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
114: addi sp,sp,-16
sd t4,0(sp)
jal t4,115f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
115: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_17
n_ret_17:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
jal ra,112f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
112: addi sp,sp,-16
sd ra,0(sp)
jal ra,113f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
113: addi sp,sp,-16
sd ra,0(sp)
jal ra,114f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
114: addi sp,sp,-16
sd ra,0(sp)
jal ra,115f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
115: addi sp,sp,-16
sd ra,0(sp)
jal ra,116f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
116: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_17
n_jr_17:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
jal t4,112f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
112: addi sp,sp,-16
sd t4,0(sp)
jal t4,113f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
113: addi sp,sp,-16
sd t4,0(sp)
jal t4,114f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
114: addi sp,sp,-16
sd t4,0(sp)
jal t4,115f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
115: addi sp,sp,-16
sd t4,0(sp)
jal t4,116f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
116: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_18
n_ret_18:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
jal ra,112f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
112: addi sp,sp,-16
sd ra,0(sp)
jal ra,113f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
113: addi sp,sp,-16
sd ra,0(sp)
jal ra,114f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
114: addi sp,sp,-16
sd ra,0(sp)
jal ra,115f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
115: addi sp,sp,-16
sd ra,0(sp)
jal ra,116f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
116: addi sp,sp,-16
sd ra,0(sp)
jal ra,117f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
117: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_18
n_jr_18:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
jal t4,112f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
112: addi sp,sp,-16
sd t4,0(sp)
jal t4,113f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
113: addi sp,sp,-16
sd t4,0(sp)
jal t4,114f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
114: addi sp,sp,-16
sd t4,0(sp)
jal t4,115f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
115: addi sp,sp,-16
sd t4,0(sp)
jal t4,116f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
116: addi sp,sp,-16
sd t4,0(sp)
jal t4,117f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
117: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_20
n_ret_20:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
jal ra,112f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
112: addi sp,sp,-16
sd ra,0(sp)
jal ra,113f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
113: addi sp,sp,-16
sd ra,0(sp)
jal ra,114f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
114: addi sp,sp,-16
sd ra,0(sp)
jal ra,115f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
115: addi sp,sp,-16
sd ra,0(sp)
jal ra,116f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
116: addi sp,sp,-16
sd ra,0(sp)
jal ra,117f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
117: addi sp,sp,-16
sd ra,0(sp)
jal ra,118f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
118: addi sp,sp,-16
sd ra,0(sp)
jal ra,119f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
119: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_20
n_jr_20:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
jal t4,112f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
112: addi sp,sp,-16
sd t4,0(sp)
jal t4,113f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
113: addi sp,sp,-16
sd t4,0(sp)
jal t4,114f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
114: addi sp,sp,-16
sd t4,0(sp)
jal t4,115f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
115: addi sp,sp,-16
sd t4,0(sp)
jal t4,116f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
116: addi sp,sp,-16
sd t4,0(sp)
jal t4,117f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
117: addi sp,sp,-16
sd t4,0(sp)
jal t4,118f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
118: addi sp,sp,-16
sd t4,0(sp)
jal t4,119f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
119: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_24
n_ret_24:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
jal ra,112f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
112: addi sp,sp,-16
sd ra,0(sp)
jal ra,113f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
113: addi sp,sp,-16
sd ra,0(sp)
jal ra,114f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
114: addi sp,sp,-16
sd ra,0(sp)
jal ra,115f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
115: addi sp,sp,-16
sd ra,0(sp)
jal ra,116f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
116: addi sp,sp,-16
sd ra,0(sp)
jal ra,117f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
117: addi sp,sp,-16
sd ra,0(sp)
jal ra,118f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
118: addi sp,sp,-16
sd ra,0(sp)
jal ra,119f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
119: addi sp,sp,-16
sd ra,0(sp)
jal ra,120f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
120: addi sp,sp,-16
sd ra,0(sp)
jal ra,121f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
121: addi sp,sp,-16
sd ra,0(sp)
jal ra,122f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
122: addi sp,sp,-16
sd ra,0(sp)
jal ra,123f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
123: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_24
n_jr_24:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
jal t4,112f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
112: addi sp,sp,-16
sd t4,0(sp)
jal t4,113f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
113: addi sp,sp,-16
sd t4,0(sp)
jal t4,114f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
114: addi sp,sp,-16
sd t4,0(sp)
jal t4,115f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
115: addi sp,sp,-16
sd t4,0(sp)
jal t4,116f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
116: addi sp,sp,-16
sd t4,0(sp)
jal t4,117f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
117: addi sp,sp,-16
sd t4,0(sp)
jal t4,118f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
118: addi sp,sp,-16
sd t4,0(sp)
jal t4,119f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
119: addi sp,sp,-16
sd t4,0(sp)
jal t4,120f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
120: addi sp,sp,-16
sd t4,0(sp)
jal t4,121f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
121: addi sp,sp,-16
sd t4,0(sp)
jal t4,122f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
122: addi sp,sp,-16
sd t4,0(sp)
jal t4,123f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
123: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_28
n_ret_28:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
jal ra,112f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
112: addi sp,sp,-16
sd ra,0(sp)
jal ra,113f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
113: addi sp,sp,-16
sd ra,0(sp)
jal ra,114f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
114: addi sp,sp,-16
sd ra,0(sp)
jal ra,115f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
115: addi sp,sp,-16
sd ra,0(sp)
jal ra,116f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
116: addi sp,sp,-16
sd ra,0(sp)
jal ra,117f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
117: addi sp,sp,-16
sd ra,0(sp)
jal ra,118f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
118: addi sp,sp,-16
sd ra,0(sp)
jal ra,119f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
119: addi sp,sp,-16
sd ra,0(sp)
jal ra,120f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
120: addi sp,sp,-16
sd ra,0(sp)
jal ra,121f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
121: addi sp,sp,-16
sd ra,0(sp)
jal ra,122f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
122: addi sp,sp,-16
sd ra,0(sp)
jal ra,123f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
123: addi sp,sp,-16
sd ra,0(sp)
jal ra,124f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
124: addi sp,sp,-16
sd ra,0(sp)
jal ra,125f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
125: addi sp,sp,-16
sd ra,0(sp)
jal ra,126f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
126: addi sp,sp,-16
sd ra,0(sp)
jal ra,127f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
127: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_28
n_jr_28:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
jal t4,112f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
112: addi sp,sp,-16
sd t4,0(sp)
jal t4,113f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
113: addi sp,sp,-16
sd t4,0(sp)
jal t4,114f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
114: addi sp,sp,-16
sd t4,0(sp)
jal t4,115f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
115: addi sp,sp,-16
sd t4,0(sp)
jal t4,116f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
116: addi sp,sp,-16
sd t4,0(sp)
jal t4,117f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
117: addi sp,sp,-16
sd t4,0(sp)
jal t4,118f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
118: addi sp,sp,-16
sd t4,0(sp)
jal t4,119f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
119: addi sp,sp,-16
sd t4,0(sp)
jal t4,120f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
120: addi sp,sp,-16
sd t4,0(sp)
jal t4,121f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
121: addi sp,sp,-16
sd t4,0(sp)
jal t4,122f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
122: addi sp,sp,-16
sd t4,0(sp)
jal t4,123f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
123: addi sp,sp,-16
sd t4,0(sp)
jal t4,124f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
124: addi sp,sp,-16
sd t4,0(sp)
jal t4,125f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
125: addi sp,sp,-16
sd t4,0(sp)
jal t4,126f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
126: addi sp,sp,-16
sd t4,0(sp)
jal t4,127f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
127: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_31
n_ret_31:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
jal ra,112f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
112: addi sp,sp,-16
sd ra,0(sp)
jal ra,113f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
113: addi sp,sp,-16
sd ra,0(sp)
jal ra,114f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
114: addi sp,sp,-16
sd ra,0(sp)
jal ra,115f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
115: addi sp,sp,-16
sd ra,0(sp)
jal ra,116f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
116: addi sp,sp,-16
sd ra,0(sp)
jal ra,117f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
117: addi sp,sp,-16
sd ra,0(sp)
jal ra,118f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
118: addi sp,sp,-16
sd ra,0(sp)
jal ra,119f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
119: addi sp,sp,-16
sd ra,0(sp)
jal ra,120f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
120: addi sp,sp,-16
sd ra,0(sp)
jal ra,121f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
121: addi sp,sp,-16
sd ra,0(sp)
jal ra,122f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
122: addi sp,sp,-16
sd ra,0(sp)
jal ra,123f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
123: addi sp,sp,-16
sd ra,0(sp)
jal ra,124f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
124: addi sp,sp,-16
sd ra,0(sp)
jal ra,125f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
125: addi sp,sp,-16
sd ra,0(sp)
jal ra,126f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
126: addi sp,sp,-16
sd ra,0(sp)
jal ra,127f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
127: addi sp,sp,-16
sd ra,0(sp)
jal ra,128f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
128: addi sp,sp,-16
sd ra,0(sp)
jal ra,129f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
129: addi sp,sp,-16
sd ra,0(sp)
jal ra,130f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
130: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_31
n_jr_31:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
jal t4,112f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
112: addi sp,sp,-16
sd t4,0(sp)
jal t4,113f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
113: addi sp,sp,-16
sd t4,0(sp)
jal t4,114f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
114: addi sp,sp,-16
sd t4,0(sp)
jal t4,115f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
115: addi sp,sp,-16
sd t4,0(sp)
jal t4,116f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
116: addi sp,sp,-16
sd t4,0(sp)
jal t4,117f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
117: addi sp,sp,-16
sd t4,0(sp)
jal t4,118f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
118: addi sp,sp,-16
sd t4,0(sp)
jal t4,119f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
119: addi sp,sp,-16
sd t4,0(sp)
jal t4,120f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
120: addi sp,sp,-16
sd t4,0(sp)
jal t4,121f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
121: addi sp,sp,-16
sd t4,0(sp)
jal t4,122f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
122: addi sp,sp,-16
sd t4,0(sp)
jal t4,123f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
123: addi sp,sp,-16
sd t4,0(sp)
jal t4,124f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
124: addi sp,sp,-16
sd t4,0(sp)
jal t4,125f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
125: addi sp,sp,-16
sd t4,0(sp)
jal t4,126f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
126: addi sp,sp,-16
sd t4,0(sp)
jal t4,127f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
127: addi sp,sp,-16
sd t4,0(sp)
jal t4,128f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
128: addi sp,sp,-16
sd t4,0(sp)
jal t4,129f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
129: addi sp,sp,-16
sd t4,0(sp)
jal t4,130f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
130: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_32
n_ret_32:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
jal ra,112f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
112: addi sp,sp,-16
sd ra,0(sp)
jal ra,113f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
113: addi sp,sp,-16
sd ra,0(sp)
jal ra,114f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
114: addi sp,sp,-16
sd ra,0(sp)
jal ra,115f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
115: addi sp,sp,-16
sd ra,0(sp)
jal ra,116f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
116: addi sp,sp,-16
sd ra,0(sp)
jal ra,117f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
117: addi sp,sp,-16
sd ra,0(sp)
jal ra,118f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
118: addi sp,sp,-16
sd ra,0(sp)
jal ra,119f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
119: addi sp,sp,-16
sd ra,0(sp)
jal ra,120f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
120: addi sp,sp,-16
sd ra,0(sp)
jal ra,121f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
121: addi sp,sp,-16
sd ra,0(sp)
jal ra,122f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
122: addi sp,sp,-16
sd ra,0(sp)
jal ra,123f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
123: addi sp,sp,-16
sd ra,0(sp)
jal ra,124f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
124: addi sp,sp,-16
sd ra,0(sp)
jal ra,125f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
125: addi sp,sp,-16
sd ra,0(sp)
jal ra,126f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
126: addi sp,sp,-16
sd ra,0(sp)
jal ra,127f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
127: addi sp,sp,-16
sd ra,0(sp)
jal ra,128f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
128: addi sp,sp,-16
sd ra,0(sp)
jal ra,129f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
129: addi sp,sp,-16
sd ra,0(sp)
jal ra,130f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
130: addi sp,sp,-16
sd ra,0(sp)
jal ra,131f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
131: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_32
n_jr_32:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
jal t4,112f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
112: addi sp,sp,-16
sd t4,0(sp)
jal t4,113f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
113: addi sp,sp,-16
sd t4,0(sp)
jal t4,114f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
114: addi sp,sp,-16
sd t4,0(sp)
jal t4,115f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
115: addi sp,sp,-16
sd t4,0(sp)
jal t4,116f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
116: addi sp,sp,-16
sd t4,0(sp)
jal t4,117f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
117: addi sp,sp,-16
sd t4,0(sp)
jal t4,118f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
118: addi sp,sp,-16
sd t4,0(sp)
jal t4,119f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
119: addi sp,sp,-16
sd t4,0(sp)
jal t4,120f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
120: addi sp,sp,-16
sd t4,0(sp)
jal t4,121f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
121: addi sp,sp,-16
sd t4,0(sp)
jal t4,122f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
122: addi sp,sp,-16
sd t4,0(sp)
jal t4,123f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
123: addi sp,sp,-16
sd t4,0(sp)
jal t4,124f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
124: addi sp,sp,-16
sd t4,0(sp)
jal t4,125f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
125: addi sp,sp,-16
sd t4,0(sp)
jal t4,126f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
126: addi sp,sp,-16
sd t4,0(sp)
jal t4,127f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
127: addi sp,sp,-16
sd t4,0(sp)
jal t4,128f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
128: addi sp,sp,-16
sd t4,0(sp)
jal t4,129f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
129: addi sp,sp,-16
sd t4,0(sp)
jal t4,130f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
130: addi sp,sp,-16
sd t4,0(sp)
jal t4,131f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
131: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_33
n_ret_33:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
jal ra,112f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
112: addi sp,sp,-16
sd ra,0(sp)
jal ra,113f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
113: addi sp,sp,-16
sd ra,0(sp)
jal ra,114f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
114: addi sp,sp,-16
sd ra,0(sp)
jal ra,115f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
115: addi sp,sp,-16
sd ra,0(sp)
jal ra,116f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
116: addi sp,sp,-16
sd ra,0(sp)
jal ra,117f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
117: addi sp,sp,-16
sd ra,0(sp)
jal ra,118f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
118: addi sp,sp,-16
sd ra,0(sp)
jal ra,119f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
119: addi sp,sp,-16
sd ra,0(sp)
jal ra,120f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
120: addi sp,sp,-16
sd ra,0(sp)
jal ra,121f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
121: addi sp,sp,-16
sd ra,0(sp)
jal ra,122f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
122: addi sp,sp,-16
sd ra,0(sp)
jal ra,123f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
123: addi sp,sp,-16
sd ra,0(sp)
jal ra,124f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
124: addi sp,sp,-16
sd ra,0(sp)
jal ra,125f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
125: addi sp,sp,-16
sd ra,0(sp)
jal ra,126f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
126: addi sp,sp,-16
sd ra,0(sp)
jal ra,127f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
127: addi sp,sp,-16
sd ra,0(sp)
jal ra,128f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
128: addi sp,sp,-16
sd ra,0(sp)
jal ra,129f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
129: addi sp,sp,-16
sd ra,0(sp)
jal ra,130f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
130: addi sp,sp,-16
sd ra,0(sp)
jal ra,131f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
131: addi sp,sp,-16
sd ra,0(sp)
jal ra,132f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
132: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_33
n_jr_33:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
jal t4,112f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
112: addi sp,sp,-16
sd t4,0(sp)
jal t4,113f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
113: addi sp,sp,-16
sd t4,0(sp)
jal t4,114f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
114: addi sp,sp,-16
sd t4,0(sp)
jal t4,115f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
115: addi sp,sp,-16
sd t4,0(sp)
jal t4,116f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
116: addi sp,sp,-16
sd t4,0(sp)
jal t4,117f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
117: addi sp,sp,-16
sd t4,0(sp)
jal t4,118f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
118: addi sp,sp,-16
sd t4,0(sp)
jal t4,119f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
119: addi sp,sp,-16
sd t4,0(sp)
jal t4,120f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
120: addi sp,sp,-16
sd t4,0(sp)
jal t4,121f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
121: addi sp,sp,-16
sd t4,0(sp)
jal t4,122f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
122: addi sp,sp,-16
sd t4,0(sp)
jal t4,123f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
123: addi sp,sp,-16
sd t4,0(sp)
jal t4,124f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
124: addi sp,sp,-16
sd t4,0(sp)
jal t4,125f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
125: addi sp,sp,-16
sd t4,0(sp)
jal t4,126f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
126: addi sp,sp,-16
sd t4,0(sp)
jal t4,127f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
127: addi sp,sp,-16
sd t4,0(sp)
jal t4,128f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
128: addi sp,sp,-16
sd t4,0(sp)
jal t4,129f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
129: addi sp,sp,-16
sd t4,0(sp)
jal t4,130f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
130: addi sp,sp,-16
sd t4,0(sp)
jal t4,131f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
131: addi sp,sp,-16
sd t4,0(sp)
jal t4,132f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
132: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_34
n_ret_34:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
jal ra,112f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
112: addi sp,sp,-16
sd ra,0(sp)
jal ra,113f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
113: addi sp,sp,-16
sd ra,0(sp)
jal ra,114f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
114: addi sp,sp,-16
sd ra,0(sp)
jal ra,115f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
115: addi sp,sp,-16
sd ra,0(sp)
jal ra,116f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
116: addi sp,sp,-16
sd ra,0(sp)
jal ra,117f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
117: addi sp,sp,-16
sd ra,0(sp)
jal ra,118f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
118: addi sp,sp,-16
sd ra,0(sp)
jal ra,119f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
119: addi sp,sp,-16
sd ra,0(sp)
jal ra,120f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
120: addi sp,sp,-16
sd ra,0(sp)
jal ra,121f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
121: addi sp,sp,-16
sd ra,0(sp)
jal ra,122f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
122: addi sp,sp,-16
sd ra,0(sp)
jal ra,123f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
123: addi sp,sp,-16
sd ra,0(sp)
jal ra,124f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
124: addi sp,sp,-16
sd ra,0(sp)
jal ra,125f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
125: addi sp,sp,-16
sd ra,0(sp)
jal ra,126f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
126: addi sp,sp,-16
sd ra,0(sp)
jal ra,127f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
127: addi sp,sp,-16
sd ra,0(sp)
jal ra,128f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
128: addi sp,sp,-16
sd ra,0(sp)
jal ra,129f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
129: addi sp,sp,-16
sd ra,0(sp)
jal ra,130f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
130: addi sp,sp,-16
sd ra,0(sp)
jal ra,131f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
131: addi sp,sp,-16
sd ra,0(sp)
jal ra,132f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
132: addi sp,sp,-16
sd ra,0(sp)
jal ra,133f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
133: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_34
n_jr_34:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
jal t4,112f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
112: addi sp,sp,-16
sd t4,0(sp)
jal t4,113f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
113: addi sp,sp,-16
sd t4,0(sp)
jal t4,114f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
114: addi sp,sp,-16
sd t4,0(sp)
jal t4,115f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
115: addi sp,sp,-16
sd t4,0(sp)
jal t4,116f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
116: addi sp,sp,-16
sd t4,0(sp)
jal t4,117f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
117: addi sp,sp,-16
sd t4,0(sp)
jal t4,118f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
118: addi sp,sp,-16
sd t4,0(sp)
jal t4,119f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
119: addi sp,sp,-16
sd t4,0(sp)
jal t4,120f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
120: addi sp,sp,-16
sd t4,0(sp)
jal t4,121f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
121: addi sp,sp,-16
sd t4,0(sp)
jal t4,122f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
122: addi sp,sp,-16
sd t4,0(sp)
jal t4,123f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
123: addi sp,sp,-16
sd t4,0(sp)
jal t4,124f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
124: addi sp,sp,-16
sd t4,0(sp)
jal t4,125f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
125: addi sp,sp,-16
sd t4,0(sp)
jal t4,126f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
126: addi sp,sp,-16
sd t4,0(sp)
jal t4,127f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
127: addi sp,sp,-16
sd t4,0(sp)
jal t4,128f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
128: addi sp,sp,-16
sd t4,0(sp)
jal t4,129f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
129: addi sp,sp,-16
sd t4,0(sp)
jal t4,130f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
130: addi sp,sp,-16
sd t4,0(sp)
jal t4,131f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
131: addi sp,sp,-16
sd t4,0(sp)
jal t4,132f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
132: addi sp,sp,-16
sd t4,0(sp)
jal t4,133f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
133: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_36
n_ret_36:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
jal ra,112f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
112: addi sp,sp,-16
sd ra,0(sp)
jal ra,113f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
113: addi sp,sp,-16
sd ra,0(sp)
jal ra,114f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
114: addi sp,sp,-16
sd ra,0(sp)
jal ra,115f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
115: addi sp,sp,-16
sd ra,0(sp)
jal ra,116f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
116: addi sp,sp,-16
sd ra,0(sp)
jal ra,117f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
117: addi sp,sp,-16
sd ra,0(sp)
jal ra,118f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
118: addi sp,sp,-16
sd ra,0(sp)
jal ra,119f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
119: addi sp,sp,-16
sd ra,0(sp)
jal ra,120f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
120: addi sp,sp,-16
sd ra,0(sp)
jal ra,121f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
121: addi sp,sp,-16
sd ra,0(sp)
jal ra,122f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
122: addi sp,sp,-16
sd ra,0(sp)
jal ra,123f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
123: addi sp,sp,-16
sd ra,0(sp)
jal ra,124f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
124: addi sp,sp,-16
sd ra,0(sp)
jal ra,125f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
125: addi sp,sp,-16
sd ra,0(sp)
jal ra,126f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
126: addi sp,sp,-16
sd ra,0(sp)
jal ra,127f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
127: addi sp,sp,-16
sd ra,0(sp)
jal ra,128f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
128: addi sp,sp,-16
sd ra,0(sp)
jal ra,129f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
129: addi sp,sp,-16
sd ra,0(sp)
jal ra,130f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
130: addi sp,sp,-16
sd ra,0(sp)
jal ra,131f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
131: addi sp,sp,-16
sd ra,0(sp)
jal ra,132f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
132: addi sp,sp,-16
sd ra,0(sp)
jal ra,133f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
133: addi sp,sp,-16
sd ra,0(sp)
jal ra,134f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
134: addi sp,sp,-16
sd ra,0(sp)
jal ra,135f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
135: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_36
n_jr_36:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
jal t4,112f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
112: addi sp,sp,-16
sd t4,0(sp)
jal t4,113f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
113: addi sp,sp,-16
sd t4,0(sp)
jal t4,114f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
114: addi sp,sp,-16
sd t4,0(sp)
jal t4,115f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
115: addi sp,sp,-16
sd t4,0(sp)
jal t4,116f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
116: addi sp,sp,-16
sd t4,0(sp)
jal t4,117f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
117: addi sp,sp,-16
sd t4,0(sp)
jal t4,118f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
118: addi sp,sp,-16
sd t4,0(sp)
jal t4,119f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
119: addi sp,sp,-16
sd t4,0(sp)
jal t4,120f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
120: addi sp,sp,-16
sd t4,0(sp)
jal t4,121f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
121: addi sp,sp,-16
sd t4,0(sp)
jal t4,122f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
122: addi sp,sp,-16
sd t4,0(sp)
jal t4,123f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
123: addi sp,sp,-16
sd t4,0(sp)
jal t4,124f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
124: addi sp,sp,-16
sd t4,0(sp)
jal t4,125f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
125: addi sp,sp,-16
sd t4,0(sp)
jal t4,126f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
126: addi sp,sp,-16
sd t4,0(sp)
jal t4,127f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
127: addi sp,sp,-16
sd t4,0(sp)
jal t4,128f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
128: addi sp,sp,-16
sd t4,0(sp)
jal t4,129f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
129: addi sp,sp,-16
sd t4,0(sp)
jal t4,130f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
130: addi sp,sp,-16
sd t4,0(sp)
jal t4,131f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
131: addi sp,sp,-16
sd t4,0(sp)
jal t4,132f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
132: addi sp,sp,-16
sd t4,0(sp)
jal t4,133f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
133: addi sp,sp,-16
sd t4,0(sp)
jal t4,134f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
134: addi sp,sp,-16
sd t4,0(sp)
jal t4,135f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
135: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_40
n_ret_40:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
jal ra,112f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
112: addi sp,sp,-16
sd ra,0(sp)
jal ra,113f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
113: addi sp,sp,-16
sd ra,0(sp)
jal ra,114f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
114: addi sp,sp,-16
sd ra,0(sp)
jal ra,115f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
115: addi sp,sp,-16
sd ra,0(sp)
jal ra,116f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
116: addi sp,sp,-16
sd ra,0(sp)
jal ra,117f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
117: addi sp,sp,-16
sd ra,0(sp)
jal ra,118f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
118: addi sp,sp,-16
sd ra,0(sp)
jal ra,119f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
119: addi sp,sp,-16
sd ra,0(sp)
jal ra,120f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
120: addi sp,sp,-16
sd ra,0(sp)
jal ra,121f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
121: addi sp,sp,-16
sd ra,0(sp)
jal ra,122f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
122: addi sp,sp,-16
sd ra,0(sp)
jal ra,123f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
123: addi sp,sp,-16
sd ra,0(sp)
jal ra,124f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
124: addi sp,sp,-16
sd ra,0(sp)
jal ra,125f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
125: addi sp,sp,-16
sd ra,0(sp)
jal ra,126f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
126: addi sp,sp,-16
sd ra,0(sp)
jal ra,127f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
127: addi sp,sp,-16
sd ra,0(sp)
jal ra,128f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
128: addi sp,sp,-16
sd ra,0(sp)
jal ra,129f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
129: addi sp,sp,-16
sd ra,0(sp)
jal ra,130f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
130: addi sp,sp,-16
sd ra,0(sp)
jal ra,131f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
131: addi sp,sp,-16
sd ra,0(sp)
jal ra,132f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
132: addi sp,sp,-16
sd ra,0(sp)
jal ra,133f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
133: addi sp,sp,-16
sd ra,0(sp)
jal ra,134f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
134: addi sp,sp,-16
sd ra,0(sp)
jal ra,135f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
135: addi sp,sp,-16
sd ra,0(sp)
jal ra,136f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
136: addi sp,sp,-16
sd ra,0(sp)
jal ra,137f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
137: addi sp,sp,-16
sd ra,0(sp)
jal ra,138f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
138: addi sp,sp,-16
sd ra,0(sp)
jal ra,139f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
139: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_40
n_jr_40:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
jal t4,112f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
112: addi sp,sp,-16
sd t4,0(sp)
jal t4,113f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
113: addi sp,sp,-16
sd t4,0(sp)
jal t4,114f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
114: addi sp,sp,-16
sd t4,0(sp)
jal t4,115f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
115: addi sp,sp,-16
sd t4,0(sp)
jal t4,116f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
116: addi sp,sp,-16
sd t4,0(sp)
jal t4,117f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
117: addi sp,sp,-16
sd t4,0(sp)
jal t4,118f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
118: addi sp,sp,-16
sd t4,0(sp)
jal t4,119f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
119: addi sp,sp,-16
sd t4,0(sp)
jal t4,120f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
120: addi sp,sp,-16
sd t4,0(sp)
jal t4,121f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
121: addi sp,sp,-16
sd t4,0(sp)
jal t4,122f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
122: addi sp,sp,-16
sd t4,0(sp)
jal t4,123f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
123: addi sp,sp,-16
sd t4,0(sp)
jal t4,124f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
124: addi sp,sp,-16
sd t4,0(sp)
jal t4,125f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
125: addi sp,sp,-16
sd t4,0(sp)
jal t4,126f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
126: addi sp,sp,-16
sd t4,0(sp)
jal t4,127f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
127: addi sp,sp,-16
sd t4,0(sp)
jal t4,128f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
128: addi sp,sp,-16
sd t4,0(sp)
jal t4,129f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
129: addi sp,sp,-16
sd t4,0(sp)
jal t4,130f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
130: addi sp,sp,-16
sd t4,0(sp)
jal t4,131f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
131: addi sp,sp,-16
sd t4,0(sp)
jal t4,132f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
132: addi sp,sp,-16
sd t4,0(sp)
jal t4,133f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
133: addi sp,sp,-16
sd t4,0(sp)
jal t4,134f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
134: addi sp,sp,-16
sd t4,0(sp)
jal t4,135f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
135: addi sp,sp,-16
sd t4,0(sp)
jal t4,136f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
136: addi sp,sp,-16
sd t4,0(sp)
jal t4,137f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
137: addi sp,sp,-16
sd t4,0(sp)
jal t4,138f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
138: addi sp,sp,-16
sd t4,0(sp)
jal t4,139f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
139: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_48
n_ret_48:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
jal ra,112f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
112: addi sp,sp,-16
sd ra,0(sp)
jal ra,113f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
113: addi sp,sp,-16
sd ra,0(sp)
jal ra,114f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
114: addi sp,sp,-16
sd ra,0(sp)
jal ra,115f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
115: addi sp,sp,-16
sd ra,0(sp)
jal ra,116f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
116: addi sp,sp,-16
sd ra,0(sp)
jal ra,117f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
117: addi sp,sp,-16
sd ra,0(sp)
jal ra,118f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
118: addi sp,sp,-16
sd ra,0(sp)
jal ra,119f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
119: addi sp,sp,-16
sd ra,0(sp)
jal ra,120f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
120: addi sp,sp,-16
sd ra,0(sp)
jal ra,121f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
121: addi sp,sp,-16
sd ra,0(sp)
jal ra,122f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
122: addi sp,sp,-16
sd ra,0(sp)
jal ra,123f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
123: addi sp,sp,-16
sd ra,0(sp)
jal ra,124f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
124: addi sp,sp,-16
sd ra,0(sp)
jal ra,125f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
125: addi sp,sp,-16
sd ra,0(sp)
jal ra,126f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
126: addi sp,sp,-16
sd ra,0(sp)
jal ra,127f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
127: addi sp,sp,-16
sd ra,0(sp)
jal ra,128f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
128: addi sp,sp,-16
sd ra,0(sp)
jal ra,129f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
129: addi sp,sp,-16
sd ra,0(sp)
jal ra,130f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
130: addi sp,sp,-16
sd ra,0(sp)
jal ra,131f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
131: addi sp,sp,-16
sd ra,0(sp)
jal ra,132f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
132: addi sp,sp,-16
sd ra,0(sp)
jal ra,133f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
133: addi sp,sp,-16
sd ra,0(sp)
jal ra,134f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
134: addi sp,sp,-16
sd ra,0(sp)
jal ra,135f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
135: addi sp,sp,-16
sd ra,0(sp)
jal ra,136f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
136: addi sp,sp,-16
sd ra,0(sp)
jal ra,137f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
137: addi sp,sp,-16
sd ra,0(sp)
jal ra,138f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
138: addi sp,sp,-16
sd ra,0(sp)
jal ra,139f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
139: addi sp,sp,-16
sd ra,0(sp)
jal ra,140f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
140: addi sp,sp,-16
sd ra,0(sp)
jal ra,141f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
141: addi sp,sp,-16
sd ra,0(sp)
jal ra,142f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
142: addi sp,sp,-16
sd ra,0(sp)
jal ra,143f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
143: addi sp,sp,-16
sd ra,0(sp)
jal ra,144f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
144: addi sp,sp,-16
sd ra,0(sp)
jal ra,145f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
145: addi sp,sp,-16
sd ra,0(sp)
jal ra,146f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
146: addi sp,sp,-16
sd ra,0(sp)
jal ra,147f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
147: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_48
n_jr_48:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
jal t4,112f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
112: addi sp,sp,-16
sd t4,0(sp)
jal t4,113f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
113: addi sp,sp,-16
sd t4,0(sp)
jal t4,114f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
114: addi sp,sp,-16
sd t4,0(sp)
jal t4,115f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
115: addi sp,sp,-16
sd t4,0(sp)
jal t4,116f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
116: addi sp,sp,-16
sd t4,0(sp)
jal t4,117f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
117: addi sp,sp,-16
sd t4,0(sp)
jal t4,118f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
118: addi sp,sp,-16
sd t4,0(sp)
jal t4,119f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
119: addi sp,sp,-16
sd t4,0(sp)
jal t4,120f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
120: addi sp,sp,-16
sd t4,0(sp)
jal t4,121f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
121: addi sp,sp,-16
sd t4,0(sp)
jal t4,122f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
122: addi sp,sp,-16
sd t4,0(sp)
jal t4,123f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
123: addi sp,sp,-16
sd t4,0(sp)
jal t4,124f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
124: addi sp,sp,-16
sd t4,0(sp)
jal t4,125f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
125: addi sp,sp,-16
sd t4,0(sp)
jal t4,126f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
126: addi sp,sp,-16
sd t4,0(sp)
jal t4,127f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
127: addi sp,sp,-16
sd t4,0(sp)
jal t4,128f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
128: addi sp,sp,-16
sd t4,0(sp)
jal t4,129f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
129: addi sp,sp,-16
sd t4,0(sp)
jal t4,130f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
130: addi sp,sp,-16
sd t4,0(sp)
jal t4,131f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
131: addi sp,sp,-16
sd t4,0(sp)
jal t4,132f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
132: addi sp,sp,-16
sd t4,0(sp)
jal t4,133f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
133: addi sp,sp,-16
sd t4,0(sp)
jal t4,134f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
134: addi sp,sp,-16
sd t4,0(sp)
jal t4,135f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
135: addi sp,sp,-16
sd t4,0(sp)
jal t4,136f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
136: addi sp,sp,-16
sd t4,0(sp)
jal t4,137f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
137: addi sp,sp,-16
sd t4,0(sp)
jal t4,138f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
138: addi sp,sp,-16
sd t4,0(sp)
jal t4,139f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
139: addi sp,sp,-16
sd t4,0(sp)
jal t4,140f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
140: addi sp,sp,-16
sd t4,0(sp)
jal t4,141f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
141: addi sp,sp,-16
sd t4,0(sp)
jal t4,142f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
142: addi sp,sp,-16
sd t4,0(sp)
jal t4,143f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
143: addi sp,sp,-16
sd t4,0(sp)
jal t4,144f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
144: addi sp,sp,-16
sd t4,0(sp)
jal t4,145f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
145: addi sp,sp,-16
sd t4,0(sp)
jal t4,146f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
146: addi sp,sp,-16
sd t4,0(sp)
jal t4,147f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
147: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_64
n_ret_64:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
jal ra,112f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
112: addi sp,sp,-16
sd ra,0(sp)
jal ra,113f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
113: addi sp,sp,-16
sd ra,0(sp)
jal ra,114f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
114: addi sp,sp,-16
sd ra,0(sp)
jal ra,115f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
115: addi sp,sp,-16
sd ra,0(sp)
jal ra,116f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
116: addi sp,sp,-16
sd ra,0(sp)
jal ra,117f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
117: addi sp,sp,-16
sd ra,0(sp)
jal ra,118f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
118: addi sp,sp,-16
sd ra,0(sp)
jal ra,119f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
119: addi sp,sp,-16
sd ra,0(sp)
jal ra,120f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
120: addi sp,sp,-16
sd ra,0(sp)
jal ra,121f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
121: addi sp,sp,-16
sd ra,0(sp)
jal ra,122f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
122: addi sp,sp,-16
sd ra,0(sp)
jal ra,123f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
123: addi sp,sp,-16
sd ra,0(sp)
jal ra,124f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
124: addi sp,sp,-16
sd ra,0(sp)
jal ra,125f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
125: addi sp,sp,-16
sd ra,0(sp)
jal ra,126f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
126: addi sp,sp,-16
sd ra,0(sp)
jal ra,127f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
127: addi sp,sp,-16
sd ra,0(sp)
jal ra,128f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
128: addi sp,sp,-16
sd ra,0(sp)
jal ra,129f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
129: addi sp,sp,-16
sd ra,0(sp)
jal ra,130f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
130: addi sp,sp,-16
sd ra,0(sp)
jal ra,131f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
131: addi sp,sp,-16
sd ra,0(sp)
jal ra,132f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
132: addi sp,sp,-16
sd ra,0(sp)
jal ra,133f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
133: addi sp,sp,-16
sd ra,0(sp)
jal ra,134f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
134: addi sp,sp,-16
sd ra,0(sp)
jal ra,135f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
135: addi sp,sp,-16
sd ra,0(sp)
jal ra,136f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
136: addi sp,sp,-16
sd ra,0(sp)
jal ra,137f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
137: addi sp,sp,-16
sd ra,0(sp)
jal ra,138f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
138: addi sp,sp,-16
sd ra,0(sp)
jal ra,139f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
139: addi sp,sp,-16
sd ra,0(sp)
jal ra,140f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
140: addi sp,sp,-16
sd ra,0(sp)
jal ra,141f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
141: addi sp,sp,-16
sd ra,0(sp)
jal ra,142f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
142: addi sp,sp,-16
sd ra,0(sp)
jal ra,143f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
143: addi sp,sp,-16
sd ra,0(sp)
jal ra,144f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
144: addi sp,sp,-16
sd ra,0(sp)
jal ra,145f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
145: addi sp,sp,-16
sd ra,0(sp)
jal ra,146f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
146: addi sp,sp,-16
sd ra,0(sp)
jal ra,147f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
147: addi sp,sp,-16
sd ra,0(sp)
jal ra,148f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
148: addi sp,sp,-16
sd ra,0(sp)
jal ra,149f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
149: addi sp,sp,-16
sd ra,0(sp)
jal ra,150f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
150: addi sp,sp,-16
sd ra,0(sp)
jal ra,151f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
151: addi sp,sp,-16
sd ra,0(sp)
jal ra,152f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
152: addi sp,sp,-16
sd ra,0(sp)
jal ra,153f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
153: addi sp,sp,-16
sd ra,0(sp)
jal ra,154f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
154: addi sp,sp,-16
sd ra,0(sp)
jal ra,155f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
155: addi sp,sp,-16
sd ra,0(sp)
jal ra,156f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
156: addi sp,sp,-16
sd ra,0(sp)
jal ra,157f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
157: addi sp,sp,-16
sd ra,0(sp)
jal ra,158f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
158: addi sp,sp,-16
sd ra,0(sp)
jal ra,159f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
159: addi sp,sp,-16
sd ra,0(sp)
jal ra,160f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
160: addi sp,sp,-16
sd ra,0(sp)
jal ra,161f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
161: addi sp,sp,-16
sd ra,0(sp)
jal ra,162f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
162: addi sp,sp,-16
sd ra,0(sp)
jal ra,163f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
163: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_64
n_jr_64:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
jal t4,112f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
112: addi sp,sp,-16
sd t4,0(sp)
jal t4,113f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
113: addi sp,sp,-16
sd t4,0(sp)
jal t4,114f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
114: addi sp,sp,-16
sd t4,0(sp)
jal t4,115f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
115: addi sp,sp,-16
sd t4,0(sp)
jal t4,116f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
116: addi sp,sp,-16
sd t4,0(sp)
jal t4,117f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
117: addi sp,sp,-16
sd t4,0(sp)
jal t4,118f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
118: addi sp,sp,-16
sd t4,0(sp)
jal t4,119f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
119: addi sp,sp,-16
sd t4,0(sp)
jal t4,120f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
120: addi sp,sp,-16
sd t4,0(sp)
jal t4,121f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
121: addi sp,sp,-16
sd t4,0(sp)
jal t4,122f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
122: addi sp,sp,-16
sd t4,0(sp)
jal t4,123f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
123: addi sp,sp,-16
sd t4,0(sp)
jal t4,124f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
124: addi sp,sp,-16
sd t4,0(sp)
jal t4,125f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
125: addi sp,sp,-16
sd t4,0(sp)
jal t4,126f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
126: addi sp,sp,-16
sd t4,0(sp)
jal t4,127f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
127: addi sp,sp,-16
sd t4,0(sp)
jal t4,128f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
128: addi sp,sp,-16
sd t4,0(sp)
jal t4,129f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
129: addi sp,sp,-16
sd t4,0(sp)
jal t4,130f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
130: addi sp,sp,-16
sd t4,0(sp)
jal t4,131f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
131: addi sp,sp,-16
sd t4,0(sp)
jal t4,132f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
132: addi sp,sp,-16
sd t4,0(sp)
jal t4,133f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
133: addi sp,sp,-16
sd t4,0(sp)
jal t4,134f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
134: addi sp,sp,-16
sd t4,0(sp)
jal t4,135f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
135: addi sp,sp,-16
sd t4,0(sp)
jal t4,136f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
136: addi sp,sp,-16
sd t4,0(sp)
jal t4,137f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
137: addi sp,sp,-16
sd t4,0(sp)
jal t4,138f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
138: addi sp,sp,-16
sd t4,0(sp)
jal t4,139f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
139: addi sp,sp,-16
sd t4,0(sp)
jal t4,140f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
140: addi sp,sp,-16
sd t4,0(sp)
jal t4,141f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
141: addi sp,sp,-16
sd t4,0(sp)
jal t4,142f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
142: addi sp,sp,-16
sd t4,0(sp)
jal t4,143f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
143: addi sp,sp,-16
sd t4,0(sp)
jal t4,144f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
144: addi sp,sp,-16
sd t4,0(sp)
jal t4,145f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
145: addi sp,sp,-16
sd t4,0(sp)
jal t4,146f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
146: addi sp,sp,-16
sd t4,0(sp)
jal t4,147f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
147: addi sp,sp,-16
sd t4,0(sp)
jal t4,148f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
148: addi sp,sp,-16
sd t4,0(sp)
jal t4,149f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
149: addi sp,sp,-16
sd t4,0(sp)
jal t4,150f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
150: addi sp,sp,-16
sd t4,0(sp)
jal t4,151f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
151: addi sp,sp,-16
sd t4,0(sp)
jal t4,152f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
152: addi sp,sp,-16
sd t4,0(sp)
jal t4,153f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
153: addi sp,sp,-16
sd t4,0(sp)
jal t4,154f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
154: addi sp,sp,-16
sd t4,0(sp)
jal t4,155f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
155: addi sp,sp,-16
sd t4,0(sp)
jal t4,156f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
156: addi sp,sp,-16
sd t4,0(sp)
jal t4,157f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
157: addi sp,sp,-16
sd t4,0(sp)
jal t4,158f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
158: addi sp,sp,-16
sd t4,0(sp)
jal t4,159f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
159: addi sp,sp,-16
sd t4,0(sp)
jal t4,160f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
160: addi sp,sp,-16
sd t4,0(sp)
jal t4,161f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
161: addi sp,sp,-16
sd t4,0(sp)
jal t4,162f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
162: addi sp,sp,-16
sd t4,0(sp)
jal t4,163f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
163: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_65
n_ret_65:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
jal ra,112f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
112: addi sp,sp,-16
sd ra,0(sp)
jal ra,113f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
113: addi sp,sp,-16
sd ra,0(sp)
jal ra,114f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
114: addi sp,sp,-16
sd ra,0(sp)
jal ra,115f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
115: addi sp,sp,-16
sd ra,0(sp)
jal ra,116f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
116: addi sp,sp,-16
sd ra,0(sp)
jal ra,117f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
117: addi sp,sp,-16
sd ra,0(sp)
jal ra,118f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
118: addi sp,sp,-16
sd ra,0(sp)
jal ra,119f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
119: addi sp,sp,-16
sd ra,0(sp)
jal ra,120f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
120: addi sp,sp,-16
sd ra,0(sp)
jal ra,121f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
121: addi sp,sp,-16
sd ra,0(sp)
jal ra,122f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
122: addi sp,sp,-16
sd ra,0(sp)
jal ra,123f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
123: addi sp,sp,-16
sd ra,0(sp)
jal ra,124f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
124: addi sp,sp,-16
sd ra,0(sp)
jal ra,125f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
125: addi sp,sp,-16
sd ra,0(sp)
jal ra,126f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
126: addi sp,sp,-16
sd ra,0(sp)
jal ra,127f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
127: addi sp,sp,-16
sd ra,0(sp)
jal ra,128f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
128: addi sp,sp,-16
sd ra,0(sp)
jal ra,129f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
129: addi sp,sp,-16
sd ra,0(sp)
jal ra,130f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
130: addi sp,sp,-16
sd ra,0(sp)
jal ra,131f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
131: addi sp,sp,-16
sd ra,0(sp)
jal ra,132f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
132: addi sp,sp,-16
sd ra,0(sp)
jal ra,133f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
133: addi sp,sp,-16
sd ra,0(sp)
jal ra,134f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
134: addi sp,sp,-16
sd ra,0(sp)
jal ra,135f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
135: addi sp,sp,-16
sd ra,0(sp)
jal ra,136f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
136: addi sp,sp,-16
sd ra,0(sp)
jal ra,137f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
137: addi sp,sp,-16
sd ra,0(sp)
jal ra,138f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
138: addi sp,sp,-16
sd ra,0(sp)
jal ra,139f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
139: addi sp,sp,-16
sd ra,0(sp)
jal ra,140f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
140: addi sp,sp,-16
sd ra,0(sp)
jal ra,141f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
141: addi sp,sp,-16
sd ra,0(sp)
jal ra,142f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
142: addi sp,sp,-16
sd ra,0(sp)
jal ra,143f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
143: addi sp,sp,-16
sd ra,0(sp)
jal ra,144f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
144: addi sp,sp,-16
sd ra,0(sp)
jal ra,145f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
145: addi sp,sp,-16
sd ra,0(sp)
jal ra,146f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
146: addi sp,sp,-16
sd ra,0(sp)
jal ra,147f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
147: addi sp,sp,-16
sd ra,0(sp)
jal ra,148f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
148: addi sp,sp,-16
sd ra,0(sp)
jal ra,149f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
149: addi sp,sp,-16
sd ra,0(sp)
jal ra,150f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
150: addi sp,sp,-16
sd ra,0(sp)
jal ra,151f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
151: addi sp,sp,-16
sd ra,0(sp)
jal ra,152f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
152: addi sp,sp,-16
sd ra,0(sp)
jal ra,153f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
153: addi sp,sp,-16
sd ra,0(sp)
jal ra,154f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
154: addi sp,sp,-16
sd ra,0(sp)
jal ra,155f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
155: addi sp,sp,-16
sd ra,0(sp)
jal ra,156f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
156: addi sp,sp,-16
sd ra,0(sp)
jal ra,157f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
157: addi sp,sp,-16
sd ra,0(sp)
jal ra,158f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
158: addi sp,sp,-16
sd ra,0(sp)
jal ra,159f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
159: addi sp,sp,-16
sd ra,0(sp)
jal ra,160f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
160: addi sp,sp,-16
sd ra,0(sp)
jal ra,161f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
161: addi sp,sp,-16
sd ra,0(sp)
jal ra,162f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
162: addi sp,sp,-16
sd ra,0(sp)
jal ra,163f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
163: addi sp,sp,-16
sd ra,0(sp)
jal ra,164f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
164: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_65
n_jr_65:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
jal t4,112f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
112: addi sp,sp,-16
sd t4,0(sp)
jal t4,113f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
113: addi sp,sp,-16
sd t4,0(sp)
jal t4,114f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
114: addi sp,sp,-16
sd t4,0(sp)
jal t4,115f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
115: addi sp,sp,-16
sd t4,0(sp)
jal t4,116f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
116: addi sp,sp,-16
sd t4,0(sp)
jal t4,117f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
117: addi sp,sp,-16
sd t4,0(sp)
jal t4,118f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
118: addi sp,sp,-16
sd t4,0(sp)
jal t4,119f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
119: addi sp,sp,-16
sd t4,0(sp)
jal t4,120f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
120: addi sp,sp,-16
sd t4,0(sp)
jal t4,121f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
121: addi sp,sp,-16
sd t4,0(sp)
jal t4,122f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
122: addi sp,sp,-16
sd t4,0(sp)
jal t4,123f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
123: addi sp,sp,-16
sd t4,0(sp)
jal t4,124f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
124: addi sp,sp,-16
sd t4,0(sp)
jal t4,125f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
125: addi sp,sp,-16
sd t4,0(sp)
jal t4,126f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
126: addi sp,sp,-16
sd t4,0(sp)
jal t4,127f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
127: addi sp,sp,-16
sd t4,0(sp)
jal t4,128f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
128: addi sp,sp,-16
sd t4,0(sp)
jal t4,129f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
129: addi sp,sp,-16
sd t4,0(sp)
jal t4,130f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
130: addi sp,sp,-16
sd t4,0(sp)
jal t4,131f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
131: addi sp,sp,-16
sd t4,0(sp)
jal t4,132f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
132: addi sp,sp,-16
sd t4,0(sp)
jal t4,133f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
133: addi sp,sp,-16
sd t4,0(sp)
jal t4,134f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
134: addi sp,sp,-16
sd t4,0(sp)
jal t4,135f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
135: addi sp,sp,-16
sd t4,0(sp)
jal t4,136f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
136: addi sp,sp,-16
sd t4,0(sp)
jal t4,137f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
137: addi sp,sp,-16
sd t4,0(sp)
jal t4,138f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
138: addi sp,sp,-16
sd t4,0(sp)
jal t4,139f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
139: addi sp,sp,-16
sd t4,0(sp)
jal t4,140f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
140: addi sp,sp,-16
sd t4,0(sp)
jal t4,141f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
141: addi sp,sp,-16
sd t4,0(sp)
jal t4,142f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
142: addi sp,sp,-16
sd t4,0(sp)
jal t4,143f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
143: addi sp,sp,-16
sd t4,0(sp)
jal t4,144f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
144: addi sp,sp,-16
sd t4,0(sp)
jal t4,145f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
145: addi sp,sp,-16
sd t4,0(sp)
jal t4,146f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
146: addi sp,sp,-16
sd t4,0(sp)
jal t4,147f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
147: addi sp,sp,-16
sd t4,0(sp)
jal t4,148f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
148: addi sp,sp,-16
sd t4,0(sp)
jal t4,149f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
149: addi sp,sp,-16
sd t4,0(sp)
jal t4,150f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
150: addi sp,sp,-16
sd t4,0(sp)
jal t4,151f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
151: addi sp,sp,-16
sd t4,0(sp)
jal t4,152f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
152: addi sp,sp,-16
sd t4,0(sp)
jal t4,153f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
153: addi sp,sp,-16
sd t4,0(sp)
jal t4,154f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
154: addi sp,sp,-16
sd t4,0(sp)
jal t4,155f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
155: addi sp,sp,-16
sd t4,0(sp)
jal t4,156f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
156: addi sp,sp,-16
sd t4,0(sp)
jal t4,157f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
157: addi sp,sp,-16
sd t4,0(sp)
jal t4,158f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
158: addi sp,sp,-16
sd t4,0(sp)
jal t4,159f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
159: addi sp,sp,-16
sd t4,0(sp)
jal t4,160f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
160: addi sp,sp,-16
sd t4,0(sp)
jal t4,161f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
161: addi sp,sp,-16
sd t4,0(sp)
jal t4,162f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
162: addi sp,sp,-16
sd t4,0(sp)
jal t4,163f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
163: addi sp,sp,-16
sd t4,0(sp)
jal t4,164f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
164: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl n_ret_80
n_ret_80:
mv a6,ra
1: jal ra,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd ra,0(sp)
jal ra,101f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
101: addi sp,sp,-16
sd ra,0(sp)
jal ra,102f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
102: addi sp,sp,-16
sd ra,0(sp)
jal ra,103f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
103: addi sp,sp,-16
sd ra,0(sp)
jal ra,104f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
104: addi sp,sp,-16
sd ra,0(sp)
jal ra,105f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
105: addi sp,sp,-16
sd ra,0(sp)
jal ra,106f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
106: addi sp,sp,-16
sd ra,0(sp)
jal ra,107f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
107: addi sp,sp,-16
sd ra,0(sp)
jal ra,108f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
108: addi sp,sp,-16
sd ra,0(sp)
jal ra,109f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
109: addi sp,sp,-16
sd ra,0(sp)
jal ra,110f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
110: addi sp,sp,-16
sd ra,0(sp)
jal ra,111f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
111: addi sp,sp,-16
sd ra,0(sp)
jal ra,112f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
112: addi sp,sp,-16
sd ra,0(sp)
jal ra,113f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
113: addi sp,sp,-16
sd ra,0(sp)
jal ra,114f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
114: addi sp,sp,-16
sd ra,0(sp)
jal ra,115f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
115: addi sp,sp,-16
sd ra,0(sp)
jal ra,116f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
116: addi sp,sp,-16
sd ra,0(sp)
jal ra,117f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
117: addi sp,sp,-16
sd ra,0(sp)
jal ra,118f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
118: addi sp,sp,-16
sd ra,0(sp)
jal ra,119f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
119: addi sp,sp,-16
sd ra,0(sp)
jal ra,120f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
120: addi sp,sp,-16
sd ra,0(sp)
jal ra,121f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
121: addi sp,sp,-16
sd ra,0(sp)
jal ra,122f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
122: addi sp,sp,-16
sd ra,0(sp)
jal ra,123f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
123: addi sp,sp,-16
sd ra,0(sp)
jal ra,124f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
124: addi sp,sp,-16
sd ra,0(sp)
jal ra,125f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
125: addi sp,sp,-16
sd ra,0(sp)
jal ra,126f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
126: addi sp,sp,-16
sd ra,0(sp)
jal ra,127f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
127: addi sp,sp,-16
sd ra,0(sp)
jal ra,128f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
128: addi sp,sp,-16
sd ra,0(sp)
jal ra,129f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
129: addi sp,sp,-16
sd ra,0(sp)
jal ra,130f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
130: addi sp,sp,-16
sd ra,0(sp)
jal ra,131f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
131: addi sp,sp,-16
sd ra,0(sp)
jal ra,132f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
132: addi sp,sp,-16
sd ra,0(sp)
jal ra,133f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
133: addi sp,sp,-16
sd ra,0(sp)
jal ra,134f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
134: addi sp,sp,-16
sd ra,0(sp)
jal ra,135f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
135: addi sp,sp,-16
sd ra,0(sp)
jal ra,136f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
136: addi sp,sp,-16
sd ra,0(sp)
jal ra,137f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
137: addi sp,sp,-16
sd ra,0(sp)
jal ra,138f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
138: addi sp,sp,-16
sd ra,0(sp)
jal ra,139f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
139: addi sp,sp,-16
sd ra,0(sp)
jal ra,140f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
140: addi sp,sp,-16
sd ra,0(sp)
jal ra,141f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
141: addi sp,sp,-16
sd ra,0(sp)
jal ra,142f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
142: addi sp,sp,-16
sd ra,0(sp)
jal ra,143f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
143: addi sp,sp,-16
sd ra,0(sp)
jal ra,144f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
144: addi sp,sp,-16
sd ra,0(sp)
jal ra,145f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
145: addi sp,sp,-16
sd ra,0(sp)
jal ra,146f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
146: addi sp,sp,-16
sd ra,0(sp)
jal ra,147f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
147: addi sp,sp,-16
sd ra,0(sp)
jal ra,148f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
148: addi sp,sp,-16
sd ra,0(sp)
jal ra,149f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
149: addi sp,sp,-16
sd ra,0(sp)
jal ra,150f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
150: addi sp,sp,-16
sd ra,0(sp)
jal ra,151f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
151: addi sp,sp,-16
sd ra,0(sp)
jal ra,152f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
152: addi sp,sp,-16
sd ra,0(sp)
jal ra,153f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
153: addi sp,sp,-16
sd ra,0(sp)
jal ra,154f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
154: addi sp,sp,-16
sd ra,0(sp)
jal ra,155f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
155: addi sp,sp,-16
sd ra,0(sp)
jal ra,156f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
156: addi sp,sp,-16
sd ra,0(sp)
jal ra,157f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
157: addi sp,sp,-16
sd ra,0(sp)
jal ra,158f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
158: addi sp,sp,-16
sd ra,0(sp)
jal ra,159f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
159: addi sp,sp,-16
sd ra,0(sp)
jal ra,160f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
160: addi sp,sp,-16
sd ra,0(sp)
jal ra,161f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
161: addi sp,sp,-16
sd ra,0(sp)
jal ra,162f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
162: addi sp,sp,-16
sd ra,0(sp)
jal ra,163f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
163: addi sp,sp,-16
sd ra,0(sp)
jal ra,164f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
164: addi sp,sp,-16
sd ra,0(sp)
jal ra,165f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
165: addi sp,sp,-16
sd ra,0(sp)
jal ra,166f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
166: addi sp,sp,-16
sd ra,0(sp)
jal ra,167f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
167: addi sp,sp,-16
sd ra,0(sp)
jal ra,168f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
168: addi sp,sp,-16
sd ra,0(sp)
jal ra,169f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
169: addi sp,sp,-16
sd ra,0(sp)
jal ra,170f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
170: addi sp,sp,-16
sd ra,0(sp)
jal ra,171f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
171: addi sp,sp,-16
sd ra,0(sp)
jal ra,172f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
172: addi sp,sp,-16
sd ra,0(sp)
jal ra,173f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
173: addi sp,sp,-16
sd ra,0(sp)
jal ra,174f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
174: addi sp,sp,-16
sd ra,0(sp)
jal ra,175f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
175: addi sp,sp,-16
sd ra,0(sp)
jal ra,176f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
176: addi sp,sp,-16
sd ra,0(sp)
jal ra,177f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
177: addi sp,sp,-16
sd ra,0(sp)
jal ra,178f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
178: addi sp,sp,-16
sd ra,0(sp)
jal ra,179f
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
179: addi sp,sp,-16
sd ra,0(sp)
nop
ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 4096
.globl n_jr_80
n_jr_80:
mv a6,ra
1: jal t4,100f
addi a1,a1,-1
bnez a1,1b
jr a6
100: addi sp,sp,-16
sd t4,0(sp)
jal t4,101f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
101: addi sp,sp,-16
sd t4,0(sp)
jal t4,102f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
102: addi sp,sp,-16
sd t4,0(sp)
jal t4,103f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
103: addi sp,sp,-16
sd t4,0(sp)
jal t4,104f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
104: addi sp,sp,-16
sd t4,0(sp)
jal t4,105f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
105: addi sp,sp,-16
sd t4,0(sp)
jal t4,106f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
106: addi sp,sp,-16
sd t4,0(sp)
jal t4,107f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
107: addi sp,sp,-16
sd t4,0(sp)
jal t4,108f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
108: addi sp,sp,-16
sd t4,0(sp)
jal t4,109f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
109: addi sp,sp,-16
sd t4,0(sp)
jal t4,110f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
110: addi sp,sp,-16
sd t4,0(sp)
jal t4,111f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
111: addi sp,sp,-16
sd t4,0(sp)
jal t4,112f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
112: addi sp,sp,-16
sd t4,0(sp)
jal t4,113f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
113: addi sp,sp,-16
sd t4,0(sp)
jal t4,114f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
114: addi sp,sp,-16
sd t4,0(sp)
jal t4,115f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
115: addi sp,sp,-16
sd t4,0(sp)
jal t4,116f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
116: addi sp,sp,-16
sd t4,0(sp)
jal t4,117f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
117: addi sp,sp,-16
sd t4,0(sp)
jal t4,118f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
118: addi sp,sp,-16
sd t4,0(sp)
jal t4,119f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
119: addi sp,sp,-16
sd t4,0(sp)
jal t4,120f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
120: addi sp,sp,-16
sd t4,0(sp)
jal t4,121f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
121: addi sp,sp,-16
sd t4,0(sp)
jal t4,122f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
122: addi sp,sp,-16
sd t4,0(sp)
jal t4,123f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
123: addi sp,sp,-16
sd t4,0(sp)
jal t4,124f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
124: addi sp,sp,-16
sd t4,0(sp)
jal t4,125f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
125: addi sp,sp,-16
sd t4,0(sp)
jal t4,126f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
126: addi sp,sp,-16
sd t4,0(sp)
jal t4,127f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
127: addi sp,sp,-16
sd t4,0(sp)
jal t4,128f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
128: addi sp,sp,-16
sd t4,0(sp)
jal t4,129f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
129: addi sp,sp,-16
sd t4,0(sp)
jal t4,130f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
130: addi sp,sp,-16
sd t4,0(sp)
jal t4,131f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
131: addi sp,sp,-16
sd t4,0(sp)
jal t4,132f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
132: addi sp,sp,-16
sd t4,0(sp)
jal t4,133f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
133: addi sp,sp,-16
sd t4,0(sp)
jal t4,134f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
134: addi sp,sp,-16
sd t4,0(sp)
jal t4,135f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
135: addi sp,sp,-16
sd t4,0(sp)
jal t4,136f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
136: addi sp,sp,-16
sd t4,0(sp)
jal t4,137f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
137: addi sp,sp,-16
sd t4,0(sp)
jal t4,138f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
138: addi sp,sp,-16
sd t4,0(sp)
jal t4,139f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
139: addi sp,sp,-16
sd t4,0(sp)
jal t4,140f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
140: addi sp,sp,-16
sd t4,0(sp)
jal t4,141f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
141: addi sp,sp,-16
sd t4,0(sp)
jal t4,142f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
142: addi sp,sp,-16
sd t4,0(sp)
jal t4,143f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
143: addi sp,sp,-16
sd t4,0(sp)
jal t4,144f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
144: addi sp,sp,-16
sd t4,0(sp)
jal t4,145f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
145: addi sp,sp,-16
sd t4,0(sp)
jal t4,146f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
146: addi sp,sp,-16
sd t4,0(sp)
jal t4,147f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
147: addi sp,sp,-16
sd t4,0(sp)
jal t4,148f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
148: addi sp,sp,-16
sd t4,0(sp)
jal t4,149f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
149: addi sp,sp,-16
sd t4,0(sp)
jal t4,150f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
150: addi sp,sp,-16
sd t4,0(sp)
jal t4,151f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
151: addi sp,sp,-16
sd t4,0(sp)
jal t4,152f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
152: addi sp,sp,-16
sd t4,0(sp)
jal t4,153f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
153: addi sp,sp,-16
sd t4,0(sp)
jal t4,154f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
154: addi sp,sp,-16
sd t4,0(sp)
jal t4,155f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
155: addi sp,sp,-16
sd t4,0(sp)
jal t4,156f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
156: addi sp,sp,-16
sd t4,0(sp)
jal t4,157f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
157: addi sp,sp,-16
sd t4,0(sp)
jal t4,158f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
158: addi sp,sp,-16
sd t4,0(sp)
jal t4,159f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
159: addi sp,sp,-16
sd t4,0(sp)
jal t4,160f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
160: addi sp,sp,-16
sd t4,0(sp)
jal t4,161f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
161: addi sp,sp,-16
sd t4,0(sp)
jal t4,162f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
162: addi sp,sp,-16
sd t4,0(sp)
jal t4,163f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
163: addi sp,sp,-16
sd t4,0(sp)
jal t4,164f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
164: addi sp,sp,-16
sd t4,0(sp)
jal t4,165f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
165: addi sp,sp,-16
sd t4,0(sp)
jal t4,166f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
166: addi sp,sp,-16
sd t4,0(sp)
jal t4,167f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
167: addi sp,sp,-16
sd t4,0(sp)
jal t4,168f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
168: addi sp,sp,-16
sd t4,0(sp)
jal t4,169f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
169: addi sp,sp,-16
sd t4,0(sp)
jal t4,170f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
170: addi sp,sp,-16
sd t4,0(sp)
jal t4,171f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
171: addi sp,sp,-16
sd t4,0(sp)
jal t4,172f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
172: addi sp,sp,-16
sd t4,0(sp)
jal t4,173f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
173: addi sp,sp,-16
sd t4,0(sp)
jal t4,174f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
174: addi sp,sp,-16
sd t4,0(sp)
jal t4,175f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
175: addi sp,sp,-16
sd t4,0(sp)
jal t4,176f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
176: addi sp,sp,-16
sd t4,0(sp)
jal t4,177f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
177: addi sp,sp,-16
sd t4,0(sp)
jal t4,178f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
178: addi sp,sp,-16
sd t4,0(sp)
jal t4,179f
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
179: addi sp,sp,-16
sd t4,0(sp)
nop
ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 4096
.globl j_8_8
j_8_8:
1:
.rept 8
j .+8
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_8_16
j_8_16:
1:
.rept 16
j .+8
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_8_32
j_8_32:
1:
.rept 32
j .+8
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_8_48
j_8_48:
1:
.rept 48
j .+8
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_8_64
j_8_64:
1:
.rept 64
j .+8
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_8_96
j_8_96:
1:
.rept 96
j .+8
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_8_128
j_8_128:
1:
.rept 128
j .+8
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_8_192
j_8_192:
1:
.rept 192
j .+8
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_8_256
j_8_256:
1:
.rept 256
j .+8
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_8_512
j_8_512:
1:
.rept 512
j .+8
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_16_8
j_16_8:
1:
.rept 8
j .+16
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_16_16
j_16_16:
1:
.rept 16
j .+16
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_16_32
j_16_32:
1:
.rept 32
j .+16
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_16_48
j_16_48:
1:
.rept 48
j .+16
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_16_64
j_16_64:
1:
.rept 64
j .+16
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_16_96
j_16_96:
1:
.rept 96
j .+16
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_16_128
j_16_128:
1:
.rept 128
j .+16
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_16_192
j_16_192:
1:
.rept 192
j .+16
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_16_256
j_16_256:
1:
.rept 256
j .+16
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_16_512
j_16_512:
1:
.rept 512
j .+16
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_32_8
j_32_8:
1:
.rept 8
j .+32
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_32_16
j_32_16:
1:
.rept 16
j .+32
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_32_32
j_32_32:
1:
.rept 32
j .+32
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_32_48
j_32_48:
1:
.rept 48
j .+32
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_32_64
j_32_64:
1:
.rept 64
j .+32
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_32_96
j_32_96:
1:
.rept 96
j .+32
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_32_128
j_32_128:
1:
.rept 128
j .+32
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_32_192
j_32_192:
1:
.rept 192
j .+32
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_32_256
j_32_256:
1:
.rept 256
j .+32
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_32_512
j_32_512:
1:
.rept 512
j .+32
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_64_8
j_64_8:
1:
.rept 8
j .+64
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_64_16
j_64_16:
1:
.rept 16
j .+64
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_64_32
j_64_32:
1:
.rept 32
j .+64
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_64_48
j_64_48:
1:
.rept 48
j .+64
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_64_64
j_64_64:
1:
.rept 64
j .+64
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_64_96
j_64_96:
1:
.rept 96
j .+64
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_64_128
j_64_128:
1:
.rept 128
j .+64
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_64_192
j_64_192:
1:
.rept 192
j .+64
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_64_256
j_64_256:
1:
.rept 256
j .+64
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 4096
.globl j_64_512
j_64_512:
1:
.rept 512
j .+64
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.section .note.GNU-stack,"",@progbits
