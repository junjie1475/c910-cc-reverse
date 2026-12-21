#ifndef RVC
    .option norvc
#endif
#ifndef PAD
#define PAD 0
#endif
    .text
    .globl probe_block
    .balign 4096
probe_block:
    li a1,0
    rdcycle t1
    sd t1,0(a2)
    .rept 4
    .rept 64
    lbu t0,0(a0)
    addi a0,a0,1
    bnez t0,1f
    addi a1,a1,1
1:
    .endr
    rdcycle t1
    addi a2,a2,8
    sd t1,0(a2)
    .endr
    mv a0,a1
    ret
    .balign 4
probe_end:
    .option norvc

# rewarm: straight-line loads over probe_block code and pats data (no branches)
    .globl rewarm
    .balign 64
rewarm:
    la t1, probe_block
    .rept 72
    ld t2,0(t1)
    addi t1,t1,64
    .endr
    la t1, pats
    .rept 40
    ld t2,0(t1)
    addi t1,t1,64
    .endr
    ret

    .globl wait_chain
    .balign 4096
wait_chain:
    .rept WAITN
    ld a0,0(a0)
    .endr
    ret

    .option push
    .option norvc
    .globl interf_base
    .balign 4096
interf_base:
    li a1,0
#ifdef IRVC
    .option rvc
#endif
    .rept 16384
    lbu t0,0(a0)
    addi a0,a0,1
    bnez t0,1f
    addi a1,a1,1
1:
    .rept IPAD
    nop
    .endr
    .endr
    .option norvc
    mv a0,a1
    ret
    .option pop
