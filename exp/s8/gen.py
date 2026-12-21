# Job8: (A) double-flip fold test; (B) PC-component test with real fillers; (C) local-history test.
import itertools
N8='bne zero,zero,1f\n nop\n1:'; T8='beq zero,zero,1f\n nop\n1:'
Rcond='beqz t1,2f\n nop\n2:'
BR={'eq':'beqz t1,3f','ne':'bnez t1,3f','cT':'beq zero,zero,3f','cN':'bne zero,zero,3f','ind':'beqz t4,3f'}
fns=[]
def copy(bv, flips):
  F=[N8]*16; G=[T8]*3
  for f in flips:
    if f<=3: G[f-1]=N8
    else: F[f-5]=T8
  return list(reversed(F))+[Rcond]+list(reversed(G))+[BR[bv]+'\n nop\n3:']
def pair(b1,b2,flips):
  return [' xori a2,a2,1',' bnez a2,7f']+[' '+x for x in copy(b1,())]+[' j 8f','7:']+[' '+x for x in copy(b2,flips)]+['8:']
for pn,(b1,b2) in {'conf':('eq','ne'),'agree':('eq','eq'),'c_c':('cT','cT'),'ind':('ind','ind')}.items():
  fns.append((f'dbl_none_{pn}', pair(b1,b2,())))
P=[1,2,3]+list(range(5,14))
for p,q in itertools.combinations(P,2):
  for pn,(b1,b2) in {'conf':('eq','ne'),'agree':('eq','eq')}.items():
    fns.append((f'dbl_{p}-{q}_{pn}', pair(b1,b2,(p,q))))
# (B) constant branch after m uniform real fillers
for fk,fs in [('N8',N8),('T8',T8)]:
  for m in [13,16,24]:
    for bv in ['cT','cN']:
      fns.append((f'pc_{fk}_m{m}_{bv}', [' '+fs]*m+[' '+BR[bv]+'\n nop\n3:']))
# (C) periodic branch X (taken once every P iterations) after 14 random branches
for per in [2,3,4,6,8,12,16]:
  for xv in ['pat','cT','rnd']:
    body=[]
    for k in range(14):
      body.append(f' srli t0,a1,{k+3}\n andi t0,t0,1\n beqz t0,2f\n nop\n2:')
    body.append(f' addi a3,a3,1\n li t6,{per}\n xor t0,a3,t6\n snez t0,t0\n neg t0,t0\n and a3,a3,t0')
    xb={'pat':'beqz a3,3f','cT':'beq zero,zero,3f','rnd':'beqz t4,3f'}[xv]
    body.append(f' {xb}\n nop\n3:')
    fns.append((f'loc_P{per}_{xv}', body))
s=['.option norvc','.option norelax','.text']
for i,(name,body) in enumerate(fns):
  s.append(f'.balign 64\n.globl f{i}\nf{i}:\n rdcycle t5\n li a2,0\n li a3,0\n0:')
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
