# generates test functions f_<type>_<N>_<M>: loop{ A(random); N fillers; B; M fillers }
import sys
def filler(t):
    if t=='n': return ['bne x0,x0,1f','nop','1:']
    if t=='t': return ['beq x0,x0,1f','nop','1:']
    if t=='j': return ['j 1f','nop','1:']
    if t=='p': return ['nop','nop']
def fn(name,t,N,M,align,tm='n'):
    o=[f'.balign 4096','.fill %d,4,0x13'%align,f'.globl {name}',f'{name}:','li t3,1','li t4,0','rdcycle t6','5:']
    o+=['add t0,a0,t4','lbu t1,0(t0)','div t1,t1,t3','div t1,t1,t3','beqz t1,2f','nop','2:']
    for _ in range(N): o+=filler(t)
    # B's operand serially depends on A's operand
    o+=['sub t2,t1,t1','add t0,a1,t4','add t0,t0,t2','lbu t1,0(t0)','div t1,t1,t3','div t1,t1,t3','beqz t1,2f','nop','2:']
    for _ in range(M): o+=filler(tm)
    o+=['sub t2,t1,t1','add t4,t4,t2','addi t4,t4,1','addi a2,a2,-1','beqz a2,99f','j 5b','99:','rdcycle t5','sub a0,t5,t6','ret']
    return o
out=['.option norvc','.text'];tab=[]
al=int(sys.argv[2]);ty=sys.argv[1]
Ns=list(range(0,41))+[48,64,96,128,192,256,384,512,768,1024]
for N in Ns:
    M=max(64,N+32); n=f'f_{ty}_{N}_{M}'; out+=fn(n,ty,N,M,al); tab.append((n,N,M))
n='f_z';out+=fn(n,'n',0,0,al);tab.append((n,-1,0))
out+=['.section .rodata','.globl tab','.balign 8','tab:']
for n,N,M in tab: out+=[f'.dword {n},{N},{M}']
out+=['.dword 0,0,0','.section .note.GNU-stack,"",@progbits']
print('\n'.join(out))
