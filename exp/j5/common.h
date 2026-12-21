#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>
static inline uint64_t rdcyc(void){uint64_t x; __asm__ volatile("rdcycle %0":"=r"(x)::"memory"); return x;}
static inline uint64_t rdins(void){uint64_t x; __asm__ volatile("rdinstret %0":"=r"(x)::"memory"); return x;}
static inline uint64_t nsnow(void){struct timespec ts; clock_gettime(CLOCK_MONOTONIC,&ts); return (uint64_t)ts.tv_sec*1000000000ull+ts.tv_nsec;}
static int TM=0; /* 0 rdcycle, 1 ns */
static inline uint64_t now(void){ return TM? nsnow(): rdcyc(); }
static uint64_t rs=88172645463325252ull;
static inline uint64_t xr(void){ rs^=rs<<13; rs^=rs>>7; rs^=rs<<17; return rs; }
long loop_branch(const uint8_t*,long);
#define DC(D) long corr_##D(const uint8_t*,const uint8_t*,long);
DC(0) DC(2) DC(4) DC(8) DC(16) DC(32) DC(64) DC(128) DC(256) DC(512) DC(1024)
