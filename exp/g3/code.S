.option norvc
.text
.globl f8
.balign 64
f8:
.rept 341
addi a0,a0,1; addi a1,a1,1; addi a2,a2,1; addi a3,a3,1; addi a4,a4,1; addi a5,a5,1
.endr
ret
.globl f16
.balign 64
f16:
.rept 682
addi a0,a0,1; addi a1,a1,1; addi a2,a2,1; addi a3,a3,1; addi a4,a4,1; addi a5,a5,1
.endr
ret
.globl f24
.balign 64
f24:
.rept 1024
addi a0,a0,1; addi a1,a1,1; addi a2,a2,1; addi a3,a3,1; addi a4,a4,1; addi a5,a5,1
.endr
ret
.globl f32
.balign 64
f32:
.rept 1365
addi a0,a0,1; addi a1,a1,1; addi a2,a2,1; addi a3,a3,1; addi a4,a4,1; addi a5,a5,1
.endr
ret
.globl f48
.balign 64
f48:
.rept 2048
addi a0,a0,1; addi a1,a1,1; addi a2,a2,1; addi a3,a3,1; addi a4,a4,1; addi a5,a5,1
.endr
ret
.globl f64
.balign 64
f64:
.rept 2730
addi a0,a0,1; addi a1,a1,1; addi a2,a2,1; addi a3,a3,1; addi a4,a4,1; addi a5,a5,1
.endr
ret
.globl f96
.balign 64
f96:
.rept 4096
addi a0,a0,1; addi a1,a1,1; addi a2,a2,1; addi a3,a3,1; addi a4,a4,1; addi a5,a5,1
.endr
ret
.globl f128
.balign 64
f128:
.rept 5461
addi a0,a0,1; addi a1,a1,1; addi a2,a2,1; addi a3,a3,1; addi a4,a4,1; addi a5,a5,1
.endr
ret
.globl g16
.balign 64
g16:
.rept 682
addi a0,a0,1; addi a1,a1,1; addi a2,a2,1; addi a3,a3,1; addi a4,a4,1; addi a5,a5,1
.endr
ret
.globl g256
.balign 64
g256:
.rept 10922
addi a0,a0,1; addi a1,a1,1; addi a2,a2,1; addi a3,a3,1; addi a4,a4,1; addi a5,a5,1
.endr
ret
