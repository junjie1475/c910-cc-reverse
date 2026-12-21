#include "common.h"
int main(void){ sig_init(); int r=try_op(op_rdcycle,0); printf("%d\n", r); return 0; }
