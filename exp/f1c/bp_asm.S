    .text
    .option norvc
    .globl ind_loop
ind_loop:
    li t2, 0
    la a2, ind_loop_tbl
1:  lbu t0, 0(a0)
    slli t3, t0, 3
    add t3, t3, a2
    ld t1, 0(t3)
    jr t1
    .balign 16
ind_loop_t0: addi t2, t2, 1
    j ind_loop_c
    .balign 16
ind_loop_t1: addi t2, t2, 2
    j ind_loop_c
    .balign 16
ind_loop_t2: addi t2, t2, 3
    j ind_loop_c
    .balign 16
ind_loop_t3: addi t2, t2, 4
    j ind_loop_c
    .balign 16
ind_loop_t4: addi t2, t2, 5
    j ind_loop_c
    .balign 16
ind_loop_t5: addi t2, t2, 6
    j ind_loop_c
    .balign 16
ind_loop_t6: addi t2, t2, 7
    j ind_loop_c
    .balign 16
ind_loop_t7: addi t2, t2, 8
    j ind_loop_c
    .balign 16
ind_loop_c:
    addi a0, a0, 1
    addi a1, a1, -1
    bnez a1, 1b
    mv a0, t2
    ret


    .globl ret_loop_R
ret_loop_R:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
    mv a3, a2
1:  lbu t0, 0(a0)
    beqz t0, 3f
    .balign 16
2:  jal ra, ret_loop_R_f
    j 4f
    .balign 16
3:  jal ra, ret_loop_R_f
    j 4f
    .balign 16
4:  addi a0, a0, 1
    addi a1, a1, -1
    bnez a1, 1b
    mv a0, t2
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .balign 64
ret_loop_R_f:
    addi t2, t2, 1
    beqz a3, 7f
    mv t4, a3
6:  addi t4, t4, -1
    bnez t4, 6b
7:
    ret
    .globl ret_loop_J
ret_loop_J:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
    mv a3, a2
1:  lbu t0, 0(a0)
    beqz t0, 3f
    .balign 16
2:  jal ra, ret_loop_J_f
    j 4f
    .balign 16
3:  jal ra, ret_loop_J_f
    j 4f
    .balign 16
4:  addi a0, a0, 1
    addi a1, a1, -1
    bnez a1, 1b
    mv a0, t2
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .balign 64
ret_loop_J_f:
    addi t2, t2, 1
    beqz a3, 7f
    mv t4, a3
6:  addi t4, t4, -1
    bnez t4, 6b
7:
    mv t1, ra
    jr t1

    .globl rasnest
rasnest:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
1:  mv a3, a2
    lbu t0, 0(a0)
    beqz t0, 3f
    .balign 16
2:  jal ra, g_1
    j 4f
    .balign 16
3:  jal ra, g_1
    j 4f
    .balign 16
4:  addi a0, a0, 1
    addi a1, a1, -1
    bnez a1, 1b
    mv a0, t2
    ld ra, 8(sp)
    addi sp, sp, 16
    ret

    .balign 32
g_1:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_2
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_2:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_3
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_3:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_4
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_4:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_5
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_5:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_6
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_6:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_7
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_7:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_8
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_8:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_9
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_9:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_10
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_10:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_11
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_11:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_12
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_12:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_13
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_13:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_14
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_14:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_15
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_15:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_16
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_16:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_17
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_17:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_18
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_18:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_19
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_19:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_20
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_20:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_21
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_21:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_22
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_22:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_23
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_23:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_24
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_24:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_1:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_2:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_3:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_4:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_5:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_6:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_7:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_8:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_9:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_10:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_11:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_12:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_13:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_14:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_15:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_16:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_17:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_18:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_19:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_20:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_21:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_22:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_23:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
h_24:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz zero, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .globl rasseq_1
    .balign 64
rasseq_1:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
1:
    jal ra, h_1
    addi a1, a1, -1
    bnez a1, 1b
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .globl rasseq_2
    .balign 64
rasseq_2:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
1:
    jal ra, h_1
    jal ra, h_2
    addi a1, a1, -1
    bnez a1, 1b
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .globl rasseq_4
    .balign 64
rasseq_4:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
1:
    jal ra, h_1
    jal ra, h_2
    jal ra, h_3
    jal ra, h_4
    addi a1, a1, -1
    bnez a1, 1b
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .globl rasseq_6
    .balign 64
rasseq_6:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
1:
    jal ra, h_1
    jal ra, h_2
    jal ra, h_3
    jal ra, h_4
    jal ra, h_5
    jal ra, h_6
    addi a1, a1, -1
    bnez a1, 1b
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .globl rasseq_7
    .balign 64
rasseq_7:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
1:
    jal ra, h_1
    jal ra, h_2
    jal ra, h_3
    jal ra, h_4
    jal ra, h_5
    jal ra, h_6
    jal ra, h_7
    addi a1, a1, -1
    bnez a1, 1b
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .globl rasseq_8
    .balign 64
rasseq_8:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
1:
    jal ra, h_1
    jal ra, h_2
    jal ra, h_3
    jal ra, h_4
    jal ra, h_5
    jal ra, h_6
    jal ra, h_7
    jal ra, h_8
    addi a1, a1, -1
    bnez a1, 1b
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .globl rasseq_9
    .balign 64
rasseq_9:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
1:
    jal ra, h_1
    jal ra, h_2
    jal ra, h_3
    jal ra, h_4
    jal ra, h_5
    jal ra, h_6
    jal ra, h_7
    jal ra, h_8
    jal ra, h_9
    addi a1, a1, -1
    bnez a1, 1b
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .globl rasseq_10
    .balign 64
rasseq_10:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
1:
    jal ra, h_1
    jal ra, h_2
    jal ra, h_3
    jal ra, h_4
    jal ra, h_5
    jal ra, h_6
    jal ra, h_7
    jal ra, h_8
    jal ra, h_9
    jal ra, h_10
    addi a1, a1, -1
    bnez a1, 1b
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .globl rasseq_12
    .balign 64
rasseq_12:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
1:
    jal ra, h_1
    jal ra, h_2
    jal ra, h_3
    jal ra, h_4
    jal ra, h_5
    jal ra, h_6
    jal ra, h_7
    jal ra, h_8
    jal ra, h_9
    jal ra, h_10
    jal ra, h_11
    jal ra, h_12
    addi a1, a1, -1
    bnez a1, 1b
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .globl rasseq_16
    .balign 64
rasseq_16:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
1:
    jal ra, h_1
    jal ra, h_2
    jal ra, h_3
    jal ra, h_4
    jal ra, h_5
    jal ra, h_6
    jal ra, h_7
    jal ra, h_8
    jal ra, h_9
    jal ra, h_10
    jal ra, h_11
    jal ra, h_12
    jal ra, h_13
    jal ra, h_14
    jal ra, h_15
    jal ra, h_16
    addi a1, a1, -1
    bnez a1, 1b
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .globl rasseq_20
    .balign 64
rasseq_20:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
1:
    jal ra, h_1
    jal ra, h_2
    jal ra, h_3
    jal ra, h_4
    jal ra, h_5
    jal ra, h_6
    jal ra, h_7
    jal ra, h_8
    jal ra, h_9
    jal ra, h_10
    jal ra, h_11
    jal ra, h_12
    jal ra, h_13
    jal ra, h_14
    jal ra, h_15
    jal ra, h_16
    jal ra, h_17
    jal ra, h_18
    jal ra, h_19
    jal ra, h_20
    addi a1, a1, -1
    bnez a1, 1b
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .globl rasseq_24
    .balign 64
rasseq_24:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
1:
    jal ra, h_1
    jal ra, h_2
    jal ra, h_3
    jal ra, h_4
    jal ra, h_5
    jal ra, h_6
    jal ra, h_7
    jal ra, h_8
    jal ra, h_9
    jal ra, h_10
    jal ra, h_11
    jal ra, h_12
    jal ra, h_13
    jal ra, h_14
    jal ra, h_15
    jal ra, h_16
    jal ra, h_17
    jal ra, h_18
    jal ra, h_19
    jal ra, h_20
    jal ra, h_21
    jal ra, h_22
    jal ra, h_23
    jal ra, h_24
    addi a1, a1, -1
    bnez a1, 1b
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .data
    .balign 8
ind_loop_tbl:
    .dword ind_loop_t0
    .dword ind_loop_t1
    .dword ind_loop_t2
    .dword ind_loop_t3
    .dword ind_loop_t4
    .dword ind_loop_t5
    .dword ind_loop_t6
    .dword ind_loop_t7
