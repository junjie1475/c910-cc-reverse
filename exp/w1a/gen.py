# generates gadgets.S : gadget_<trig>_<fill>_<N>(a0,a1,a2)
# trig: 0=a (fault: ld 0(a0)), 1=b (bgeu a0,a1), 2=c (ld t0,0(a1); bgeu a0,t0)
# fill: 0=indep addi (rotating dests), 1=nop, 2=dependent addi chain feeding load address
import sys
NS=[int(x) for x in sys.argv[1].split(',')]
o=[]
o.append(".text\n.align 6\n.globl fault_ret\nfault_ret:\n ret\n")
dests=["t3","t4","s2","s3","s4","s5","s6","s7"]  # s regs saved below? avoid: use temporaries only
dests=["t5","a3","a4","a5","a6","a7","t1","t2"]
for tr in range(3):
  for f in range(3):
    for n in NS:
      nm=f"g_{tr}_{f}_{n}"
      o.append(f".align 6\n.globl {nm}\n{nm}:\n li t3,0\n li t4,1\n")
      if tr==0: o.append(" ld t0,0(a0)\n")
      elif tr==1: o.append(" bgeu a0,a1,9f\n")
      else: o.append(" ld t0,0(a1)\n bgeu a0,t0,9f\n")
      for i in range(n):
        if f==0: o.append(f" addi {dests[i%8]},t4,{i%7+1}\n")
        elif f==1: o.append(" nop\n")
        else: o.append(" addi t3,t3,1\n")
      if f==2: o.append(" andi t3,t3,0\n add t5,a2,t3\n ld t6,0(t5)\n")
      else: o.append(" ld t6,0(a2)\n")
      o.append("9:\n ret\n")
o.append(".section .data.rel.ro\n.align 3\n.globl gtab\ngtab:\n")
for tr in range(3):
  for f in range(3):
    for n in NS: o.append(f" .dword g_{tr}_{f}_{n}\n")
o.append(".globl gNS\ngNS:\n"+"".join(f" .dword {n}\n" for n in NS))
o.append(f".globl gNN\ngNN: .dword {len(NS)}\n")
open("gadgets.S","w").write("".join(o))
