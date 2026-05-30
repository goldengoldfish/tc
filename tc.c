// tc.c

#include <stdio.h>
#include <time.h>
#include <unistd.h>

int main()
{
  while (1) {
    time_t now = time(NULL);
    struct tm *t = localtime(&now);
    // printf("%s", ctime(&t));

    // printf("%d-%02d-%02d %02d:%02d:%02d\n", 
    //         t->tm_year+1900,
    //         t->tm_mon+1,
    //         t->tm_mday,
    //         t->tm_hour,
    //         t->tm_min,
    //         t->tm_sec);

    char buffer[21];  // dont forget to increase if changing format

    // strftime(buffer, sizeof(buffer), "%Y-%m-%d %X %p", t);
    strftime(buffer, sizeof(buffer), "%x %X %p", t);
    // strftime(buffer, sizeof(buffer), "%Y-%m-%d %r", t);
    printf("%s\n", buffer);

    sleep(1);
  }
}
