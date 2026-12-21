o=[]; w=o.append
w("    .text\n    .option norvc")
# cond loop (same as f1a)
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
# cond via ALU (no load): a0=n, a1=mask; branch taken when (i & mask)==0
w("""    .globl cond_alu
cond_alu:
    li t2, 0
1:  and t0, a0, a1
    beqz t0, 2f
    addi t2, t2, 1
2:  addi a0, a0, -1
    bnez a0, 1b
    mv a0, t2
    ret
""")
# 8 call sites chosen by indirect jump; callee f with inner loop; R/J return
for v in "RJ":
    nm=f"site8_{v}"
    w(f"""    .globl {nm}
{nm}:
    addi sp, sp, -16
    sd ra, 8(sp)
    li t2, 0
    mv a3, a2
    la a4, {nm}_tbl
1:  lbu t0, 0(a0)
    slli t3, t0, 3
    add t3, t3, a4
    ld t1, 0(t3)
    jr t1""")
    for i in range(8):
        w(f"""    .balign 16
{nm}_s{i}: jal ra, {nm}_f
    j {nm}_c""")
    w(f"""    .balign 16
{nm}_c:
    addi a0, a0, 1
    addi a1, a1, -1
    bnez a1, 1b
    mv a0, t2
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
    .balign 64
{nm}_f:
    addi t2, t2, 1
    beqz a3, 7f
    mv t4, a3
6:  addi t4, t4, -1
    bnez t4, 6b
7:""")
    w("    ret" if v=="R" else "    mv t1, ra\n    jr t1")
# RAS depth: a0=selector bytes, a1=n, a2=depth D
DMAX=64
w("""    .globl rasdepth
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
""")
for i in range(1,DMAX+1):
    nxt = f"jal ra, g_{i+1}" if i<DMAX else "nop"
    w(f"""    .balign 32
g_{i}:
    addi sp, sp, -16
    sd ra, 0(sp)
    addi a3, a3, -1
    beqz a3, 1f
    {nxt}
1:  ld ra, 0(sp)
    addi sp, sp, 16
    ret""")
# BTB chains j with stride S
CH=[]
for s,ns in ((8,[64,80,96,112,128,144,160,176,192,224,256]),(16,[64,96,128,160,192,256]),(64,[32,64,96,128,192,256])):
    for n in ns:
        nm=f"jc_{s}_{n}"; CH.append((s,n,nm))
        w(f"""    .globl {nm}
    .balign 64
{nm}:
    .rept {n}
    j 1f
    .rept {s//4-1}
    nop
    .endr
1:
    .endr
    ret""")
w("""    .globl chain_0
    .balign 64
chain_0:
    ret""")
w("    .data\n    .balign 8")
for v in "RJ":
    w(f"site8_{v}_tbl:")
    for i in range(8): w(f"    .dword site8_{v}_s{i}")
open("bp_asm.S","w").write("\n".join(o)+"\n")
with open("chains.h","w") as f:
    for s,n,nm in CH: f.write(f"void {nm}(void);\n")
    f.write("static struct {int s,n; void(*f)(void);} CH[]={\n")
    for s,n,nm in CH: f.write(f"{{{s},{n},{nm}}},\n")
    f.write("};\n")
