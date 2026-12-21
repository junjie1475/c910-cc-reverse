M = 40
o = []; w = o.append
w(".option norvc\n.text")
w(".globl run_chain\n.balign 64\nrun_chain:")
w(" addi sp,sp,-32\n sd ra,0(sp)\n sd s0,8(sp)\n sd s1,16(sp)\n mv s0,a0\n mv s1,a1")
w("1: jalr ra,0(s0)\n addi s1,s1,-1\n bnez s1,1b")
w(" ld ra,0(sp)\n ld s0,8(sp)\n ld s1,16(sp)\n addi sp,sp,32\n ret")
def chain(p, align, pad, leafdelay, ret_label):
    w(f".balign 64\n{ret_label}:\n ld ra,0(sp)\n addi sp,sp,16\n ret")
    for i in range(M):
        w(f".balign {align}\n{p}{i}:\n addi sp,sp,-16\n sd ra,0(sp)")
        for _ in range(pad): w(" nop")
        w(f" jal ra,{p}{i+1}\n j {ret_label}")
    w(f".balign {align}\n{p}{M}:")
    if leafdelay==-1:
        w(" fence.i")
    elif leafdelay:
        # dependent multiply chain ~ leafdelay muls; ret depends on it
        w(" li t0,3\n li t1,1")
        for _ in range(leafdelay): w(" mul t1,t1,t0")
        w(" andi t1,t1,0\n add ra,ra,t1")
    w(" ret")
# variant A: baseline same as ras1 C
chain("A", 16, 0, 0, "retA")
# variant B: leaf delay (calls likely retire before returns resolve)
chain("B", 16, 0, 60, "retB")
# variant P: different alignment/padding: 64-byte aligned functions with nops
chain("P", 64, 5, 0, "retP")
chain("F", 16, 0, -1, "retF")
w(".data\n.balign 8")
for p in "ABPF":
    w(f".globl tbl{p}\ntbl{p}:")
    for i in range(M+1): w(f" .dword {p}{i}")
open("chain.S","w").write("\n".join(o)+"\n")
