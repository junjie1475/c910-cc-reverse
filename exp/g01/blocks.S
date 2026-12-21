    .text
# probe_block(a0=cond bytes) -> a0 = number of not-taken
    .globl probe_block
    .balign 4096
probe_block:
    li a1,0
    .rept 256
    lbu t0,0(a0)
    addi a0,a0,1
    bnez t0,1f
    addi a1,a1,1
1:
    .endr
    mv a0,a1
    ret

# wait_chain(a0=ptr) : 65536 dependent loads, straight line
    .globl wait_chain
    .balign 4096
wait_chain:
    .rept 65536
    ld a0,0(a0)
    .endr
    ret

# interference block: MAXM=16384 branches; enter at interf_base + 16*(16384-M)
    .globl interf_base
    .globl interf_end
    .balign 4096
interf_base:
    .rept 16384
    lbu t0,0(a0)
    addi a0,a0,1
    bnez t0,1f
    addi a1,a1,1
1:
    .endr
interf_end:
    mv a0,a1
    ret
