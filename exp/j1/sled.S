.option norvc
.option norelax
.text
.globl sled_start
.globl sled_end
.balign 4096
sled_start:
.rept 131072
nop
.endr
sled_end:
ret
