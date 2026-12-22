#include <stdio.h>
#include <time.h>

int main(void)
{
    struct timespec step;
    if (timespec_getres(&step, TIME_UTC) == 0)
        return 1;
    printf("%ld ns\n", step.tv_nsec);
    return 0;
}
