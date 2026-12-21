#!/usr/bin/env python3
# Generates kern.S: RAS overflow / underflow probe kernels (rv64, no RVC, no relax).
import sys
L = []
def e(s): L.append(s)
NCH = 128          # distinct chain length
Q = 16             # blocks per iteration in U kernels
RINGS = [1,2,3,4,5,6,7,8,10,12,16,20,24,32]
NDRAIN = 64

e(".option norvc\n.option norelax\n.text")

def prologue(name):
    e(f".globl {name}\n.balign 64\n{name}:")
    e("  addi sp, sp, -112")
    e("  sd ra, 0(sp)")
    for i in range(12):
        e(f"  sd s{i}, {8+8*i}(sp)")
    e("  mv s11, sp")
def epilogue():
    e("  mv sp, s11")
    e("  ld ra, 0(sp)")
    for i in range(12):
        e(f"  ld s{i}, {8+8*i}(sp)")
    e("  addi sp, sp, 112")
    e("  ret")

def xorshift():
    e("  slli t0, s2, 13\n  xor s2, s2, t0\n  srli t0, s2, 7\n  xor s2, s2, t0\n  slli t0, s2, 17\n  xor s2, s2, t0")

# ---------------- distinct chain g_0..g_127 ----------------
for i in range(NCH):
    e(f".balign 32\ng_{i}:")
    if i == NCH-1:
        e("  ret")
    else:
        e("  addi sp, sp, -16\n  sd ra, 8(sp)")
        e(f"  jal ra, g_{i+1}")
        e("  ld ra, 8(sp)\n  addi sp, sp, 16\n  ret")
e(".globl chain_tab\n.section .rodata\n.balign 8\nchain_tab:")
for i in range(NCH):
    e(f"  .dword g_{i}")
e(".text")
# chain_run(entry=a0, iters=a1)
prologue("chain_run")
e("  mv s1, a0\n  mv s0, a1")
e("1:\n  jalr ra, 0(s1)\n  addi s0, s0, -1\n  bnez s0, 1b")
epilogue()

# ---------------- chain h with leaf jumping to drain (DC) ----------------
for i in range(NCH):
    e(f".balign 32\nh_{i}:")
    if i == NCH-1:
        e("  jr s4")
    else:
        e("  addi sp, sp, -16\n  sd ra, 8(sp)")
        e(f"  jal ra, h_{i+1}")
        e("  ld ra, 8(sp)\n  addi sp, sp, 16\n  ret")
e(".section .rodata\n.balign 8\n.globl hchain_tab\nhchain_tab:")
for i in range(NCH):
    e(f"  .dword h_{i}")
e(".text")
# dc_run(entry=a0, iters=a1): chain of depth M, leaf does NDRAIN fake rets (const far targets), back to loop
prologue("dc_run")
e("  mv s1, a0\n  mv s0, a1\n  la s4, dc_drain")
e("dc_loop:\n  jalr ra, 0(s1)")   # never returns here normally
e(".balign 64\ndc_drain:")
for j in range(NDRAIN):
    e(f"  la ra, dcd_{j}\n  ret\n  .word 0\n  .word 0\n  .word 0\n.balign 32\ndcd_{j}:")
e("  mv sp, s11\n  addi s0, s0, -1\n  bnez s0, dc_loop")
epilogue()

# ---------------- rings ----------------
for P in RINGS:
    for i in range(P):
        e(f".balign 32\nr{P}_{i}:")
        e("  addi a2, a2, -1\n  beqz a2, 1f\n  addi sp, sp, -16\n  sd ra, 8(sp)")
        e(f"  jal ra, r{P}_{(i+1)%P}")
        e("  ld ra, 8(sp)\n  addi sp, sp, 16\n1:\n  ret")
    prologue(f"ring{P}_run")   # (depth=a0, iters=a1)
    e("  mv s1, a0\n  mv s0, a1")
    e(f"1:\n  mv a2, s1\n  jal ra, r{P}_0\n  addi s0, s0, -1\n  bnez s0, 1b")
    epilogue()

# ---------------- U kernels ----------------
def ukernel(name, block):
    prologue(name)
    e("  mv s0, a0\n  li s2, 0x2545F4914F6CDD1D")
    e(f"{name}_loop:")
    for j in range(Q):
        e(".balign 64")
        block(f"{name}_{j}")
    e(f"  addi s0, s0, -1\n  bnez s0, {name}_loop")
    epilogue()

PAD = "  .word 0\n  .word 0\n  .word 0"
# U1: constant far target
def u1(kind):
    def b(p):
        if kind == "ret":  e(f"  la ra, {p}_t\n  ret")
        elif kind == "j":  e(f"  la ra, {p}_t\n  j {p}_t")
        elif kind == "jr": e(f"  la t1, {p}_t\n  jr t1")
        e(PAD); e(f"{p}_t:")
    return b
for k in ["ret","j","jr"]: ukernel(f"U1_{k}", u1(k))
# U2: target = fall-through (pc+4)
def u2(kind):
    def b(p):
        if kind == "ret":  e(f"  la ra, {p}_t\n  ret")
        elif kind == "j":  e(f"  la ra, {p}_t\n  j {p}_t")
        elif kind == "jr": e(f"  la t1, {p}_t\n  jr t1")
        e(f"{p}_t:\n  nop")
    return b
for k in ["ret","j","jr"]: ukernel(f"U2_{k}", u2(k))
# U3: random among two far targets X, Y (branchless select)
def u3(kind, ft):
    def b(p):
        xorshift()
        e("  andi t0, s2, 1\n  neg t0, t0")
        e(f"  la t1, {p}_x\n  la t2, {p}_y\n  sub t2, t2, t1\n  and t2, t2, t0\n  add t3, t1, t2")
        if kind == "ret":  e("  mv ra, t3\n  ret")
        elif kind == "jr": e("  mv ra, t3\n  jr t3")
        elif kind == "const": e(f"  mv ra, t3\n  j {p}_y")   # LFSR cost, no indirect
        if ft:
            e(f"{p}_x:\n  j {p}_j"); e(PAD); e(f"{p}_y:\n  nop\n{p}_j:")
        else:
            e(PAD); e(f"{p}_x:\n  j {p}_j"); e(PAD); e(f"{p}_y:\n  nop\n{p}_j:")
    return b
for k in ["ret","jr","const"]: ukernel(f"U3_{k}", u3(k, False))
for k in ["ret","jr"]: ukernel(f"U4_{k}", u3(k, True))  # U4: {fall-through, far}
# U5: stale-last-popped test. random call site A/B, leaf returns normally, then fake ret to matched/mismatched site.
def u5(match, kind):
    def b(p):
        xorshift()
        e("  andi t0, s2, 1\n  li s3, 0")
        e(f"  bnez t0, {p}_B")
        for site, other in (("A","B"),("B","A")):
            if site == "B": e(f"{p}_B:")
            e("  jal ra, u5leaf")
            e(f"{p}_R{site}:\n  bnez s3, {p}_J\n  li s3, 1")
            tgt = f"{p}_R{site}" if match else f"{p}_R{other}"
            e(f"  la ra, {tgt}")
            if kind == "ret": e("  ret")
            else: e(f"  j {tgt}")
        e(f"{p}_J:")
    return b
e(".balign 64\nu5leaf:\n  ret")
for m in (1,0):
    for k in ("ret","j"):
        ukernel(f"U5{'m' if m else 'x'}_{k}", u5(m,k))
# V1: proper call/return (valid correct entry); V2: valid but wrong entry then fake ret far
def v(kind):
    def b(p):
        if kind == "V1":
            e("  jal ra, u5leaf")
        else:
            e(f"  jal ra, {p}_n\n{p}_n:\n  la ra, {p}_t")
            if kind == "V2ret": e("  ret")
            else: e(f"  j {p}_t")
            e(PAD); e(f"{p}_t:")
    return b
for k in ("V1","V2ret","V2j"): ukernel(k, v(k))
# calibration: random conditional branch vs constant
def cal(rand):
    def b(p):
        xorshift()
        e("  andi t0, s2, 1" if rand else "  andi t0, s2, 0")
        e(f"  bnez t0, {p}_s\n  nop\n{p}_s:")
    return b
ukernel("CAL_rand", cal(True)); ukernel("CAL_const", cal(False))

open(sys.argv[1], "w").write("\n".join(L) + "\n")
