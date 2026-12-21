# Per-return timing chains, MAX functions; enter at MAX-N => N nested calls.
# trnd : random call site at each level (as in ras1)
# tpad : same, but fence+96 nops between branch and each call, so a mispredicted branch
#        is resolved before any wrong-path call can be fetched
# tpadm: control, same branches/padding, both arms merge into one call site (fixed return addr)
# tfix : one call site per level, no branches
MAX=40
P=print
P(".option norvc\n.text")
PAD=" fence\n .rept 96\n nop\n .endr"
def stamp(): P(" rdcycle t1\n sd t1,0(a1)\n addi a1,a1,8")
def fn(k,i):
    P(f".balign 32\n{k}_{i}:")
    if i==MAX-1:
        P(" fence\n li t3,12345\n li t4,1")
        for _ in range(20): P(" div t3,t3,t4")
        P(" fence"); stamp(); P(" ret"); return
    n=f"{k}_{i+1}"
    P(" addi sp,sp,-16\n sd ra,0(sp)")
    if k!="tfix": P(" lbu t1,0(a0)\n addi a0,a0,1\n beqz t1,1f")
    if k=="tfix": P(f" jal ra,{n}")
    elif k=="trnd": P(f" jal ra,{n}\n j 2f\n1: jal ra,{n}\n nop\n2:")
    elif k=="tpad": P(f"{PAD}\n jal ra,{n}\n j 2f\n1:{PAD}\n jal ra,{n}\n nop\n2:")
    else: P(f" nop\n j 2f\n1: nop\n2:{PAD}\n jal ra,{n}")
    stamp(); P(" ld ra,0(sp)\n addi sp,sp,16\n ret")
K=("tfix","trnd","tpad","tpadm")
for k in K:
    for i in range(MAX): fn(k,i)
# outer(fn a2, buf a1, bit a0): one of two sites calls the *fixed* chain; only outermost return varies
P(".balign 32\n.globl outer\nouter: mv s10,ra\n beqz a0,1f")
P(f"{PAD}\n jalr ra,0(a2)\n rdcycle t1\n j 2f\n1:{PAD}\n jalr ra,0(a2)\n rdcycle t1\n nop\n2: sd t1,0(a1)\n mv ra,s10\n ret")
P(".section .rodata")
for k in K:
    P(f".balign 8\n.globl tab_{k}\ntab_{k}:")
    for i in range(MAX): P(f" .dword {k}_{i}")
P('.section .note.GNU-stack,"",@progbits')
