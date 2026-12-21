# Generates gen.S and table.h: history-length sweep.
import sys
NS = list(range(0,65)) + [72,80,88,96,112,128,160,192,256,320,384,512,640,768,1024,1280,1536,2048]
KINDS = {'NT':'bne zero,zero,1f\n1:', 'T':'beq zero,zero,1f\n1:', 'J':'j 1f\n1:'}
VARS = {'test':'beqz t1,3f\n nop\n3:', 'const':'beq zero,zero,3f\n nop\n3:', 'indep':'beqz t2,3f\n nop\n3:'}
s = ['.option norvc', '.text']
tab = []
for k,f in KINDS.items():
  for n in NS:
    for v,b in VARS.items():
      name = f'f_{k}_{v}_{n}'
      s.append(f'.globl {name}\n.balign 64\n{name}:')
      s.append(' rdcycle t5')
      s.append('0:')
      s.append(' slli t0,a1,13\n xor a1,a1,t0\n srli t0,a1,7\n xor a1,a1,t0\n slli t0,a1,17\n xor a1,a1,t0')
      s.append(' andi t1,a1,1\n srli t2,a1,1\n andi t2,t2,1')
      s.append(' beqz t1,2f\n nop\n2:')
      for i in range(n): s.append(' '+f)
      s.append(' '+b)
      s.append(' addi a0,a0,-1\n bnez a0,0b')
      s.append(' rdcycle t6\n sub a0,t6,t5\n ret')
      tab.append(f'{{"{k}","{v}",{n},{name}}},')
open('gen.S','w').write('\n'.join(s)+'\n')
h = ['typedef unsigned long (*fn_t)(unsigned long, unsigned long);']
for k in KINDS:
  for n in NS:
    for v in VARS: h.append(f'unsigned long f_{k}_{v}_{n}(unsigned long, unsigned long);')
h.append('struct ent { const char *k, *v; int n; fn_t f; } tab[] = {'); h += tab; h.append('};')
open('table.h','w').write('\n'.join(h)+'\n')
