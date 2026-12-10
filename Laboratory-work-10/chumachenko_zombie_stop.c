#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <signal.h>

#define N 29

// Обробник сигналу SIGCHLD
void handle_sigchld(int signo) {
    int status;
    pid_t pid;
    // wait, щоб прибрати child із таблиці процесів
    while ((pid = waitpid(-1, &status, WNOHANG)) > 0) {
        printf("Parent cleaned up child process (PID = %d)\n", pid);
        fflush(stdout);
    } }

int main() {
    //Обробник сигналу
    if (signal(SIGCHLD, handle_sigchld) == SIG_ERR) {
        perror("signal error");
        exit(EXIT_FAILURE); }

    pid_t pid = fork();

    if (pid < 0) {
        perror("fork failed");
        exit(EXIT_FAILURE);
    }
    else if (pid == 0) {
        // Child process
        printf("Child of Chumachenko is finished (PID = %d)\n", getpid());
        _exit(0);
    }
    else {
        // Parent process
        printf("Parent process (PID = %d) is waiting %d seconds...\n", getpid(), 3 * N);
        sleep(3 * N);
        printf("Parent process finished\n"); }

    return 0;
}
