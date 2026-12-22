# Running Debian dash on Android

This record accompanies [Chapter 7](../building-the-tree/07-glibc-userspace/README.md).
The installation used the reporting script from
[Chapter 6](android-report.md). The new tree received only the first two
input files.

## Build and device

| Item | Observation |
| --- | --- |
| Host | Debian 13.5, x86-64, WSL |
| Packages | Debian trixie arm64, `dash` 0.5.12-12 and `libc6` 2.41-12+deb13u5 |
| Device | LG G8, LM-G820N, LineageOS 21 (Android 14, API 34), `userdebug` build, kernel `4.14.355-openela-perf+` |
| ABI property and machine | `arm64-v8a`, `aarch64` |
| Caller | ADB shell, UID 2000, `u:r:shell:s0`, SELinux enforcing |
| Process status | `CapEff: 0000000000000000`, `Seccomp: 0` |

The observations come from the device in the table. We had earlier run the
same exercises on a Samsung Galaxy S21 FE, SM-G990E, with Android 15 and
kernel `5.4.242-30976065-abG990EXXUDGYD4`. Three
installations there gave the same results as this one.

## Obtaining the packages

In an empty directory on the Debian host, prepare a local APT source
list and a separate directory for its indexes. We used the installed
Debian archive keyring. Run these commands as an ordinary user
([apt-get(8)](https://manpages.debian.org/trixie/apt/apt-get.8.en.html),
[apt-secure(8)](https://manpages.debian.org/trixie/apt/apt-secure.8.en.html)).

```sh
mkdir -p lists/partial
echo 'deb [arch=arm64 signed-by=/usr/share/keyrings/debian-archive-keyring.gpg] https://deb.debian.org/debian trixie main' > source.list
cat > apt.conf <<EOF
Dir::Etc::sourcelist "$PWD/source.list";
Dir::Etc::sourceparts "-";
Dir::State::lists "$PWD/lists";
Dir::Cache::pkgcache "";
Dir::Cache::srcpkgcache "";
APT::Architecture "arm64";
Acquire::Languages "none";
EOF
apt-get -c apt.conf update
apt-get -c apt.conf download dash:arm64 libc6:arm64
```

Check the versions in the downloaded filenames. A later trixie update
may supply different revisions. Continue with
[Section 7.2](../building-the-tree/07-glibc-userspace/7.2-runtime-files.md)
in this directory. Only the extracted files selected in Section 7.3
are transferred to the phone.

## ELF observations

| Inspection | Result |
| --- | --- |
| `dash` header | ELF64, little-endian, AArch64 |
| `dash` interpreter | `/lib/ld-linux-aarch64.so.1` |
| `dash` direct dependencies | `libc.so.6`, `ld-linux-aarch64.so.1` |
| `libc.so.6` direct dependency | `ld-linux-aarch64.so.1` |
| Packaged link under `usr/lib` | `ld-linux-aarch64.so.1 -> aarch64-linux-gnu/ld-linux-aarch64.so.1` |

We added `lib -> usr/lib` at the top of the tree. The archive was
2,129,920 bytes. On the S21 FE an attempt to stream it directly into the
device's `tar` ended early. We used `adb push` to transfer
the complete archive and extracted it from a regular file. SHA-256
checks of the three extracted files matched the host copies.

## Launch and library selection

The following checks use the names in
[Section 7.5](../building-the-tree/07-glibc-userspace/7.5-verify-tree.md).
The paths below abbreviate the new installation directory as `$G`.

| Check | Observation |
| --- | --- |
| `./usr/bin/dash -c true` from `$G` | No such file or directory, exit 126 |
| Explicit loader with `--list` | `libc.so.6` resolved to `$G/usr/lib/aarch64-linux-gnu/libc.so.6` |
| Loader named in the dependency list | `$G/lib/ld-linux-aarch64.so.1` |
| `command -v mv` inside `dash` | `/system/bin/mv` |

## Report sequence

There was no cursor before the first invocation.

| Interpreter | Reading or message | Cursor |
| --- | --- | --- |
| Debian `dash` | Hanoi 28 C | 1 |
| Android `/system/bin/sh` | Hue 30 C | 2 |
| Debian `dash` | Waiting for reading 3 | 2 |

The report heading was `Temperature report` on both readings. These
runs used an explicit loader under the shell UID. They did not require
a changed process root or a Debian package database on the phone.
