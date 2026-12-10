#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main() {
    pid_t pid = fork();

    if (pid < 0) {
        // Помилка створення процесу
        perror("fork failed");
        exit(EXIT_FAILURE);
    }
    else if (pid == 0) {
        // Код child-процесу
        printf("The child of Chumachenko executes: ls\n");
        sleep(1); // невелика затримка, щоб повідомлення було видно перед execv

        char *args[] = {"/bin/ls", "-l", "-i", NULL};
        execv("/bin/ls", args);

        // Якщо execv повернувся, значить сталася помилка
        perror("execv failed");
        exit(EXIT_FAILURE);
    }
    else {
        // Код parent-процесу
        sleep(2);
    }

    return 0;
}
