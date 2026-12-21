.option norelax
.option norvc
.text
# pass(data a0, out a1, gapfn a2, gaparg a3, flush a4); out[64]=gap cycles
.macro PROLOG
 addi sp,sp,-48
 sd ra,0(sp)
 sd s0,8(sp)
 sd s1,16(sp)
 sd s2,24(sp)
 mv s0,a0
 mv s1,a1
 mv s2,a4
 mv a0,a3
 rdcycle t0
 sd t0,32(sp)
 jalr a2
 rdcycle t1
 ld t0,32(sp)
 sub t1,t1,t0
 sd t1,512(s1)
7: addi s2,s2,-1
 bnez s2,7b
 li t2,1
.endm
.macro EPILOG
 ld ra,0(sp)
 ld s0,8(sp)
 ld s1,16(sp)
 ld s2,24(sp)
 addi sp,sp,48
 ret
.endm
.macro SITE do dd
 ld t1,\dd(s0)
 rdcycle t0
 div t1,t1,t2
 div t1,t1,t2
 bnez t1,1f
 nop
 nop
 nop
1: rdcycle t3
 sub t3,t3,t0
 sd t3,\do(s1)
.endm
.globl pass_many
.balign 64
pass_many:
 PROLOG
 .set i,0
 .rept 64
 .balign 64
 SITE i i
 .set i,i+8
 .endr
 EPILOG
.globl pass_pat
.balign 64
pass_pat:
 PROLOG
 li t4,64
 .balign 64
2: SITE 0 0
 addi s0,s0,8
 addi s1,s1,8
 addi t4,t4,-1
 bnez t4,2b
 EPILOG

.globl g_ret
.balign 64
g_ret: ret
# branch-free (no conditional branches) small loop, exit by indirect jump; 64 divs/iter
.globl g_divloop
.balign 64
g_divloop:
 la t4,tab
 li a3,1
 li a2,12345
3: .rept 64
 div a2,a2,a3
 .endr
 addi a0,a0,-1
 snez t5,a0
 slli t5,t5,3
 add t5,t5,t4
 ld t5,0(t5)
 jr t5
4: ret
.section .rodata
.balign 8
tab: .dword 4b, 3b
.text
.globl g_nop_line
g_nop_line:
 .rept 262144
 nop
 .endr
 ret
.globl g_div_line
g_div_line:
 li a3,1
 li a2,12345
 .rept 262144
 div a2,a2,a3
 .endr
 ret
# interferers: a0 = reps*4 + mode ; mode 0 all NT, 1 all T, 2 static-random
.macro INTF name k
.globl g_br_\name
.balign 64
g_br_\name:
 andi t0,a0,3
 srli a0,a0,2
 li t1,2
 beq t0,t1,6f
5: .rept \k
 bnez t0,.+8
 nop
 .endr
 addi a0,a0,-1
 beqz a0,8f
 la t6,5b
 jr t6
8: ret
.balign 64
6: .set x,12345
 .rept \k
 .set x,(x*1103515245+12345)&0x7fffffff
 .if (x>>16)&1
 bnez t0,.+8
 .else
 beqz t0,.+8
 .endif
 nop
 .endr
 addi a0,a0,-1
 beqz a0,8f
 la t6,6b
 jr t6
8: ret
.globl g_nop_\name
.balign 64
g_nop_\name:
 srli a0,a0,2
5: .rept \k
 nop
 nop
 .endr
 addi a0,a0,-1
 beqz a0,8f
 la t6,5b
 jr t6
8: ret
.endm
INTF 64 64
INTF 512 512
INTF 4k 4096
INTF 32k 32768

.macro PMANY name n mul skew
.globl pass_\name
.balign 4096
pass_\name:
 PROLOG
 .balign 64
 .set i,0
 .rept \n
 .balign 64
 .rept (i%5)*\skew
 nop
 .endr
 SITE i*8 i*8
 .balign 64
 .rept (\mul-1)*16
 nop
 .endr
 .set i,i+1
 .endr
 EPILOG
.endm
PMANY n1 1 1 0
PMANY n2 2 1 0
PMANY n4 4 1 0
PMANY n8 8 1 0
PMANY n16 16 1 0
PMANY n32 32 1 0
PMANY n64 64 1 0
PMANY s64 64 1 1
PMANY s16 16 1 1
# single victim: a0=dir, returns cycles. The branch is at label vb.
.section .text.vic,"ax"
.balign 4194304
vbase:
.globl vic
vic:
 mv t1,a0
 li t2,1
 rdcycle t0
 div t1,t1,t2
 div t1,t1,t2
vb: bnez t1,1f
 nop
 nop
 nop
1: rdcycle a0
 sub a0,a0,t0
 ret
.set OB,20
.org 128+OB+0
.globl al7
al7: bnez a0,.+8
 nop
 ret
.org 128+OB+32
.globl ct7
ct7: bnez a0,.+8
 nop
 ret
.org 256+OB+0
.globl al8
al8: bnez a0,.+8
 nop
 ret
.org 256+OB+32
.globl ct8
ct8: bnez a0,.+8
 nop
 ret
.org 512+OB+0
.globl al9
al9: bnez a0,.+8
 nop
 ret
.org 512+OB+32
.globl ct9
ct9: bnez a0,.+8
 nop
 ret
.org 1024+OB+0
.globl al10
al10: bnez a0,.+8
 nop
 ret
.org 1024+OB+32
.globl ct10
ct10: bnez a0,.+8
 nop
 ret
.org 2048+OB+0
.globl al11
al11: bnez a0,.+8
 nop
 ret
.org 2048+OB+32
.globl ct11
ct11: bnez a0,.+8
 nop
 ret
.org 4096+OB+0
.globl al12
al12: bnez a0,.+8
 nop
 ret
.org 4096+OB+32
.globl ct12
ct12: bnez a0,.+8
 nop
 ret
.org 8192+OB+0
.globl al13
al13: bnez a0,.+8
 nop
 ret
.org 8192+OB+32
.globl ct13
ct13: bnez a0,.+8
 nop
 ret
.org 16384+OB+0
.globl al14
al14: bnez a0,.+8
 nop
 ret
.org 16384+OB+32
.globl ct14
ct14: bnez a0,.+8
 nop
 ret
.org 32768+OB+0
.globl al15
al15: bnez a0,.+8
 nop
 ret
.org 32768+OB+32
.globl ct15
ct15: bnez a0,.+8
 nop
 ret
.org 65536+OB+0
.globl al16
al16: bnez a0,.+8
 nop
 ret
.org 65536+OB+32
.globl ct16
ct16: bnez a0,.+8
 nop
 ret
.org 131072+OB+0
.globl al17
al17: bnez a0,.+8
 nop
 ret
.org 131072+OB+32
.globl ct17
ct17: bnez a0,.+8
 nop
 ret
.org 262144+OB+0
.globl al18
al18: bnez a0,.+8
 nop
 ret
.org 262144+OB+32
.globl ct18
ct18: bnez a0,.+8
 nop
 ret
.org 524288+OB+0
.globl al19
al19: bnez a0,.+8
 nop
 ret
.org 524288+OB+32
.globl ct19
ct19: bnez a0,.+8
 nop
 ret
.org 1048576+OB+0
.globl al20
al20: bnez a0,.+8
 nop
 ret
.org 1048576+OB+32
.globl ct20
ct20: bnez a0,.+8
 nop
 ret
.org 2097152+OB+0
.globl al21
al21: bnez a0,.+8
 nop
 ret
.org 2097152+OB+32
.globl ct21
ct21: bnez a0,.+8
 nop
 ret

.text
# p4/p2: branch at vb + 4MB + 1024 + 4 (or +2)
.section .text.vic2,"ax"
.balign 4194304
.org 1024+OB+4
.globl p4
p4: bnez a0,.+8
 nop
 ret
.org 2048+OB
.globl p0
p0: bnez a0,.+8
 nop
 ret
.option rvc
.org 3072+OB+2
.globl p2
p2: bnez a0,.+8
 nop
 nop
 ret
.option norvc
.text
# spaced 8B blocks, branch PC = off mod 8. a0=reps*4+mode (0 NT,1 T,2 static random)
.macro BLK name k off rnd
.balign 64
.globl b_\name
b_\name:
 andi t0,a0,3
 srli a0,a0,2
 .balign 64
 .rept \off/4
 nop
 .endr
5: .set x,12345
 .rept \k
 .set x,(x*1103515245+12345)&0x7fffffff
 .if \rnd*((x>>16)&1)
 beqz t0,.+8
 .else
 bnez t0,.+8
 .endif
 nop
 .endr
 addi a0,a0,-1
 la t6,5b
 snez t5,a0
 bnez t5,7f
 ret
7: jr t6
.endm
BLK o0 32768 0 0
BLK o4 32768 4 0
BLK r0 32768 0 1
BLK r4 32768 4 1
# dense never-taken branches, 4B apart
.macro DNS k
.balign 1024
.globl n_\k
n_\k:
 .rept \k
 bnez zero,.+8
 .endr
 addi a0,a0,-1
 beqz a0,8f
 la t6,n_\k
 jr t6
8: ret
.globl m_\k
.balign 1024
m_\k:
 .rept \k
 nop
 .endr
 addi a0,a0,-1
 beqz a0,8f
 la t6,m_\k
 jr t6
8: ret
.endm
DNS 32
DNS 64
DNS 128
DNS 256
DNS 1024

.section .text.vic3,"ax"
.balign 4194304
.org 1044
.globl jd_al
jd_al:
 j 1f
 nop
1: nop
 nop
 ret
.org 1108
.globl jd_ct
jd_ct:
 j 1f
 nop
1: nop
 nop
 ret
.org 2060
.globl ji_al
ji_al:
 la t6,1f
 jr t6
 nop
1: nop
 nop
 ret
.org 2124
.globl ji_ct
ji_ct:
 la t6,1f
 jr t6
 nop
1: nop
 nop
 ret
.org 3092
.globl jr_al
jr_al:
 ret
.org 3156
.globl jr_ct
jr_ct:
 ret
.text
