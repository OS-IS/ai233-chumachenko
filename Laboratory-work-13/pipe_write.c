#include <string.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

int main() {
    int data_processed;
    int file_pipes[2];
    const char message[] = "The Laboratory Work of Chumachenko";
    char buffer[BUFSIZ + 1];
    pid_t pid;

    char fd_str[10];
    char *program_args[] = {"pipe_read", fd_str, NULL};

    memset(buffer, '\0', sizeof(buffer));

    if (pipe(file_pipes) == 0) {
        pid = fork();
        if (pid == 0) {
            sprintf(fd_str, "%d", file_pipes[0]);
            execv("./pipe_read", program_args);
            perror("execv failed");
            exit(EXIT_FAILURE);
        } else {
            data_processed = write(file_pipes[1], message, strlen(message));
            printf("I'm parent process of Chumachenko with PID = %d.\n", getpid());
            printf("I wrote %d bytes of message: %s.\n", data_processed, message);
            sleep(1);
        }
    }
    return EXIT_SUCCESS;
}

