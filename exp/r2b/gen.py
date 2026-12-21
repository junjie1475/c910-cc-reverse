# generates ras.S
K=240      # max chain depth for E1
NL=16      # ladder blocks
o=[]
p=o.append
p(".option norvc\n.text\n")
# ---- E1 chain: f_1..f_K, distinct call sites, timestamp after each return
p(".globl e1_run\n.align 4\ne1_run:\n addi sp,sp,-32\n sd ra,24(sp)\n sd s11,16(sp)\n mv s11,a1\n rdcycle t1\n sd t1,%d(s11)\n call f_1\n rdcycle t1\n sd t1,0(s11)\n ld s11,16(sp)\n ld ra,24(sp)\n addi sp,sp,32\n ret\n"%(8*(K+1)))
for i in range(1,K+1):
    p(".align 4\nf_%d:\n addi sp,sp,-16\n sd ra,8(sp)\n addi a0,a0,-1\n beqz a0,1f\n"%i)
    if i<K: p(" call f_%d\n"%(i+1))
    p("1:\n rdcycle t1\n sd t1,%d(s11)\n ld ra,8(sp)\n addi sp,sp,16\n ret\n"%(8*i))
# ---- fill functions rec1 (X=rec1_epi), rec2 (Y=rec2_epi)
for r in (1,2):
    p(".globl rec%d\n.globl rec%d_epi\n.align 6\nrec%d:\n addi sp,sp,-16\n sd ra,8(sp)\n addi a0,a0,-1\n beqz a0,rec%d_epi\n call rec%d\nrec%d_epi:\n ld ra,8(sp)\n addi sp,sp,16\n ret\n"%(r,r,r,r,r,r))
p(".globl rec0\n.align 6\nrec0:\n ret\n")
# ---- ladders: 3 copies of NL contiguous 12-byte blocks
for c in range(3):
    p(".globl lad%d\n.align 6\nlad%d:\n"%(c,c))
    for b in range(NL):
        p(" ld ra,8(sp)\n addi sp,sp,16\n ret\n")
    p(" nop\n nop\n")
# ---- u_run(fillfn a0, F a1, entry a2, frames a3, res a4)
p(""".globl u_run
.globl u_exit
.align 6
u_run:
 addi sp,sp,-64
 sd ra,56(sp)
 sd s8,48(sp)
 sd s9,40(sp)
 sd s10,32(sp)
 sd s11,24(sp)
 mv s9,a2
 mv s10,a3
 mv s11,a4
 mv t2,a0
 mv a0,a1
 jalr ra,0(t2)
 rdcycle t1
 sd t1,0(s11)
 mv s8,sp
 mv sp,s10
 jr s9
.align 4
u_exit:
 rdcycle t1
 sd t1,8(s11)
 mv sp,s8
 ld s11,24(sp)
 ld s10,32(sp)
 ld s9,40(sp)
 ld s8,48(sp)
 ld ra,56(sp)
 addi sp,sp,64
 ret
""")
open("ras.S","w").write("".join(o))
# ---- periodic chains gP_k
o=[]; p=o.append
p(".option norvc\n.text\n")
PS=[1,2,4,7,8,9,16]
for P in PS:
    p(".globl g%d_0\n"%P)
    for k in range(P):
        p(".globl g%d_%d_ret\n.align 4\ng%d_%d:\n addi sp,sp,-16\n sd ra,8(sp)\n addi a0,a0,-1\n beqz a0,g%d_%d_ret\n call g%d_%d\ng%d_%d_ret:\n ld ra,8(sp)\n addi sp,sp,16\n ret\n"%(P,k,P,k,P,k,P,(k+1)%P,P,k))
# p_run(fn a0, D a1, res a2): times one call
p(""".globl p_run
.align 6
p_run:
 addi sp,sp,-32
 sd ra,24(sp)
 sd s11,16(sp)
 mv s11,a2
 mv t2,a0
 mv a0,a1
 rdcycle t1
 sd t1,0(s11)
 jalr ra,0(t2)
 rdcycle t1
 sd t1,8(s11)
 ld s11,16(sp)
 ld ra,24(sp)
 addi sp,sp,32
 ret
""")
# u_run2(fill a0, F a1, entry1 a2, frames a3, res a4, entry2 a5)
p(""".globl u_run2
.globl u_mid
.globl u_exit2
.align 6
u_run2:
 addi sp,sp,-64
 sd ra,56(sp)
 sd s8,48(sp)
 sd s9,40(sp)
 sd s10,32(sp)
 sd s11,24(sp)
 sd s7,16(sp)
 mv s9,a2
 mv s10,a3
 mv s11,a4
 mv s7,a5
 mv t2,a0
 mv a0,a1
 jalr ra,0(t2)
 rdcycle t1
 sd t1,0(s11)
 mv s8,sp
 mv sp,s10
 jr s9
.align 4
u_mid:
 rdcycle t1
 sd t1,8(s11)
 jr s7
.align 4
u_exit2:
 rdcycle t1
 sd t1,16(s11)
 mv sp,s8
 ld s7,16(sp)
 ld s11,24(sp)
 ld s10,32(sp)
 ld s9,40(sp)
 ld s8,48(sp)
 ld ra,56(sp)
 addi sp,sp,64
 ret
""")
open("ras2.S","w").write("".join(o))
