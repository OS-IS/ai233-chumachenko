#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <signal.h>

// Обробник сигналу
void handle_sigusr2(int signo) {
    if (signo == SIGUSR2) {
        printf("Process of Chumachenko got signal SIGUSR2\n");
        fflush(stdout);
    }
}

int main() {
    // Реєструємо обробник сигналу
    if (signal(SIGUSR2, handle_sigusr2) == SIG_ERR) {
        perror("signal error");
        exit(EXIT_FAILURE);
    }

    printf("Waiting for SIGUSR2... (PID = %d)\n", getpid());

    // Нескінченний цикл очікування сигналів
    while (1) {
        pause();
    }

    return 0;
}

