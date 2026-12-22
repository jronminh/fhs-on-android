# 5. The C library and the execution environment

The first four chapters considered where a program looks for its files,
how it asks the kernel for service, whose credentials it carries and
which requests the host permits. There is one component that takes part
in all four. Most of the programs we have run call the kernel through a
C library, and that library makes requests of its own.

Android and a typical GNU/Linux distribution supply different C
libraries. In this chapter we examine what a C library does, why the two
differ and what follows for a program built against one of them. We
then run the smallest possible C program under both libraries, first
from the ADB shell and then from an app.

The [startup experiment](../../appendices/libc-startup.md) contains the
programs, the build procedure and the results.

## Contents

- [5.1 The work of a C library](5.1-role-of-libc.md)
- [5.2 The GNU C Library and the software built on it](5.2-glibc.md)
- [5.3 Bionic, Android's C library](5.3-bionic.md)
- [5.4 Source compatibility and binary compatibility](5.4-source-and-binary-compatibility.md)
- [5.5 System calls made before main](5.5-calls-before-main.md)
- [5.6 Choosing a C library for a program](5.6-choosing-a-library.md)

[Earlier guide](../../_draft/reference/syscalls.md)

---

[Part I](../README.md) | [Book contents](../../README.md#contents)
