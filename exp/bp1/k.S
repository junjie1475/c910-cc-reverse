.option norvc
.text
.balign 64
.globl cond6
cond6:
1: ld t0,0(a0)
addi a0,a0,8
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
bnez t0,2f
nop
2: nop
addi a1,a1,-1
bnez a1,1b
ret
.balign 64
.globl nobr6
nobr6:
1: ld t0,0(a0)
addi a0,a0,8
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
snez t0,t0
nop
2: nop
addi a1,a1,-1
bnez a1,1b
ret
.balign 64
.globl cond0
cond0:
1: ld t0,0(a0)
addi a0,a0,8
bnez t0,2f
nop
2: nop
addi a1,a1,-1
bnez a1,1b
ret
.balign 64
.globl nobr0
nobr0:
1: ld t0,0(a0)
addi a0,a0,8
snez t0,t0
nop
2: nop
addi a1,a1,-1
bnez a1,1b
ret
.balign 64
.globl ind
ind:
la a5,8f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
mul t3,t3,a3
mul t3,t3,a3
mul t3,t3,a3
mul t3,t3,a3
mul t3,t3,a3
mul t3,t3,a3
jr t3
.balign 16
8:
9: j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
7:
addi a1,a1,-1
bnez a1,1b
ret
.balign 64
.globl dir
dir:
la a5,8f
1: ld t3,0(a0)
addi a0,a0,8
slli t3,t3,4
add t3,t3,a5
mul t3,t3,a3
mul t3,t3,a3
mul t3,t3,a3
mul t3,t3,a3
mul t3,t3,a3
mul t3,t3,a3
j 9f
.balign 16
8:
9: j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
j 7f
nop
nop
nop
7:
addi a1,a1,-1
bnez a1,1b
ret
.balign 64
.globl ras_ok
ras_ok:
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
.balign 64
.globl ras_nohint
ras_nohint:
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
.balign 64
.globl ras_mis
ras_mis:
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
.balign 64
.globl ras_nohint_const
ras_nohint_const:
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
mv t4,a7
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
.balign 64
.globl rec_ra
rec_ra:
mv a6,ra
1: mv t5,a2
jal ra,5f
addi a1,a1,-1
bnez a1,1b
jr a6
5: addi sp,sp,-16
sd ra,0(sp)
addi t5,t5,-1
beqz t5,4f
ld t0,0(a0)
addi a0,a0,8
beqz t0,3f
jal ra,5b
j 4f
nop
3: jal ra,5b
nop
4: ld ra,0(sp)
addi sp,sp,16
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
mul ra,ra,a3
jr ra
.balign 64
.globl rec_t4
rec_t4:
mv a6,ra
1: mv t5,a2
jal t4,5f
addi a1,a1,-1
bnez a1,1b
jr a6
5: addi sp,sp,-16
sd t4,0(sp)
addi t5,t5,-1
beqz t5,4f
ld t0,0(a0)
addi a0,a0,8
beqz t0,3f
jal t4,5b
j 4f
nop
3: jal t4,5b
nop
4: ld t4,0(sp)
addi sp,sp,16
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
mul t4,t4,a3
jr t4
.balign 64
.globl jd16
jd16:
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
.balign 64
.globl nd16
nd16:
1:
.rept 16
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl cb16
cb16:
1:
.rept 16
mul t0,a3,a4
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
bnez t0,.+12
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl jd64
jd64:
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
.balign 64
.globl nd64
nd64:
1:
.rept 64
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl cb64
cb64:
1:
.rept 64
mul t0,a3,a4
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
bnez t0,.+12
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl jd256
jd256:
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
.balign 64
.globl nd256
nd256:
1:
.rept 256
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl cb256
cb256:
1:
.rept 256
mul t0,a3,a4
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
bnez t0,.+12
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl jd512
jd512:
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
.balign 64
.globl nd512
nd512:
1:
.rept 512
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl cb512
cb512:
1:
.rept 512
mul t0,a3,a4
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
bnez t0,.+12
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl jd1024
jd1024:
1:
.rept 1024
j .+8
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl nd1024
nd1024:
1:
.rept 1024
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl cb1024
cb1024:
1:
.rept 1024
mul t0,a3,a4
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
bnez t0,.+12
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl jd2048
jd2048:
1:
.rept 2048
j .+8
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl nd2048
nd2048:
1:
.rept 2048
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl cb2048
cb2048:
1:
.rept 2048
mul t0,a3,a4
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
bnez t0,.+12
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl jd4096
jd4096:
1:
.rept 4096
j .+8
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl nd4096
nd4096:
1:
.rept 4096
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl cb4096
cb4096:
1:
.rept 4096
mul t0,a3,a4
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
bnez t0,.+12
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl jd8192
jd8192:
1:
.rept 8192
j .+8
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl nd8192
nd8192:
1:
.rept 8192
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl cb8192
cb8192:
1:
.rept 8192
mul t0,a3,a4
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
mul t0,t0,a3
bnez t0,.+12
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl jd16384
jd16384:
1:
.rept 16384
j .+8
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.balign 64
.globl nd16384
nd16384:
1:
.rept 16384
nop
nop
.endr
addi a1,a1,-1
beqz a1,2f
la t6,1b
jr t6
2: ret
.section .note.GNU-stack,"",@progbits
