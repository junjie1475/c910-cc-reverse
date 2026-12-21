set -e
C="riscv64-linux-gnu-gcc -static -O2 -march=rv64g"
: > runs.txt
for x in "n t" "t n" "n n" "j n" "p n"; do set -- $x; python3 gen.py one $1 $2 > one_$1$2.S; $C main.c one_$1$2.S -o o_$1$2; echo "o_$1$2 gamma o_$1$2 1" >> runs.txt; done
echo "o_nt_s2 gamma o_nt 2" >> runs.txt
python3 gen.py two > two.S; $C main.c two.S -o two; echo "two gamma two 3" >> runs.txt
