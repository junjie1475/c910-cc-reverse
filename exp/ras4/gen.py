#!/usr/bin/env python3
# ras4: (1) rings (per-level exit check 'R' and once-per-lap 'L'), with/without 8 nops around calls;
#       nest_call trampoline to add extra outer frames.
#       (2) speculation side-channel kernels for an underflowed ret / jr / valid-wrong ret.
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
NOPS8="\n".join(["  nop"]*8)
PS=[1,2,3,4,5,6,8,12]
RUNS=[]
for style in ("R","L"):
    for nop in (0,8):
        for P in PS:
            pre=f"{style}{nop}_{P}"
            for i in range(P):
                e(f".balign 64\n{pre}_{i}:")
                if style=="R": e("  addi a2, a2, -1\n  beqz a2, 1f")
                elif i==0: e("  beqz a2, 1f\n  addi a2, a2, -1")
                e("  addi sp, sp, -16\n  sd ra, 8(sp)")
                if nop: e(NOPS8)
                e(f"  jal ra, {pre}_{(i+1)%P}")
                if nop: e(NOPS8)
                e("  ld ra, 8(sp)\n  addi sp, sp, 16\n1:\n  ret")
            prologue(f"run_{pre}")
            e(f"  mv s1, a0\n  mv s0, a1\n1:\n  mv a2, s1\n  jal ra, {pre}_0\n  addi s0, s0, -1\n  bnez s0, 1b")
            epilogue()
            RUNS.append((style,nop,P,f"run_{pre}"))
# nest_call(n=a0, x=a1, y=a2, fn=a3): recurse n frames then call fn(x,y)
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
# ---- speculation kernels: f(sel=a0, pFT=a1, pA=a2, pW=a3)
def spec(name, kind):
    prologue(name)
    e("  mv s1, a0\n  mv s2, a1\n  mv s3, a2\n  mv s4, a3")
    for j in range(40):
        e(f"  la ra, {name}_d{j}\n  ret\n  .word 0\n.balign 16\n{name}_d{j}:")
    if kind=="vw":
        e(f"  jal ra, {name}_c\n{name}_W:\n  ld t5, 0(s4)\n  j {name}_out\n.balign 64\n{name}_c:")
    e("  li t3, 1\n  mv t4, s1")
    e("\n".join(["  div t4, t4, t3"]*8))
    e(f"  la t1, {name}_A\n  la t2, {name}_B\n  sub t2, t2, t1\n  mul t2, t2, t4\n  add ra, t1, t2\n  mv t6, ra")
    e("  jr t6" if kind=="jr" else "  ret")
    e(f"{name}_FT:\n  ld t5, 0(s2)\n  j {name}_out")
    e(f".balign 64\n{name}_A:\n  ld t5, 0(s3)\n  j {name}_out")
    e(f".balign 64\n{name}_B:\n  nop\n  j {name}_out")
    e(f".balign 64\n{name}_out:")
    epilogue()
for n,k in (("spec_ret","ret"),("spec_jr","jr"),("spec_vw","vw")): spec(n,k)
open(sys.argv[1],"w").write("\n".join(L)+"\n")
with open(sys.argv[2],"w") as f:
    for s,n,P,nm in RUNS: f.write(f"extern void {nm}(long,long);\n")
    f.write("static struct {const char*st; int nop; int P; void(*f)(long,long);} RT[]={\n")
    for s,n,P,nm in RUNS: f.write(f'{{"{s}",{n},{P},{nm}}},\n')
    f.write("};\nextern void nest_call(long,long,long,void*);\n")
    f.write("extern void spec_ret(long,char*,char*,char*), spec_jr(long,char*,char*,char*), spec_vw(long,char*,char*,char*);\n")
