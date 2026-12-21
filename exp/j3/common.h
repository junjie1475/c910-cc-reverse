#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>
#include <sys/mman.h>
static inline uint64_t rdcycle(void){uint64_t x;__asm__ volatile("rdcycle %0":"=r"(x)::"memory");return x;}
static inline uint64_t rdinstret(void){uint64_t x;__asm__ volatile("rdinstret %0":"=r"(x)::"memory");return x;}
static inline uint64_t rdtime(void){uint64_t x;__asm__ volatile("rdtime %0":"=r"(x));return x;}
static uint64_t rs=88172645463325252ull;
static inline uint64_t rnd(void){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return rs;}
static void *bigalloc(size_t n){void*p=mmap(0,n,PROT_READ|PROT_WRITE,MAP_PRIVATE|MAP_ANONYMOUS,-1,0);if(p==MAP_FAILED){printf("mmap fail\n");exit(1);}memset(p,0,n);return p;}
