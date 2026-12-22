# FHS on Android

*Building, adapting and running a Linux userspace on Android*

## Preface

The [Filesystem Hierarchy Standard (FHS)](_draft/tree/README.md) describes
the purpose and contents of the principal directories on a Unix-like
system. These conventions help software authors and system administrators
agree on where to install programs, where to keep configuration files and
where to store data that changes as the system runs. [s]

Android uses the Linux kernel, but its C library, system utilities and
directory layout differ from those of a typical GNU/Linux distribution.
A program built for such a distribution may look for a library or a
configuration file at a path that does not exist on Android. [s]

The aim of this book is to explain how to build and use an FHS directory
tree on Android. It is written for the hobbyist who enjoys finding out how
a Linux system works. If you could follow
[Linux From Scratch](https://www.linuxfromscratch.org/lfs/), whether or
not you have built it, you have the background you need. You should be
comfortable in a shell and have installed software on a Linux system.

There are a few short programs in C, because C is where a program's
requests to the kernel can be seen most plainly. You do not have to know
the language beforehand. We print the code, point to the lines worth a
closer look and suggest something to change. We introduce system calls, the
dynamic linker and Android's security mechanisms as we need them. For
Part I a Linux computer with a compiler is enough. The experiments on an
Android phone are recorded in the appendices, and repeating them is
optional. From Part II onwards the exercises use a phone and ADB.

We begin by examining the facilities available to a program on Android.
We then describe two ways to populate the tree. The first uses tools
and libraries supplied by Android. The second uses a GNU/Linux userspace
built around the GNU C Library (glibc).

Once the tree is in place, we examine how a program finds its loader,
libraries and data files. We consider when it is practical to adapt an
individual program to Android and when it is useful to provide a common
environment for a collection of packages.

The remaining chapters cover access to Android services and hardware,
the lifetime of processes and the costs of building and maintaining
each environment. The book concludes with a study of these choices in
several working systems.

## Contents

Part I contains the first five chapters. Part II follows a reporting
program through Chapters 6 to 9. Part III has Chapter 10,
half of Chapter 11 and an outline of the rest.
Links in later parts open material from the earlier guide. The
[draft log](TODO.md) tracks the rewrite.

### [Part I — What a program expects](what-a-program-expects/README.md)

1. [The filesystem hierarchy and the meaning of `/`](what-a-program-expects/01-filesystem-hierarchy/README.md)
2. [Android's kernel and userspace](what-a-program-expects/02-android-kernel-and-userspace/README.md)
3. [Execution contexts for apps, the ADB shell and root](what-a-program-expects/03-execution-contexts/README.md)
4. [What the kernel and Android policy allow](what-a-program-expects/04-kernel-and-android-policy/README.md)
5. [The C library and the execution environment](what-a-program-expects/05-c-library/README.md)

### [Part II — Building the tree](building-the-tree/README.md)

6. [A tree made from Android's own tools](building-the-tree/06-android-tools/README.md)
7. [Bringing a glibc userspace to the phone](building-the-tree/07-glibc-userspace/README.md)
8. [Building a small working userspace](building-the-tree/08-small-working-userspace/README.md)
9. [Storage locations and persistence across updates](building-the-tree/09-storage-and-persistence/README.md)

### [Part III — Starting a program](starting-a-program/README.md)

10. [Rebuilding for Android and shipping native code in an APK](starting-a-program/10-rebuilding-for-android/README.md)
11. [The glibc loader](starting-a-program/11-glibc-loader/README.md)
12. [Changing paths in a package](starting-a-program/12-changing-paths/README.md)
13. [Intercepting library calls and tracing system calls](starting-a-program/13-interception-and-tracing/README.md)
14. [Changing the root with chroot, mount namespaces and virtual machines](starting-a-program/14-changing-the-root/README.md)
15. [Users, groups and file ownership](starting-a-program/15-users-and-ownership/README.md)
16. [Installing a Debian base system](starting-a-program/16-debian-base-system/README.md)

### Part IV — Integration with Android

17. [Mounts and shared storage](_draft/tree/root.md)
18. [Devices, hardware and Android services](_draft/reference/devices.md)
19. Networking and [communication between processes](_draft/recipes/memfd-shared-segment.md)
20. [Detached processes](_draft/methods/shell-uid-daemon.md), [supervisors](_draft/recipes/supervisor.md) and Android restarts

### Part V — Choosing a design

21. Extensibility and software installation after deployment
22. [The isolation scale](_draft/README.md#the-isolation-scale) and what each boundary separates
23. [Measuring startup and running costs](_draft/reference/measure.md)
24. [Comparing methods](_draft/methods/README.md) across build, deployment, execution and maintenance

### Part VI — Systems in practice

25. A native Android app built with the NDK
26. Bionic Linux and Brew Me
27. [deb-native](_draft/derivatives.md) and a Debian tree without root
28. DCAU and a Debian chroot that shares Android resources

## Appendices

- Part I experiments — [two builds](appendices/first-block.md),
  [process credentials](appendices/credentials.md),
  [file open requests](appendices/compare-open.md),
  [other answers and process lifetimes](appendices/processes.md) and
  [startup with two C libraries](appendices/libc-startup.md)
- Part II experiments — [a reporting tree in the Android shell](appendices/android-report.md),
  [a Debian shell on Android](appendices/debian-dash.md),
  [a three-command pipeline](appendices/debian-pipeline.md),
  [two places for a tree](appendices/storage-places.md) and
  [replacing a tree](appendices/rebuild-tree.md)
- Part III experiments — [rebuilding small programs](appendices/rebuild.md) and
  [the glibc loader](appendices/glibc-loader.md)

- [Recipes](_draft/recipes/README.md) and [annotated examples](_draft/reference/examples.md)
- [Failure catalogue](_draft/reference/limits.md)
- [Device records](_draft/reference/evidence.md) and [measurement methods](_draft/reference/measure.md)
- [Prior work](_draft/reference/prior-art.md) and [projects built on this guide](_draft/derivatives.md)

Throughout the book, **[m]** marks a measurement on a particular device,
**[s]** a claim traced to source code or a specification, and **[u]** a
question that still needs verification.

## Licence

The text of this book is available under
[CC BY 4.0](LICENSE). You may share and adapt it if you give credit. The code,
which includes the commands and programs printed in the text and the source files
in [`appendices/`](appendices/) and [`building-the-tree/`](building-the-tree/),
is available under the [MIT licence](LICENSE-MIT).
