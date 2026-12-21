set -e
C="riscv64-linux-gnu-gcc -static -O2 -march=rv64g"
: > runs.txt
i=11
for d in 0x3a94 0x7728 0x1b350 0x0f18 0x6294; do
python3 gen.py $d > m_$d.S; $C main.c m_$d.S -o m_$d; rm m_$d.S; echo "m_$d gamma m_$d $i" >> runs.txt; i=$((i+7)); done
