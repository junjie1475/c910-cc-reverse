# generates chain.S
M = 96
o = []
w = o.append
w(".option norvc")
w(".text")
# run_chain(entry, iters): calls entry iters times
w(".globl run_chain\n.balign 64\nrun_chain:")
w(" addi sp,sp,-32\n sd ra,0(sp)\n sd s0,8(sp)\n sd s1,16(sp)\n mv s0,a0\n mv s1,a1")
w("1: jalr ra,0(s0)\n addi s1,s1,-1\n bnez s1,1b")
w(" ld ra,0(sp)\n ld s0,8(sp)\n ld s1,16(sp)\n addi sp,sp,32\n ret")
# run_rec(n, iters)
w(".globl run_rec\n.balign 64\nrun_rec:")
w(" addi sp,sp,-32\n sd ra,0(sp)\n sd s0,8(sp)\n sd s1,16(sp)\n mv s0,a0\n mv s1,a1")
w("1: mv a0,s0\n jal ra,recS\n addi s1,s1,-1\n bnez s1,1b")
w(" ld ra,0(sp)\n ld s0,8(sp)\n ld s1,16(sp)\n addi sp,sp,32\n ret")
# variant S: single recursive function, all inner return addresses equal
w(".balign 64\nrecS:")
w(" beqz a0,2f\n addi sp,sp,-16\n sd ra,0(sp)\n addi a0,a0,-1\n jal ra,recS\n ld ra,0(sp)\n addi sp,sp,16\n2: ret")
# variant C: distinct call sites, shared ret instruction
w(".balign 64\ncommon_ret:\n ld ra,0(sp)\n addi sp,sp,16\n ret")
w(".balign 64")
for i in range(M):
    w(f".balign 16\nC{i}:\n addi sp,sp,-16\n sd ra,0(sp)\n jal ra,C{i+1}\n j common_ret")
w(f".balign 16\nC{M}:\n ret")
# variant U: distinct call sites, each function has its own ret
w(".balign 64")
for i in range(M):
    w(f".balign 32\nU{i}:\n addi sp,sp,-16\n sd ra,0(sp)\n jal ra,U{i+1}\n ld ra,0(sp)\n addi sp,sp,16\n ret")
w(f".balign 32\nU{M}:\n ret")
w(".data\n.balign 8\n.globl tblC\ntblC:")
for i in range(M+1): w(f" .dword C{i}")
w(".globl tblU\ntblU:")
for i in range(M+1): w(f" .dword U{i}")
open("chain.S","w").write("\n".join(o)+"\n")
