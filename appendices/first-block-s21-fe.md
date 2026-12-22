# Reading one block on the Galaxy S21 FE

This record accompanies [Chapter 2](../what-a-program-expects/02-android-kernel-and-userspace/README.md).
The question was whether two AArch64 builds of the same program could
read the same file from an Android shell. All device results below are
measurements from one session on 22 December 2026.

## Environment

| Observation | Result |
| --- | --- |
| Model and Android build | Samsung Galaxy S21 FE, SM-G990E, Android 15, API 35, AP3A.240905.015.A2 |
| Kernel and ABI | `5.4.242-30976065-abG990EXXUDGYD4`, `arm64-v8a` |
| ADB shell | UID 2000, `u:r:shell:s0`, SELinux enforcing |
| Process status | `Seccomp: 0`, `CapEff: 0000000000000000` |

Check the caller before comparing a second run.

```sh
id -u
id -Z
getenforce
grep -e '^Seccomp:' -e '^CapEff:' /proc/self/status
getprop ro.product.model
getprop ro.build.version.release
getprop ro.build.version.sdk
getprop ro.build.id
getprop ro.product.cpu.abi
uname -r
```

## Two builds

On Debian under WSL, use the complete
[first-block.c](../what-a-program-expects/02-android-kernel-and-userspace/2.2-system-call-interface.md#reading-one-block)
from Section 2.2. This run used NDK r27c, Debian cross GCC 14.2.0
and the matching Debian arm64 loader and libc (glibc 2.41-11).
Set `NDK` to the NDK installation directory.

```sh
cc="$NDK/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android26-clang"
"$cc" -std=c11 -Wall -Wextra -Werror first-block.c -o android
aarch64-linux-gnu-gcc -std=c11 -Wall -Wextra -Werror first-block.c -o gnu
readelf -hldW android gnu | grep -E 'File:|Machine:|interpreter|NEEDED'
cp -L /usr/aarch64-linux-gnu/lib/ld-linux-aarch64.so.1 /usr/aarch64-linux-gnu/lib/libc.so.6 .
```

| File | Machine | Interpreter | Direct dependencies |
| --- | --- | --- | --- |
| `android` | AArch64 | `/system/bin/linker64` | `libdl.so`, `libc.so` |
| `gnu` | AArch64 | `/lib/ld-linux-aarch64.so.1` | `libc.so.6` |

## Shell observations

In the ADB shell, `readlink` gave the following targets.

| Name | Target |
| --- | --- |
| `/bin` | `/system/bin` |
| `/etc` | `/system/etc` |
| `/system/bin/linker64` | `/apex/com.android.runtime/bin/linker64` |

The shell found no `/lib/ld-linux-aarch64.so.1` or `/etc/example.conf`.
As a positive control, the two names below returned the same device
and inode pair, `64814:35500`. The Android build read 56 bytes through
each name. The pair and byte count are specific to this installation.

```sh
stat -c '%d:%i %n' /etc/hosts /system/etc/hosts
```

## Launch results

Create a private directory with `mktemp -d /data/local/tmp/foa2.XXXXXX`
in the ADB shell. From the host, use `adb push` to copy the four files
(`android`, `gnu`, `ld-linux-aarch64.so.1`, `libc.so.6`) into it under
those names. In the shell, change to that directory and prepare the input.

```sh
chmod 700 android gnu ld-linux-aarch64.so.1
mkdir -p tree/etc
echo template=/usr/share/example/report.tpl > tree/etc/example.conf
```

Run each command separately. Use `echo $?` immediately afterwards
to inspect the exit status. The table abbreviates diagnostics.

| Command | Result | Exit |
| --- | --- | --- |
| `./android tree/etc/example.conf` | `39 bytes` | 0 |
| `./android /dev/null` | `0 bytes` | 0 |
| `./android tree/etc/missing.conf` | `open: No such file or directory` | 1 |
| `./gnu tree/etc/example.conf` | `/system/bin/sh: ./gnu: No such file or directory` | 126 |
| `./ld-linux-aarch64.so.1 ./gnu tree/etc/example.conf` | `libc.so.6: cannot open shared object file` | 127 |
| `./ld-linux-aarch64.so.1 --library-path . ./gnu tree/etc/example.conf` | `39 bytes` | 0 |

With `--library-path . --list ./gnu`, the loader reported
`libc.so.6 => ./libc.so.6`. No change to the executable was needed.

## Pathname results

After `cd tree`, run the commands below from the new working directory.

| Command | Result | Exit |
| --- | --- | --- |
| `../android etc/example.conf` | `39 bytes` | 0 |
| `../android /etc/example.conf` | `open: No such file or directory` | 1 |
| `../ld-linux-aarch64.so.1 --library-path .. ../gnu etc/example.conf` | `39 bytes` | 0 |
| `../ld-linux-aarch64.so.1 --library-path .. ../gnu /etc/example.conf` | `open: No such file or directory` | 1 |

These tests cover startup and one read under the shell UID. They do
not establish behavior under an app UID or the compatibility of a
complete distribution.
