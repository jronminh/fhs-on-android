# 7. Bringing a glibc userspace to the phone

The report in Chapter 6 already runs on Android. Why bring another
shell to the phone?

Part of the answer lies in the history of the software we want to use.
Since its beginnings in 1993, the Debian project has brought together
programs from many authors and distributed them as a system
([A brief history of Debian](https://www.debian.org/doc/manuals/project-history/intro.en.html)).
One of those programs is the Debian Almquist Shell, a descendant of
the earlier Unix shell `ash`. Debian supplies a build for 64-bit Arm
([Debian, dash](https://packages.debian.org/trixie/dash)).

We can draw on that work in several ways. We might adapt a program's
source to Android, or we might use a binary that someone has already
built and packaged. In this chapter we take the second approach. We
choose a shell precisely because we already know what a successful
run of our script should produce.

We will bring three files from Debian, keep the Android command
environment and let the two shells take turns producing reports.
By the end of the exercise we should be able to identify which files
came from each system and how the program found them.

## Contents

- [7.1 Matching the target architecture and ABI](7.1-target-abi.md)
- [7.2 Selecting the executable, loader and shared libraries](7.2-runtime-files.md)
- [7.3 Placing libraries and preserving symbolic links](7.3-library-layout.md)
- [7.4 Supplying configuration, templates and writable directories](7.4-data-files.md)
- [7.5 Checking a minimal glibc tree on the device](7.5-verify-tree.md)

[Earlier guide](../../_draft/tree/glibc.md)

---

[Part II](../README.md) | [Book contents](../../README.md#contents)
