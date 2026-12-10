#include <stdio.h>
#include <unistd.h>

int main() {
    printf("Process Group ID (PGID): %d\n", getpgrp());
    printf("Process ID (PID): %d\n", getpid());
    printf("Parent Process ID (PPID): %d\n", getppid());
    printf("User ID (UID): %d\n", getuid());
    printf("Group ID (GID): %d\n", getgid());

    return 0;
}
