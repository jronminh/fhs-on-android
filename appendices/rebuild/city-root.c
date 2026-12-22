#include <limits.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

static char root[PATH_MAX];

/* Use EXAMPLE_ROOT if it is set. Otherwise assume ROOT/usr/bin/PROGRAM. */
static int find_root(void)
{
    const char *chosen = getenv("EXAMPLE_ROOT");
    if (chosen != NULL) {
        snprintf(root, sizeof root, "%s", chosen);
        return 0;
    }
    ssize_t n = readlink("/proc/self/exe", root, sizeof root - 1);
    if (n == -1)
        return -1;
    root[n] = '\0';
    for (int i = 0; i < 3; i++) {
        char *slash = strrchr(root, '/');
        if (slash == NULL)
            return -1;
        *slash = '\0';
    }
    return 0;
}

int main(void)
{
    char config[PATH_MAX + 32], readings[PATH_MAX + 32];
    char city[32], pattern[40];

    if (find_root() == -1) {
        fprintf(stderr, "cannot find the tree\n");
        return 1;
    }
    snprintf(config, sizeof config, "%s/etc/example.conf", root);
    snprintf(readings, sizeof readings, "%s/var/lib/example/readings.txt", root);

    FILE *f = fopen(config, "r");
    if (f == NULL) {
        perror(config);
        return 1;
    }
    if (fscanf(f, "city=%31[A-Za-z]", city) != 1) {
        fprintf(stderr, "%s: expected city=NAME\n", config);
        return 1;
    }
    fclose(f);

    snprintf(pattern, sizeof pattern, "^%s ", city);
    execlp("grep", "grep", pattern, readings, (char *)NULL);
    perror("grep");
    return 1;
}
