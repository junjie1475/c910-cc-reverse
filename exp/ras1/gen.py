# chains of MAX functions; entering at index MAX-N performs exactly N nested calls / N returns
MAX=160
P=print
P(".option norvc\n.text")
def fn(k,i):
    P(f".balign 32\n{k}_{i}:")
    leaf=i==MAX-1
    if leaf:
        if k in("tfix","trnd"):
            P(" fence\n li t3,12345\n li t4,1")
            for _ in range(20): P(" div t3,t3,t4")
            P(" add t3,t3,x0\n fence\n rdcycle t1\n sd t1,0(a1)\n addi a1,a1,8")
        P(" jr t2" if k=="jr" else " ret"); return
    n=f"{k}_{i+1}"
    link="t2" if k=="jr" else "ra"
    P(f" addi sp,sp,-16\n sd {link},0(sp)")
    if k in("rnd","trnd","mrg"):
        P(" lbu t1,0(a0)\n addi a0,a0,1\n beqz t1,1f")
        if k=="mrg": P(f" nop\n j 2f\n1: nop\n nop\n2: jal ra,{n}")
        else: P(f" jal ra,{n}\n j 2f\n1: jal ra,{n}\n nop\n2:")
    elif k=="jr": P(f" jal ra,{n}_e")   # call pushes RAS, but return goes through jr t2
    else: P(f" jal ra,{n}")
    if k in("tfix","trnd"): P(" rdcycle t1\n sd t1,0(a1)\n addi a1,a1,8")
    P(f" ld {link},0(sp)\n addi sp,sp,16")
    P(" jr t2" if k=="jr" else " ret")
for k in("fix","rnd","mrg","tfix","trnd"):
    for i in range(MAX): fn(k,i)
# jr: same shape as fix, ra copied to t2; return with non-link register jump
for i in range(MAX):
    P(f".balign 32\njr_{i}:\njr_{i}_e: mv t2,ra")
    if i<MAX-1: P(f" addi sp,sp,-16\n sd t2,0(sp)\n jal ra,jr_{i+1}_e\n ld t2,0(sp)\n addi sp,sp,16")
    P(" jr t2")
# recursion with a single call site: a0 = depth
P(".balign 32\n.globl rec\nrec: addi a0,a0,-1\n beqz a0,1f\n addi sp,sp,-16\n sd ra,0(sp)\n jal ra,rec\n ld ra,0(sp)\n addi sp,sp,16\n1: ret")
# flat: a0 random ptr, a1 count: count depth-1 calls from two random sites
P(".balign 32\nleaf: ret\n.globl flat\nflat: mv t5,ra\n3: lbu t1,0(a0)\n addi a0,a0,1\n beqz t1,1f\n jal ra,leaf\n j 2f\n1: jal ra,leaf\n nop\n2: addi a1,a1,-1\n bnez a1,3b\n mv ra,t5\n ret")
P(".section .rodata")
for k in("fix","rnd","mrg","tfix","trnd","jr"):
    P(f".balign 8\n.globl tab_{k}\ntab_{k}:")
    for i in range(MAX): P(f" .dword {k}_{i}")
P('.section .note.GNU-stack,"",@progbits')
