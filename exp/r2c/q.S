.option norvc
.text
.globl q_run
.align 6
q_run:
 addi sp,sp,-48
 sd ra,40(sp)
 sd s11,32(sp)
 sd s10,24(sp)
 sd s9,16(sp)
 mv s11,a1
 mv s10,a2
 mv s9,a3
 rdcycle t1
 sd t1,88(s11)
 call q_1
 rdcycle t1
 sd t1,0(s11)
 ld s9,16(sp)
 ld s10,24(sp)
 ld s11,32(sp)
 ld ra,40(sp)
 addi sp,sp,48
 ret
.align 4
q_1:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,in_1
 call q_2
1:
 rdcycle t1
 sd t1,8(s11)
 ld ra,8(sp)
 addi sp,sp,16
 ret
in_1:
 ld t3,0(s10)
 li t4,1000003
 li t5,7
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 andi t4,t4,0
 add t3,t3,t4
 bnez t3,B_1
 j 1b
B_1:
 mv a1,s9
 beqz a1,1b
 call w_1
 j 1b
.align 4
q_2:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,in_2
 call q_3
1:
 rdcycle t1
 sd t1,16(s11)
 ld ra,8(sp)
 addi sp,sp,16
 ret
in_2:
 ld t3,0(s10)
 li t4,1000003
 li t5,7
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 andi t4,t4,0
 add t3,t3,t4
 bnez t3,B_2
 j 1b
B_2:
 mv a1,s9
 beqz a1,1b
 call w_1
 j 1b
.align 4
q_3:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,in_3
 call q_4
1:
 rdcycle t1
 sd t1,24(s11)
 ld ra,8(sp)
 addi sp,sp,16
 ret
in_3:
 ld t3,0(s10)
 li t4,1000003
 li t5,7
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 andi t4,t4,0
 add t3,t3,t4
 bnez t3,B_3
 j 1b
B_3:
 mv a1,s9
 beqz a1,1b
 call w_1
 j 1b
.align 4
q_4:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,in_4
 call q_5
1:
 rdcycle t1
 sd t1,32(s11)
 ld ra,8(sp)
 addi sp,sp,16
 ret
in_4:
 ld t3,0(s10)
 li t4,1000003
 li t5,7
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 andi t4,t4,0
 add t3,t3,t4
 bnez t3,B_4
 j 1b
B_4:
 mv a1,s9
 beqz a1,1b
 call w_1
 j 1b
.align 4
q_5:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,in_5
 call q_6
1:
 rdcycle t1
 sd t1,40(s11)
 ld ra,8(sp)
 addi sp,sp,16
 ret
in_5:
 ld t3,0(s10)
 li t4,1000003
 li t5,7
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 andi t4,t4,0
 add t3,t3,t4
 bnez t3,B_5
 j 1b
B_5:
 mv a1,s9
 beqz a1,1b
 call w_1
 j 1b
.align 4
q_6:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,in_6
 call q_7
1:
 rdcycle t1
 sd t1,48(s11)
 ld ra,8(sp)
 addi sp,sp,16
 ret
in_6:
 ld t3,0(s10)
 li t4,1000003
 li t5,7
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 andi t4,t4,0
 add t3,t3,t4
 bnez t3,B_6
 j 1b
B_6:
 mv a1,s9
 beqz a1,1b
 call w_1
 j 1b
.align 4
q_7:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,in_7
 call q_8
1:
 rdcycle t1
 sd t1,56(s11)
 ld ra,8(sp)
 addi sp,sp,16
 ret
in_7:
 ld t3,0(s10)
 li t4,1000003
 li t5,7
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 andi t4,t4,0
 add t3,t3,t4
 bnez t3,B_7
 j 1b
B_7:
 mv a1,s9
 beqz a1,1b
 call w_1
 j 1b
.align 4
q_8:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,in_8
 call q_9
1:
 rdcycle t1
 sd t1,64(s11)
 ld ra,8(sp)
 addi sp,sp,16
 ret
in_8:
 ld t3,0(s10)
 li t4,1000003
 li t5,7
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 andi t4,t4,0
 add t3,t3,t4
 bnez t3,B_8
 j 1b
B_8:
 mv a1,s9
 beqz a1,1b
 call w_1
 j 1b
.align 4
q_9:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,in_9
 call q_10
1:
 rdcycle t1
 sd t1,72(s11)
 ld ra,8(sp)
 addi sp,sp,16
 ret
in_9:
 ld t3,0(s10)
 li t4,1000003
 li t5,7
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 andi t4,t4,0
 add t3,t3,t4
 bnez t3,B_9
 j 1b
B_9:
 mv a1,s9
 beqz a1,1b
 call w_1
 j 1b
.align 4
q_10:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a0,a0,-1
 beqz a0,in_10
1:
 rdcycle t1
 sd t1,80(s11)
 ld ra,8(sp)
 addi sp,sp,16
 ret
in_10:
 ld t3,0(s10)
 li t4,1000003
 li t5,7
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 div t4,t4,t5
 andi t4,t4,0
 add t3,t3,t4
 bnez t3,B_10
 j 1b
B_10:
 mv a1,s9
 beqz a1,1b
 call w_1
 j 1b
.align 4
w_1:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a1,a1,-1
 beqz a1,2f
 call w_2
2:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.align 4
w_2:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a1,a1,-1
 beqz a1,2f
 call w_3
2:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.align 4
w_3:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a1,a1,-1
 beqz a1,2f
 call w_4
2:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.align 4
w_4:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a1,a1,-1
 beqz a1,2f
 call w_5
2:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.align 4
w_5:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a1,a1,-1
 beqz a1,2f
 call w_6
2:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.align 4
w_6:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a1,a1,-1
 beqz a1,2f
 call w_7
2:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.align 4
w_7:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a1,a1,-1
 beqz a1,2f
 call w_8
2:
 ld ra,8(sp)
 addi sp,sp,16
 ret
.align 4
w_8:
 addi sp,sp,-16
 sd ra,8(sp)
 addi a1,a1,-1
 beqz a1,2f
2:
 ld ra,8(sp)
 addi sp,sp,16
 ret
