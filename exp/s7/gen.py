# Job7: adjacent alternating copies with path-visible fillers; history flip at pos j; PC pads.
N8='bne zero,zero,1f\n nop\n1:'; T8='beq zero,zero,1f\n nop\n1:'; J8='j 1f\n nop\n1:'
Rcond='beqz t1,2f\n nop\n2:'
BR={'eq':'beqz t1,3f','ne':'bnez t1,3f','cT':'beq zero,zero,3f','ind':'beqz t4,3f'}
pairs={'conf':('eq','ne'),'agree':('eq','eq'),'c_ne':('cT','ne'),'eq_c':('eq','cT'),'c_c':('cT','cT'),'ind':('ind','ind')}
fns=[]
def copy(bv, flip):
  F=[N8]*16; G=[T8]*3            # F[0]=pos5 (just before A), G[0]=pos1 (just before B)
  if flip:
    if flip<=3: G[flip-1]=N8
    else: F[flip-5]=T8
  return list(reversed(F))+[Rcond]+list(reversed(G))+[BR[bv]+'\n nop\n3:']
for pad in [0,1,1024]:
  for j in ([0,1,2,3,5,6,8,10,11,12,13,14,15] if pad==0 else [0,6]):
    for pn,(b1,b2) in pairs.items():
      if j and pn in ('c_c','ind','eq_c'): continue
      body=[' xori a2,a2,1',' bnez a2,7f']
      body += [' '+x for x in copy(b1,0)] + [' j 8f'] + [' nop']*pad + ['7:'] + [' '+x for x in copy(b2,j)] + ['8:']
      fns.append((f'pair_p{pad}_j{j}_{pn}', body))
# history length with unconditional jumps that really redirect (j over a nop)
for n in [10,11,12,13,14]:
  for bv in BR:
    fns.append((f'lenJ8_n{n}_{bv}', [' '+Rcond]+[' '+J8]*n+[' '+BR[bv]+'\n nop\n3:']))
s=['.option norvc','.option norelax','.text']
for i,(name,body) in enumerate(fns):
  s.append(f'.balign 64\n.globl f{i}\nf{i}:\n rdcycle t5\n li a2,0\n0:')
  s.append(' slli t0,a1,13\n xor a1,a1,t0\n srli t0,a1,7\n xor a1,a1,t0\n slli t0,a1,17\n xor a1,a1,t0')
  s.append(' andi t1,a1,1\n srli t4,a1,2\n andi t4,t4,1')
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
