o=[]; p=o.append
p(".option norvc\n.text\n")
Q=10
p(""".globl q_run
.align 6
q_run:
 addi sp,sp,-48
 sd ra,40(sp)
 sd s11,32(sp)
 sd s10,24(sp)
 sd s9,16(sp)
 mv s11,a1
 mv s10,a2
 mv s9,a3
 rdcycle t1
 sd t1,%d(s11)
 call q_1
 rdcycle t1
 sd t1,0(s11)
 ld s9,16(sp)
 ld s10,24(sp)
 ld s11,32(sp)
 ld ra,40(sp)
 addi sp,sp,48
 ret
"""%(8*(Q+1)))
for i in range(1,Q+1):
    p(".align 4\nq_%d:\n addi sp,sp,-16\n sd ra,8(sp)\n addi a0,a0,-1\n beqz a0,in_%d\n"%(i,i))
    if i<Q: p(" call q_%d\n"%(i+1))
    p("1:\n rdcycle t1\n sd t1,%d(s11)\n ld ra,8(sp)\n addi sp,sp,16\n ret\n"%(8*i))
    p("in_%d:\n ld t3,0(s10)\n li t4,1000003\n li t5,7\n div t4,t4,t5\n div t4,t4,t5\n div t4,t4,t5\n div t4,t4,t5\n andi t4,t4,0\n add t3,t3,t4\n bnez t3,B_%d\n j 1b\n"%(i,i))
    p("B_%d:\n mv a1,s9\n beqz a1,1b\n call w_1\n j 1b\n"%i)
W=8
for i in range(1,W+1):
    p(".align 4\nw_%d:\n addi sp,sp,-16\n sd ra,8(sp)\n addi a1,a1,-1\n beqz a1,2f\n"%i)
    if i<W: p(" call w_%d\n"%(i+1))
    p("2:\n ld ra,8(sp)\n addi sp,sp,16\n ret\n")
open("q.S","w").write("".join(o))
