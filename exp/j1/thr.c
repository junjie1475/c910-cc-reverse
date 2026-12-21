/* probe: how many threads can run concurrently */
#include "common.h"
#include <pthread.h>
#include <unistd.h>
static volatile long cnt[16]; static volatile int go, stopf;
static void* w(void*a){ long id=(long)a; while(!go); while(!stopf) cnt[id]++; return 0; }
int main(int argc,char**argv){
  int maxk=atoi(argv[1]);
  for(int k=1;k<=maxk;k++){
    pthread_t t[16]; go=0; stopf=0; for(int i=0;i<16;i++)cnt[i]=0;
    printf("creating %d extra threads\n",k); fflush(stdout);
    for(long i=0;i<k;i++){ int e=pthread_create(&t[i],0,w,(void*)i); if(e){printf("create %ld failed %d\n",i,e); fflush(stdout); return 0;} }
    uint64_t c0=rdcyc(); go=1; while(rdcyc()-c0<2000000); stopf=1;
    for(int i=0;i<k;i++) pthread_join(t[i],0);
    printf("k=%d counts:",k); for(int i=0;i<k;i++) printf(" %ld",cnt[i]); printf("\n"); fflush(stdout);
  }
  return 0;
}
