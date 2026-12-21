# Single-copy model-discrimination tests.
# regs: t1,t2,t4 = independent random bits per iteration; t3 = t1^t2
F={'T':'beq zero,zero,1f\n1:','N':'bne zero,zero,1f\n1:','J':'j 1f\n1:'}
def R(reg): return f'beqz {reg},2f\n nop\n2:'          # random branch, taken iff reg==0
BR={'eqR1':'beqz t1,3f','neR1':'bnez t1,3f','eqR2':'beqz t2,3f','neR2':'bnez t2,3f',
    'xor':'beqz t3,3f','cT':'beq zero,zero,3f','cN':'bne zero,zero,3f','ind':'beqz t4,3f'}
fns=[]  # (name, body-lines)
def add(name, seq):
  fns.append((name, seq))
# 1) two random branches, B variants, filler kinds
for fk in 'TNJ':
  for k1,k2 in [(2,2),(0,0),(4,4)]:
    for bv in BR:
      add(f'two_{fk}_k{k1}{k2}_{bv}', [R('t1')]+[F[fk]]*k1+[R('t2')]+[F[fk]]*k2+[BR[bv]+'\n nop\n3:'])
# 2) one random branch then N fillers, B = R1 / !R1 / cT / ind
for fk in 'TNJ':
  for n in [0,2,4,6,8,9,10,11,12,13,14,16]:
    for bv in ['eqR1','neR1','cT','cN','ind']:
      add(f'one_{fk}_n{n}_{bv}', [R('t1')]+[F[fk]]*n+[BR[bv]+'\n nop\n3:'])
# 3) PC-in-index: constant branch P after M uniform fillers (no random branch near)
for fk in 'TNJ':
  for m in [4,8,12,16,24]:
    for bv in ['cT','cN']:
      add(f'pc_{fk}_m{m}_{bv}', [F[fk]]*m+[BR[bv]+'\n nop\n3:'])
s=['.option norvc','.option norelax','.text']
for i,(name,seq) in enumerate(fns):
  s.append(f'.balign 64\n.globl f{i}\nf{i}:\n rdcycle t5\n0:')
  s.append(' slli t0,a1,13\n xor a1,a1,t0\n srli t0,a1,7\n xor a1,a1,t0\n slli t0,a1,17\n xor a1,a1,t0')
  s.append(' andi t1,a1,1\n srli t2,a1,1\n andi t2,t2,1\n srli t4,a1,2\n andi t4,t4,1\n xor t3,t1,t2')
  # isolate from loop-top: 16 J fillers (they enter history per h1) - keep R1 history context fixed
  for x in seq: s.append(' '+x)
  s.append(' addi a0,a0,-1\n bnez a0,0b\n rdcycle t6\n sub a0,t6,t5\n ret')
open('gen.S','w').write('\n'.join(s)+'\n')
h=['typedef unsigned long (*fn_t)(unsigned long, unsigned long);']
for i in range(len(fns)): h.append(f'unsigned long f{i}(unsigned long, unsigned long);')
h.append('struct ent { const char *n; fn_t f; } tab[] = {')
for i,(n,_) in enumerate(fns): h.append(f'{{"{n}",f{i}}},')
h.append('};')
open('table.h','w').write('\n'.join(h)+'\n')
print(len(fns))
