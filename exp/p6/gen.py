# Job6: alignment (PC of B) x distance matrix, to expose PC/history hashing.
F={'T8':'beq zero,zero,1f\n nop\n1:','N8':'bne zero,zero,1f\n nop\n1:'}
Rcond='beqz t1,2f\n nop\n2:'
BR={'eq':'beqz t1,3f','ne':'bnez t1,3f','cT':'beq zero,zero,3f','ind':'beqz t4,3f'}
fns=[]
for fk in ['N8','T8']:
  for n in [4,6,8,10,11,12,13,14]:
    for m in range(8):
      for bv in (['eq','ne','cT'] + (['ind'] if m==0 else [])):
        fns.append((f'{fk}_n{n}_m{m}_{bv}', [Rcond]+[F[fk]]*n+['nop']*m+[BR[bv]+'\n nop\n3:']))
s=['.option norvc','.option norelax','.text']
for i,(name,seq) in enumerate(fns):
  s.append(f'.balign 64\n.globl f{i}\nf{i}:\n rdcycle t5\n0:')
  s.append(' slli t0,a1,13\n xor a1,a1,t0\n srli t0,a1,7\n xor a1,a1,t0\n slli t0,a1,17\n xor a1,a1,t0')
  s.append(' andi t1,a1,1\n srli t4,a1,2\n andi t4,t4,1')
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
