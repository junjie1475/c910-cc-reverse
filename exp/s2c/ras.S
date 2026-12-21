        .option norvc
        .text
# jump chain: 64 taken unconditional jumps
        .globl jchain
jchain:
        .rept 64
        j 1f
1:
        .endr
        ret

# RAS test: a0 = action id, a1 = parity. Returns cycles across 4 returns.
        .globl ras_test
        .globl ras_t0
ras_test:
        addi sp, sp, -32
        sd ra, 0(sp)
        sd s0, 8(sp)
        sd s1, 16(sp)
        mv s0, a0
        mv s1, a1
        beqz s1, 1f
        jal ra, ras_l1
        j 2f
1:      jal ra, ras_l1
2:      csrr t1, cycle
        la t2, ras_t0
        ld t0, 0(t2)
        sub a0, t1, t0
        ld ra, 0(sp)
        ld s0, 8(sp)
        ld s1, 16(sp)
        addi sp, sp, 32
        ret
.macro RASLVL name, next
\name:
        addi sp, sp, -16
        sd ra, 0(sp)
        beqz s1, 1f
        jal ra, \next
        j 2f
1:      jal ra, \next
2:      ld ra, 0(sp)
        addi sp, sp, 16
        ret
.endm
        RASLVL ras_l1, ras_l2
        RASLVL ras_l2, ras_l3
        RASLVL ras_l3, ras_l4
ras_l4:
        addi sp, sp, -16
        sd ra, 0(sp)
        mv a0, s0
        call do_action
        ld ra, 0(sp)
        la t2, ras_t0
        csrr t1, cycle
        sd t1, 0(t2)
        addi sp, sp, 16
        ret
# RAS garbage: 32 calls that never return (stub jumps back)
        .globl ras_garbage
ras_garbage:
        mv t3, ra
        .rept 32
        jal ra, ras_stub
        .endr
        mv ra, t3
        ret
ras_stub:
        mv t5, ra
        jr t5           # rs1=x30: not a return hint, RAS not popped
        .data
        .p2align 3
ras_t0: .dword 0
