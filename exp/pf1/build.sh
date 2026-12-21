set -e
for f in calib probe stream; do riscv64-linux-gnu-gcc -static -O2 -march=rv64gc -o $f $f.c; done
