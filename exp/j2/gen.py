#!/usr/bin/env python3
# Generates kernels.S and variants.h from a list of (name, align, tokens) specs.
# Tokens: R1/R2 = branch on random x1/x2; T = always-taken filler; N = never-taken filler;
#         B1/B2 = measured branch on x1/x2 (final). Each slot = 2 instrs (8 bytes), norvc.
import sys
def emit(specs, out_s, out_h):
    S = ['.option norvc', '.text']
    H = ['typedef unsigned long (*kfn)(const unsigned char*, unsigned long, unsigned long);']
    for i,(name, align, toks) in enumerate(specs):
        f = f'k{i}'
        H.append(f'unsigned long {f}(const unsigned char*, unsigned long, unsigned long);')
        S += ['.balign 64', f'.globl {f}', f'{f}:', '  li t6, 0', '  li a3, 0', '  li a5, 0',
              '.balign 64', f'{f}_loop:',
              '  add t5, a0, a3', '  lbu t0, 0(t5)', '  lbu t1, 1(t5)',
              '  addi a3, a3, 2', '  and a3, a3, a2']
        for t in toks:
            if align: S.append(f'  .balign {align}')
            if t == 'T': S += ['  beqz t6, 1f', '  nop', '1:']
            elif t == 'N': S += ['  bnez t6, 1f', '  nop', '1:']
            elif t in ('R1','B1'): S += ['  beqz t0, 1f', '  addi a5, a5, 1', '1:']
            elif t in ('R2','B2'): S += ['  beqz t1, 1f', '  addi a5, a5, 1', '1:']
            else: raise ValueError(t)
        S += ['  addi a1, a1, -1', f'  bnez a1, {f}_loop', '  mv a0, a5', '  ret']
    H.append(f'#define NVAR {len(specs)}')
    H.append('static const kfn kf[NVAR] = {' + ','.join(f'k{i}' for i in range(len(specs))) + '};')
    H.append('static const char *kname[NVAR] = {' + ','.join(f'"{n}"' for n,_,_ in specs) + '};')
    open(out_s,'w').write('\n'.join(S)+'\n')
    open(out_h,'w').write('\n'.join(H)+'\n')
