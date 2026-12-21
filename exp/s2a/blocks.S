        .option norvc
        .text
# direction block: a0=byte array, a1=mask (0/1); site i taken iff (arr[i]^mask)==0
.macro DIRCHUNK
        .set i, 0
        .rept 2048
        lbu t0, i(a0)
        xor t0, t0, a1
        beqz t0, 1f
        addi a2, a2, 1
1:
        .set i, i+1
        .endr
.endm
.macro DIRBLOCK name, chunks, sites
        .globl \name
        .p2align 6
\name:
        .if \chunks
        .rept \chunks
        DIRCHUNK
        addi a0, a0, 2047
        addi a0, a0, 1
        .endr
        .else
        .set i, 0
        .rept \sites
        lbu t0, i(a0)
        xor t0, t0, a1
        beqz t0, 1f
        addi a2, a2, 1
1:
        .set i, i+1
        .endr
        .endif
        mv a0, a2
        ret
.endm
        DIRBLOCK dir_small, 0, 256
        DIRBLOCK dir_mid, 0, 1024
        DIRBLOCK dir_poll, 4, 0

# indirect block: a0=table (16B/site: [A,B]), a1=0 or 8. 128 sites.
        .globl ind_block
        .globl ind_start
        .p2align 6
ind_block:
        add t2, a0, a1
ind_start:
        .set i, 0
        .rept 128
        ld t1, (i*16)(t2)
        jalr x0, 0(t1)
        nop             # pad (pc+4, never the target)
        nop             # A target
        .set i, i+1     # B target = next site
        .endr
        ret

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
