set -e
: > runs.txt
for t in n t; do for a in 0 5 ; do python3 gen.py $t $a > f_$t$a.S
riscv64-linux-gnu-gcc -static -O2 -march=rv64g main.c f_$t$a.S -o h_$t$a
echo "h_$t$a gamma h_$t$a $((a+1)) 2000" >> runs.txt; done; done
python3 gen.py p 0 > f_p0.S; riscv64-linux-gnu-gcc -static -O2 -march=rv64g main.c f_p0.S -o h_p0
echo "h_p0 gamma h_p0 3 10" >> runs.txt
