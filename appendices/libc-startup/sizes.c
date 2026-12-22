#include <pthread.h>
#include <setjmp.h>
#include <signal.h>
#include <stdio.h>
#include <sys/stat.h>

int main(void)
{
    printf("long %zu\n", sizeof(long));
    printf("struct stat %zu\n", sizeof(struct stat));
    printf("pthread_mutex_t %zu\n", sizeof(pthread_mutex_t));
    printf("pthread_cond_t %zu\n", sizeof(pthread_cond_t));
    printf("jmp_buf %zu\n", sizeof(jmp_buf));
    printf("sigset_t %zu\n", sizeof(sigset_t));
    return 0;
}
