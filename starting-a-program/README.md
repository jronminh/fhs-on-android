# Part III — Starting a program

The small tree in Part II runs programs that we selected and started in a
particular way. Most software was written without that arrangement in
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

## Contents

Chapters 10 to 15 have yet to be written. Their links open the earlier
guide.

- 10\. [Rebuilding for Android](../_draft/methods/rebuild.md) and shipping native code in an APK
- 11\. [The loader, libraries and the first instruction](../_draft/methods/loader.md)
- 12\. [Changing paths in a package](../_draft/methods/patch-package.md)
- 13\. [Intercepting library calls](../_draft/recipes/preload-shim.md) and [tracing system calls](../_draft/methods/tracer.md)
- 14\. [Changing the root with chroot](../_draft/methods/chroot.md), mount namespaces and virtual machines
- 15\. [Users, groups and file ownership](../_draft/methods/identity.md)

### [16. Installing a Debian base system](16-debian-base-system/README.md)

- [16.1 Choosing a Debian release, architecture and base packages](16-debian-base-system/16.1-base-packages.md)
- [16.2 Preparing the first stage with debootstrap](16-debian-base-system/16.2-first-stage.md)
- [16.3 Transferring the tree and preserving file metadata](16-debian-base-system/16.3-transfer.md)
- [16.4 Completing package configuration on the device](16-debian-base-system/16.4-second-stage.md)
- [16.5 Installing and testing an additional package with APT](16-debian-base-system/16.5-package-test.md)

---

[Part II](../building-the-tree/README.md) | [Book contents](../README.md#contents)
