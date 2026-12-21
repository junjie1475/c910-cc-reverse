out=[]; w=out.append
w(".option norvc\n.option norelax\n.text\n")
fams={0:[16*j for j in range(1,4097)]+[1<<k for k in range(17,24)]}
for k in (4,8,12): fams[k]=[16*j+k for j in range(1,257)]
allo=[]
for k,offs in fams.items():
    nm=f"z{k}"
    w(f""".text
.globl run_{nm}
.balign 64
run_{nm}:
  lla a4,{nm}_A
{nm}_loop:
  jr a4
.balign 64
{nm}_tail:
  addi a0,a0,-1
  bnez a0,{nm}_loop
  ret
.section .text.{nm},"ax",@progbits
.balign 65536
.globl {nm}_A
{nm}_A:
  bnez a1,1f
  nop
1: jr a3
""")
    for o in offs:
        w(f""".org {o}
  bnez a2,1f
  nop
1: jump {nm}_tail, t2
""")
    w(".text\n")
    allo+= [(k,o) for o in offs]
open("gen3.S","w").write("".join(out))
with open("offs.h","w") as f:
    f.write("static const int FAM[]={"+",".join(str(k) for k,o in allo)+"};\n")
    f.write("static const long OFF[]={"+",".join(str(o) for k,o in allo)+"};\n#define NO %d\n"%len(allo))
