# 10. Rebuilding for Android and shipping native code in an APK

If we have the source of a program, we can build it for the system on which
it will run. That leaves two choices. One is the C library, Android's own or
the glibc in our tree. The other is the execution context, the ADB shell or
an app. The first is ours to make. The second usually follows from what the
program is for, and it can limit the first.

Neither choice changes the absolute names in the source. We therefore treat
them separately, for every combination of the two.

## How far to read

Sections 10.1 to 10.4 are enough for a program that stays in the ADB shell.
Sections 10.5 to 10.7 are for one that has to run in an app, and need the
Android SDK tools as well.

## Contents

- [10.1 Choosing a C library and a place to run](10.1-two-choices.md)
- [10.2 Building with Bionic](10.2-bionic-build.md)
- [10.3 Building with the glibc in the tree](10.3-glibc-build.md)
- [10.4 Telling the program where its files and commands are](10.4-file-locations.md)
- [10.5 Where an app may start a program](10.5-app-execution.md)
- [10.6 Packaging the program in an APK](10.6-apk.md)
- [10.7 What survives an app update or removal](10.7-app-updates.md)

Earlier guide: [Rebuilding a program](../../_draft/methods/rebuild.md), [execution contexts](../../_draft/reference/domains.md)

---

[Part III](../README.md) | [Book contents](../../README.md#contents)
