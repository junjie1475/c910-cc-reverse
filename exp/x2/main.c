#include <stdio.h>
#include <stdlib.h>
#include "table.h"
int main(int argc, char **argv){
  int lo=atoi(argv[1]), hi=atoi(argv[2]); unsigned long warm=atol(argv[3]), meas=atol(argv[4]);
  int n=sizeof(tab)/sizeof(tab[0]); if (hi>n) hi=n;
  for (int i=lo;i<hi;i++){
    struct ent *e=&tab[i];
    e->f(warm, 0x9E3779B97F4A7C15UL+i);
    unsigned long c=e->f(meas, 0x1234567887654321UL*(i+3));
    printf("X %d %d %s %.3f\n", e->j, e->b, e->v, (double)c/meas);
  }
  return 0;
}
