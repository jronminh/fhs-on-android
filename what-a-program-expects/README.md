# Part I — What a program expects

Before building a directory tree, we need to know how a program will
find and use the files we place in it. Consider a configuration file.

Suppose a program reads its settings from `/etc/example.conf`. The
Filesystem Hierarchy Standard assigns `/etc` to configuration specific
to the host ([FHS 3.0, §3.7](https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch03s07.html)).

Now suppose we prepare a directory called `tree` and place the file in
`tree/etc/example.conf`. Would changing the working directory to `tree`
be sufficient? The leading slash in `/etc/example.conf` tells Linux to
begin the search at the root directory of the calling process, regardless
of its working directory
([path_resolution(7), step 1](https://man7.org/linux/man-pages/man7/path_resolution.7.html)).

Once the program can locate the file, we must also consider whether it
has permission to read it. On Android, SELinux policy applies even to processes
running as root ([SELinux in Android](https://source.android.com/docs/security/features/selinux)).

Both questions come down to a request that the program makes to the
kernel, known as a *system call*. The program asks for a file by name,
and the kernel supplies it or refuses. Part I follows that request.

| Chapter | Question |
| --- | --- |
| 1 | What does the name of a file refer to? |
| 2 | How does a program ask the kernel for it? |
| 3 | Who is asking? |
| 4 | What can cause the request to be refused? |
| 5 | Who makes the requests that the program's author did not write? |

The answer to the last question is the C library, which stands between
most programs and the kernel and brings requirements of its own. We will
use these distinctions in Part II when we choose the contents and
location of a tree.

## Contents

### [1. The filesystem hierarchy and the meaning of `/`](01-filesystem-hierarchy/README.md)

- [1.1 Files, directories and the Unix filesystem hierarchy](01-filesystem-hierarchy/1.1-unix-filesystem.md)
- [1.2 The root directory and the working directory](01-filesystem-hierarchy/1.2-root-and-working-directories.md)
- [1.3 Absolute and relative pathnames, symbolic links and mount points](01-filesystem-hierarchy/1.3-pathnames-and-mounts.md)
- [1.4 The purpose and scope of the Filesystem Hierarchy Standard](01-filesystem-hierarchy/1.4-fhs-scope.md)
- [1.5 Programs, libraries, configuration and variable data in the hierarchy](01-filesystem-hierarchy/1.5-directory-layout.md)

### [2. Android's kernel and userspace](02-android-kernel-and-userspace/README.md)

- [2.1 The division of work between the kernel and userspace](02-android-kernel-and-userspace/2.1-kernel-and-userspace.md)
- [2.2 Opening and reading a file](02-android-kernel-and-userspace/2.2-reading-a-file.md)
- [2.3 System calls](02-android-kernel-and-userspace/2.3-system-calls.md)
- [2.4 Android's C library, dynamic linker and system utilities](02-android-kernel-and-userspace/2.4-android-libraries-and-tools.md)
- [2.5 The Android filesystem layout](02-android-kernel-and-userspace/2.5-android-filesystem.md)
- [2.6 Files and interfaces expected by GNU/Linux software](02-android-kernel-and-userspace/2.6-gnu-linux-requirements.md)
- [2.7 Requests that are not for files on disk](02-android-kernel-and-userspace/2.7-other-answers.md)

### [3. Execution contexts for apps, the ADB shell and root](03-execution-contexts/README.md)

- [3.1 Process credentials, user IDs and group membership](03-execution-contexts/3.1-process-credentials.md)
- [3.2 Application identities and the Android sandbox](03-execution-contexts/3.2-application-sandbox.md)
- [3.3 The ADB shell and UID 2000](03-execution-contexts/3.3-adb-shell.md)
- [3.4 UID 0 and Linux capabilities](03-execution-contexts/3.4-root-and-capabilities.md)
- [3.5 Inspecting credentials, SELinux context and seccomp status](03-execution-contexts/3.5-inspecting-processes.md)
- [3.6 When one program starts another](03-execution-contexts/3.6-child-processes.md)
- [3.7 How long a process lives](03-execution-contexts/3.7-process-lifetime.md)

### [4. What the kernel and Android policy allow](04-kernel-and-android-policy/README.md)

- [4.1 Kernel versions, configuration and available system calls](04-kernel-and-android-policy/4.1-kernel-features.md)
- [4.2 System call filtering with seccomp](04-kernel-and-android-policy/4.2-seccomp.md)
- [4.3 File permissions and capability checks](04-kernel-and-android-policy/4.3-permissions-and-capabilities.md)
- [4.4 SELinux domains, file labels and access rules](04-kernel-and-android-policy/4.4-selinux.md)
- [4.5 Diagnosing a failed operation](04-kernel-and-android-policy/4.5-diagnosing-failures.md)

### [5. The C library and the execution environment](05-c-library/README.md)

- [5.1 The work of a C library](05-c-library/5.1-role-of-libc.md)
- [5.2 From a function call to a library](05-c-library/5.2-from-call-to-library.md)
- [5.3 The GNU C Library and the software built on it](05-c-library/5.3-glibc.md)
- [5.4 Bionic, Android's C library](05-c-library/5.4-bionic.md)
- [5.5 Source compatibility and binary compatibility](05-c-library/5.5-source-and-binary-compatibility.md)
- [5.6 System calls made before main](05-c-library/5.6-calls-before-main.md)
- [5.7 Choosing a C library for a program](05-c-library/5.7-choosing-a-library.md)
- [5.8 Where a request can be changed](05-c-library/5.8-where-to-intervene.md)

---

[Book contents](../README.md#contents)
