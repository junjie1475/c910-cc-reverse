# generates bench_asm.S
import random
random.seed(12345)
o=[]
w=o.append
w(".text")
NF=48
# f chain: f_i calls f_{i-1}; f_0 calls g_action
for i in range(NF):
    w(".balign 64"); w(f".globl f_{i}"); w(f"f_{i}:")
    w("addi sp,sp,-16"); w("sd ra,8(sp)")
    if i==0:
        w("la t1,g_action"); w("ld t1,0(t1)"); w("jalr ra,0(t1)")
    else:
        w(f"call f_{i-1}")
    w("ld ra,8(sp)"); w("addi sp,sp,16"); w("ret")
# h chain (user deep calls, balanced), h_0 just returns
for i in range(NF):
    w(".balign 64"); w(f".globl h_{i}"); w(f"h_{i}:")
    if i==0:
        w("ret"); continue
    w("addi sp,sp,-16"); w("sd ra,8(sp)")
    w(f"call h_{i-1}")
    w("ld ra,8(sp)"); w("addi sp,sp,16"); w("ret")
w(".data"); w(".balign 8"); w(".globl htab"); w("htab:")
for i in range(NF): w(f".dword h_{i}")
w(".globl ftab"); w("ftab:")
for i in range(NF): w(f".dword f_{i}")
w(".text")
# action: params in g_par: [0]=kpush [1]=kpop [2]=deep(-1 none) [3]=spin [4]=dosys [5]=nr [6..10]=a0..a4 [11]=sled
w(".balign 64"); w(".globl act"); w("act:")
w("mv t6,ra"); w("la t5,g_par")
w("ld t2,0(t5)")
w("1: beqz t2,2f"); w("jal ra,3f"); w("3: addi t2,t2,-1"); w("j 1b"); w("2:")
w("ld t2,8(t5)")
w("4: beqz t2,5f"); w("la ra,6f"); w("ret"); w("6: addi t2,t2,-1"); w("j 4b"); w("5:")
w("ld t2,16(t5)"); w("bltz t2,7f"); w("la t1,htab"); w("slli t2,t2,3"); w("add t1,t1,t2"); w("ld t1,0(t1)"); w("jalr ra,0(t1)"); w("la t5,g_par"); w("7:")
w("ld t2,24(t5)")
w("8: beqz t2,9f"); w("addi t2,t2,-1"); w("j 8b"); w("9:")
w("ld t2,88(t5)"); w("beqz t2,11f"); w("call nopsled"); w("la t5,g_par"); w("11:")
w("ld t2,32(t5)"); w("beqz t2,10f")
w("ld a7,40(t5)"); w("ld a0,48(t5)"); w("ld a1,56(t5)"); w("ld a2,64(t5)"); w("ld a3,72(t5)"); w("ld a4,80(t5)")
w("ecall"); w("10:")
w("rdcycle t0"); w("la t1,g_tmid"); w("sd t0,0(t1)")
w("mv ra,t6"); w("ret")
# nop sled 128KB
w(".balign 64"); w(".globl nopsled"); w("nopsled:")
w(".option push"); w(".option norvc")
w(".rept 32768"); w("nop"); w(".endr"); w(".option pop"); w("ret")
# indirect chain: M blocks, block i: ld t1, 8*i(a0); jr t1. entry: ld t1, 8*M(a0)
def ichain(name,M,align):
    order=list(range(M+1)); random.shuffle(order)
    w(f".balign 64"); w(f".globl {name}"); w(f"{name}:")
    w(f"li t3,{8*M}"); w("add t3,t3,a0"); w("ld t1,0(t3)"); w("jr t1")
    for i in order:
        w(f".balign {align}"); w(f".globl {name}_b{i}"); w(f"{name}_b{i}:")
        if i==M: w("ret")
        else:
            if 8*i<2048: w(f"ld t1,{8*i}(a0)")
            else: w(f"li t3,{8*i}"); w("add t3,t3,a0"); w("ld t1,0(t3)")
            w("jr t1")
ichain("ich",64,64)
ichain("pch",1024,16)
w(".data"); w(".balign 8")
for nm,M in (("ich",64),("pch",1024)):
    w(f".globl {nm}_addrs"); w(f"{nm}_addrs:")
    for i in range(M+1): w(f".dword {nm}_b{i}")
w(".text")
# branch blocks
def bblock(name,N,mode):
    w(".balign 64"); w(f".globl {name}"); w(f"{name}:"); w("li a0,1")
    for i in range(N):
        t = (random.random()<0.5) if mode=="rand" else (mode=="T")
        w(("bnez" if t else "beqz")+" a0,1f"); w("addi t2,t2,1"); w("1:")
    w("ret")
bblock("bb_rand",512,"rand")
bblock("bb_T",512,"T")
bblock("bb_NT",512,"NT")
bblock("pb_rand",4096,"rand")
open("bench_asm.S","w").write("\n".join(o)+"\n")
