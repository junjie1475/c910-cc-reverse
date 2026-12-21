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
.globl run_rec
.balign 64
run_rec:
 addi sp,sp,-32
 sd ra,0(sp)
 sd s0,8(sp)
 sd s1,16(sp)
 mv s0,a0
 mv s1,a1
1: mv a0,s0
 jal ra,recS
 addi s1,s1,-1
 bnez s1,1b
 ld ra,0(sp)
 ld s0,8(sp)
 ld s1,16(sp)
 addi sp,sp,32
 ret
.balign 64
recS:
 beqz a0,2f
 addi sp,sp,-16
 sd ra,0(sp)
 addi a0,a0,-1
 jal ra,recS
 ld ra,0(sp)
 addi sp,sp,16
2: ret
.balign 64
common_ret:
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 64
.balign 16
C0:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C1
 j common_ret
.balign 16
C1:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C2
 j common_ret
.balign 16
C2:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C3
 j common_ret
.balign 16
C3:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C4
 j common_ret
.balign 16
C4:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C5
 j common_ret
.balign 16
C5:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C6
 j common_ret
.balign 16
C6:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C7
 j common_ret
.balign 16
C7:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C8
 j common_ret
.balign 16
C8:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C9
 j common_ret
.balign 16
C9:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C10
 j common_ret
.balign 16
C10:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C11
 j common_ret
.balign 16
C11:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C12
 j common_ret
.balign 16
C12:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C13
 j common_ret
.balign 16
C13:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C14
 j common_ret
.balign 16
C14:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C15
 j common_ret
.balign 16
C15:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C16
 j common_ret
.balign 16
C16:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C17
 j common_ret
.balign 16
C17:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C18
 j common_ret
.balign 16
C18:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C19
 j common_ret
.balign 16
C19:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C20
 j common_ret
.balign 16
C20:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C21
 j common_ret
.balign 16
C21:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C22
 j common_ret
.balign 16
C22:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C23
 j common_ret
.balign 16
C23:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C24
 j common_ret
.balign 16
C24:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C25
 j common_ret
.balign 16
C25:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C26
 j common_ret
.balign 16
C26:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C27
 j common_ret
.balign 16
C27:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C28
 j common_ret
.balign 16
C28:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C29
 j common_ret
.balign 16
C29:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C30
 j common_ret
.balign 16
C30:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C31
 j common_ret
.balign 16
C31:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C32
 j common_ret
.balign 16
C32:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C33
 j common_ret
.balign 16
C33:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C34
 j common_ret
.balign 16
C34:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C35
 j common_ret
.balign 16
C35:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C36
 j common_ret
.balign 16
C36:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C37
 j common_ret
.balign 16
C37:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C38
 j common_ret
.balign 16
C38:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C39
 j common_ret
.balign 16
C39:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C40
 j common_ret
.balign 16
C40:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C41
 j common_ret
.balign 16
C41:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C42
 j common_ret
.balign 16
C42:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C43
 j common_ret
.balign 16
C43:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C44
 j common_ret
.balign 16
C44:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C45
 j common_ret
.balign 16
C45:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C46
 j common_ret
.balign 16
C46:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C47
 j common_ret
.balign 16
C47:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C48
 j common_ret
.balign 16
C48:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C49
 j common_ret
.balign 16
C49:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C50
 j common_ret
.balign 16
C50:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C51
 j common_ret
.balign 16
C51:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C52
 j common_ret
.balign 16
C52:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C53
 j common_ret
.balign 16
C53:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C54
 j common_ret
.balign 16
C54:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C55
 j common_ret
.balign 16
C55:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C56
 j common_ret
.balign 16
C56:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C57
 j common_ret
.balign 16
C57:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C58
 j common_ret
.balign 16
C58:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C59
 j common_ret
.balign 16
C59:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C60
 j common_ret
.balign 16
C60:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C61
 j common_ret
.balign 16
C61:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C62
 j common_ret
.balign 16
C62:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C63
 j common_ret
.balign 16
C63:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C64
 j common_ret
.balign 16
C64:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C65
 j common_ret
.balign 16
C65:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C66
 j common_ret
.balign 16
C66:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C67
 j common_ret
.balign 16
C67:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C68
 j common_ret
.balign 16
C68:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C69
 j common_ret
.balign 16
C69:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C70
 j common_ret
.balign 16
C70:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C71
 j common_ret
.balign 16
C71:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C72
 j common_ret
.balign 16
C72:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C73
 j common_ret
.balign 16
C73:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C74
 j common_ret
.balign 16
C74:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C75
 j common_ret
.balign 16
C75:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C76
 j common_ret
.balign 16
C76:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C77
 j common_ret
.balign 16
C77:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C78
 j common_ret
.balign 16
C78:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C79
 j common_ret
.balign 16
C79:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C80
 j common_ret
.balign 16
C80:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C81
 j common_ret
.balign 16
C81:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C82
 j common_ret
.balign 16
C82:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C83
 j common_ret
.balign 16
C83:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C84
 j common_ret
.balign 16
C84:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C85
 j common_ret
.balign 16
C85:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C86
 j common_ret
.balign 16
C86:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C87
 j common_ret
.balign 16
C87:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C88
 j common_ret
.balign 16
C88:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C89
 j common_ret
.balign 16
C89:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C90
 j common_ret
.balign 16
C90:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C91
 j common_ret
.balign 16
C91:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C92
 j common_ret
.balign 16
C92:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C93
 j common_ret
.balign 16
C93:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C94
 j common_ret
.balign 16
C94:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C95
 j common_ret
.balign 16
C95:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,C96
 j common_ret
.balign 16
C96:
 ret
.balign 64
.balign 32
U0:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U1
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U1:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U2
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U2:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U3
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U3:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U4
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U4:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U5
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U5:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U6
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U6:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U7
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U7:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U8
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U8:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U9
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U9:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U10
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U10:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U11
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U11:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U12
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U12:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U13
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U13:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U14
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U14:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U15
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U15:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U16
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U16:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U17
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U17:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U18
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U18:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U19
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U19:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U20
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U20:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U21
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U21:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U22
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U22:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U23
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U23:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U24
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U24:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U25
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U25:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U26
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U26:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U27
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U27:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U28
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U28:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U29
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U29:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U30
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U30:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U31
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U31:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U32
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U32:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U33
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U33:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U34
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U34:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U35
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U35:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U36
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U36:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U37
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U37:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U38
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U38:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U39
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U39:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U40
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U40:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U41
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U41:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U42
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U42:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U43
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U43:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U44
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U44:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U45
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U45:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U46
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U46:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U47
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U47:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U48
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U48:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U49
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U49:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U50
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U50:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U51
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U51:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U52
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U52:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U53
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U53:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U54
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U54:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U55
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U55:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U56
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U56:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U57
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U57:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U58
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U58:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U59
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U59:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U60
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U60:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U61
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U61:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U62
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U62:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U63
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U63:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U64
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U64:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U65
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U65:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U66
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U66:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U67
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U67:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U68
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U68:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U69
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U69:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U70
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U70:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U71
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U71:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U72
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U72:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U73
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U73:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U74
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U74:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U75
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U75:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U76
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U76:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U77
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U77:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U78
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U78:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U79
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U79:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U80
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U80:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U81
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U81:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U82
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U82:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U83
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U83:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U84
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U84:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U85
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U85:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U86
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U86:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U87
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U87:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U88
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U88:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U89
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U89:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U90
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U90:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U91
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U91:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U92
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U92:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U93
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U93:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U94
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U94:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U95
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U95:
 addi sp,sp,-16
 sd ra,0(sp)
 jal ra,U96
 ld ra,0(sp)
 addi sp,sp,16
 ret
.balign 32
U96:
 ret
.data
.balign 8
.globl tblC
tblC:
 .dword C0
 .dword C1
 .dword C2
 .dword C3
 .dword C4
 .dword C5
 .dword C6
 .dword C7
 .dword C8
 .dword C9
 .dword C10
 .dword C11
 .dword C12
 .dword C13
 .dword C14
 .dword C15
 .dword C16
 .dword C17
 .dword C18
 .dword C19
 .dword C20
 .dword C21
 .dword C22
 .dword C23
 .dword C24
 .dword C25
 .dword C26
 .dword C27
 .dword C28
 .dword C29
 .dword C30
 .dword C31
 .dword C32
 .dword C33
 .dword C34
 .dword C35
 .dword C36
 .dword C37
 .dword C38
 .dword C39
 .dword C40
 .dword C41
 .dword C42
 .dword C43
 .dword C44
 .dword C45
 .dword C46
 .dword C47
 .dword C48
 .dword C49
 .dword C50
 .dword C51
 .dword C52
 .dword C53
 .dword C54
 .dword C55
 .dword C56
 .dword C57
 .dword C58
 .dword C59
 .dword C60
 .dword C61
 .dword C62
 .dword C63
 .dword C64
 .dword C65
 .dword C66
 .dword C67
 .dword C68
 .dword C69
 .dword C70
 .dword C71
 .dword C72
 .dword C73
 .dword C74
 .dword C75
 .dword C76
 .dword C77
 .dword C78
 .dword C79
 .dword C80
 .dword C81
 .dword C82
 .dword C83
 .dword C84
 .dword C85
 .dword C86
 .dword C87
 .dword C88
 .dword C89
 .dword C90
 .dword C91
 .dword C92
 .dword C93
 .dword C94
 .dword C95
 .dword C96
.globl tblU
tblU:
 .dword U0
 .dword U1
 .dword U2
 .dword U3
 .dword U4
 .dword U5
 .dword U6
 .dword U7
 .dword U8
 .dword U9
 .dword U10
 .dword U11
 .dword U12
 .dword U13
 .dword U14
 .dword U15
 .dword U16
 .dword U17
 .dword U18
 .dword U19
 .dword U20
 .dword U21
 .dword U22
 .dword U23
 .dword U24
 .dword U25
 .dword U26
 .dword U27
 .dword U28
 .dword U29
 .dword U30
 .dword U31
 .dword U32
 .dword U33
 .dword U34
 .dword U35
 .dword U36
 .dword U37
 .dword U38
 .dword U39
 .dword U40
 .dword U41
 .dword U42
 .dword U43
 .dword U44
 .dword U45
 .dword U46
 .dword U47
 .dword U48
 .dword U49
 .dword U50
 .dword U51
 .dword U52
 .dword U53
 .dword U54
 .dword U55
 .dword U56
 .dword U57
 .dword U58
 .dword U59
 .dword U60
 .dword U61
 .dword U62
 .dword U63
 .dword U64
 .dword U65
 .dword U66
 .dword U67
 .dword U68
 .dword U69
 .dword U70
 .dword U71
 .dword U72
 .dword U73
 .dword U74
 .dword U75
 .dword U76
 .dword U77
 .dword U78
 .dword U79
 .dword U80
 .dword U81
 .dword U82
 .dword U83
 .dword U84
 .dword U85
 .dword U86
 .dword U87
 .dword U88
 .dword U89
 .dword U90
 .dword U91
 .dword U92
 .dword U93
 .dword U94
 .dword U95
 .dword U96
