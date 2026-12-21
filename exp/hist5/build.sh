set -e
C="riscv64-linux-gnu-gcc -static -O2 -march=rv64g"
: > runs.txt
for d in 0x10004 0x10008 0x10010 0x10020 0x10040 0x10080 0x10100 0x500 0x900 0x1100 0x2100 0x4100 0x8100 0x20100 0x40100; do
python3 gen.py $d > m_$d.S; $C main.c m_$d.S -o m_$d; rm m_$d.S; echo "m_$d gamma m_$d 5" >> runs.txt; done
