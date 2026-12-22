# 4. What the kernel and Android policy allow

In Chapter 3 we examined the process that opens `example.conf`. We
now follow the system call it makes. Each section asks one question
about the call. A refusal at any of them ends the request, and different
refusals can look alike to the program. The last section deals with
telling them apart.

| Section | Question |
| --- | --- |
| 4.1 | Does the running kernel provide this call? |
| 4.2 | Does a filter let this process issue it? |
| 4.3 | Do the caller's credentials permit the operation? |
| 4.4 | Does the SELinux policy permit it? |

We begin with the kernel because a call that does not exist is the
simplest case. When a filter is present, the kernel consults it before
looking for the call. The last two questions arise only for a call that
the filter has let through, and only when it concerns an object such as a
file or needs a privilege.

We use two ways of opening the same file to show how the answers
affect the result. The [comparison runs](../../appendices/compare-open.md)
include the C source and observations from an Android device and a
Linux host. The last section brings the first four chapters
together in a procedure for investigating a failed operation.

## Contents

- [4.1 Kernel versions, configuration and available system calls](4.1-kernel-features.md)
- [4.2 System call filtering with seccomp](4.2-seccomp.md)
- [4.3 File permissions and capability checks](4.3-permissions-and-capabilities.md)
- [4.4 SELinux domains, file labels and access rules](4.4-selinux.md)
- [4.5 Diagnosing a failed operation](4.5-diagnosing-failures.md)

[Earlier guide](../../_draft/reference/syscalls.md)

---

[Part I](../README.md) | [Book contents](../../README.md#contents)
