    .text
    .option norvc
    .option norelax
    .globl nestR
    .balign 512
nestR:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
1:  mv a3, a2
    lbu t0, 0(a0)
    beqz t0, 3f
    .balign 16
2:  jal ra, Rg_1
    j 4f
    .balign 16
3:  jal ra, Rg_1
    j 4f
    .balign 16
4:  addi a0, a0, 1
    addi a1, a1, -1
    bnez a1, 1b
    mv a0, t2
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .balign 128
    .balign 32
Rg_1:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_2
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_2:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_3
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_3:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_4
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_4:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_5
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_5:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_6
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_6:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_7
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_7:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_8
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_8:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_9
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_9:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_10
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_10:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_11
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_11:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_12
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_12:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_13
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_13:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_14
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_14:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_15
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_15:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_16
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_16:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_17
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_17:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_18
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_18:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_19
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_19:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_20
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_20:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_21
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_21:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_22
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_22:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_23
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_23:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Rg_24
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .balign 32
Rg_24:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    nop
    ret
    .globl nestJ
    .balign 512
nestJ:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
1:  mv a3, a2
    lbu t0, 0(a0)
    beqz t0, 3f
    .balign 16
2:  jal ra, Jg_1
    j 4f
    .balign 16
3:  jal ra, Jg_1
    j 4f
    .balign 16
4:  addi a0, a0, 1
    addi a1, a1, -1
    bnez a1, 1b
    mv a0, t2
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .balign 128
    .balign 32
Jg_1:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_2
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_2:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_3
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_3:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_4
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_4:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_5
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_5:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_6
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_6:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_7
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_7:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_8
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_8:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_9
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_9:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_10
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_10:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_11
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_11:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_12
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_12:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_13
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_13:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_14
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_14:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_15
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_15:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_16
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_16:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_17
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_17:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_18
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_18:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_19
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_19:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_20
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_20:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_21
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_21:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_22
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_22:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_23
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_23:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, Jg_24
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
    .balign 32
Jg_24:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    mv t1, ra
    jr t1
