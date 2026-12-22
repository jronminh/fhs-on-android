# Part II — Building the tree

In Part I we followed a program as it opened its configuration file.
We now take the administrator's point of view. Given an empty directory
on an Android device, what must we put in it before the program can
produce a report?

Consider three files from [the proposed installation](../what-a-program-expects/01-filesystem-hierarchy/1.5-directory-layout.md).
The administrator supplies `example.conf`. The program reads a template
to format the report and writes a cursor to record how far it has
progressed. On the first run there may be no cursor. On the second run
we expect the program to find the one it wrote. We will use these two
runs to check both the layout of the tree and the choice of its location.

We begin with a small implementation that uses the shell and commands
available on the device. For this first tree we can choose how the
program locates its files. We then consider a prebuilt executable
that expects the GNU C Library. Its choice of interpreter and libraries
gives us a starting point for deciding what to bring to the device
([Section 2.4](../what-a-program-expects/02-android-kernel-and-userspace/2.4-android-libraries-and-tools.md)).

We then let the shell start two other Debian programs and connect
them with a pipe. This small tree gives us an opportunity to see how
several programs share libraries and exchange data.

Finally, we return to the reporting program. If we replace the installed
software, which files must we keep so that the next report begins where
the last one ended?

By then we will have a tree whose every file we chose ourselves. It works
as long as programs find one another through our launchers. We close with
a program that calls another by its absolute name, which the launchers
cannot help with. [Part III](../starting-a-program/README.md) begins from
that failure and leads to a complete Debian base system.

## Before you begin

You can start here if you would rather build something first and read the
explanations as you need them. By the end of Chapter 8 you will have a
shell, `grep` and `sort` from Debian working on the phone. The exercises
need no root access.

You will need the following.

- An Android phone with a 64-bit Arm processor and USB debugging enabled.
- A computer with ADB, authorized to connect to the phone.
- For Chapters 7 to 9, a Debian system on which to unpack packages. It can
  be the same computer, and Debian under WSL will do. If you built the trees
  in Chapters 6 to 8 yourself, Chapter 9 does not use it again.

We ran the exercises on a phone with Android 14 and a Linux 4.14 kernel.
Most of them gave the same results on a second phone with Android 15. The
records in the [appendices](../README.md#appendices) describe both.

If you have not read Part I, four sections will help most.

| Section | What it explains |
| --- | --- |
| [1.2](../what-a-program-expects/01-filesystem-hierarchy/1.2-root-and-working-directories.md) | Why changing the working directory does not change `/` |
| [1.5](../what-a-program-expects/01-filesystem-hierarchy/1.5-directory-layout.md) | What belongs in `usr`, `etc` and `var` |
| [2.3](../what-a-program-expects/02-android-kernel-and-userspace/2.3-system-calls.md) | What a system call is and what a refusal looks like |
| [2.4](../what-a-program-expects/02-android-kernel-and-userspace/2.4-android-libraries-and-tools.md) | How a program names its loader and libraries |

### Starting at Chapter 9

Chapters 6 to 8 each build a tree, and Chapter 9 uses all three. The script
[prepare-trees.sh](prepare-trees.sh) creates them in the state in which
Chapter 8 leaves them. Run it on the Debian system in an empty directory,
replacing `/path/to` with the location of your copy. It downloads the
packages from Debian and changes nothing outside that directory.

```sh
sh /path/to/prepare-trees.sh
```

In an ADB shell, create a directory for the trees.

```sh
B=$(mktemp -d /data/local/tmp/trees.XXXXXX) || exit 1
printf '%s\n' "$B"
```

In a host terminal, replace `DIRECTORY` with the printed path.

```sh
adb push trees.tar DIRECTORY/trees.tar
```

Return to the ADB shell, extract the archive and give the trees the names
used in the text.

```sh
(cd "$B" && tar -xf trees.tar)
T=$B/report
G=$B/glibc
S=$B/small
```

Make a note of the path in `B`. These names last only as long as the shell.
In a new one, assign `B` that path and repeat the last three lines.

Continue with [Section 9.1](09-storage-and-persistence/9.1-storage-locations.md).

## Contents

### [6. A tree made from Android's own tools](06-android-tools/README.md)

- [6.1 Files required by the reporting program](06-android-tools/6.1-program-inventory.md)
- [6.2 Inspecting the Android shell and available commands](06-android-tools/6.2-android-commands.md)
- [6.3 Laying out commands, configuration and state](06-android-tools/6.3-directory-layout.md)
- [6.4 Locating the tree from an entry script](06-android-tools/6.4-entry-script.md)
- [6.5 Running the report twice and checking the cursor](06-android-tools/6.5-second-run.md)

### [7. Bringing a glibc userspace to the phone](07-glibc-userspace/README.md)

- [7.1 Matching the target architecture and ABI](07-glibc-userspace/7.1-target-abi.md)
- [7.2 Selecting the executable, loader and shared libraries](07-glibc-userspace/7.2-runtime-files.md)
- [7.3 Placing libraries and preserving symbolic links](07-glibc-userspace/7.3-library-layout.md)
- [7.4 Supplying configuration, templates and writable directories](07-glibc-userspace/7.4-data-files.md)
- [7.5 Checking a minimal glibc tree on the device](07-glibc-userspace/7.5-verify-tree.md)

### [8. Building a small working userspace](08-small-working-userspace/README.md)

- [8.1 Choosing programs for a pipeline](08-small-working-userspace/8.1-programs.md)
- [8.2 Assembling the executables and their shared libraries](08-small-working-userspace/8.2-dependencies.md)
- [8.3 Finding a command and starting it](08-small-working-userspace/8.3-command-search.md)
- [8.4 Providing a launcher for each command](08-small-working-userspace/8.4-launchers.md)
- [8.5 Passing readings through a pipe](08-small-working-userspace/8.5-pipeline.md)

### [9. Storage locations and persistence across updates](09-storage-and-persistence/README.md)

- [9.1 Places where the ADB shell can keep a tree](09-storage-and-persistence/9.1-storage-locations.md)
- [9.2 Running programs and keeping file metadata](09-storage-and-persistence/9.2-execution.md)
- [9.3 Separating installed files from configuration and state](09-storage-and-persistence/9.3-persistent-state.md)
- [9.4 What survives a reboot or a system update](09-storage-and-persistence/9.4-updates.md)
- [9.5 Rebuilding the tree and resuming a report](09-storage-and-persistence/9.5-recovery.md)
- [9.6 A program that calls another by its absolute name](09-storage-and-persistence/9.6-absolute-names.md)

---

[Part I](../what-a-program-expects/README.md) | [Book contents](../README.md#contents)
