#!/usr/bin/env python3
# ras3: (1) valid-correct entry with 'la ra' right before ret; (2) underflowed ret with various ra sources
# vs jr / j; (3) ST stale-slot test with ra loaded from a table; (4) lap rings (exit check once per lap).
import sys
L=[]; e=L.append
e(".option norvc\n.option norelax\n.text")
NAMES=[]
def prologue(name):
    e(f".globl {name}\n.balign 64\n{name}:\n  addi sp, sp, -112\n  sd ra, 0(sp)")
    for i in range(12): e(f"  sd s{i}, {8+8*i}(sp)")
    e("  mv s11, sp")
def epilogue():
    e("  mv sp, s11\n  ld ra, 0(sp)")
    for i in range(12): e(f"  ld s{i}, {8+8*i}(sp)")
    e("  addi sp, sp, 112\n  ret")
PAD="  .word 0\n  .word 0\n  .word 0"
NOPS8="\n".join(["  nop"]*8)
# ---------- (1)+(2) block kernels; per-block data table for ld variants: tab_<name>[j] = target
def ukernel(name, Q, block, tab=False):
    NAMES.append(name)
    if tab:
        e(f".section .data\n.balign 8\n{name}_tab:")
        for j in range(Q): e(f"  .dword {name}_{j}_t")
        e(".text")
    prologue(name)
    e(f"  mv s0, a0")
    if tab: e(f"  la s6, {name}_tab")
    # s5 = target of block 0 (for 'sreg' variant, Q must be 1)
    e(f"  la s5, {name}_0_t")
    e(f"{name}_loop:")
    for j in range(Q):
        e(".balign 64"); block(f"{name}_{j}", j)
    e(f"  addi s0, s0, -1\n  bnez s0, {name}_loop")
    epilogue()
def mk(src, kind):
    reg = "ra" if kind=="ret" or kind=="j" else "t1"
    def b(p, j):
        if src=="laN": e(f"  la {reg}, {p}_t")
        elif src=="laF": e(f"  la {reg}, {p}_t\n{NOPS8}")
        elif src=="ldN": e(f"  ld {reg}, {8*j}(s6)")
        elif src=="ldF": e(f"  ld {reg}, {8*j}(s6)\n{NOPS8}")
        elif src=="sreg": e(f"  mv {reg}, s5\n{NOPS8}")
        if kind=="ret": e("  ret")
        elif kind=="jr": e("  jr t1")
        else: e(f"  j {p}_t")
        e(PAD); e(f"{p}_t:\n  nop")
    return b
for Q in (1,16):
    for src in ("laN","laF","ldN","ldF") + (("sreg",) if Q==1 else ()):
        for kind in ("ret","jr","j"):
            ukernel(f"UF{Q}_{src}_{kind}", Q, mk(src,kind), tab=src.startswith("ld"))
# valid-correct: jal to stub, stub sets ra (la or ld) to the real return address and rets
def vc(src, kind):
    def b(p, j):
        e(f"  jal ra, {p}_f\n{p}_R:\n  j {p}_t\n{p}_f:")
        if src=="la": e(f"  la ra, {p}_R")
        elif src=="laF": e(f"  la ra, {p}_R\n{NOPS8}")
        elif src=="none": e(NOPS8)
        e("  ret" if kind=="ret" else f"  j {p}_R")
        e(f"{p}_t:\n  nop")
    return b
for src in ("none","la","laF"):
    for kind in ("ret","j"):
        ukernel(f"VC_{src}_{kind}", 16, vc(src,kind))
# ---------- (3) ST with table-loaded targets + 8 nops
def st(n, kind):
    nm=f"STld_{kind}_{n}"; NAMES.append(nm); p=nm
    # table: fake sequence targets in order: S_{n-1},...,S_1,D0
    e(f".section .data\n.balign 8\n{p}_tab:")
    for i in range(n-1,0,-1): e(f"  .dword {p}_S{i}")
    e(f"  .dword {p}_D0\n.text")
    for i in range(1,n):
        e(f".balign 32\n{p}_c{i}:\n  addi sp, sp, -16\n  sd ra, 8(sp)\n  jal ra, {p}_c{i+1}")
        e(f"{p}_S{i}:\n  bnez s3, {p}_F{i}\n  ld ra, 8(sp)\n  addi sp, sp, 16\n  ret")
        idx = (n-1) - i + 1    # index of target after S_i in table
        nxt = f"{p}_S{i-1}" if i>1 else f"{p}_D0"
        e(f"{p}_F{i}:\n  ld ra, {8*idx}(s6)\n{NOPS8}")
        e("  ret" if kind=="ret" else f"  j {nxt}")
    e(f".balign 32\n{p}_c{n}:\n  ret")
    prologue(nm)
    e(f"  mv s0, a0\n  la s6, {p}_tab\n{p}_loop:\n  li s3, 0\n  jal ra, {p}_c1")
    e(f"{p}_D0:\n  bnez s3, {p}_after\n  li s3, 1\n  ld ra, 0(s6)\n{NOPS8}")
    e("  ret" if kind=="ret" else f"  j {p}_S{n-1}")
    e(f"{p}_after:\n  addi s0, s0, -1\n  bnez s0, {p}_loop")
    epilogue()
for n in (8,11,12,13):
    for k in ("ret","j"): st(n,k)
# ---------- (4) lap rings: depth D = 1 + P*laps; exit check only in r_0
LAPP=[1,2,3,4,5,6,8,12]
for P in LAPP:
    for i in range(P):
        e(f".balign 32\nl{P}_{i}:")
        if i==0: e("  beqz a2, 1f\n  addi a2, a2, -1")
        e("  addi sp, sp, -16\n  sd ra, 8(sp)")
        e(f"  jal ra, l{P}_{(i+1)%P}\n  ld ra, 8(sp)\n  addi sp, sp, 16\n1:\n  ret")
    prologue(f"lap{P}_run")
    e(f"  mv s1, a0\n  mv s0, a1\n1:\n  mv a2, s1\n  jal ra, l{P}_0\n  addi s0, s0, -1\n  bnez s0, 1b")
    epilogue()
open(sys.argv[1],"w").write("\n".join(L)+"\n")
with open(sys.argv[2],"w") as f:
    for nm in NAMES: f.write(f"extern void {nm}(long);\n")
    f.write("static struct {const char*n; void(*f)(long);} KT[]={\n")
    for nm in NAMES: f.write(f'{{"{nm}",{nm}}},\n')
    f.write("};\n")
    f.write("".join(f"extern void lap{P}_run(long,long);\n" for P in LAPP))
    f.write("static struct {int P; void(*f)(long,long);} RT[]={" + ",".join(f"{{{P},lap{P}_run}}" for P in LAPP) + "};\n")
