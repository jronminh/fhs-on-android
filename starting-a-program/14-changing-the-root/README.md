# 14. Changing the root with chroot, mount namespaces and virtual machines

Chapter 1 explained that every absolute name begins at the root directory of
the process. If we change that directory, `/usr/bin/grep` can lead into our
tree without any change to the program. This chapter makes the change and
examines what else has to be supplied. Some of its exercises need root.

## How far to read

Sections 14.1 to 14.3 are enough to run a program in the tree with a root
shell. Section 14.3 includes removing the mounts again. Read it to the end
before you mount anything. Sections 14.4 to 14.6 refine or replace this
arrangement and can be left for a second reading.

## Contents

- [14.1 What changing the root directory changes](14.1-process-root.md)
- [14.2 Entering the small tree with chroot](14.2-chroot.md)
- [14.3 Supplying /proc, /sys and /dev](14.3-proc-sys-dev.md)
- [14.4 Keeping mounts in a separate namespace](14.4-mount-namespaces.md)
- [14.5 Changing the root without a root shell](14.5-user-namespaces.md)
- [14.6 Running a separate kernel](14.6-virtual-machines.md)

Earlier guide: [Changing the root](../../_draft/methods/chroot.md), [a small chroot](../../_draft/recipes/chroot-busybox.md), [a glibc chroot](../../_draft/recipes/chroot-glibc.md)

---

[Part III](../README.md) | [Book contents](../../README.md#contents)
