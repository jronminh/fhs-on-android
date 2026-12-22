# Process credentials and file access on the Galaxy S21 FE

These observations accompany [Chapter 3](../what-a-program-expects/03-execution-contexts/README.md).
On 22 December 2026 we used the same SM-G990E running Android 15 and
the same ADB working directory as in the
[first-block experiment](first-block-s21-fe.md). SELinux was enforcing.
All mode changes below were confined to a fresh copy of the sample.

## Process snapshots

We inspected the launching shells with the
[commands in Section 3.5](../what-a-program-expects/03-execution-contexts/3.5-inspecting-processes.md).
For the application sample, we selected a running process listed by
`ps -AZ` in the `untrusted_app` domain. From a privileged shell we
checked its domain again in `/proc/PID/attr/current` before reading the
selected fields in `/proc/PID/status`.

| Process | UID | GID | SELinux domain | CapEff | Seccomp |
| --- | --- | --- | --- | --- | --- |
| ADB shell | 2000 | 2000 | `shell` | `0000000000000000` | 0 |
| Magisk shell | 0 | 0 | `magisk` | `0000003fffffffff` | 0 |
| One application process | 10047 | 10047 | `untrusted_app` | `0000000000000000` | 2 |

All four values in each UID and GID row agreed for each process.
The ADB shell's supplementary groups were 1004, 1007, 1011, 1015,
1028, 1078, 1079, 3001, 3002, 3003, 3006, 3009, 3011 and 3012.
The Magisk shell's list was empty. We did not run the reader in the app.

## Selecting the owner bits

In the Chapter 2 working directory, use the ordinary ADB shell.
The following commands assume that `android` is the Android build
of `first-block` and that the original 39-byte input is still present.

```sh
dir=$(mktemp -d credentials.XXXXXX) || exit 1
f=$dir/example.conf
cp tree/etc/example.conf "$f" || exit 1
for mode in 0400 0040 0004 0000 0400; do
    chmod "$mode" "$f" || exit 1
    stat -c '%a %u %g %d:%i' "$f"
    ./android "$f"
    echo "exit $?"
done
```

| Mode | Output | Exit |
| --- | --- | --- |
| `0400` | `39 bytes` | 0 |
| `0040` | `open: Permission denied` | 1 |
| `0004` | `open: Permission denied` | 1 |
| `0000` | `open: Permission denied` | 1 |
| `0400` | `39 bytes` | 0 |

The file owner and group remained 2000. The device and inode pair
remained `64814:72296`. The file label was `u:object_r:shell_data_file:s0`.

## Changing the caller

We repeated the comparison with the system's `wc` to use the same
installed executable in both sessions. The ordinary shell set the
copy's mode to `0000`. In each session we used the same absolute path
for `file` and ran these commands.

```sh
stat -c '%d:%i' "$file"
/system/bin/wc -c "$file"
```

Both sessions reported `64814:72296`. The ADB shell received
`Permission denied` and exit 1. The Magisk session counted 39 bytes
and exited successfully. Back in the ordinary shell we restored
`0400` with `chmod 0400 "$f"` and counted 39 bytes again.

The process snapshots describe the launching shells. We did not sample
the capabilities of `wc` during execution or vary individual capabilities.
