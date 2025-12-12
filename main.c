#include <stdio.h>
#include <stdlib.h>
#include <sys/types.h>
#include <unistd.h>
#include <errno.h>

int open_stdio() {
  FILE* stdin;
  FILE* stdout;
  FILE* stderr;

  char* console = "/dev/console";

  stdin = fopen(console, "r");
  if (stdin == NULL)
    return -1;
  
  stdout = fopen(console, "w");
  if (stdout == NULL)
    return -1;
  
  stderr = fopen(console, "w");
  if (stderr == NULL)
    return -1;

  return 0;
}

int main(int argc, char** argv) {
  if (open_stdio() != 0) {
    // Just exit at this point; stdio hasn't successfully worked,
    // so we can't proceed, nor meaningfully output errors.
    exit(EXIT_FAILURE);
  }

  printf("init - started stdio\n");

  pid_t pid = fork();
  printf("%d\n", pid);
  if (pid == -1) {
    // Couldn't fork to start shell. Just stop.
    printf("Couldn't fork init\n");
    exit(EXIT_FAILURE);
  }

  if (pid == 0) {
    // Start the shell. If execv returns, something went very wrong, stop.
    char* argv_list[] = {NULL};
    execv("/usr/bin/zsh", argv_list);
    exit(EXIT_FAILURE);
  } else {
    // Parent init process. For now, this can just busywait.
    while (1);
  }
}
