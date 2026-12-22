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

## Why Debian?

Debian is one choice among several. We chose it for two reasons.

**It is stable.** Debian publishes a *stable* release and recommends it for
production use ([Debian Releases](https://www.debian.org/releases/)). The
versions of its packages are older than those in Debian's development
branches and have been tested for longer
([Debian FAQ, §3.1.2](https://www.debian.org/doc/manuals/debian-faq/choosing.en.html)).
For a book this matters more than having the newest software. We are
placing programs in an environment they were not built for. When one of
them fails, we want to look first at that environment and at our own work.

**It follows the FHS closely.** Debian Policy requires packages to place
their files according to version 3.0 of the standard and lists the
exceptions
([Debian Policy, §9.1.1](https://www.debian.org/doc/debian-policy/ch-opersys.html#file-system-structure)).
The layout we studied in
[Chapter 1](../../what-a-program-expects/01-filesystem-hierarchy/README.md)
is therefore a good guide to what we will find in a package. Where Debian
departs from it, the reason is usually written down. We will meet one of
the exceptions in this chapter. Libraries may be placed in a directory
named after the architecture, which is why the C library is in
`usr/lib/aarch64-linux-gnu`.

There are practical advantages as well. Debian already builds its packages
for the phone's processor
([Section 5.3](../../what-a-program-expects/05-c-library/5.3-glibc.md#how-much-software-names-it)).
The command `dpkg-deb -x` extracts the files from a package without
installing it
([dpkg-deb(1)](https://manpages.debian.org/trixie/dpkg/dpkg-deb.1.en.html)),
so we can take three files and leave the rest. The same archive can later
supply a complete base system, as we will see in
[Chapter 16](../../starting-a-program/16-debian-base-system/README.md).

Other distributions built on glibc, such as Ubuntu, present a program with
much the same requirements. The method should carry over, but check the
names of the packages and the locations of the loader and libraries.
We have not repeated the exercises with any of them.
Alpine Linux is a different case. It uses the C library musl
([About Alpine Linux](https://www.alpinelinux.org/about/)), so its programs
name a different loader and library from those we examine here.

## Contents

- [7.1 Matching the target architecture and ABI](7.1-target-abi.md)
- [7.2 Selecting the executable, loader and shared libraries](7.2-runtime-files.md)
- [7.3 Placing libraries and preserving symbolic links](7.3-library-layout.md)
- [7.4 Supplying configuration, templates and writable directories](7.4-data-files.md)
- [7.5 Checking a minimal glibc tree on the device](7.5-verify-tree.md)

[Earlier guide](../../_draft/tree/glibc.md)

---

[Part II](../README.md) | [Book contents](../../README.md#contents)
