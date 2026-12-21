# Job5: direction-vs-path history; adjacent-copy aliasing diagnosis.
F={'T':'beq zero,zero,1f\n1:','T8':'beq zero,zero,1f\n nop\n1:','N8':'bne zero,zero,1f\n nop\n1:'}
Rcond='beqz t1,2f\n nop\n2:'          # direction and path both depend on t1
Rdir='beqz t1,2f\n2:'                 # direction depends on t1, next PC identical
Rpath='la t3,2f\n slli t6,t1,3\n add t3,t3,t6\n jr t3\n2:\n nop\n nop\n'  # always taken, target differs by 8
BR={'eq':'beqz t1,3f','ne':'bnez t1,3f','cT':'beq zero,zero,3f','ind':'beqz t4,3f'}
fns=[]
def add(n,body): fns.append((n,body))
def single(seq): return [' '+x for x in seq]
for rk,rc in [('cond',Rcond),('dir',Rdir),('path',Rpath)]:
  for fk in ['T','T8']:
    for n in [0,1,2,4,8]:
      for bv in BR:
        add(f'{rk}_{fk}_n{n}_{bv}', single([rc]+[F[fk]]*n+[BR[bv]+'\n nop\n3:']))
# history length with path-visible fillers
for fk in ['T8','N8']:
  for n in [4,6,8,10,11,12,13,14,16]:
    for bv in BR:
      add(f'len_{fk}_n{n}_{bv}', single([Rcond]+[F[fk]]*n+[BR[bv]+'\n nop\n3:']))
# adjacent two-copy (alternating iterations) diagnosis, like x2 but no far jumps
pairs={'conf':('eq','ne'),'agree':('eq','eq'),'c_ne':('cT','ne'),'eq_c':('eq','cT'),'c_c':('cT','cT'),'ind':('ind','ind'),'ne_ne':('ne','ne')}
for fk in ['T','T8']:
  for pn,(b1,b2) in pairs.items():
    body=[' xori a2,a2,1',' bnez a2,7f']
    for c,bv in [(1,b1),(2,b2)]:
      if c==2: body.append('7:')
      body += single([F[fk]]*16+[Rcond]+[F[fk]]*3+[BR[bv]+'\n nop\n3:'])
      if c==1: body.append(' j 8f')
    body.append('8:')
    add(f'pair_{fk}_{pn}', body)
s=['.option norvc','.option norelax','.text']
for i,(name,body) in enumerate(fns):
  s.append(f'.balign 64\n.globl f{i}\nf{i}:\n rdcycle t5\n li a2,0\n0:')
  s.append(' slli t0,a1,13\n xor a1,a1,t0\n srli t0,a1,7\n xor a1,a1,t0\n slli t0,a1,17\n xor a1,a1,t0')
  s.append(' andi t1,a1,1\n srli t2,a1,1\n andi t2,t2,1\n srli t4,a1,2\n andi t4,t4,1\n xor t3,t1,t2')
  s += body
  s.append(' addi a0,a0,-1\n bnez a0,0b\n rdcycle t6\n sub a0,t6,t5\n ret')
open('gen.S','w').write('\n'.join(s)+'\n')
h=['typedef unsigned long (*fn_t)(unsigned long, unsigned long);']
for i in range(len(fns)): h.append(f'unsigned long f{i}(unsigned long, unsigned long);')
h.append('struct ent { const char *n; fn_t f; } tab[] = {')
for i,(n,_) in enumerate(fns): h.append(f'{{"{n}",f{i}}},')
h.append('};')
open('table.h','w').write('\n'.join(h)+'\n')
print(len(fns))
