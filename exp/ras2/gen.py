#!/usr/bin/env python3
# ras2: stale-slot (ST) test, single-site / history-separated indirect tests, ring replication.
import sys
L=[]; e=L.append
e(".option norvc\n.option norelax\n.text")
def prologue(name):
    e(f".globl {name}\n.balign 64\n{name}:\n  addi sp, sp, -112\n  sd ra, 0(sp)")
    for i in range(12): e(f"  sd s{i}, {8+8*i}(sp)")
    e("  mv s11, sp")
def epilogue():
    e("  mv sp, s11\n  ld ra, 0(sp)")
    for i in range(12): e(f"  ld s{i}, {8+8*i}(sp)")
    e("  addi sp, sp, 112\n  ret")
PAD="  .word 0\n  .word 0\n  .word 0"
NAMES=[]
# ---- ST(n, order, kind): n pushes (driver + n-1 chain calls), n normal returns, then n fake rets
def st(n, order, kind):
    nm=f"ST_{order}_{kind}_{n}"; NAMES.append(nm); p=nm
    # chain
    for i in range(1,n):
        e(f".balign 32\n{p}_c{i}:\n  addi sp, sp, -16\n  sd ra, 8(sp)\n  jal ra, {p}_c{i+1}")
        e(f"{p}_S{i}:\n  bnez s3, {p}_F{i}\n  ld ra, 8(sp)\n  addi sp, sp, 16\n  ret")
        # fake ret from S_i goes to next target in sequence
        if order=="desc": nxt = f"{p}_S{i-1}" if i>1 else f"{p}_D0"
        else:             nxt = f"{p}_S{i+1}" if i<n-1 else f"{p}_D0"
        e(f"{p}_F{i}:\n  la ra, {nxt}")
        e("  ret" if kind=="ret" else f"  j {nxt}")
    e(f".balign 32\n{p}_c{n}:\n  ret")
    prologue(nm)
    e(f"  mv s0, a0\n{p}_loop:\n  li s3, 0\n  jal ra, {p}_c1")
    e(f"{p}_D0:\n  bnez s3, {p}_after\n  li s3, 1")
    first = f"{p}_S{n-1}" if order=="desc" else f"{p}_S1"
    e(f"  la ra, {first}")
    e("  ret" if kind=="ret" else f"  j {first}")
    e(f"{p}_after:\n  addi s0, s0, -1\n  bnez s0, {p}_loop")
    epilogue()
for n in range(2,21):
    for k in ("ret","j"): st(n,"desc",k)
for n in (8,11,12,13,16):
    for k in ("ret","j"): st(n,"asc",k)

# ---- U kernels: Q blocks, optional history tag (4 cond branches with per-block fixed directions)
def ukernel(name, Q, hist, kind, ft=False):
    NAMES.append(name)
    prologue(name)
    e(f"  mv s0, a0\n{name}_loop:")
    for j in range(Q):
        p=f"{name}_{j}"
        e(".balign 64")
        if hist:
            for b in range(4):
                if (j>>b)&1: e(f"  beqz zero, {p}_h{b}\n  nop\n{p}_h{b}:")
                else:        e(f"  bnez zero, {p}_h{b}\n  nop\n{p}_h{b}:")
        if kind=="ret": e(f"  la ra, {p}_t\n  ret")
        elif kind=="j": e(f"  la ra, {p}_t\n  j {p}_t")
        elif kind=="jr": e(f"  la t1, {p}_t\n  jr t1")
        if not ft: e(PAD)
        e(f"{p}_t:\n  nop")
    e(f"  addi s0, s0, -1\n  bnez s0, {name}_loop")
    epilogue()
for Q in (1,2,4,16):
    for k in ("ret","j","jr"):
        ukernel(f"UQ{Q}_{k}", Q, False, k)
for k in ("ret","j","jr"):
    ukernel(f"UH16_{k}", 16, True, k)
for k in ("ret","j","jr"):
    ukernel(f"UQ1ft_{k}", 1, False, k, ft=True)

# ---- rings (replication)
RINGS=[1,2,3,4,5,6,7,8,9,11,12,13,24]
for P in RINGS:
    for i in range(P):
        e(f".balign 32\nr{P}_{i}:\n  addi a2, a2, -1\n  beqz a2, 1f\n  addi sp, sp, -16\n  sd ra, 8(sp)")
        e(f"  jal ra, r{P}_{(i+1)%P}\n  ld ra, 8(sp)\n  addi sp, sp, 16\n1:\n  ret")
    prologue(f"ring{P}_run")
    e(f"  mv s1, a0\n  mv s0, a1\n1:\n  mv a2, s1\n  jal ra, r{P}_0\n  addi s0, s0, -1\n  bnez s0, 1b")
    epilogue()

open(sys.argv[1],"w").write("\n".join(L)+"\n")
# kernel table for C
with open(sys.argv[2],"w") as f:
    for nm in NAMES: f.write(f"extern void {nm}(long);\n")
    f.write("static struct {const char*n; void(*f)(long);} KT[]={\n")
    for nm in NAMES: f.write(f'{{"{nm}",{nm}}},\n')
    f.write("};\n")
    f.write("".join(f"extern void ring{P}_run(long,long);\n" for P in RINGS))
    f.write("static struct {int P; void(*f)(long,long);} RT[]={" + ",".join(f"{{{P},ring{P}_run}}" for P in RINGS) + "};\n")
