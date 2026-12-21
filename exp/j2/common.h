#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>
static inline uint64_t rdcyc(void){uint64_t x; __asm__ volatile("rdcycle %0":"=r"(x)::"memory"); return x;}
static inline uint64_t nsnow(void){struct timespec ts; clock_gettime(CLOCK_MONOTONIC,&ts); return (uint64_t)ts.tv_sec*1000000000ull+ts.tv_nsec;}
static uint64_t rs=88172645463325252ull;
static inline uint64_t xr(void){ rs^=rs<<13; rs^=rs>>7; rs^=rs<<17; return rs; }
long lbk_0(const uint8_t*,long); long lbk_64(const uint8_t*,long); long lbk_256(const uint8_t*,long);
long corrk_0(const uint8_t*,const uint8_t*,long); long corrk_64(const uint8_t*,const uint8_t*,long); long corrk_256(const uint8_t*,const uint8_t*,long);
long indep(long);
long al_0(long,long,long,void*); long al_32(long,long,long,void*); extern char al_0_A[], al_32_A[];
