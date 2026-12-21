set -e
riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -o t t.c -lpthread
