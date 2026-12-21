import sys; sys.path.insert(0,'.')
from gen import emit
Ns = list(range(0,65)) + list(range(72,257,8))
Nc = [0,2,4,8,12,16,20,24,28,32,36,40,48,56,64,80,96,128]
specs=[]
for n in Ns: specs.append((f'T_dense_{n}',0,['R1']+['T']*n+['B1']))
for n in Ns: specs.append((f'N_dense_{n}',0,['R1']+['N']*n+['B1']))
for n in Nc: specs.append((f'T_al32_{n}',32,['R1']+['T']*n+['B1']))
for n in Nc: specs.append((f'N_al32_{n}',32,['R1']+['N']*n+['B1']))
# control: B on independent random x2 (should always be ~unpredictable) and no-B
for n in [0,8,32]: specs.append((f'ctrlB2_T_{n}',0,['R1']+['T']*n+['B2']))
for n in [0,8,32]: specs.append((f'ctrlnoB_T_{n}',0,['R1']+['T']*n))
emit(specs,'kernels.S','variants.h')
