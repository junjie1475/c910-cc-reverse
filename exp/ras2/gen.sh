#!/usr/bin/env bash
# rings: for P=1..24, P functions r{P}_j; r{P}_j calls r{P}_{(j+1)%P} -> return addresses periodic with period P
# alt chain: 64 distinct functions, 64-byte aligned with padding nops (different layout from ras1)
{
echo '.text'
for ((P=1;P<=24;P++)); do
  for ((j=0;j<P;j++)); do
    echo ".balign 16"
    echo "r${P}_$j:"
    echo "  beqz a0, 1f"
    echo "  addi sp,sp,-16"
    echo "  sd ra,8(sp)"
    echo "  addi a0,a0,-1"
    echo "  call r${P}_$(( (j+1)%P ))"
    echo "  ld ra,8(sp)"
    echo "  addi sp,sp,16"
    echo "1: ret"
  done
done
for ((i=0;i<64;i++)); do
  echo ".balign 64"
  echo "a_$i:"
  echo "  nop"
  echo "  beqz a0, 1f"
  echo "  addi sp,sp,-32"
  echo "  sd ra,24(sp)"
  echo "  addi a0,a0,-1"
  echo "  nop"
  echo "  call a_$((i+1<64?i+1:63))"
  echo "  nop"
  echo "  ld ra,24(sp)"
  echo "  addi sp,sp,32"
  echo "1: ret"
done
echo '.data'
echo '.globl ring_tab'
echo '.balign 8'
echo 'ring_tab:'
echo '  .dword 0'
for ((P=1;P<=24;P++)); do echo "  .dword r${P}_0"; done
echo '.globl alt_entry'
echo 'alt_entry: .dword a_0'
} > chain.S
