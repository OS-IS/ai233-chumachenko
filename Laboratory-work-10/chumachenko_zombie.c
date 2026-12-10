#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

int main() {
    pid_t pid = fork();

    if (pid < 0) {
        perror("fork failed");
        exit(EXIT_FAILURE);
    }
    else if (pid == 0) {
        // Child process
        printf("I am Zombie-process of Chumachenko (PID = %d)\n", getpid());
        _exit(0);  // child одразу завершується
    }
    else {
        // Parent process
        printf("Parent is alive (PID = %d), child PID = %d\n", getpid(), pid);
        sleep(60);  // parent живе довше
        printf("Parent finished\n");
    }

    return 0;
}
