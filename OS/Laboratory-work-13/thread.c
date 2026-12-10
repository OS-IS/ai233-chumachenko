#include <stdio.h>
#include <unistd.h>
#include <pthread.h>
#include <sys/types.h>

void *f1(void *arg) {
    int i;
    for (i = 1; i < 34; i++) {
        printf("f1: Chumachenko\n");
        sleep(1);
    }
    pthread_exit(0);
}

void *f2(void *arg) {
    int i;
    for (i = 1; i < 34; i++) {
        printf("f2: Chumachenko\n");
        sleep(1);
    }
    pthread_exit(0);
}

int main(void) {
    pthread_t f1_thread, f2_thread;
    int i1 = 10, i2 = 10;

    pthread_create(&f1_thread, NULL, f1, &i1);
    pthread_create(&f2_thread, NULL, f2, &i2);

    pthread_join(f1_thread, NULL);
    pthread_join(f2_thread, NULL);

    return 0;
}

