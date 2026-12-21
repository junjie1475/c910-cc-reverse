# line index: A push i ->i (0..63), B push i ->64+i, SL=128, T1=129, T2=130
.altmacro
.macro GADGET idx
 li t1, (\idx)*256+128
 add t1,t1,s1
 ld t1,0(t1)
.endm
.macro PUSH g i n off
.balign 32
\g\()_\i: jal ra, \g\()_\n
 GADGET \i+\off
 j .
.endm
.macro POP g i n
.balign 32
\g\()_\i: la ra, \g\()_\n
 ret
 j .
.endm
.macro PUSHES g off
.set i,0
.rept 64
 PUSH \g %i %i+1 \off
 .set i,i+1
.endr
.balign 32
.endm
.macro POPS g
.set i,0
.rept 128
 POP \g %i %i+1
 .set i,i+1
.endr
.balign 32
.endm
.text
.option norvc
.option norelax
.globl pa, pb, qa, qb, trial, stub0, stub1, tF, tT1, tT2, probes, pjr, pbne, probe_end
pa: PUSHES A 0
A_64: jr s2
.balign 32
qa: POPS QA
QA_128: jr s3
.balign 32
pb: PUSHES B 64
B_64: jr s4
.balign 32
qb: POPS QB
QB_128: mv s1,s5
 jr s6
.balign 64
stub0: nop
 jr s7
.balign 64
stub1: nop
 nop
 jr s7
.macro SLOW r
 li t2,1
 mv \r,s8
 .rept 30
 div \r,\r,t2
 .endr
.endm
.macro PRB
.balign 256
 SLOW ra
 ret
 GADGET 128
 j tF
.endm
.balign 256
probes:
.rept 64
 PRB
.endr
probe_end:
.balign 256
pjr: SLOW t4
 jr t4
 GADGET 128
 j tF
.balign 256
pbne: SLOW t4
 bne t4,s9,tF
 GADGET 128
 j tF
.balign 64
tT1: GADGET 129
 j tF
.balign 64
tT2: GADGET 130
 j tF
.balign 64
tF: ld ra,0(sp)
 .irp r,0,1,2,3,4,5,6,7,8,9
 ld s\r,8+8*\r(sp)
 .endr
 addi sp,sp,96
 fence
 jr ra
# a0 -> {pa,s2,s3,s4,s5real,s6stub,s7probe,s8target,s9,dummy}
.balign 64
trial: addi sp,sp,-96
 sd ra,0(sp)
 .irp r,0,1,2,3,4,5,6,7,8,9
 sd s\r,8+8*\r(sp)
 .endr
 ld t3,0(a0)
 ld s2,8(a0)
 ld s3,16(a0)
 ld s4,24(a0)
 ld s5,32(a0)
 ld s6,40(a0)
 ld s7,48(a0)
 ld s8,56(a0)
 ld s9,64(a0)
 ld s1,72(a0)
 fence
 jr t3
# natural nested calls. a0=entry (nat + 64*(64-D)), a1=site select
.macro NAT i n
.balign 64
N_\i: addi sp,sp,-16
 sd ra,0(sp)
 bnez a1,1f
 jal ra,N_\n
 j 2f
1: jal ra,N_\n
2: ld ra,0(sp)
 addi sp,sp,16
 ret
.endm
.globl nat
.balign 64
nat:
.set i,0
.rept 64
 NAT %i %i+1
 .set i,i+1
.endr
.balign 64
N_64: ret
.section .note.GNU-stack,"",@progbits
