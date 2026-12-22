# 4. What the kernel and Android policy allow

In Chapter 3 we examined the process that opens `example.conf`. We
now follow the request itself. Can the running kernel perform the
operation? Can this caller reach the file? Which restrictions apply
to the request?

We use two ways of opening the same file to show how the answers
affect the result. The [comparison runs](../../appendices/compare-open.md)
include the C source and observations from an Android device and a
Linux host. The last section brings the four chapters of Part I
together in a procedure for investigating a failed operation.

## Contents

- [4.1 Kernel versions, configuration and available system calls](4.1-kernel-features.md)
- [4.2 File permissions and capability checks](4.2-permissions-and-capabilities.md)
- [4.3 SELinux domains, file labels and access rules](4.3-selinux.md)
- [4.4 System call filtering with seccomp](4.4-seccomp.md)
- [4.5 Diagnosing a failed operation](4.5-diagnosing-failures.md)

[Earlier guide](../../_draft/reference/syscalls.md)

---

[Part I](../README.md) | [Book contents](../../README.md#contents)
