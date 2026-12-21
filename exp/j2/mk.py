import sys; sys.path.insert(0,'.')
from gen import emit
P=32
specs=[]
for al in [0,16,32,64]:
    for n in range(16,31): specs.append((f'thrT_al{al}_{n}',al,['T']*P+['R1']+['T']*n+['B1']))
for al in [0,16,32,64]:
    for n in range(16,31): specs.append((f'thrN_al{al}_{n}',al,['T']*P+['R1']+['N']*n+['B1']))
# fold grid: x1 at distance d1, x2 at distance d2 (distance 1 = slot just before B), B on x1
D=23
for d1 in range(1,D+1):
    for d2 in range(1,D+1):
        if d1==d2: continue
        L=max(d1,d2); slots=['T']*L
        slots[L-d1]='R1'; slots[L-d2]='R2'
        specs.append((f'G_{d1}_{d2}',32,['T']*P+slots+['B1']))
emit(specs,'kernels.S','variants.h')
