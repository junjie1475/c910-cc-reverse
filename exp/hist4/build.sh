set -e
C="riscv64-linux-gnu-gcc -static -O2 -march=rv64g"
: > runs.txt
for p in 0 101; do for x in "n t" "t n" "j n" "n n"; do set -- $x; python3 gen.py one $1 $2 $p > one_$1$2$p.S; $C main.c one_$1$2$p.S -o o_$1$2$p; echo "o_$1$2$p gamma o_$1$2$p 1$p" >> runs.txt; done; done
for k in two dist; do python3 gen.py $k 0 0 101 > $k.S; $C main.c $k.S -o $k; echo "$k gamma $k 3" >> runs.txt; done
