out=[]; w=out.append
w(".option norvc\n.option norelax\n.text\n")
for K in [0,64,256]:
    w(f""".globl lbk_{K}
.balign 64
lbk_{K}:
  li a3,0
1: lbu t0,0(a0)
  addi a0,a0,1
  beqz t0,2f
  addi a3,a3,1
2: .rept {K}
  nop
  .endr
  addi a1,a1,-1
  bnez a1,1b
  mv a0,a3
  ret
.globl corrk_{K}
.balign 64
corrk_{K}:
  li a3,0
1: lbu t0,0(a0)
  lbu t1,0(a1)
  addi a0,a0,1
  addi a1,a1,1
  beqz t0,2f
  addi a3,a3,1
2: .rept {K}
  nop
  .endr
  beqz t1,3f
  addi a3,a3,3
3: addi a2,a2,-1
  bnez a2,1b
  mv a0,a3
  ret
""")
# 8 independent adds loop (throughput) for SMT detection
w(""".globl indep
.balign 64
indep:
1: addi t0,t0,1
  addi t1,t1,1
  addi t2,t2,1
  addi t3,t3,1
  addi t4,t4,1
  addi t5,t5,1
  addi t6,t6,1
  addi a2,a2,1
  addi a0,a0,-1
  bnez a0,1b
  ret
""")
NS=1024
EXTRA=[1<<k for k in range(15,23)]
for P in [0,32]:
    nm=f"al_{P}"
    w(f""".text
.globl {nm}
.balign 64
{nm}:
  li a5,1
  lla a4,{nm}_A
  lla a6,{nm}_tail
{nm}_loop:
  mv t3,a4
  j {nm}_pad
.balign 64
{nm}_pad:
  .rept {P}
  bnez a5,.+4
  .endr
  jr t3
{nm}_tail:
  addi a0,a0,-1
  bnez a0,{nm}_loop
  ret
.section .text.z_{nm},"ax",@progbits
.balign 65536
.globl {nm}_A
{nm}_A:
  bnez a1,.+4
  mv t3,a3
  jump {nm}_pad, t2
""")
    offs=[16*j for j in range(1,NS+1)]+EXTRA
    for o in offs:
        w(f""".org {o}
.globl {nm}_B{o}
{nm}_B{o}:
  bnez a2,.+4
  jump {nm}_tail, t2
  nop
""")
    w(".text\n")
open("bpgen2.S","w").write("".join(out))
# C table of B offsets
with open("offs.h","w") as f:
    offs=[16*j for j in range(1,NS+1)]+EXTRA
    f.write("static const long OFFS[]={"+",".join(map(str,offs))+"};\n#define NOFFS %d\n"%len(offs))
