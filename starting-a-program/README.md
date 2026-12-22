# Part III — Starting a program

In Part II we did start programs, but we had selected them and arranged the
tree around them. Most software was written without that arrangement in
mind. It calls other programs by absolute name, looks for its files under
`/usr` and `/etc`, and sometimes expects to change the owner of a file.

Part III examines the ways of meeting those expectations. We can rebuild
the program, choose its loader, change the paths it contains, answer its
requests on the kernel's behalf or give it a different root directory. We
then consider the user and group IDs it expects to see.

These methods differ in what they ask of the caller. Some work from the
ADB shell we used in Part II, while others need root. We also return to
the app, where a glibc program was stopped by the system call filter before
it reached `main`
([Section 5.6](../what-a-program-expects/05-c-library/5.6-calls-before-main.md)).

The last chapter brings these methods together. Installing a Debian base
system runs many programs that we did not choose, and it needs most of
what the earlier chapters provide.

## Choosing a chapter

Chapters 10 to 14 each describe a different method. You can read the one
that suits your program and leave the others. They use the same two
examples, so that the results can be compared. `first-block` reads a
configuration file
([Section 2.2](../what-a-program-expects/02-android-kernel-and-userspace/2.2-reading-a-file.md)).
`city-report` calls `grep` by its absolute name and fails in the tree from
Part II
([Section 9.6](../building-the-tree/09-storage-and-persistence/9.6-absolute-names.md)).

All of them use the tree from Part II, a computer and the ADB shell. The last
column lists what else to prepare. For chapters that are still outlines it
says what we expect.

| If you want to | Read | You also need |
| --- | --- | --- |
| Build a program from its source, or put one in an app | Chapter 10 | The Android NDK, a Debian cross compiler, and SDK tools for the app |
| Start an unmodified program with a chosen loader | Chapter 11 | A C compiler for the last two sections |
| Edit the names a package contains | Chapter 12 | A tool that edits ELF files |
| Leave the program alone and redirect its requests | Chapter 13 | A C compiler, and SDK tools for Section 13.6 |
| Give the program a root directory of its own | Chapter 14 | A root shell for most exercises |
| Satisfy a program that asks about users and owners | Chapter 15 | A root shell for some exercises |
| Install a Debian base system | Chapter 16 | Debian on the computer, and whatever the chosen way of starting it requires |

Chapters 15 and 16 are best read in order, after at least Chapter 14.

Each chapter begins with its easier sections and says how far to read for a
first use. You can return to the rest when you need it.

## Contents

Chapter 10 and Sections 11.1 to 11.4 have been drafted. The rest are outlines,
and most of them name the question they will answer.

### [10. Rebuilding for Android and shipping native code in an APK](10-rebuilding-for-android/README.md)

- [10.1 Choosing a C library and a place to run](10-rebuilding-for-android/10.1-two-choices.md)
- [10.2 Building with Bionic](10-rebuilding-for-android/10.2-bionic-build.md)
- [10.3 Building with the glibc in the tree](10-rebuilding-for-android/10.3-glibc-build.md)
- [10.4 Telling the program where its files and commands are](10-rebuilding-for-android/10.4-file-locations.md)
- [10.5 Where an app may start a program](10-rebuilding-for-android/10.5-app-execution.md)
- [10.6 Packaging the program in an APK](10-rebuilding-for-android/10.6-apk.md)
- [10.7 What survives an app update or removal](10-rebuilding-for-android/10.7-app-updates.md)

### [11. The glibc loader](11-glibc-loader/README.md)

- [11.1 From execve to the first instruction](11-glibc-loader/11.1-from-execve.md)
- [11.2 How the loader finds libraries](11-glibc-loader/11.2-library-search.md)
- [11.3 A launcher that reads the interpreter from the program](11-glibc-loader/11.3-general-launcher.md)
- [11.4 Programs that start other programs](11-glibc-loader/11.4-child-programs.md)
- [11.5 Programs without a loader](11-glibc-loader/11.5-static-programs.md)
- [11.6 Starting a program when execve is refused](11-glibc-loader/11.6-refused-execve.md)

### [12. Changing paths in a package](12-changing-paths/README.md)

- [12.1 Finding the absolute names in a package](12-changing-paths/12.1-finding-names.md)
- [12.2 Changing interpreters and commands in scripts](12-changing-paths/12.2-scripts.md)
- [12.3 Changing the interpreter and library path of an executable](12-changing-paths/12.3-elf-files.md)
- [12.4 Names compiled into a program or its C library](12-changing-paths/12.4-compiled-names.md)
- [12.5 Repacking a package and moving the tree](12-changing-paths/12.5-repacking.md)

### [13. Intercepting library calls and tracing system calls](13-interception-and-tracing/README.md)

- [13.1 Two places to answer a request](13-interception-and-tracing/13.1-two-places.md)
- [13.2 Redirecting a file with a preloaded library](13-interception-and-tracing/13.2-preloaded-library.md)
- [13.3 Requests that a preloaded library misses](13-interception-and-tracing/13.3-missed-calls.md)
- [13.4 Following a program with ptrace](13-interception-and-tracing/13.4-ptrace.md)
- [13.5 Redirecting a file from the tracer](13-interception-and-tracing/13.5-redirecting-paths.md)
- [13.6 Answering a call that the app filter rejects](13-interception-and-tracing/13.6-rejected-calls.md)
- [13.7 Avoiding a stop by changing the code in memory](13-interception-and-tracing/13.7-patching-calls.md)

### [14. Changing the root with chroot, mount namespaces and virtual machines](14-changing-the-root/README.md)

- [14.1 What changing the root directory changes](14-changing-the-root/14.1-process-root.md)
- [14.2 Entering the small tree with chroot](14-changing-the-root/14.2-chroot.md)
- [14.3 Supplying /proc, /sys and /dev](14-changing-the-root/14.3-proc-sys-dev.md)
- [14.4 Keeping mounts in a separate namespace](14-changing-the-root/14.4-mount-namespaces.md)
- [14.5 Changing the root without a root shell](14-changing-the-root/14.5-user-namespaces.md)
- [14.6 Running a separate kernel](14-changing-the-root/14.6-virtual-machines.md)

### [15. Users, groups and file ownership](15-users-and-ownership/README.md)

- [15.1 What a program can ask about its user](15-users-and-ownership/15.1-questions.md)
- [15.2 Names for numeric IDs](15-users-and-ownership/15.2-account-names.md)
- [15.3 Changing the owner of a file](15-users-and-ownership/15.3-changing-owners.md)
- [15.4 Recording owners without root](15-users-and-ownership/15.4-recorded-owners.md)
- [15.5 Programs that change their user](15-users-and-ownership/15.5-set-user-id.md)

### [16. Installing a Debian base system](16-debian-base-system/README.md)

- [16.1 Choosing a Debian release, architecture and base packages](16-debian-base-system/16.1-base-packages.md)
- [16.2 Preparing the first stage with debootstrap](16-debian-base-system/16.2-first-stage.md)
- [16.3 Transferring the tree and preserving file metadata](16-debian-base-system/16.3-transfer.md)
- [16.4 Completing package configuration on the device](16-debian-base-system/16.4-second-stage.md)
- [16.5 Installing and testing an additional package with APT](16-debian-base-system/16.5-package-test.md)

---

[Part II](../building-the-tree/README.md) | [Book contents](../README.md#contents)
