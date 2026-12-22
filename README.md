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
tree on Android. It is intended for readers who are familiar with the
Linux command line and wish to understand what it takes to run software
from a GNU/Linux system on an Android device.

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

Part I contains the first four chapters. Part II follows a reporting
program through Chapters 5 to 7 and outlines Chapters 8 and 9.
Links in later parts open material from the earlier guide. The
[draft log](TODO.md) tracks the rewrite.

### [Part I — What a program expects](what-a-program-expects/README.md)

1. [The filesystem hierarchy and the meaning of `/`](what-a-program-expects/01-filesystem-hierarchy/README.md)
2. [Android's kernel and userspace](what-a-program-expects/02-android-kernel-and-userspace/README.md)
3. [Execution contexts for apps, the ADB shell and root](what-a-program-expects/03-execution-contexts/README.md)
4. [What the kernel and Android policy allow](what-a-program-expects/04-kernel-and-android-policy/README.md)

### [Part II — Building the tree](building-the-tree/README.md)

5. [A tree made from Android's own tools](building-the-tree/05-android-tools/README.md)
6. [Bringing a glibc userspace to the phone](building-the-tree/06-glibc-userspace/README.md)
7. [Building a small working userspace](building-the-tree/07-small-working-userspace/README.md)
8. [Installing a Debian base system](building-the-tree/08-debian-base-system/README.md)
9. [Storage locations and persistence across updates](building-the-tree/09-storage-and-persistence/README.md)

### Part III — Starting a program

10. [Rebuilding for Android](_draft/methods/rebuild.md) and shipping native code in an APK
11. [The loader, libraries and the first instruction](_draft/methods/loader.md)
12. [Changing paths in a package](_draft/methods/patch-package.md)
13. [Intercepting library calls](_draft/recipes/preload-shim.md) and [tracing system calls](_draft/methods/tracer.md)
14. [Changing the root with chroot](_draft/methods/chroot.md), mount namespaces and virtual machines

### Part IV — Integration with Android

15. [Users, groups and file ownership](_draft/methods/identity.md)
16. [Mounts and shared storage](_draft/tree/root.md)
17. [Devices, hardware and Android services](_draft/reference/devices.md)
18. Networking and [communication between processes](_draft/recipes/memfd-shared-segment.md)
19. [Detached processes](_draft/methods/shell-uid-daemon.md), [supervisors](_draft/recipes/supervisor.md) and Android restarts

### Part V — Choosing a design

20. Extensibility and software installation after deployment
21. [The isolation scale](_draft/README.md#the-isolation-scale) and what each boundary separates
22. [Measuring startup and running costs](_draft/reference/measure.md)
23. [Comparing methods](_draft/methods/README.md) across build, deployment, execution and maintenance

### Part VI — Systems in practice

24. A native Android app built with the NDK
25. Bionic Linux and Brew Me
26. [deb-native](_draft/derivatives.md) and a Debian tree without root
27. DCAU and a Debian chroot that shares Android resources

## Appendices

- Part I experiments on the Galaxy S21 FE — [two builds](appendices/first-block-s21-fe.md),
  [process credentials](appendices/credentials-s21-fe.md) and
  [file open requests](appendices/compare-open.md)
- Part II experiments — [a reporting tree in the Android shell](appendices/android-report.md),
  [a Debian shell on Android](appendices/debian-dash.md) and
  [a three-command pipeline](appendices/debian-pipeline.md)

- [Recipes](_draft/recipes/README.md) and [annotated examples](_draft/reference/examples.md)
- [Failure catalogue](_draft/reference/limits.md)
- [Device records](_draft/reference/evidence.md) and [measurement methods](_draft/reference/measure.md)
- [Prior work](_draft/reference/prior-art.md) and [projects built on this guide](_draft/derivatives.md)

Throughout the book, **[m]** marks a measurement on a particular device,
**[s]** a claim traced to source code or a specification, and **[u]** a
question that still needs verification.
