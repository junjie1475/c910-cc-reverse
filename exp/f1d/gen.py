# Nested call chain, depth D, two variants with IDENTICAL code layout:
#  R: callee returns with 'nop; ret'            (return hint -> RAS pop)
#  J: callee returns with 'mv t1,ra; jr t1'     (plain indirect jump, no RAS pop)
o=[]; w=o.append
w("    .text\n    .option norvc\n    .option norelax")
DMAX=24
for v in "RJ":
    w(f"""    .globl nest{v}
    .balign 512
nest{v}:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
1:  mv a3, a2
    lbu t0, 0(a0)
    beqz t0, 3f
    .balign 16
2:  jal ra, {v}g_1
    j 4f
    .balign 16
3:  jal ra, {v}g_1
    j 4f
    .balign 16
4:  addi a0, a0, 1
    addi a1, a1, -1
    bnez a1, 1b
    mv a0, t2
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .balign 128""")
    for i in range(1,DMAX+1):
        nxt = f"jal ra, {v}g_{i+1}" if i<DMAX else "nop"
        r = "nop\n    ret" if v=="R" else "mv t1, ra\n    jr t1"
        w(f"""    .balign 32
{v}g_{i}:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    {nxt}
1:  ld ra, 0(sp)
    addi sp, sp, 16
    {r}""")
open("bp_asm.S","w").write("\n".join(o)+"\n")
