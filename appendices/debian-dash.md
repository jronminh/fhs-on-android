# Running Debian dash on the Galaxy S21 FE

This record accompanies [Chapter 6](../building-the-tree/06-glibc-userspace/README.md).
The three installations used the same reporting script from
[Chapter 5](android-report.md). We left the original cursor at 4 and
gave each new tree only the first two input files.

## Build and device

| Item | Observation |
| --- | --- |
| Host | Debian 13.5, x86-64, WSL |
| Packages | Debian trixie arm64, `dash` 0.5.12-12 and `libc6` 2.41-12+deb13u5 |
| Device | Galaxy S21 FE, SM-G990E, Android 15, kernel 5.4.242-30976065-abG990EXXUDGYD4 |
| ABI property and machine | `arm64-v8a`, `aarch64` |
| Caller | ADB shell, UID 2000, `u:r:shell:s0`, SELinux enforcing |
| Process status | `CapEff: 0000000000000000`, `Seccomp: 0` |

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
[Section 6.2](../building-the-tree/06-glibc-userspace/6.2-runtime-files.md)
in this directory. Only the extracted files selected in Section 6.3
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
2,129,920 bytes. In the first transfer attempt, streaming directly
into the device's `tar` ended early. We used `adb push` to transfer
the complete archive and extracted it from a regular file. SHA-256
checks of the three extracted files matched the host copies. We
repeated the file-based transfer into two fresh directories.

## Launch and library selection

The following checks use the names in
[Section 6.5](../building-the-tree/06-glibc-userspace/6.5-verify-tree.md).
The paths below abbreviate the new installation directory as `$G`.

| Check | Observation |
| --- | --- |
| `./usr/bin/dash -c true` from `$G` | No such file or directory, exit 126 |
| Explicit loader with `--list` | `libc.so.6` resolved to `$G/usr/lib/aarch64-linux-gnu/libc.so.6` |
| Loader named in the dependency list | `$G/lib/ld-linux-aarch64.so.1` |
| `command -v mv` inside `dash` | `/system/bin/mv` |

## Report sequence

We compared the copied script with the original using `cmp` and
checked that there was no cursor before the first invocation. All three
installations gave the same results.

| Interpreter | Reading or message | Cursor |
| --- | --- | --- |
| Debian `dash` | Hanoi 28 C | 1 |
| Android `/system/bin/sh` | Hue 30 C | 2 |
| Debian `dash` | Waiting for reading 3 | 2 |

The report heading was `Temperature report` on both readings. These
runs used an explicit loader under the shell UID. They did not require
a changed process root or a Debian package database on the phone.
