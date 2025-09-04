#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

#define N 29

int main() {
    pid_t pid = fork();

    if (pid < 0) {
        perror("fork failed");
        exit(EXIT_FAILURE);
    }
    else if (pid == 0) {
        // Child process
        int i;
        for (i = 0; i < 2 * N + 1; i++) {
            printf("Parent of Chumachenko: PPID = %d\n", getppid());
            fflush(stdout);
            sleep(1);
        }
    }
    else {
        // Parent process
        sleep(N + 1);
        printf("Parent process finished early!\n");
        _exit(0);
    }

    return 0;
}

