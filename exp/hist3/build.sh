set -e
C="riscv64-linux-gnu-gcc -static -O2 -march=rv64g"
: > runs.txt
for x in "n t" "t n" "j n" "p n"; do set -- $x; python3 gen.py one $1 $2 > one_$1$2.S; $C main.c one_$1$2.S -o o_$1$2; echo "o_$1$2 gamma o_$1$2 1" >> runs.txt; done
sed -i 's/o_tn 1/o_tn 1 local/' runs.txt
for k in two dist; do python3 gen.py $k > $k.S; $C main.c $k.S -o $k; echo "$k gamma $k 3" >> runs.txt; done
