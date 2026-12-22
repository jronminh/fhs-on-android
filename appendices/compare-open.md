# Comparing two file open requests

This experiment accompanies [Chapter 4](../what-a-program-expects/04-kernel-and-android-policy/README.md).
It checks whether changing the file, the directory or the system call
changes the result of an otherwise identical request.

## Test environments

We used the [Galaxy S21 FE from Chapter 2](first-block-s21-fe.md#environment)
and Debian under WSL. The phone ran Android 15, kernel `5.4.242-30976065-abG990EXXUDGYD4`.
The ADB shell reported UID 2000, `CapEff: 0000000000000000`, context
`u:r:shell:s0` and SELinux enforcing. The directory and file both had
label `u:object_r:shell_data_file:s0`. The WSL kernel reported
`6.18.58.1-microsoft-standard-WSL2`.

On the phone the following command returned all three options set to `y`.

```sh
zcat /proc/config.gz | grep -e '^CONFIG_SECCOMP=' -e '^CONFIG_SECCOMP_FILTER=' -e '^CONFIG_SECURITY_SELINUX='
```

## The test program

Save this as `compare-open.c`. It prints the seccomp mode of the caller
and reports each open independently. Its exit status is zero after both
attempts, including when an open fails. Compare the printed results.

```c
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/openat2.h>
#include <stdio.h>
#include <string.h>
#include <sys/prctl.h>
#include <sys/syscall.h>
#include <unistd.h>

static void report(const char *name, long fd)
{
    int e = errno;
    if (fd < 0) {
        printf("%s: %d (%s)\n", name, e, strerror(e));
        return;
    }
    printf("%s: opened\n", name);
    close((int)fd);
}

int main(int argc, char **argv)
{
    if (argc != 2) return 2;
    struct open_how how = { .flags = O_RDONLY };
    printf("seccomp: %d\n", prctl(PR_GET_SECCOMP, 0L, 0L, 0L, 0L));
    report("openat", syscall(SYS_openat, AT_FDCWD, argv[1], O_RDONLY, 0));
    report("openat2", syscall(SYS_openat2, AT_FDCWD, argv[1], &how, sizeof how));
    return 0;
}
```

On Debian we used the host compiler and Android NDK r27c. Set `NDK`
to the installation directory.

```sh
cc -std=c11 -Wall -Wextra -Werror compare-open.c -o compare-host
cc_android="$NDK/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android26-clang"
"$cc_android" -std=c11 -Wall -Wextra -Werror compare-open.c -o compare-open
./compare-host compare-open.c
./compare-host missing.conf
```

## Comparison runs

Copy `compare-open` into the [Chapter 2 working directory](first-block-s21-fe.md#launch-results)
using `adb push`. In the ADB shell, change to that directory and run the following commands.

```sh
chmod 700 compare-open
./compare-open tree/etc/example.conf
./compare-open tree/etc/missing.conf
./compare-open tree/etc/example.conf/extra
```

Both builds printed `seccomp: 0`. The hosts used different input files.
The comparison concerns whether each call distinguishes the two cases
on its own host.

| Host | Input | openat | openat2 |
| --- | --- | --- | --- |
| Debian WSL | `compare-open.c` | opened | opened |
| Debian WSL | `missing.conf` | 2, ENOENT | 2, ENOENT |
| S21 FE | `tree/etc/example.conf` | opened | 38, ENOSYS |
| S21 FE | `tree/etc/missing.conf` | 2, ENOENT | 38, ENOSYS |
| S21 FE | `tree/etc/example.conf/extra` | 20, ENOTDIR | 38, ENOSYS |

## Directory and file checks

For the phone run we reused the private copy from
[Chapter 3](credentials-s21-fe.md#selecting-the-owner-bits).
To reproduce it with a fresh copy in the same working directory, run
the following in the ordinary ADB shell. Only the new copy and its
containing directory change mode.

```sh
(
    set -e
    p=$(mktemp -d credentials.XXXXXX)
    f=$p/example.conf
    cp tree/etc/example.conf "$f"
    trap 'chmod 0700 "$p"; chmod 0400 "$f"' EXIT
    chmod 0400 "$f"
    ./compare-open "$f"
    chmod 0000 "$f"
    ./compare-open "$f"
    chmod 0400 "$f"
    chmod 0600 "$p"
    ./compare-open "$f"
    ./compare-open "$p/missing.conf"
    chmod 0700 "$p"
    ./compare-open "$f"
    ./compare-open "$p/missing.conf"
    ./compare-open "$f/extra"
    stat -c '%a %u %g %d:%i' "$p" "$f"
    ls -Zd "$p" "$f"
)
```

| Directory mode | File mode | Requested name | openat | openat2 |
| --- | --- | --- | --- | --- |
| 0700 | 0400 | example.conf | opened | ENOSYS |
| 0700 | 0000 | example.conf | EACCES | ENOSYS |
| 0600 | 0400 | example.conf | EACCES | ENOSYS |
| 0600 | 0400 | missing.conf | EACCES | ENOSYS |
| 0700 | 0400 | example.conf | opened | ENOSYS |
| 0700 | 0400 | missing.conf | ENOENT | ENOSYS |
| 0700 | 0400 | example.conf/extra | ENOTDIR | ENOSYS |

The original directory and file retained their device and inode pairs
(`64814:71981` and `64814:72296`). We verified the final modes as
`0700` and `0400`. This test did not modify SELinux policy or install
a seccomp filter.
