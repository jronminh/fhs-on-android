# 2. Android's kernel and userspace

In Chapter 1 we chose a place for each file in a small reporting system.
We now follow a request to read one of those files, `/etc/example.conf`,
from the program to the Linux kernel. We then work back to the point at
which the program starts and examine the files it needs before it can
make that request on Android.

Sections 2.2 and 2.3 form a single exercise. To follow it, use a Linux
host with a C compiler and GNU Binutils. Keep the executable from the
first exercise for inspection in the second. No Android device is needed.

The optional [Galaxy S21 FE experiment](../../appendices/first-block-s21-fe.md)
uses the same source to compare two ARM64 builds on one Android device.

## Contents

- [2.1 The division of work between the kernel and userspace](2.1-kernel-and-userspace.md)
- [2.2 The Linux system call interface](2.2-system-call-interface.md)
- [2.3 Android's C library, dynamic linker and system utilities](2.3-android-libraries-and-tools.md)
- [2.4 The Android filesystem layout](2.4-android-filesystem.md)
- [2.5 Files and interfaces expected by GNU/Linux software](2.5-gnu-linux-requirements.md)

[Earlier guide](../../_draft/reference/problem.md)

---

[Part I](../README.md) | [Book contents](../../README.md#contents)
