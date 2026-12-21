out=[]; w=out.append
w(".option norvc\n.option norelax\n.text\n")
NCH=128; CH=16384
for ph in (0,8192):
    nm=f"g{ph}"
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
    # boundaries (jump slots) at offsets ph + c*CH (c>=0 or >=1), slots elsewhere
    # chunk c: starts at ph + c*CH + 16, ends with jump at ph+(c+1)*CH
    start = 16 if ph==0 else 16
    pos=16
    # for ph=8192 first chunk: offsets 16 .. 8192 (half chunk), boundary at 8192
    bounds=[ph+c*CH for c in range(0,NCH+1) if ph+c*CH>0]
    for b in bounds:
        while pos<b:
            w(f".org {pos}\n  bnez a2,1f\n  nop\n  nop\n  nop\n1:\n"); pos+=16
        w(f".org {b}\n  jump {nm}_tail, t2\n"); pos=b+16
    w(".text\n")
    with open(f"{nm}.h","w") as f:
        ents=[16]+[b+16 for b in bounds[:-1]]
        f.write(f"static const long ENT_{nm}[]={{"+",".join(map(str,ents))+"};\n")
        f.write(f"static const long END_{nm}[]={{"+",".join(map(str,bounds))+"};\n")
open("gen5.S","w").write("".join(out))
