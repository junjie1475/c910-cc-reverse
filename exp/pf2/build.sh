set -e
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -o t t.c
riscv64-linux-gnu-objdump -d t | grep -A25 '<burst>:'
