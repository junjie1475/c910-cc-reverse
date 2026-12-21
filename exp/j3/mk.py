import sys; sys.path.insert(0,'.')
from gen import emit
P=32
A=[]
# single-A distance sweep: A at distance d (d-1 fillers between A and B)
for al in [16,32,64]:
    for f in 'TN':
        for d in range(1,27): A.append((f'S{f}_al{al}_{d}',al,['T']*P+['R1']+[f]*(d-1)+['B1']))
# mixed: A at 22, T fillers with one N at position k (k = distance from B)
for k in range(1,22):
    s=['T']*21; s[21-k]='N'; A.append((f'M_A22_T_oneN_{k}',32,['T']*P+['R1']+s+['B1']))
# A at 22, N fillers with one T at k
for k in range(1,22):
    s=['N']*21; s[21-k]='T'; A.append((f'M_A22_N_oneT_{k}',32,['T']*P+['R1']+s+['B1']))
# prefix N instead of T (N fillers, N prefix)
for d in range(18,25): A.append((f'SNpN_al32_{d}',32,['N']*P+['R1']+['N']*(d-1)+['B1']))
for d in range(18,25): A.append((f'STpN_al32_{d}',32,['N']*P+['R1']+['T']*(d-1)+['B1']))
# alternating
for d in range(18,25): A.append((f'Salt_al32_{d}',32,['T']*P+['R1']+(['T','N']*20)[:d-1]+['B1']))
emit(A,'kA.S','vA.h','ka')
B=[]
D=23
for tag,al,skip in [('g16',16,None),('g64',64,None),('g32o',32,0x7a0)]:
    for d1 in range(1,D+1):
        for d2 in range(1,D+1):
            if d1==d2: continue
            L=max(d1,d2); s=['T']*L; s[L-d1]='R1'; s[L-d2]='R2'
            B.append((f'G{tag}_{d1}_{d2}',al,['T']*P+s+['B1'],skip))
emit(B,'kB.S','vB.h','kb')
