    .text
    .option norvc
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

    .globl cond_alu
cond_alu:
    li t2, 0
1:  and t0, a0, a1
    beqz t0, 2f
    addi t2, t2, 1
2:  addi a0, a0, -1
    bnez a0, 1b
    mv a0, t2
    ret

    .globl site8_R
site8_R:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
    mv a3, a2
    la a4, site8_R_tbl
1:  lbu t0, 0(a0)
    slli t3, t0, 3
    add t3, t3, a4
    ld t1, 0(t3)
    jr t1
    .balign 16
site8_R_s0: jal ra, site8_R_f
    j site8_R_c
    .balign 16
site8_R_s1: jal ra, site8_R_f
    j site8_R_c
    .balign 16
site8_R_s2: jal ra, site8_R_f
    j site8_R_c
    .balign 16
site8_R_s3: jal ra, site8_R_f
    j site8_R_c
    .balign 16
site8_R_s4: jal ra, site8_R_f
    j site8_R_c
    .balign 16
site8_R_s5: jal ra, site8_R_f
    j site8_R_c
    .balign 16
site8_R_s6: jal ra, site8_R_f
    j site8_R_c
    .balign 16
site8_R_s7: jal ra, site8_R_f
    j site8_R_c
    .balign 16
site8_R_c:
    addi a0, a0, 1
    addi a1, a1, -1
    bnez a1, 1b
    mv a0, t2
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .balign 64
site8_R_f:
    addi t2, t2, 1
    beqz a3, 7f
    mv t4, a3
6:  addi t4, t4, -1
    bnez t4, 6b
7:
    ret
    .globl site8_J
site8_J:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
    mv a3, a2
    la a4, site8_J_tbl
1:  lbu t0, 0(a0)
    slli t3, t0, 3
    add t3, t3, a4
    ld t1, 0(t3)
    jr t1
    .balign 16
site8_J_s0: jal ra, site8_J_f
    j site8_J_c
    .balign 16
site8_J_s1: jal ra, site8_J_f
    j site8_J_c
    .balign 16
site8_J_s2: jal ra, site8_J_f
    j site8_J_c
    .balign 16
site8_J_s3: jal ra, site8_J_f
    j site8_J_c
    .balign 16
site8_J_s4: jal ra, site8_J_f
    j site8_J_c
    .balign 16
site8_J_s5: jal ra, site8_J_f
    j site8_J_c
    .balign 16
site8_J_s6: jal ra, site8_J_f
    j site8_J_c
    .balign 16
site8_J_s7: jal ra, site8_J_f
    j site8_J_c
    .balign 16
site8_J_c:
    addi a0, a0, 1
    addi a1, a1, -1
    bnez a1, 1b
    mv a0, t2
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .balign 64
site8_J_f:
    addi t2, t2, 1
    beqz a3, 7f
    mv t4, a3
6:  addi t4, t4, -1
    bnez t4, 6b
7:
    mv t1, ra
    jr t1
    .globl rasdepth
rasdepth:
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
    jal ra, g_25
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_25:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_26
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_26:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_27
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_27:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_28
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_28:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_29
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_29:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_30
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_30:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_31
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_31:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_32
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_32:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_33
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_33:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_34
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_34:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_35
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_35:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_36
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_36:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_37
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_37:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_38
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_38:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_39
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_39:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_40
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_40:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_41
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_41:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_42
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_42:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_43
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_43:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_44
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_44:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_45
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_45:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_46
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_46:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_47
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_47:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_48
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_48:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_49
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_49:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_50
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_50:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_51
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_51:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_52
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_52:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_53
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_53:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_54
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_54:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_55
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_55:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_56
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_56:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_57
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_57:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_58
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_58:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_59
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_59:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_60
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_60:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_61
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_61:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_62
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_62:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_63
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_63:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    jal ra, g_64
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .balign 32
g_64:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    nop
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret
    .globl jc_8_64
    .balign 64
jc_8_64:
    .rept 64
    j 1f
    .rept 1
    nop
    .endr
1:
    .endr
    ret
    .globl jc_8_80
    .balign 64
jc_8_80:
    .rept 80
    j 1f
    .rept 1
    nop
    .endr
1:
    .endr
    ret
    .globl jc_8_96
    .balign 64
jc_8_96:
    .rept 96
    j 1f
    .rept 1
    nop
    .endr
1:
    .endr
    ret
    .globl jc_8_112
    .balign 64
jc_8_112:
    .rept 112
    j 1f
    .rept 1
    nop
    .endr
1:
    .endr
    ret
    .globl jc_8_128
    .balign 64
jc_8_128:
    .rept 128
    j 1f
    .rept 1
    nop
    .endr
1:
    .endr
    ret
    .globl jc_8_144
    .balign 64
jc_8_144:
    .rept 144
    j 1f
    .rept 1
    nop
    .endr
1:
    .endr
    ret
    .globl jc_8_160
    .balign 64
jc_8_160:
    .rept 160
    j 1f
    .rept 1
    nop
    .endr
1:
    .endr
    ret
    .globl jc_8_176
    .balign 64
jc_8_176:
    .rept 176
    j 1f
    .rept 1
    nop
    .endr
1:
    .endr
    ret
    .globl jc_8_192
    .balign 64
jc_8_192:
    .rept 192
    j 1f
    .rept 1
    nop
    .endr
1:
    .endr
    ret
    .globl jc_8_224
    .balign 64
jc_8_224:
    .rept 224
    j 1f
    .rept 1
    nop
    .endr
1:
    .endr
    ret
    .globl jc_8_256
    .balign 64
jc_8_256:
    .rept 256
    j 1f
    .rept 1
    nop
    .endr
1:
    .endr
    ret
    .globl jc_16_64
    .balign 64
jc_16_64:
    .rept 64
    j 1f
    .rept 3
    nop
    .endr
1:
    .endr
    ret
    .globl jc_16_96
    .balign 64
jc_16_96:
    .rept 96
    j 1f
    .rept 3
    nop
    .endr
1:
    .endr
    ret
    .globl jc_16_128
    .balign 64
jc_16_128:
    .rept 128
    j 1f
    .rept 3
    nop
    .endr
1:
    .endr
    ret
    .globl jc_16_160
    .balign 64
jc_16_160:
    .rept 160
    j 1f
    .rept 3
    nop
    .endr
1:
    .endr
    ret
    .globl jc_16_192
    .balign 64
jc_16_192:
    .rept 192
    j 1f
    .rept 3
    nop
    .endr
1:
    .endr
    ret
    .globl jc_16_256
    .balign 64
jc_16_256:
    .rept 256
    j 1f
    .rept 3
    nop
    .endr
1:
    .endr
    ret
    .globl jc_64_32
    .balign 64
jc_64_32:
    .rept 32
    j 1f
    .rept 15
    nop
    .endr
1:
    .endr
    ret
    .globl jc_64_64
    .balign 64
jc_64_64:
    .rept 64
    j 1f
    .rept 15
    nop
    .endr
1:
    .endr
    ret
    .globl jc_64_96
    .balign 64
jc_64_96:
    .rept 96
    j 1f
    .rept 15
    nop
    .endr
1:
    .endr
    ret
    .globl jc_64_128
    .balign 64
jc_64_128:
    .rept 128
    j 1f
    .rept 15
    nop
    .endr
1:
    .endr
    ret
    .globl jc_64_192
    .balign 64
jc_64_192:
    .rept 192
    j 1f
    .rept 15
    nop
    .endr
1:
    .endr
    ret
    .globl jc_64_256
    .balign 64
jc_64_256:
    .rept 256
    j 1f
    .rept 15
    nop
    .endr
1:
    .endr
    ret
    .globl chain_0
    .balign 64
chain_0:
    ret
    .data
    .balign 8
site8_R_tbl:
    .dword site8_R_s0
    .dword site8_R_s1
    .dword site8_R_s2
    .dword site8_R_s3
    .dword site8_R_s4
    .dword site8_R_s5
    .dword site8_R_s6
    .dword site8_R_s7
site8_J_tbl:
    .dword site8_J_s0
    .dword site8_J_s1
    .dword site8_J_s2
    .dword site8_J_s3
    .dword site8_J_s4
    .dword site8_J_s5
    .dword site8_J_s6
    .dword site8_J_s7
