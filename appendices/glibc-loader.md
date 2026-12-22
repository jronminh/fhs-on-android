# The glibc loader in the ADB shell

This record accompanies Sections 11.1 to 11.4 of
[Chapter 11](../starting-a-program/11-glibc-loader/README.md).

## Environment

| Item | Observation |
| --- | --- |
| Device | LG G8, LM-G820N, LineageOS 21 (Android 14, API 34, AP2A.240905.003), `userdebug` build, kernel `4.14.355-openela-perf+` |
| Caller | ADB shell, UID 2000, `u:r:shell:s0`, `Seccomp: 0` |
| Tree | `small` from [prepare-trees.sh](../building-the-tree/prepare-trees.sh), with `libc6` 2.41-12+deb13u5 |
| Computer | Debian 13.5, x86-64, WSL, for the two commands with `/bin/true` |

The blocks of the four sections were run as printed and in order on a fresh
tree. Process IDs and addresses differ from run to run. The text shortens the
name of the tree and leaves out columns of `/proc/self/maps` and the prefix of
error messages from the shell.

## Starting

| Program | Started by | `AT_BASE` | `AT_EXECFN` |
| --- | --- | --- | --- |
| Debian `dash` on the phone | Naming the loader | 0 | The loader |
| `libc-version` of Section 10.3, on the phone | The kernel, with the tree's loader recorded in the file | Not 0 | The program |
| `/bin/true` on the computer | The kernel | Not 0 | The program |
| `/bin/true` on the computer | Naming the loader | 0 | The loader |

The code in memory of Debian's `grep` came from `grep`, `libpcre2-8.so.0.14.0`,
`libc.so.6`, the loader and the vdso. That of Android's `grep` came from
`toybox`, `linker64`, `libc.so`, 13 other libraries in `/system` and `/apex`,
and the vdso.

## Libraries

Without `--library-path` the loader tried the cache and then four directories
under `/lib` and `/usr/lib`. The phone had no `/lib`, no `/usr/lib` and no
`/etc/ld.so.cache`. With the option it opened both libraries at the first
attempt.

| Setting | `LD_LIBRARY_PATH` seen by a child | `/system/bin/id` with a text file `libc.so` in the directory |
| --- | --- | --- |
| Variable | The directory | `CANNOT LINK EXECUTABLE`, status 1 |
| `--library-path` | Empty | Ran |

In Debian's `libc6-dev` for amd64, `libc.so` is a text file that begins with
`/* GNU ld script`. We did not install the package in the tree.

## A general launcher

| Given to `run` | Interpreter in the file | Result |
| --- | --- | --- |
| Debian `grep` and `dash` | `/lib/ld-linux-aarch64.so.1` | Started with the tree's loader. Arguments with spaces and exit status 7 were preserved |
| `hello`, built for glibc on the computer | `/lib/ld-linux-aarch64.so.1` | Started with the tree's loader |
| `hello`, built with the NDK | `/system/bin/linker64` | Started by the kernel |
| `hello`, static glibc build | None | Started by the kernel |
| `commands/grep` | None, it is a script | Started by the kernel |
| A missing file | None | Status 127 |
| The short name `grep` | Not read | Android's `grep` ran |
| Debian `grep`, with `run` called through a link in another directory | `/lib/ld-linux-aarch64.so.1` | `No such file or directory`, status 126 |

## Child programs

From a Debian `dash` running through the loader, a command found in `commands`,
a program given to `run` and an Android program all started. `usr/bin/grep` and
the glibc `hello`, called by their full names, gave `not found` and status 127.
A script that named `usr/bin/dash` in its first line failed with status 126.
One that named `commands/dash` ran.

The example of the compiler in Section 11.4 was not run on this phone. On the
Debian computer `gcc -###` lists `cc1`, the assembler and the linker as separate
commands, and `gcc` failed with `cannot execute` when the interpreter named in
`cc1` did not exist. The `hello` above, built on the computer, stands in for the
compiler's result.
