import sys; sys.path.insert(0,'.')
from gen import emit
P=32
A=[]
def pair(d1,d2,f,b):
    L=max(d1,d2); s=[f]*L; s[L-d1]='R1'; s[L-d2]='R2'; return ['T']*P+s+[b]
# (a) slot offset (PC low bits) single sweeps
for o in [4,8,12]:
    for f in 'TN':
        for d in range(1,25): A.append((f'SO{o}{f}_{d}',32,['T']*P+['R1']+[f]*(d-1)+['B1'],None,o,0))
# (c) only B shifted by 4
for f in 'TN':
    for d in range(1,25): A.append((f'SB4{f}_{d}',32,['T']*P+['R1']+[f]*(d-1)+['B1'],None,0,4))
# (b) operator signatures for low positions vs 9..14 later
for f in 'TN':
    for p in range(1,5):
        for D in range(9,15):
            for b,bn in [('B1','x1'),('B3','xor'),('B4','and')]:
                A.append((f'OP{f}_{bn}_{p}_{p+D}',32,pair(p,p+D,f,b)))
# (d) 3-way: x1 at p, x2 at p+12, for p=5..10, also B=x2 (symmetry)
for p in range(5,11):
    A.append((f'OPT_x2_{p}_{p+12}',32,pair(p,p+12,'T','B2')))
emit(A,'kA.S','vA.h','ka')
print(len(A))
