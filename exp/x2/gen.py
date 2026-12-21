# XOR/aliasing matrix: B1 (copy1) and B2 (copy2) see the same global history except
# filler at position j flipped (T->NT) in copy2; B2 PC = B1 PC ^ 2^22 ^ 2^b.
# conflict: B1=A, B2=!A ; agree: B1=B2=A ; indep: both random independent.
JS = [0,1,2,3] + list(range(5,17))      # 0 = no flip; pos4 = A
BS = [0] + list(range(1,22))            # 0 = no low PC bit
NF = 24; BOFF = (NF+2+3)*4; CLEN = BOFF+8+12
T='beq zero,zero,1f\n1:'; NT='bne zero,zero,1f\n1:'
cfgs=[]
for j in JS:
  for b in BS:
    for v in ['conflict','agree']+(['indep'] if j==0 else []):
      cfgs.append((j,b,v))
R1=0x10000; used2=[]; copies=[]; cur=R1
def free2(a):
  for (s,e) in used2:
    if a < e+16 and a+CLEN+16 > s: return False
  return True
for i,(j,b,v) in sorted(enumerate(cfgs), key=lambda t:-t[1][1]):
  D = (1<<22) + ((1<<b) if b else 0)
  c1=cur
  while True:
    B1=c1+BOFF
    if b and (B1>>b)&1:
      c1=(((B1>>b)+1)<<b)-BOFF; continue
    if free2(c1+D): break
    c1+=8
  cur=c1+CLEN+16
  assert cur < (1<<22)
  used2.append((c1+D,c1+D+CLEN))
  copies.append((c1,i,1)); copies.append((c1+D,i,2))
copies.sort()
s=['.option norvc','.option norelax','.section .bpslots,"ax",@progbits','.p2align 23','slotbase:']
pos=0
for (a,i,c) in copies:
  j,b,v=cfgs[i]
  assert a>=pos
  s.append(f'.skip {a-pos}\ncp{i}_{c}:'); pos=a+CLEN
  fill=[T]*NF
  if c==2 and j>=5: fill[j-5]=NT      # F1 is pos5 -> fill index 0 is F1
  for k in reversed(range(NF)): s.append(' '+fill[k])
  s.append(' beqz t1,2f\n nop\n2:')
  g=[T]*3
  if c==2 and 1<=j<=3: g[j-1]=NT       # G1 pos1
  for k in reversed(range(3)): s.append(' '+g[k])
  if v=='indep': br='beqz t2,3f'
  elif v=='conflict' and c==2: br='bnez t1,3f'
  else: br='beqz t1,3f'
  s.append(f'B{i}_{c}: {br}\n nop\n3:')
  s.append(f' la t3,tail{i}\n jr t3')
s.append('.text')
for i,(j,b,v) in enumerate(cfgs):
  s.append(f'.balign 64\n.globl f{i}\nf{i}:\n rdcycle t5\n li t4,0\n0:')
  s.append(' slli t0,a1,13\n xor a1,a1,t0\n srli t0,a1,7\n xor a1,a1,t0\n slli t0,a1,17\n xor a1,a1,t0')
  s.append(' andi t1,a1,1\n srli t2,a1,1\n andi t2,t2,1\n xori t4,t4,1')
  s.append(f' bnez t4,5f\n la t3,cp{i}_1\n jr t3\n5:\n la t3,cp{i}_2\n jr t3')
  s.append(f'tail{i}:\n addi a0,a0,-1\n bnez a0,0b\n rdcycle t6\n sub a0,t6,t5\n ret')
open('gen.S','w').write('\n'.join(s)+'\n')
h=['typedef unsigned long (*fn_t)(unsigned long, unsigned long);']
for i in range(len(cfgs)): h.append(f'unsigned long f{i}(unsigned long, unsigned long);')
h.append('struct ent { int j,b; const char *v; fn_t f; } tab[] = {')
for i,(j,b,v) in enumerate(cfgs): h.append(f'{{{j},{b},"{v}",f{i}}},')
h.append('};')
open('table.h','w').write('\n'.join(h)+'\n')
print(len(cfgs), hex(cur))
