# 5. The C library and the execution environment

The first four chapters considered where a program looks for its files,
how it asks the kernel for service, whose credentials it carries and
which requests the host permits. There is one component that takes part
in all four. Most of the programs we have run make their system calls
through a C library, and that library makes others of its own.

Android and a typical GNU/Linux distribution supply different C
libraries. We begin with the work a C library does and follow a call
from our own source into the library. We then look at glibc and Bionic
in turn and ask what it means for a program to be compatible with
either. Finally we run the smallest possible C program under both libraries, first
from the ADB shell and then from an app. The last section looks back over
Part I and asks where on its path a request could be changed.

The [startup experiment](../../appendices/libc-startup.md) contains the
programs, the build procedure and the results.

## Contents

- [5.1 The work of a C library](5.1-role-of-libc.md)
- [5.2 From a function call to a library](5.2-from-call-to-library.md)
- [5.3 The GNU C Library and the software built on it](5.3-glibc.md)
- [5.4 Bionic, Android's C library](5.4-bionic.md)
- [5.5 Source compatibility and binary compatibility](5.5-source-and-binary-compatibility.md)
- [5.6 System calls made before main](5.6-calls-before-main.md)
- [5.7 Choosing a C library for a program](5.7-choosing-a-library.md)
- [5.8 Where a request can be changed](5.8-where-to-intervene.md)

[Earlier guide](../../_draft/reference/syscalls.md)

---

[Part I](../README.md) | [Book contents](../../README.md#contents)
