// ticl.c

#include <stdio.h>
#include <time.h>
#include <unistd.h>

int main()
{
  while (1) {
    time_t now = time(NULL);
    struct tm *t = localtime(&now);

    char buffer[21];  // dont forget to increase if changing format

    strftime(buffer, sizeof(buffer), "%x %I:%M:%S %p", t);
    printf("%s\n", buffer);
    fflush(stdout);

    sleep(1);
  }
}
