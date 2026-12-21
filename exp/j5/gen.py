#!/usr/bin/env python3
# specs: (name, align, tokens[, skip]) ; skip = bytes of padding after a 4096 alignment before the loop
def emit(specs, out_s, out_h, pfx):
    S = ['.option norvc', '.text']
    H = ['typedef unsigned long (*kfn)(const unsigned char*, unsigned long, unsigned long);']
    for i,sp in enumerate(specs):
        name, align, toks = sp[:3]; skip = sp[3] if len(sp)>3 else None; off = sp[4] if len(sp)>4 else 0; boff = sp[5] if len(sp)>5 else 0
        f = f'{pfx}{i}'
        H.append(f'unsigned long {f}(const unsigned char*, unsigned long, unsigned long);')
        S += ['.balign 64', f'.globl {f}', f'{f}:', '  li t6, 0', '  li a3, 0', '  li a5, 0', f'  j {f}_loop']
        if skip is not None: S += ['.balign 4096', f'.skip {skip}']
        else: S += ['.balign 64']
        S += [f'{f}_loop:', '  add t5, a0, a3', '  lbu t0, 0(t5)', '  lbu t1, 1(t5)',
              '  addi a3, a3, 2', '  and a3, a3, a2', '  xor t2, t0, t1', '  and t3, t0, t1']
        for t in toks:
            if align: S.append(f'  .balign {align}')
            o = off + (boff if t[0]=='B' else 0)
            S += ['  nop']*(o//4)
            if t == 'T': S += ['  beqz t6, 1f', '  nop', '1:']
            elif t == 'N': S += ['  bnez t6, 1f', '  nop', '1:']
            elif t in ('R1','B1'): S += ['  beqz t0, 1f', '  addi a5, a5, 1', '1:']
            elif t in ('R2','B2'): S += ['  beqz t1, 1f', '  addi a5, a5, 1', '1:']
            elif t == 'B3': S += ['  beqz t2, 1f', '  addi a5, a5, 1', '1:']
            elif t == 'B4': S += ['  beqz t3, 1f', '  addi a5, a5, 1', '1:']
            elif t == 'J': S += ['  j 1f', '  nop', '1:']
            else: raise ValueError(t)
        S += ['  addi a1, a1, -1', f'  bnez a1, {f}_loop', '  mv a0, a5', '  ret']
    H.append(f'#define NVAR {len(specs)}')
    H.append('static const kfn kf[NVAR] = {' + ','.join(f'{pfx}{i}' for i in range(len(specs))) + '};')
    H.append('static const char *kname[NVAR] = {' + ','.join(f'"{s[0]}"' for s in specs) + '};')
    open(out_s,'w').write('\n'.join(S)+'\n')
    open(out_h,'w').write('\n'.join(H)+'\n')
