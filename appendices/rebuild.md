# Rebuilding small programs for a tree and for an app

This record accompanies [Chapter 10](../starting-a-program/10-rebuilding-for-android/README.md).
The sources are in [rebuild](rebuild/).

## Environment

| Item | Observation |
| --- | --- |
| Device | LG G8, LM-G820N, LineageOS 21 (Android 14, API 34, AP2A.240905.003), `userdebug` build, kernel `4.14.355-openela-perf+` |
| Caller | ADB shell, UID 2000, `u:r:shell:s0`, `Seccomp: 0` |
| Host | Debian 13.5, x86-64, WSL |
| Android compiler | NDK r27c |
| Debian compiler | Cross GCC 14.2.0-19 with glibc 2.41-11 |
| Tree | `small` from [prepare-trees.sh](../building-the-tree/prepare-trees.sh), with `libc6` 2.41-12+deb13u5 |

We ran the blocks of Sections 10.2 to 10.4 as printed and in order, on a
fresh tree. The output matched the text, which abbreviates the name of the
tree and the prefix of error messages from the shell.

## API levels

[clock.c](rebuild/clock.c) calls `timespec_getres`, which Bionic lists as new
in API level 35.

| Compiler | Result |
| --- | --- |
| `aarch64-linux-android26-clang` | `call to undeclared function 'timespec_getres'` |
| `aarch64-linux-android35-clang` | Compiled, ran on the phone, printed `1 ns` |

The phone reported API level 34. We compared the symbols exported by its
`libc.so` with the lists supplied by the NDK for levels 34 and 35. The NDK
adds 17 names at level 35, and the phone's library had all of them. We did
not have a phone on which the program for level 35 fails to start.

## glibc build

| Command | Result |
| --- | --- |
| `libc-version` in its original place | `2.41` |
| After moving the tree | `No such file or directory` |
| After moving the tree, through the loader and without `--library-path` | `2.41` |

## Names

| Program | Configuration | Command | Result |
| --- | --- | --- | --- |
| `city-temp` | `/etc/example.conf` | not reached | Configuration not found |
| `city-prefix` | In the tree | `usr/bin/grep` in the tree | `grep` not started, its interpreter is missing |
| `city-prefix`, tree moved | At the old location | not reached | Configuration not found |
| `city-root` | From `/proc/self/exe` | `grep` from `PATH` | Three readings, before and after moving the tree |
| `city-root-gnu` through the loader | One level too low | not reached | Configuration not found |
| The same with `EXAMPLE_ROOT` | In the tree | `grep` from `PATH` | Three readings |

We tried two changes to `city-root.c`. With two steps of the loop instead of
three it looked for `usr/etc/example.conf` in the tree. With `"wc"` as the
second argument of `execlp`, Android's `/system/bin/grep`, a link to `toybox`,
ran as `wc`. With the launchers in `PATH` the same build gave the three
readings.

`city-root` gave the same readings with the launchers in `PATH` and with the
default `PATH` of the ADB shell, which leads to Android's `grep`.

## Starting a program in an app

The app in [app](rebuild/app/) targets API level 35. It ran as UID 10185 in
`u:r:untrusted_app:s0:c185,c256,c512,c768`. The file in the native code
directory belonged to `system`, with mode `-rwxr-xr-x` and label
`u:object_r:apk_data_file:s0`. The copy in the private directory belonged to
the app, with mode `-rwx------` and type `app_data_file`.

| Caller | File given to `execve` | Result |
| --- | --- | --- |
| App | `libcity-root.so` in the native code directory | Three readings, status 0 |
| App | Copy in the private directory | `error=13, Permission denied` |
| App | `/system/bin/linker64`, with the copy as its argument | Three readings, status 0 |
| `run-as`, domain `runas_app` | Copy in the private directory | Three readings, status 0 |

We did not find an audit record for the refusal. The explanation in Section
10.5 rests on the labels, the published policy and the comparison with
`run-as`. We did not test an app that targets API level 28 or lower.

## Updating and removing the app

| Step | Configuration | Count of runs | Program |
| --- | --- | --- | --- |
| Install version 1 and open it | `city=Hanoi`, from the package | 1 | Version 1 |
| Write `city=Hue`, install version 2 over it and open it | `city=Hue` | 2 | Version 2, in a new directory |
| Uninstall, install version 2 and open it | `city=Hanoi`, from the package | 1 | Version 2, in a new directory |

The directory used by version 1 no longer existed after the update. The
manifest sets `android:allowBackup` to `false`, so a backup could not have
restored the files.
