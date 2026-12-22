#include <stdio.h>
#include <unistd.h>

#define CONFIG   "/etc/example.conf"
#define READINGS "/var/lib/example/readings.txt"
#define GREP     "/usr/bin/grep"

int main(void)
{
    char city[32], pattern[40];

    FILE *f = fopen(CONFIG, "r");
    if (f == NULL) {
        perror(CONFIG);
        return 1;
    }
    if (fscanf(f, "city=%31[A-Za-z]", city) != 1) {
        fprintf(stderr, "%s: expected city=NAME\n", CONFIG);
        return 1;
    }
    fclose(f);

    snprintf(pattern, sizeof pattern, "^%s ", city);
    execl(GREP, "grep", pattern, READINGS, (char *)NULL);
    perror(GREP);
    return 1;
}
