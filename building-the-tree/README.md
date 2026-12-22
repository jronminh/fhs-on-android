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
([Section 2.3](../what-a-program-expects/02-android-kernel-and-userspace/2.3-android-libraries-and-tools.md)).

We then let the shell start two other Debian programs and connect
them with a pipe. This small tree gives us an opportunity to see how
several programs share libraries and exchange data.

The next step is to prepare a Debian base system and use its package
manager to install another program. Finally, we return to the reporting
program. If we replace the installed software, which files must we keep
so that the next report begins where the last one ended?

## Contents

### [5. A tree made from Android's own tools](05-android-tools/README.md)

- [5.1 Files required by the reporting program](05-android-tools/5.1-program-inventory.md)
- [5.2 Inspecting the Android shell and available commands](05-android-tools/5.2-android-commands.md)
- [5.3 Laying out commands, configuration and state](05-android-tools/5.3-directory-layout.md)
- [5.4 Locating the tree from an entry script](05-android-tools/5.4-entry-script.md)
- [5.5 Running the report twice and checking the cursor](05-android-tools/5.5-second-run.md)

### [6. Bringing a glibc userspace to the phone](06-glibc-userspace/README.md)

- [6.1 Matching the target architecture and ABI](06-glibc-userspace/6.1-target-abi.md)
- [6.2 Selecting the executable, loader and shared libraries](06-glibc-userspace/6.2-runtime-files.md)
- [6.3 Placing libraries and preserving symbolic links](06-glibc-userspace/6.3-library-layout.md)
- [6.4 Supplying configuration, templates and writable directories](06-glibc-userspace/6.4-data-files.md)
- [6.5 Checking a minimal glibc tree on the device](06-glibc-userspace/6.5-verify-tree.md)

### [7. Building a small working userspace](07-small-working-userspace/README.md)

- [7.1 Choosing programs for a pipeline](07-small-working-userspace/7.1-programs.md)
- [7.2 Assembling the executables and their shared libraries](07-small-working-userspace/7.2-dependencies.md)
- [7.3 Finding a command and starting it](07-small-working-userspace/7.3-command-search.md)
- [7.4 Providing a launcher for each command](07-small-working-userspace/7.4-launchers.md)
- [7.5 Passing readings through a pipe](07-small-working-userspace/7.5-pipeline.md)

### [8. Installing a Debian base system](08-debian-base-system/README.md)

- [8.1 Choosing a Debian release, architecture and base packages](08-debian-base-system/8.1-base-packages.md)
- [8.2 Preparing the first stage with debootstrap](08-debian-base-system/8.2-first-stage.md)
- [8.3 Transferring the tree and preserving file metadata](08-debian-base-system/8.3-transfer.md)
- [8.4 Completing package configuration on the device](08-debian-base-system/8.4-second-stage.md)
- [8.5 Installing and testing an additional package with APT](08-debian-base-system/8.5-package-test.md)

### [9. Storage locations and persistence across updates](09-storage-and-persistence/README.md)

- [9.1 Storage available to apps, the ADB shell and root](09-storage-and-persistence/9.1-storage-locations.md)
- [9.2 Ownership, access and execution at the chosen location](09-storage-and-persistence/9.2-ownership.md)
- [9.3 Separating installed files from configuration and state](09-storage-and-persistence/9.3-persistent-state.md)
- [9.4 What survives a reboot, an app update or a system update](09-storage-and-persistence/9.4-updates.md)
- [9.5 Rebuilding the tree and resuming a report](09-storage-and-persistence/9.5-recovery.md)

---

[Part I](../what-a-program-expects/README.md) | [Book contents](../README.md#contents)
