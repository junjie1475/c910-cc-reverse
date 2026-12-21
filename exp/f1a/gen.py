# Generates bp_asm.S (run locally; output committed)
NS = [16, 64, 256, 512, 1024, 2048, 4096, 8192]
o = []
w = o.append
w("    .text")
w("    .option norvc")
# --- calibration: 64 dependent addi per iteration
w("""    .globl addchain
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
""")
# --- conditional direction: a0=array of bytes, a1=n
w("""    .globl cond_loop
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
""")
# --- indirect: a0=selector bytes, a1=n ; jr through t1 (x6, not a link reg)
for hint in (0, 1):
    name = "ind_loop_h" if hint else "ind_loop"
    w(f"""    .globl {name}
{name}:
    li t2, 0
    la a2, {name}_tbl
1:  lbu t0, 0(a0)
    slli t3, t0, 3
    add t3, t3, a2
    ld t1, 0(t3)""")
    if hint:
        w("""    andi t4, t0, 1
    beqz t4, 5f
    addi t2, t2, 0
5:""")
    w(f"""    jr t1
    .balign 16
{name}_t0: addi t2, t2, 1
    j {name}_c
    .balign 16
{name}_t1: addi t2, t2, 2
    j {name}_c
    .balign 16
{name}_t2: addi t2, t2, 3
    j {name}_c
    .balign 16
{name}_t3: addi t2, t2, 4
    j {name}_c
    .balign 16
{name}_t4: addi t2, t2, 5
    j {name}_c
    .balign 16
{name}_t5: addi t2, t2, 6
    j {name}_c
    .balign 16
{name}_t6: addi t2, t2, 7
    j {name}_c
    .balign 16
{name}_t7: addi t2, t2, 8
    j {name}_c
    .balign 16
{name}_c:
    addi a0, a0, 1
    addi a1, a1, -1
    bnez a1, 1b
    mv a0, t2
    ret
""")
# --- return: a0=selector bytes, a1=n, a2=inner loop count (0 => none)
# variant R: callee returns with 'ret' (jalr x0,0(ra)); variant J: 'mv t1,ra; jr t1'
for v in ("R", "J"):
    name = f"ret_loop_{v}"
    w(f"""    .globl {name}
{name}:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
    mv a3, a2
1:  lbu t0, 0(a0)
    beqz t0, 3f
    .balign 16
2:  jal ra, {name}_f
    j 4f
    .balign 16
3:  jal ra, {name}_f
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
{name}_f:
    addi t2, t2, 1
    beqz a3, 7f
    mv t4, a3
6:  addi t4, t4, -1
    bnez t4, 6b
7:""")
    if v == "R":
        w("    ret")
    else:
        w("    mv t1, ra\n    jr t1")
# --- direct-branch chains (stride 8 bytes)
for n in NS:
    w(f"""    .globl jchain_{n}
    .balign 64
jchain_{n}:
    .rept {n}
    j 1f
    nop
1:
    .endr
    ret
    .globl tchain_{n}
    .balign 64
tchain_{n}:
    .rept {n}
    beqz zero, 1f
    nop
1:
    .endr
    ret
    .globl ntchain_{n}
    .balign 64
ntchain_{n}:
    .rept {n}
    bnez zero, 1f
    nop
1:
    .endr
    ret
""")
w("""    .globl chain_0
    .balign 64
chain_0:
    ret
""")
w("    .data\n    .balign 8\nind_loop_tbl:")
for i in range(8):
    w(f"    .dword ind_loop_t{i}")
w("ind_loop_h_tbl:")
for i in range(8):
    w(f"    .dword ind_loop_h_t{i}")
open("bp_asm.S", "w").write("\n".join(o) + "\n")
