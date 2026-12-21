#!/usr/bin/env python3
# ras5: (1) lap rings with structural entry offset (no per-level conditional; exit check only in l_0)
#       -> every depth D reachable; nop padding variants. (2) per-level rings P=1 with nop variants.
#       (3) speculation probe at recently popped entries (Y = last popped, X = popped before Y).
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
def nops(n): return "\n".join(["  nop"]*n) if n else ""
RUNS=[]   # (kind, nop, P, s, name)
for P,nlist in ((12,(0,4,8,16)),(8,(0,8))):
    for nop in nlist:
        pre=f"lo{nop}_{P}"
        for i in range(P):
            e(f".balign 64\n{pre}_{i}:")
            if i==0: e("  beqz a2, 1f\n  addi a2, a2, -1")
            e("  addi sp, sp, -16\n  sd ra, 8(sp)")
            if nop: e(nops(nop))
            e(f"  jal ra, {pre}_{(i+1)%P}")
            if nop: e(nops(nop))
            e("  ld ra, 8(sp)\n  addi sp, sp, 16\n1:\n  ret")
        for s in range(P):
            nm=f"run_{pre}_s{s}"
            prologue(nm)
            e(f"  mv s1, a0\n  mv s0, a1\n1:\n  mv a2, s1\n  jal ra, {pre}_{s}\n  addi s0, s0, -1\n  bnez s0, 1b")
            epilogue()
            RUNS.append(("LO",nop,P,s,nm))
for nop in (0,2,4,8,16):
    pre=f"rp{nop}"
    e(f".balign 64\n{pre}_0:\n  addi a2, a2, -1\n  beqz a2, 1f\n  addi sp, sp, -16\n  sd ra, 8(sp)")
    if nop: e(nops(nop))
    e(f"  jal ra, {pre}_0")
    if nop: e(nops(nop))
    e("  ld ra, 8(sp)\n  addi sp, sp, 16\n1:\n  ret")
    nm=f"run_{pre}"
    prologue(nm)
    e(f"  mv s1, a0\n  mv s0, a1\n1:\n  mv a2, s1\n  jal ra, {pre}_0\n  addi s0, s0, -1\n  bnez s0, 1b")
    epilogue()
    RUNS.append(("R1",nop,1,0,nm))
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
# spec_pop(sel=a0, pFT=a1, pA=a2, pY=a3, pX=a4, dummy=a5)
name="spec_pop"
prologue(name)
e("  mv s1, a0\n  mv s2, a1\n  mv s3, a2\n  mv s4, a3\n  mv s5, a4\n  mv s6, a5")
for j in range(40):
    e(f"  la ra, {name}_d{j}\n  ret\n  .word 0\n.balign 16\n{name}_d{j}:")
e(f"""  li s9, 0
  mv s8, s6
  mv s10, s6
  jal ra, {name}_Yf
{name}_Ypt:
  ld t5, 0(s8)
  bnez s9, {name}_out
  li s9, 1
  mv s8, s4
  mv s10, s5
  li t3, 1
  mv t4, s1""")
e("\n".join(["  div t4, t4, t3"]*8))
e(f"""  la t1, {name}_A
  la t2, {name}_B
  sub t2, t2, t1
  mul t2, t2, t4
  add ra, t1, t2
  ret
{name}_FT:
  ld t5, 0(s2)
  j {name}_out
.balign 64
{name}_A:
  ld t5, 0(s3)
  j {name}_out
.balign 64
{name}_B:
  nop
  j {name}_out
.balign 64
{name}_Yf:
  addi sp, sp, -16
  sd ra, 8(sp)
  jal ra, {name}_Xf
{name}_Xpt:
  ld t5, 0(s10)
  bnez s9, {name}_out
  ld ra, 8(sp)
  addi sp, sp, 16
  ret
.balign 64
{name}_Xf:
  ret
.balign 64
{name}_out:""")
epilogue()
open(sys.argv[1],"w").write("\n".join(L)+"\n")
with open(sys.argv[2],"w") as f:
    for k,n,P,s,nm in RUNS: f.write(f"extern void {nm}(long,long);\n")
    f.write("static struct {const char*k; int nop; int P; int s; void(*f)(long,long);} RT[]={\n")
    for k,n,P,s,nm in RUNS: f.write(f'{{"{k}",{n},{P},{s},{nm}}},\n')
    f.write("};\nextern void nest_call(long,long,long,void*);\nextern void spec_pop(long,char*,char*,char*,char*,char*);\n")
