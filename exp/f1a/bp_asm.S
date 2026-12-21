    .text
    .option norvc
    .globl addchain
addchain:
    li t0, 0
1:
    .rept 64
    addi t0, t0, 1
    .endr
    addi a0, a0, -1
    bnez a0, 1b
    mv a0, t0
    ret

    .globl cond_loop
cond_loop:
    li t2, 0
1:  lbu t0, 0(a0)
    beqz t0, 2f
    addi t2, t2, 1
2:  addi a0, a0, 1
    addi a1, a1, -1
    bnez a1, 1b
    mv a0, t2
    ret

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

    .globl ind_loop_h
ind_loop_h:
    li t2, 0
    la a2, ind_loop_h_tbl
1:  lbu t0, 0(a0)
    slli t3, t0, 3
    add t3, t3, a2
    ld t1, 0(t3)
    andi t4, t0, 1
    beqz t4, 5f
    addi t2, t2, 0
5:
    jr t1
    .balign 16
ind_loop_h_t0: addi t2, t2, 1
    j ind_loop_h_c
    .balign 16
ind_loop_h_t1: addi t2, t2, 2
    j ind_loop_h_c
    .balign 16
ind_loop_h_t2: addi t2, t2, 3
    j ind_loop_h_c
    .balign 16
ind_loop_h_t3: addi t2, t2, 4
    j ind_loop_h_c
    .balign 16
ind_loop_h_t4: addi t2, t2, 5
    j ind_loop_h_c
    .balign 16
ind_loop_h_t5: addi t2, t2, 6
    j ind_loop_h_c
    .balign 16
ind_loop_h_t6: addi t2, t2, 7
    j ind_loop_h_c
    .balign 16
ind_loop_h_t7: addi t2, t2, 8
    j ind_loop_h_c
    .balign 16
ind_loop_h_c:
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
    .globl jchain_16
    .balign 64
jchain_16:
    .rept 16
    j 1f
    nop
1:
    .endr
    ret
    .globl tchain_16
    .balign 64
tchain_16:
    .rept 16
    beqz zero, 1f
    nop
1:
    .endr
    ret
    .globl ntchain_16
    .balign 64
ntchain_16:
    .rept 16
    bnez zero, 1f
    nop
1:
    .endr
    ret

    .globl jchain_64
    .balign 64
jchain_64:
    .rept 64
    j 1f
    nop
1:
    .endr
    ret
    .globl tchain_64
    .balign 64
tchain_64:
    .rept 64
    beqz zero, 1f
    nop
1:
    .endr
    ret
    .globl ntchain_64
    .balign 64
ntchain_64:
    .rept 64
    bnez zero, 1f
    nop
1:
    .endr
    ret

    .globl jchain_256
    .balign 64
jchain_256:
    .rept 256
    j 1f
    nop
1:
    .endr
    ret
    .globl tchain_256
    .balign 64
tchain_256:
    .rept 256
    beqz zero, 1f
    nop
1:
    .endr
    ret
    .globl ntchain_256
    .balign 64
ntchain_256:
    .rept 256
    bnez zero, 1f
    nop
1:
    .endr
    ret

    .globl jchain_512
    .balign 64
jchain_512:
    .rept 512
    j 1f
    nop
1:
    .endr
    ret
    .globl tchain_512
    .balign 64
tchain_512:
    .rept 512
    beqz zero, 1f
    nop
1:
    .endr
    ret
    .globl ntchain_512
    .balign 64
ntchain_512:
    .rept 512
    bnez zero, 1f
    nop
1:
    .endr
    ret

    .globl jchain_1024
    .balign 64
jchain_1024:
    .rept 1024
    j 1f
    nop
1:
    .endr
    ret
    .globl tchain_1024
    .balign 64
tchain_1024:
    .rept 1024
    beqz zero, 1f
    nop
1:
    .endr
    ret
    .globl ntchain_1024
    .balign 64
ntchain_1024:
    .rept 1024
    bnez zero, 1f
    nop
1:
    .endr
    ret

    .globl jchain_2048
    .balign 64
jchain_2048:
    .rept 2048
    j 1f
    nop
1:
    .endr
    ret
    .globl tchain_2048
    .balign 64
tchain_2048:
    .rept 2048
    beqz zero, 1f
    nop
1:
    .endr
    ret
    .globl ntchain_2048
    .balign 64
ntchain_2048:
    .rept 2048
    bnez zero, 1f
    nop
1:
    .endr
    ret

    .globl jchain_4096
    .balign 64
jchain_4096:
    .rept 4096
    j 1f
    nop
1:
    .endr
    ret
    .globl tchain_4096
    .balign 64
tchain_4096:
    .rept 4096
    beqz zero, 1f
    nop
1:
    .endr
    ret
    .globl ntchain_4096
    .balign 64
ntchain_4096:
    .rept 4096
    bnez zero, 1f
    nop
1:
    .endr
    ret

    .globl jchain_8192
    .balign 64
jchain_8192:
    .rept 8192
    j 1f
    nop
1:
    .endr
    ret
    .globl tchain_8192
    .balign 64
tchain_8192:
    .rept 8192
    beqz zero, 1f
    nop
1:
    .endr
    ret
    .globl ntchain_8192
    .balign 64
ntchain_8192:
    .rept 8192
    bnez zero, 1f
    nop
1:
    .endr
    ret

    .globl chain_0
    .balign 64
chain_0:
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
ind_loop_h_tbl:
    .dword ind_loop_h_t0
    .dword ind_loop_h_t1
    .dword ind_loop_h_t2
    .dword ind_loop_h_t3
    .dword ind_loop_h_t4
    .dword ind_loop_h_t5
    .dword ind_loop_h_t6
    .dword ind_loop_h_t7
