# Starting an empty program with two C libraries

This record accompanies [Chapter 5](../what-a-program-expects/05-c-library/README.md).
The question was whether a program that does nothing can start under
each C library, from the ADB shell and from an app. The sources are in
[libc-startup](libc-startup/).

## Environment

| Item | Observation |
| --- | --- |
| Device | LG G8, LM-G820N, LineageOS 21 (Android 14, API 34), `userdebug` build, kernel `4.14.355-openela-perf+` |
| Android compiler | NDK r27c, API level 26 |
| Debian compiler | Cross GCC 14.2.0-19 with glibc 2.41-11 |
| Debian loader and library on the device | `libc6` 2.41-12+deb13u5, arm64 |

| Caller | UID | SELinux domain | CapEff | Seccomp |
| --- | --- | --- | --- | --- |
| ADB shell | 2000 | `shell` | `0000000000000000` | 0 |
| Test app, target SDK 35 | 10184 | `untrusted_app` | `0000000000000000` | 2 |

We had earlier run the same programs on a Samsung Galaxy S21 FE, SM-G990E, with
Android 15 and kernel `5.4.242-30976065-abG990EXXUDGYD4`.
The exit statuses, the calls in the table below and the type sizes were
the same there.

## Two builds

Obtain and extract the arm64 `libc6` package as described in the
[dash experiment](debian-dash.md#obtaining-the-packages). On the Debian
host, run [build.sh](libc-startup/build.sh) with these variables set.

```sh
NDK=/path/to/android-ndk-r27c \
TOOLS=/path/to/tools \
GLIBC=/path/to/unpack/usr/lib/aarch64-linux-gnu \
sh build.sh out
```

`TOOLS` holds `aapt2` and `apksigner.jar` from the Android build tools,
`d8.jar`, and `android.jar` from the API 35 platform. The script builds
[empty.c](libc-startup/empty.c) and [sizes.c](libc-startup/sizes.c) for
each library, a static glibc build of `empty.c`, the tracer
[calls.c](libc-startup/calls.c) and the test app.

| File | Interpreter | Libraries | Versioned symbols include |
| --- | --- | --- | --- |
| `sizes_android` | `/system/bin/linker64` | `libdl.so`, `libc.so` | `printf@LIBC`, `__libc_init@LIBC` |
| `sizes_gnu` | `/lib/ld-linux-aarch64.so.1` | `libc.so.6` | `printf@GLIBC_2.17`, `__libc_start_main@GLIBC_2.34` |
| `empty_static` | none | none | none |

The source in [Section 5.5](../what-a-program-expects/05-c-library/5.5-source-and-binary-compatibility.md#the-same-source)
compiled with the Debian compiler. The NDK compiler reported
`fatal error: 'gnu/libc-version.h' file not found`.

## Launch results

For the shell runs, we pushed the programs, the loader and `libc.so.6`
to a new directory under `/data/local/tmp` and made all but the library
executable. The dynamic glibc build was started with
`./ld-linux-aarch64.so.1 --library-path . ./empty_gnu`.

Android 10 and later prevent apps that target API level 29 or above
from executing files in their writable home directory
([Android 10 behavior changes](https://developer.android.com/about/versions/10/behavior-changes-10)).
The test app therefore carries its executables as native libraries and
copies only `libc.so.6` to its data directory. Install it, start its
activity, read the log and remove it.

```sh
adb install out/app.apk
adb shell am start -W -n org.example.libcstartup/.Startup
adb shell run-as org.example.libcstartup cat files/log
adb uninstall org.example.libcstartup
```

The log ends with `done` when all runs are complete.

| Program | ADB shell | App |
| --- | --- | --- |
| `empty_android` | 0 | 0 |
| `empty_gnu` through the loader | 0 | 159 |
| `empty_static` | 0 | 159 |

Status 159 is 128 plus 31, the number of `SIGSYS` on AArch64. The
tracer reported the same signal directly.

## Calls during startup

`calls` prints the number and result of each system call. With `-s` it
replaces a seccomp `SIGSYS` with an `ENOSYS` result. It is intended for
these single-threaded programs. The static glibc build gave the
shortest traces.

| Number | Call | ADB shell | App | App with `-s` |
| --- | --- | --- | --- | --- |
| 96 | `set_tid_address` | thread ID | thread ID | thread ID |
| 99 | `set_robust_list` | 0 | `SIGSYS`, process ended | `SIGSYS`, replaced |
| 293 | `rseq` | -38 (`ENOSYS`) | not reached | `SIGSYS`, replaced |
| 94 | `exit_group` | reached | not reached | reached |
| | Exit status | 0 | killed by signal 31 | 0 |

The dynamic glibc build gave the same results for these calls. The
Bionic build made neither call 99 nor call 293 in either context. Its
traces were much longer, because Android's linker also reads the
device's linker configuration and loads further libraries. We did not
compare startup times.

## Type sizes

Both builds of `sizes.c` ran from the ADB shell. Sizes are in bytes.

| Type | `sizes_android` | `sizes_gnu` |
| --- | --- | --- |
| `long` | 8 | 8 |
| `struct stat` | 128 | 128 |
| `pthread_mutex_t` | 40 | 48 |
| `pthread_cond_t` | 48 | 48 |
| `jmp_buf` | 256 | 312 |
| `sigset_t` | 8 | 128 |

The same expression, `sizeof(pthread_mutex_t)`, gave 40 when compiled with
glibc on Debian for x86-64. The compiler had placed 40 in the machine code as a
constant.

## Packages that name libc6

We counted the `arm64` index of Debian 13.8, section `main`, downloaded
by the same [APT procedure](debian-dash.md#obtaining-the-packages). A
package is counted once if `libc6` appears anywhere in `Depends` or
`Pre-Depends`, including as one of several alternatives. Pass the
uncompressed `Packages` file to [count-libc6.py](libc-startup/count-libc6.py).

| Architecture field | Packages | Name `libc6` |
| --- | --- | --- |
| `arm64` | 34,506 | 22,449 |
| `all` | 33,694 | 78 |

## Limits

These runs cover two devices, one Android release on each, one glibc
release and programs that exit at once. They do not show which calls a larger
program would have rejected. The shell runs had no seccomp filter, so
their results describe the kernel and SELinux policy for that caller.
