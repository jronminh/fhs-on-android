# Other answers, child processes and the end of a process

This record accompanies Sections
[2.7](../what-a-program-expects/02-android-kernel-and-userspace/2.7-other-answers.md),
[3.6](../what-a-program-expects/03-execution-contexts/3.6-child-processes.md) and
[3.7](../what-a-program-expects/03-execution-contexts/3.7-process-lifetime.md).
The blocks in those sections were run as printed.

| Item | Observation |
| --- | --- |
| Device | LG G8, LM-G820N, LineageOS 21 (Android 14, API 34, AP2A.240905.003), `userdebug` build, kernel `4.14.355-openela-perf+` |
| Caller | ADB shell, UID 2000, `u:r:shell:s0`, `Seccomp: 0` |
| Comparison | The same blocks in `sh` on Debian 13, WSL |

## Other answers

| Name | Listed as | Result of reading |
| --- | --- | --- |
| `/proc/version` | Regular file, size 0 | 298 bytes |
| `/dev/null` | Character device 1, 3 | 0 bytes |
| `/dev/zero` | Not listed | Eight zero bytes requested and received |
| `/dev/binder` | Link to `/dev/binderfs/binder`, a character device | Not read |

On Debian `/proc/version` also had size 0 and gave 167 bytes. There was no
`/dev/binder`.

## Child processes

A child started with the working directory and the exported variable of its
parent. Its changes to them did not reach the parent. After `exec` the process
ID was unchanged. The UID, the SELinux context and the `Seccomp` value of a
child in the ADB shell were those of its parent. Debian gave the same results
for the directory, the variable and the process ID.

We did not test the inheritance of a root directory or of a system call
filter here. Those rows of the table rest on the manual pages.

## Ending a process

The waiting process ended with status 143 on both systems, and its file
remained.

In a separate run we gave one command to an ADB shell without a terminal.

```sh
adb shell -T 'sleep 77 >/dev/null 2>&1 </dev/null & echo $!'
```

The session ended as soon as the command had printed the process ID. From a
new session the process was still listed, with parent 1. We then ended it. We
did not use `nohup`, and did not test an interactive session.

We did not measure how Android chooses among processes when memory is short,
and we did not reach its limit on processes started by apps.
