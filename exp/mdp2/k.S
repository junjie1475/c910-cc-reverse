# u64 k(a0 store ptr (delayed), a1 load ptr, a2 store value, a3 scratch ptr, a4 2nd store ptr)
.macro PRE
 li t4,1
 fence
 rdcycle t0
 mv t1,a0
.endm
.macro POST
 xor t3,t2,t1
 and t3,t3,zero
 add t3,t3,a3
 ld t6,0(t3)
 fence
 rdcycle t5
 sub a0,t5,t0
 ret
.endm
.macro DIVS n
 .rept \n
 div t1,t1,t4
 .endr
.endm
.macro MULS n
 .rept \n
 mul t2,t2,t4
 .endr
.endm
.macro FN name
 .balign 64
 .globl \name
\name:
.endm
.text
.option norvc
# plain kernels
.macro KERN name d k
FN \name
 PRE
 DIVS \d
 sd a2,0(t1)
 ld t2,0(a1)
 MULS \k
 POST
.endm
KERN k_4_24 4 24
KERN k_8_24 8 24
KERN k_12_24 12 24
KERN k_8_0 8 0
KERN k_8_12 8 12
KERN kB_8_24 8 24
# control: no divs (address known at once)
KERN k_0_24 0 24
# control: load address made data-dependent on store address (forced wait)
.macro KDEP name d k
FN \name
 PRE
 DIVS \d
 sd a2,0(t1)
 and t6,t1,zero
 add a1,a1,t6
 ld t2,0(a1)
 MULS \k
 POST
.endm
KDEP kdep_4_24 4 24
KDEP kdep_8_24 8 24
KDEP kdep_12_24 12 24
KDEP kdep_8_0 8 0
KDEP kdep_8_12 8 12
# footprint kernel: loaded value is dereferenced
FN kfoot
 PRE
 DIVS 12
 sd a2,0(t1)
 ld t2,0(a1)
 ld t2,0(t2)
 POST
FN kfootdep
 PRE
 DIVS 12
 sd a2,0(t1)
 and t6,t1,zero
 add a1,a1,t6
 ld t2,0(a1)
 ld t2,0(t2)
 POST
# two stores: S1 (a0) resolves after 6 divs, S2 (a4) after 12
.macro K2 name
FN \name
 PRE
 DIVS 6
 sd a2,0(t1)
 sub t6,a4,a0
 DIVS 6
 add t1,t1,t6
 sd a2,0(t1)
 ld t2,0(a1)
 MULS 24
 POST
.endm
K2 k2_a
K2 k2_b
K2 k2_c
# timed load: a0 ptr
FN tload
 fence
 rdcycle t0
 ld t1,0(a0)
 fence
 rdcycle t5
 sub a0,t5,t0
 ret
# chained loops: a0 store ptr, a1 load ptr, a2 value, a3 n ; no fence/rdcycle inside
.macro LOOPK name d k dep
FN \name
 li t4,1
 li t3,0
1: add t1,a0,t3
 DIVS \d
 sd a2,0(t1)
 mv t5,a1
 .if \dep
 and t6,t1,zero
 add t5,t5,t6
 .endif
 ld t2,0(t5)
 MULS \k
 xor t3,t2,t1
 and t3,t3,zero
 add a1,a1,t3
 addi a3,a3,-1
 bnez a3,1b
 ret
.endm
LOOPK l_4 4 24 0
LOOPK l_8 8 24 0
LOOPK l_12 12 24 0
LOOPK ld_4 4 24 1
LOOPK ld_8 8 24 1
LOOPK ld_12 12 24 1
# 16 copies of the footprint kernel and of its forced-wait control
.altmacro
.macro FC i
FN kf_\i
 PRE
 DIVS 12
 sd a2,0(t1)
 ld t2,0(a1)
 ld t2,0(t2)
 POST
.endm
.macro TBL i
 .dword kf_\i
.endm
.set i,0
.rept 16
 FC %i
 .set i,i+1
.endr
.section .rodata
.balign 8
.globl kftab
kftab:
.set i,0
.rept 16
 TBL %i
 .set i,i+1
.endr
.text
.macro K3 name k
FN \name
 PRE
 DIVS 8
 sd a2,0(t1)
 sub t6,a4,a0
 DIVS 4
 add t1,t1,t6
 sd a2,0(t1)
 ld t2,0(a1)
 MULS \k
 POST
.endm
K3 k3a_36 36
K3 k3b_36 36
K3 k3c_36 36
K3 k3a_48 48
K3 k3b_48 48
K3 k3c_48 48
# filler: a0 = buffer, a1 = iterations; 6 loads + 2 stores per iteration
FN filler
1: ld t0,0(a0)
 ld t1,8(a0)
 ld t2,16(a0)
 sd zero,64(a0)
 ld t3,24(a0)
 ld t4,32(a0)
 ld t5,40(a0)
 sd zero,72(a0)
 addi a1,a1,-1
 bnez a1,1b
 ret
