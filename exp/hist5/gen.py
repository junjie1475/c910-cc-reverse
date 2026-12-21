# Two blocks, identical layout, block2 = block1 + delta.  Each block: 8 pre-branches (taken), A(random), 8 fillers (NT), B(timed).
# Global history seen by B (bit0 = most recent): bits0-7 fillers, bit8 = A, bits 9-16 = pre-branches.
# In block 2 exactly one history bit k may be flipped.  B1=A1, B2=A2 (corr) or !A2 (oppose).
# Layout is searched so that no two taken control transfers share (pc>>2)&127 (small BTB) and B1.pc has the delta bits clear.
import sys,random
def build(delta,flips,seed,flipsin1=()):
    r=random.Random(seed); ins=[]; ctl=[]  # ins: (text,labels)
    gaps=[r.randrange(0,4) for _ in range(20)]; start=r.randrange(0,120)
    A=max(65536,2*delta)//4 if False else 0
    def block(base,arrA,arrB,off,fl,bpc):
        o=[];pc=base
        def e(s,taken=False):
            nonlocal pc
            if taken: ctl.append(pc)
            o.append(s); pc+=4
        def br(t):
            e('beq x0,x0,1f' if t else 'bne x0,x0,1f',t); e('nop'); o.append('1:')
        def tb(arr,res):
            for s in (f'add t0,{arr},t4','lbu t1,0(t0)','rdcycle t5','div t1,t1,t3','div t1,t1,t3'): e(s)
            p=pc; e('beqz t1,2f',True); e('nop'); o.append('2:')
            for s in ['div t1,t1,t3']*3+['add t5,t5,t1','sub t5,t5,t1','rdcycle t6','sub t6,t6,t5',f'sh t6,{res}(a5)']: e(s)
            return p
        g=iter(gaps)
        for i in range(8):
            br((16-i) not in fl)
            for _ in range(next(g)): e('nop')
        tb(arrA,off)
        for i in range(8): br((7-i) in fl)
        bpc.append(tb(arrB,off+2))
        return o,pc
    bp=[]
    o=['li t3,1','li t4,0','5:']; pc=8+0
    o=['nop']*start+o; pc+=4*start
    b0=pc
    b1,pc=block(pc,'a0','a1',0,flipsin1,bp)
    ctl.append(pc); o+=b1+['j 6f']; pc+=4
    b=b0+delta
    if b<pc: return None
    b2,pc=block(b,'a2','a3',4,flips,bp)
    o+=[f'.org 7b+{b}','6:']+b2+['addi a5,a5,8','addi t4,t4,1','addi a4,a4,-1','beqz a4,99f']
    ctl.append(pc+16); o+=['j 5b','99:','ret']
    s=[(c>>2)&127 for c in ctl]
    if len(set(s))<len(s): return None
    if bp[0]&delta: return None
    assert bp[1]-bp[0]==delta
    return o,bp
out=['.option norvc','.option norelax','.text'];tab=[]
def add(delta,flips,name,align):
    for seed in range(200000):
        x=build(delta,flips,seed)
        if x: break
    else: raise SystemExit(f'no layout {delta:#x} {flips}')
    n=f'w{len(tab)}'
    out.extend([f'.balign {align}',f'.globl {n}',f'{n}:','7:']+x[0]); tab.append((n,name+f' Bpc {x[1][0]&0xfffff:#x}'))
delta=int(sys.argv[1],0); align=65536
while align<=delta: align*=2
if len(sys.argv)>2:
    for a in sys.argv[2:]: 
        f=[int(v) for v in a.split(',') if v!='-']; add(delta,f,f'two d {delta:#x} flip {a}',align)
else:
    for k in [None]+list(range(8))+list(range(9,16)): add(delta,[] if k is None else [k],f'two d {delta:#x} flip {k}',align)
print('\n'.join(out+['.section .rodata','.globl tab','.balign 8','tab:']+[f'.dword {n},9{i}f' for i,(n,d) in enumerate(tab)]+['.dword 0,0']+[f'9{i}: .asciz "{d}"' for i,(n,d) in enumerate(tab)]+['.section .note.GNU-stack,"",@progbits']))
