# block: A(x from arrA); N fillers; timed B(y from arrB); M fillers
import sys
def filler(t,i=0):
    if t[0]=='x': t='t' if (int(t[1:])>>i)&1 else 'n'   # explicit pattern, bit i = i-th filler executed
    return {'n':['bne x0,x0,1f','nop','1:'],'t':['beq x0,x0,1f','nop','1:'],'j':['j 1f','nop','1:'],'p':['nop','nop','nop']}[t]
def tb(arr,res,off):
    return [f'add t0,{arr},t4','lbu t1,0(t0)','rdcycle t5','div t1,t1,t3','div t1,t1,t3','beqz t1,2f','nop','2:','rdcycle t6','sub t6,t6,t5',f'sh t6,{off}({res})']
def block(arrA,arrB,tn,N,tm,M,off,pad=0):
    o=tb(arrA,'a5',off)
    for i in range(N): o+=filler(tn,i)
    o+=['nop']*pad
    o+=tb(arrB,'a5',off+2)
    for i in range(M): o+=filler(tm,i)
    return o
def head(n): return ['.balign 65536',f'.globl {n}',f'{n}:','li t3,1','li t4,0','5:']
tail=['addi a5,a5,8','addi t4,t4,1','addi a4,a4,-1','beqz a4,99f','j 5b','99:','ret']
out=['.option norvc','.text'];tab=[]
def add(n,body,desc): out.extend(head(n)+body+tail); tab.append((n,desc))
def one(tn,N,tm,M): add(f'o{len(tab)}',block('a0','a1',tn,N,tm,M,0),f'one {tn} {N} {tm} {M}')
def two(tn,N,tm,M,delta,tn2=None):
    n=f'w{len(tab)}'; tn2=tn2 or tn
    b=['.balign 4096','7:']+block('a0','a1',tn,N,tm,M,0)+['j 6f',f'.org 7b+{delta}','6:']+block('a2','a3',tn2,N,tm,M,4)
    add(n,b,f'two {tn} {tn2} {N} {tm} {M} delta {delta:#x}')
def finish():
    o=out+['.section .rodata','.globl tab','.balign 8','tab:']
    for i,(n,d) in enumerate(tab): o+=[f'.dword {n},9{i}f']
    o+=['.dword 0,0']
    for i,(n,d) in enumerate(tab): o+=[f'9{i}: .asciz "{d}"']
    o+=['.section .note.GNU-stack,"",@progbits']; print('\n'.join(o))
if __name__=='__main__':
    k=sys.argv[1]
    if k=='one':
        tn,tm=sys.argv[2],sys.argv[3]
        for N in list(range(0,21))+[24,32,48,64,128,256]: one(tn,N,tm,max(40,N+32))
    if k=='two':
        for N in (4,8):
            for d in [1<<i for i in range(10,20)]+[(1<<16)+(1<<j) for j in range(2,16)]: two('n',N,'t',24,d)
    finish()
