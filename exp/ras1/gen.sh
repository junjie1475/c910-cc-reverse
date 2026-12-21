#!/usr/bin/env bash
# generate chain.S: M distinct functions f_i calling f_{i+1} (distinct return addresses),
# and g (self-recursive, all return addresses identical)
M=${1:-200}
{
echo '.text'
echo '.globl chain_entry'
echo 'chain_entry: j f_0'
for ((i=0;i<M;i++)); do
  echo ".balign 16"
  echo "f_$i:"
  echo "  beqz a0, 1f"
  echo "  addi sp,sp,-16"
  echo "  sd ra,8(sp)"
  echo "  addi a0,a0,-1"
  if ((i<M-1)); then echo "  call f_$((i+1))"; else echo "  call f_$i"; fi
  echo "  ld ra,8(sp)"
  echo "  addi sp,sp,16"
  echo "1: ret"
done
echo '.globl same_entry'
echo '.balign 16'
echo 'same_entry:'
echo "  beqz a0, 1f"
echo "  addi sp,sp,-16"
echo "  sd ra,8(sp)"
echo "  addi a0,a0,-1"
echo "  call same_entry"
echo "  ld ra,8(sp)"
echo "  addi sp,sp,16"
echo "1: ret"
} > chain.S
