# 2. Android's kernel and userspace

In Chapter 1 we chose a place for each file in a small reporting system.
We now follow a request to read one of those files, `/etc/example.conf`,
from the program to the Linux kernel. We then work back to the point at
which the program starts and examine the files it needs before it can
make that request on Android. The last section looks at requests that are
answered by something other than a file on disk.

Sections 2.2 to 2.4 form a single exercise. We write a program that
reads a file, watch the requests it makes to the kernel and then inspect
the executable. To follow it, use a Linux host with a C compiler, GNU
Binutils and `strace`. No Android device is needed.

The optional [device experiment](../../appendices/first-block.md)
uses the same source to compare two ARM64 builds on one phone.

## Contents

- [2.1 The division of work between the kernel and userspace](2.1-kernel-and-userspace.md)
- [2.2 Opening and reading a file](2.2-reading-a-file.md)
- [2.3 System calls](2.3-system-calls.md)
- [2.4 Android's C library, dynamic linker and system utilities](2.4-android-libraries-and-tools.md)
- [2.5 The Android filesystem layout](2.5-android-filesystem.md)
- [2.6 Files and interfaces expected by GNU/Linux software](2.6-gnu-linux-requirements.md)
- [2.7 Requests that are not for files on disk](2.7-other-answers.md)

[Earlier guide](../../_draft/reference/problem.md)

---

[Part I](../README.md) | [Book contents](../../README.md#contents)
