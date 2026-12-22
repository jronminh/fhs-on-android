# Two places for a tree

This record accompanies Sections 9.1 and 9.2 of
[Chapter 9](../building-the-tree/09-storage-and-persistence/README.md).
We ran the shell blocks of both sections as printed, using trees made by
[prepare-trees.sh](../building-the-tree/prepare-trees.sh).

## Environment

| Item | Observation |
| --- | --- |
| Device | LG G8, LM-G820N, LineageOS 21 (Android 14, API 34), `userdebug` build, kernel `4.14.355-openela-perf+` |
| Caller | ADB shell, UID 2000, `u:r:shell:s0` |
| `/data` | f2fs |
| `/storage/emulated` | fuse, with options including `nosuid`, `nodev` and `noexec` |
| `/tmp` | tmpfs |
| `readlink -f /sdcard` | `/storage/emulated/0` |

The observations come from the device in the table. We had earlier run the
same exercises on a Samsung Galaxy S21 FE, SM-G990E, with Android 15 and
kernel `5.4.242-30976065-abG990EXXUDGYD4`. Every result
below was the same there.

## Places

| Directory | Shell can list | Shell can write |
| --- | --- | --- |
| `/system` | Yes | No |
| `/data/data` | No | No |
| `/data/local/tmp` | Yes | Yes |
| `/sdcard` | Yes | Yes |
| `/tmp` | Yes | Yes |

The table reports the shell's `-r` and `-w` tests. We also copied
`toybox` into a new directory under `/tmp`, set its mode to `0700` and
started it successfully. The full comparison below covers only
`/data/local/tmp` and `/sdcard`.

## Two directories

| Operation | `/data/local/tmp` | `/sdcard` |
| --- | --- | --- |
| Mode before `chmod 700` | `-rwxr-xr-x` | `-rw-rw----` |
| Mode after `chmod 700` | `-rwx------` | `-rw-rw----`, with exit status 0 |
| Start a copy of `toybox` | status 0 | `can't execute: Permission denied`, status 126 |
| `ln -s` | status 0 | status 1 |
| `ln` | status 1 | status 1 |
| Contents of `name` after writing `NAME` | `first` | `second` |

The reporting script from Chapter 6 ran from `/sdcard` when
`/system/bin/sh` read it.

To separate the missing execute permission from the `noexec` option, we
used the loader and C library in the Chapter 7 tree to start two copies of
`dash`. Neither copy had execute permission.

| Copy of `dash` | Result |
| --- | --- |
| `/data/local/tmp` | Started, status 0 |
| `/sdcard` | `failed to map segment from shared object`, status 127 |

Extracting `runtime.tar` there failed at the links `lib` and
`usr/lib/ld-linux-aarch64.so.1`, each with `Permission denied`.

These results describe two phones. Other devices may mount shared storage
with different options.
