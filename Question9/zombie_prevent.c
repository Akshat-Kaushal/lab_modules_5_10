#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main() {
    int i;

    for (i = 0; i < 3; i++) {
        pid_t pid = fork();

        if (pid == 0) {
            printf("Child process created. PID = %d\n", getpid());
            sleep(2);
            printf("Child process exiting. PID = %d\n", getpid());
            exit(0);
        }
    }

    int status;
    pid_t child_pid;

    while ((child_pid = wait(&status)) > 0) {
        printf("Parent cleaned up child process with PID = %d\n", child_pid);
    }

    printf("All child processes cleaned. No zombies remain.\n");
    return 0;
}
