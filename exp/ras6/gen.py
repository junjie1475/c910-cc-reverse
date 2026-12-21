#!/usr/bin/env python3
# ras6: (1) does a mispredicted ret / mispredicted cond branch at depth k destroy the outer RAS entries?
#       (2) lap rings (no per-level cond) for P=3,4,6,12 with entry offsets, called with 0 or 5 extra outer frames.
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
XS="  slli t0, s2, 13\n  xor s2, s2, t0\n  srli t0, s2, 7\n  xor s2, s2, t0\n  slli t0, s2, 17\n  xor s2, s2, t0"
NAMES=[]
LEAVES=("MR","OK","CBR","CBC")   # mispredicted ret, correct inner call/ret, random cond branch, constant cond branch
for leaf in LEAVES:
    for k in range(0,9):
        p=f"RF_{leaf}_{k}"; NAMES.append(p)
        # chain q1..qk, then leaf
        for i in range(1,k+1):
            nxt = f"{p}_q{i+1}" if i<k else f"{p}_leaf"
            e(f".balign 64\n{p}_q{i}:\n  addi sp, sp, -16\n  sd ra, 8(sp)\n  jal ra, {nxt}\n  ld ra, 8(sp)\n  addi sp, sp, 16\n  ret")
        e(f".balign 64\n{p}_leaf:\n  mv t6, ra")
        if leaf=="MR":
            e(f"  jal ra, {p}_L1\n{p}_L1:\n  la ra, {p}_L2\n  ret\n  .word 0\n  .word 0\n{p}_L2:")
        elif leaf=="OK":
            e(f"  jal ra, {p}_G\n  j {p}_L2\n{p}_G:\n  la t5, {p}_L2\n  ret\n{p}_L2:")
        elif leaf in ("CBR","CBC"):
            e(XS); e("  andi t0, s2, 1" if leaf=="CBR" else "  andi t0, s2, 0")
            e(f"  bnez t0, {p}_sk\n  nop\n{p}_sk:")
        e("  mv ra, t6\n  ret")
        prologue(p)
        first = f"{p}_q1" if k>0 else f"{p}_leaf"
        e(f"  mv s0, a0\n  li s2, 0x2545F4914F6CDD1D\n{p}_loop:\n  jal ra, {first}\n  addi s0, s0, -1\n  bnez s0, {p}_loop")
        epilogue()
RUNS=[]
for P in (3,4,6,12):
    pre=f"lo_{P}"
    for i in range(P):
        e(f".balign 64\n{pre}_{i}:")
        if i==0: e("  beqz a2, 1f\n  addi a2, a2, -1")
        e(f"  addi sp, sp, -16\n  sd ra, 8(sp)\n  jal ra, {pre}_{(i+1)%P}\n  ld ra, 8(sp)\n  addi sp, sp, 16\n1:\n  ret")
    for s in range(P):
        nm=f"run_{pre}_s{s}"
        prologue(nm)
        e(f"  mv s1, a0\n  mv s0, a1\n1:\n  mv a2, s1\n  jal ra, {pre}_{s}\n  addi s0, s0, -1\n  bnez s0, 1b")
        epilogue()
        RUNS.append((P,s,nm))
e(""".globl nest_call
.balign 64
nest_call:
  addi sp, sp, -16
  sd ra, 8(sp)
  beqz a0, 2f
  addi a0, a0, -1
  jal ra, nest_call
  j 3f
2:
  mv a0, a1
  mv a1, a2
  jalr ra, 0(a3)
3:
  ld ra, 8(sp)
  addi sp, sp, 16
  ret""")
open(sys.argv[1],"w").write("\n".join(L)+"\n")
with open(sys.argv[2],"w") as f:
    for nm in NAMES: f.write(f"extern void {nm}(long);\n")
    f.write("static struct {const char*n; void(*f)(long);} KT[]={\n")
    for nm in NAMES: f.write(f'{{"{nm}",{nm}}},\n')
    f.write("};\n")
    for P,s,nm in RUNS: f.write(f"extern void {nm}(long,long);\n")
    f.write("static struct {int P; int s; void(*f)(long,long);} RT[]={\n")
    for P,s,nm in RUNS: f.write(f'{{{P},{s},{nm}}},\n')
    f.write("};\nextern void nest_call(long,long,long,void*);\n")
