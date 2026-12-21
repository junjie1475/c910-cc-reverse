import sys; sys.path.insert(0,'.')
from gen import emit
P=32
A=[]
def pair(d1,d2,f,b):
    L=max(d1,d2); s=[f]*L; s[L-d1]='R1'; s[L-d2]='R2'; return ['T']*P+s+[b]
# 1. operator signature at offsets 11,12,13 (x1 at p, x2 at p+D), T context
for D in [11,12,13]:
    for p in range(1,12):
        if p+D>24: continue
        for b,bn in [('B1','x1'),('B3','xor'),('B4','and')]:
            A.append((f'OP_{bn}_D{D}_{p}',32,pair(p,p+D,'T',b)))
# 3. unconditional jumps: A at T-distance d, m J's inserted right after A
for d in [14,18,21]:
    for m in range(0,9): A.append((f'J_d{d}_m{m}',32,['T']*P+['R1']+['J']*m+['T']*(d-1)+['B1']))
# J-only fillers sweep
for d in [2,5,10,20,23,30]: A.append((f'Jonly_{d}',32,['T']*P+['R1']+['J']*(d-1)+['B1']))
emit(A,'kA.S','vA.h','ka')
B=[]
for f in 'TN':
    for d1 in range(1,25):
        for d2 in range(d1+1,25):
            B.append((f'GX{f}_{d1}_{d2}',32,pair(d1,d2,f,'B3')))
emit(B,'kB.S','vB.h','kb')
print(len(A),len(B))
