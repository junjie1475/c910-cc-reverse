.text
.balign 64
.globl w_loop
w_loop:
li t0,1000
1: addi t0,t0,-1
bnez t0,1b
ret
.balign 64
.globl w_randbr
w_randbr:
li t0,1000
li t3,0xB400
1: andi t1,a0,1
srli a0,a0,1
beqz t1,2f
xor a0,a0,t3
2:
andi t2,a0,1
beqz t2,3f
addi t4,t4,1
3:
addi t0,t0,-1
bnez t0,1b
ret
.balign 64
.globl w_randind
w_randind:
li t0,1000
li t3,0xB400
la t5,4f
1: andi t1,a0,1
srli a0,a0,1
neg t1,t1
and t1,t1,t3
xor a0,a0,t1
andi t2,a0,1
slli t2,t2,6
add t2,t2,t5
jr t2
.balign 64
4: addi t4,t4,1
j 5f
.balign 64
addi t4,t4,2
j 5f
5: addi t0,t0,-1
bnez t0,1b
ret
.balign 64
.globl w_retmis
w_retmis:
mv t6,ra
li t0,1000
1: call 6f
j 7f
6: la ra,7f
ret
7: addi t0,t0,-1
bnez t0,1b
mv ra,t6
ret
.balign 64
.globl w_retok
w_retok:
mv t6,ra
li t0,1000
1: call 6f
j 7f
6: ret
7: addi t0,t0,-1
bnez t0,1b
mv ra,t6
ret
.balign 64
.globl w_l1miss
w_l1miss:
li t0,1000
li t1,4160
1: ld t2,0(a0)
add a0,a0,t1
addi t0,t0,-1
bnez t0,1b
ret
.balign 64
.globl w_jumps
w_jumps:
li t0,1000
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
