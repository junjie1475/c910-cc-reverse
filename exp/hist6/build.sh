set -e
C="riscv64-linux-gnu-gcc -static -O2 -march=rv64g"
: > runs.txt
i=11
for d in 0x12e94 0x3a6c 0x7738 0x1b354 0x0d5c; do
python3 gen.py $d > m_$d.S; $C main.c m_$d.S -o m_$d; rm m_$d.S; echo "m_$d gamma m_$d $i" >> runs.txt; i=$((i+7)); done
