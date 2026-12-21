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
