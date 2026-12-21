.option norvc
.text
.globl run_chain
.balign 64
run_chain:
 addi sp,sp,-32
 sd ra,0(sp)
 sd s0,8(sp)
 sd s1,16(sp)
 mv s0,a0
 mv s1,a1
1: jalr ra,0(s0)
 addi s1,s1,-1
 bnez s1,1b
 ld ra,0(sp)
 ld s0,8(sp)
 ld s1,16(sp)
 addi sp,sp,32
 ret
.balign 64
retA:
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 16
A0:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A1
 j retA
.balign 16
A1:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A2
 j retA
.balign 16
A2:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A3
 j retA
.balign 16
A3:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A4
 j retA
.balign 16
A4:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A5
 j retA
.balign 16
A5:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A6
 j retA
.balign 16
A6:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A7
 j retA
.balign 16
A7:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A8
 j retA
.balign 16
A8:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A9
 j retA
.balign 16
A9:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A10
 j retA
.balign 16
A10:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A11
 j retA
.balign 16
A11:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A12
 j retA
.balign 16
A12:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A13
 j retA
.balign 16
A13:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A14
 j retA
.balign 16
A14:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A15
 j retA
.balign 16
A15:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A16
 j retA
.balign 16
A16:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A17
 j retA
.balign 16
A17:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A18
 j retA
.balign 16
A18:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A19
 j retA
.balign 16
A19:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A20
 j retA
.balign 16
A20:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A21
 j retA
.balign 16
A21:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A22
 j retA
.balign 16
A22:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A23
 j retA
.balign 16
A23:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A24
 j retA
.balign 16
A24:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A25
 j retA
.balign 16
A25:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A26
 j retA
.balign 16
A26:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A27
 j retA
.balign 16
A27:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A28
 j retA
.balign 16
A28:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A29
 j retA
.balign 16
A29:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A30
 j retA
.balign 16
A30:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A31
 j retA
.balign 16
A31:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A32
 j retA
.balign 16
A32:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A33
 j retA
.balign 16
A33:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A34
 j retA
.balign 16
A34:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A35
 j retA
.balign 16
A35:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A36
 j retA
.balign 16
A36:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A37
 j retA
.balign 16
A37:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A38
 j retA
.balign 16
A38:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A39
 j retA
.balign 16
A39:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,A40
 j retA
.balign 16
A40:
 ret
.balign 64
retB:
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 16
B0:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B1
 j retB
.balign 16
B1:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B2
 j retB
.balign 16
B2:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B3
 j retB
.balign 16
B3:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B4
 j retB
.balign 16
B4:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B5
 j retB
.balign 16
B5:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B6
 j retB
.balign 16
B6:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B7
 j retB
.balign 16
B7:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B8
 j retB
.balign 16
B8:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B9
 j retB
.balign 16
B9:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B10
 j retB
.balign 16
B10:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B11
 j retB
.balign 16
B11:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B12
 j retB
.balign 16
B12:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B13
 j retB
.balign 16
B13:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B14
 j retB
.balign 16
B14:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B15
 j retB
.balign 16
B15:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B16
 j retB
.balign 16
B16:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B17
 j retB
.balign 16
B17:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B18
 j retB
.balign 16
B18:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B19
 j retB
.balign 16
B19:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B20
 j retB
.balign 16
B20:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B21
 j retB
.balign 16
B21:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B22
 j retB
.balign 16
B22:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B23
 j retB
.balign 16
B23:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B24
 j retB
.balign 16
B24:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B25
 j retB
.balign 16
B25:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B26
 j retB
.balign 16
B26:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B27
 j retB
.balign 16
B27:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B28
 j retB
.balign 16
B28:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B29
 j retB
.balign 16
B29:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B30
 j retB
.balign 16
B30:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B31
 j retB
.balign 16
B31:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B32
 j retB
.balign 16
B32:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B33
 j retB
.balign 16
B33:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B34
 j retB
.balign 16
B34:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B35
 j retB
.balign 16
B35:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B36
 j retB
.balign 16
B36:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B37
 j retB
.balign 16
B37:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B38
 j retB
.balign 16
B38:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B39
 j retB
.balign 16
B39:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,B40
 j retB
.balign 16
B40:
 li t0,3
 li t1,1
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 mul t1,t1,t0
 andi t1,t1,0
 add ra,ra,t1
 ret
.balign 64
retP:
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 64
P0:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P1
 j retP
.balign 64
P1:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P2
 j retP
.balign 64
P2:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P3
 j retP
.balign 64
P3:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P4
 j retP
.balign 64
P4:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P5
 j retP
.balign 64
P5:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P6
 j retP
.balign 64
P6:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P7
 j retP
.balign 64
P7:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P8
 j retP
.balign 64
P8:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P9
 j retP
.balign 64
P9:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P10
 j retP
.balign 64
P10:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P11
 j retP
.balign 64
P11:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P12
 j retP
.balign 64
P12:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P13
 j retP
.balign 64
P13:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P14
 j retP
.balign 64
P14:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P15
 j retP
.balign 64
P15:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P16
 j retP
.balign 64
P16:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P17
 j retP
.balign 64
P17:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P18
 j retP
.balign 64
P18:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P19
 j retP
.balign 64
P19:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P20
 j retP
.balign 64
P20:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P21
 j retP
.balign 64
P21:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P22
 j retP
.balign 64
P22:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P23
 j retP
.balign 64
P23:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P24
 j retP
.balign 64
P24:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P25
 j retP
.balign 64
P25:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P26
 j retP
.balign 64
P26:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P27
 j retP
.balign 64
P27:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P28
 j retP
.balign 64
P28:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P29
 j retP
.balign 64
P29:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P30
 j retP
.balign 64
P30:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P31
 j retP
.balign 64
P31:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P32
 j retP
.balign 64
P32:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P33
 j retP
.balign 64
P33:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P34
 j retP
.balign 64
P34:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P35
 j retP
.balign 64
P35:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P36
 j retP
.balign 64
P36:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P37
 j retP
.balign 64
P37:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P38
 j retP
.balign 64
P38:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P39
 j retP
.balign 64
P39:
 addi sp,sp,-16
 sd ra,0(sp)
 nop
 nop
 nop
 nop
 nop
 jal ra,P40
 j retP
.balign 64
P40:
 ret
.balign 64
retF:
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 16
F0:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F1
 j retF
.balign 16
F1:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F2
 j retF
.balign 16
F2:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F3
 j retF
.balign 16
F3:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F4
 j retF
.balign 16
F4:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F5
 j retF
.balign 16
F5:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F6
 j retF
.balign 16
F6:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F7
 j retF
.balign 16
F7:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F8
 j retF
.balign 16
F8:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F9
 j retF
.balign 16
F9:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F10
 j retF
.balign 16
F10:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F11
 j retF
.balign 16
F11:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F12
 j retF
.balign 16
F12:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F13
 j retF
.balign 16
F13:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F14
 j retF
.balign 16
F14:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F15
 j retF
.balign 16
F15:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F16
 j retF
.balign 16
F16:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F17
 j retF
.balign 16
F17:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F18
 j retF
.balign 16
F18:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F19
 j retF
.balign 16
F19:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F20
 j retF
.balign 16
F20:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F21
 j retF
.balign 16
F21:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F22
 j retF
.balign 16
F22:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F23
 j retF
.balign 16
F23:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F24
 j retF
.balign 16
F24:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F25
 j retF
.balign 16
F25:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F26
 j retF
.balign 16
F26:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F27
 j retF
.balign 16
F27:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F28
 j retF
.balign 16
F28:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F29
 j retF
.balign 16
F29:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F30
 j retF
.balign 16
F30:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F31
 j retF
.balign 16
F31:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F32
 j retF
.balign 16
F32:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F33
 j retF
.balign 16
F33:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F34
 j retF
.balign 16
F34:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F35
 j retF
.balign 16
F35:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F36
 j retF
.balign 16
F36:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F37
 j retF
.balign 16
F37:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F38
 j retF
.balign 16
F38:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F39
 j retF
.balign 16
F39:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,F40
 j retF
.balign 16
F40:
 fence.i
 ret
.data
.balign 8
.globl tblA
tblA:
 .dword A0
 .dword A1
 .dword A2
 .dword A3
 .dword A4
 .dword A5
 .dword A6
 .dword A7
 .dword A8
 .dword A9
 .dword A10
 .dword A11
 .dword A12
 .dword A13
 .dword A14
 .dword A15
 .dword A16
 .dword A17
 .dword A18
 .dword A19
 .dword A20
 .dword A21
 .dword A22
 .dword A23
 .dword A24
 .dword A25
 .dword A26
 .dword A27
 .dword A28
 .dword A29
 .dword A30
 .dword A31
 .dword A32
 .dword A33
 .dword A34
 .dword A35
 .dword A36
 .dword A37
 .dword A38
 .dword A39
 .dword A40
.globl tblB
tblB:
 .dword B0
 .dword B1
 .dword B2
 .dword B3
 .dword B4
 .dword B5
 .dword B6
 .dword B7
 .dword B8
 .dword B9
 .dword B10
 .dword B11
 .dword B12
 .dword B13
 .dword B14
 .dword B15
 .dword B16
 .dword B17
 .dword B18
 .dword B19
 .dword B20
 .dword B21
 .dword B22
 .dword B23
 .dword B24
 .dword B25
 .dword B26
 .dword B27
 .dword B28
 .dword B29
 .dword B30
 .dword B31
 .dword B32
 .dword B33
 .dword B34
 .dword B35
 .dword B36
 .dword B37
 .dword B38
 .dword B39
 .dword B40
.globl tblP
tblP:
 .dword P0
 .dword P1
 .dword P2
 .dword P3
 .dword P4
 .dword P5
 .dword P6
 .dword P7
 .dword P8
 .dword P9
 .dword P10
 .dword P11
 .dword P12
 .dword P13
 .dword P14
 .dword P15
 .dword P16
 .dword P17
 .dword P18
 .dword P19
 .dword P20
 .dword P21
 .dword P22
 .dword P23
 .dword P24
 .dword P25
 .dword P26
 .dword P27
 .dword P28
 .dword P29
 .dword P30
 .dword P31
 .dword P32
 .dword P33
 .dword P34
 .dword P35
 .dword P36
 .dword P37
 .dword P38
 .dword P39
 .dword P40
.globl tblF
tblF:
 .dword F0
 .dword F1
 .dword F2
 .dword F3
 .dword F4
 .dword F5
 .dword F6
 .dword F7
 .dword F8
 .dword F9
 .dword F10
 .dword F11
 .dword F12
 .dword F13
 .dword F14
 .dword F15
 .dword F16
 .dword F17
 .dword F18
 .dword F19
 .dword F20
 .dword F21
 .dword F22
 .dword F23
 .dword F24
 .dword F25
 .dword F26
 .dword F27
 .dword F28
 .dword F29
 .dword F30
 .dword F31
 .dword F32
 .dword F33
 .dword F34
 .dword F35
 .dword F36
 .dword F37
 .dword F38
 .dword F39
 .dword F40
