# 12. Changing paths in a package

The script at the end of Part II failed because it called `/usr/bin/grep`
by its absolute name. We can edit the name. This chapter does so
systematically, first in scripts and executables and then in a whole
package.

## How far to read

Sections 12.1 to 12.3 are enough for a script or a single executable. Go on to
Sections 12.4 and 12.5 if a name remains that you cannot reach, or if you have
a whole package to change.

## Contents

- [12.1 Finding the absolute names in a package](12.1-finding-names.md)
- [12.2 Changing interpreters and commands in scripts](12.2-scripts.md)
- [12.3 Changing the interpreter and library path of an executable](12.3-elf-files.md)
- [12.4 Names compiled into a program or its C library](12.4-compiled-names.md)
- [12.5 Repacking a package and moving the tree](12.5-repacking.md)

Earlier guide: [Patching a package](../../_draft/methods/patch-package.md), [building a C library](../../_draft/methods/own-libc.md), [replacing files in the C library](../../_draft/methods/patched-libc.md)

---

[Part III](../README.md) | [Book contents](../../README.md#contents)
