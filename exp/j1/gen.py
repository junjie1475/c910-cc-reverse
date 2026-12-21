# generates bpgen.S
import sys
out=[]
w=out.append
w(".option norvc\n.option norelax\n.text\n")
# loop_branch(a,n)
w(""".globl loop_branch
.balign 64
loop_branch:
  li a3,0
1: lbu t0,0(a0)
  addi a0,a0,1
  beqz t0,2f
  addi a3,a3,1
2: addi a1,a1,-1
  bnez a1,1b
  mv a0,a3
  ret
""")
CORR_D=[0,2,4,8,16,32,64,128,256,512,1024]
for D in CORR_D:
    w(f""".globl corr_{D}
.balign 64
corr_{D}:
  li a5,1
  li a3,0
1: lbu t0,0(a0)
  lbu t1,0(a1)
  addi a0,a0,1
  addi a1,a1,1
  beqz t0,2f
  addi a3,a3,1
2:
  .rept {D}
  bnez a5,.+4
  .endr
  beqz t1,3f
  addi a3,a3,3
3: addi a2,a2,-1
  bnez a2,1b
  mv a0,a3
  ret
""")
# pair tests: pair_d_P(n, dirA, dirB)
PAIR_D=[16,32,64,128,256,512,1024,2048,4096,8192,16384,32768,65536,131072,262144,524288,1048576,2097152,4194304]
for P in [0,32]:
    for d in PAIR_D:
        nm=f"pair_{d}_{P}"
        w(f""".text
.globl {nm}
.balign 64
{nm}:
  li a5,1
{nm}_loop:
  .rept {P}
  bnez a5,.+4
  .endr
  jump {nm}_A, t2
{nm}_padB:
  .rept {P}
  bnez a5,.+4
  .endr
  jump {nm}_B, t2
{nm}_tail:
  addi a0,a0,-1
  bnez a0,{nm}_loop
  ret
.section .text.z_{nm},"ax",@progbits
.balign 65536
{nm}_A:
  bnez a1,1f
  nop
1: jump {nm}_padB, t2
.org {d}
{nm}_B:
  bnez a2,1f
  nop
1: jump {nm}_tail, t2
.text
""")
# capacity chains
CAP={16:16384,32:16384,64:8192,256:8192,1024:2048,4096:512}
for d,MAX in CAP.items():
    nm=f"cap_{d}"
    w(f""".text
.globl {nm}
.balign 64
{nm}:
  mv a3,a1
  jr a0
{nm}_end:
  addi a2,a2,-1
  mv a1,a3
  beqz a2,9f
  jr a0
9: ret
.section .text.c_{nm},"ax",@progbits
.balign 65536
.globl {nm}_base
{nm}_base:
""")
    for j in range(MAX):
        w(f"""  lbu t0,0(a1)
  addi a1,a1,1
  bnez t0,1f
  nop
1:
""")
        if d>16:
            if j==MAX-1:
                w(f"  jump {nm}_end, t2\n")
            else:
                w(f"  j 2f\n.org {(j+1)*d}\n2:\n")
    if d==16:
        w(f"  jump {nm}_end, t2\n")
    w(".text\n")
open("bpgen.S","w").write("".join(out))
