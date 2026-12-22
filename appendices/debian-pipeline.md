# Three Debian commands in an Android shell

This record accompanies [Chapter 8](../building-the-tree/08-small-working-userspace/README.md).
We ran the device commands from the chapter in a fresh directory and
compared two ways of launching the same executables.

## Environment

| Item | Observation |
| --- | --- |
| Device | LG G8, LM-G820N, LineageOS 21 (Android 14, API 34), `userdebug` build, kernel `4.14.355-openela-perf+` |
| Caller | ADB shell, UID 2000, `u:r:shell:s0`, SELinux enforcing |
| Shell status | `CapEff: 0000000000000000`, `Seccomp: 0` |
| Original command search | `command -v grep` and `command -v sort` returned `/system/bin/grep` and `/system/bin/sort` |

The observations come from the device in the table. We had earlier run the
same exercises on a Samsung Galaxy S21 FE, SM-G990E, with Android 15 and
kernel `5.4.242-30976065-abG990EXXUDGYD4`. The command
search and the pipeline gave the same results there.

## Package inventory

We used the [Debian trixie arm64 indexes](debian-dash.md#obtaining-the-packages)
and extracted the files with `dpkg-deb -x`. The table lists the
selected regular files. Section 8.2 also preserves the library links.

| Package | Revision | Files selected |
| --- | --- | --- |
| dash | 0.5.12-12 | `dash` |
| grep | 3.11-4+b1 | `grep` |
| coreutils | 9.7-3 | `sort` |
| libc6 | 2.41-12+deb13u5 | `ld-linux-aarch64.so.1`, `libc.so.6` |
| libpcre2-8-0 | 10.46-1~deb13u3 | `libpcre2-8.so.0.14.0` |

All three executable headers named `/lib/ld-linux-aarch64.so.1`.
Each listed `libc.so.6` and `ld-linux-aarch64.so.1` as dependencies.
Only `grep` listed `libpcre2-8.so.0`. Its relative link targeted
`libpcre2-8.so.0.14.0`. The loader's `--list` output resolved these
libraries inside the test tree.

The SHA-256 digests of the three executables on the device
matched the files staged on the host. To repeat the
comparison, run `sha256sum usr/bin/dash usr/bin/grep usr/bin/sort`
from the host's `small` directory and from the device's `$S` directory.

## Command search

We first invoked each utility with the loader directly. We then compared
the two search paths in [Section 8.3](../building-the-tree/08-small-working-userspace/8.3-command-search.md)
and [Section 8.4](../building-the-tree/08-small-working-userspace/8.4-launchers.md).
The table abbreviates each installation path as `$S`.

| Invocation | grep | sort |
| --- | --- | --- |
| Explicit loader | GNU grep 3.11 | GNU coreutils 9.7 |
| `command -v` with only the executable directory | `$S/usr/bin/grep` | `$S/usr/bin/sort` |
| Run by name with that path | not found, exit 127 | not found, exit 127 |
| `command -v` with only the launcher directory | `$S/commands/grep` | `$S/commands/sort` |
| Run by name through launchers | GNU grep 3.11 | GNU coreutils 9.7 |

## Pipeline results

The run of [Section 8.5](../building-the-tree/08-small-working-userspace/8.5-pipeline.md)
produced exactly these three lines.

```text
Hanoi 9
Hanoi 28
Hanoi 31
```

The search on `/dev/null` returned 1 alone. The same search piped
to `sort` produced no lines and the pipeline returned 0. The test
covers these inputs and command paths. It does not establish support
for arbitrary absolute paths, other locales or all of GNU coreutils.
