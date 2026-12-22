# Replacing a tree and calling a program by absolute name

This record accompanies Sections 9.3, 9.5 and 9.6 of
[Chapter 9](../building-the-tree/09-storage-and-persistence/README.md).
The first two use the tree built in
[Chapter 7](debian-dash.md) and the last uses the tree built in
[Chapter 8](debian-pipeline.md).

## Environment

| Item | Observation |
| --- | --- |
| Device | Samsung SM-G990E, Android 15 |
| Caller | ADB shell, UID 2000, `u:r:shell:s0`, SELinux enforcing |
| Process status | `CapEff: 0000000000000000`, `Seccomp: 0` |
| Packages | The revisions listed in the [Chapter 8 record](debian-pipeline.md#package-inventory) |

We took the shell blocks from Chapters 6 to 9 as printed and ran them in
order in fresh directories, passing the device blocks to `adb shell -T sh
-s`. Two kinds of change were needed. The packages were already on the
host, so we omitted the download commands. The names of the directories
were carried from one session to the next.

For Chapter 9 we used the trees made by
[prepare-trees.sh](../building-the-tree/prepare-trees.sh). Before starting
we compared them on the device with the trees from Chapters 6 to 8. The
lists of files, their SHA-256 digests and the targets of the links were
the same, leaving aside the archives used for the transfers.

## Replacing the installation

The old tree `G` had a cursor of 3 and three readings. The new tree `N`
had the same programs and a different heading.

| Contents of `N` besides the installed files | Output | Exit status |
| --- | --- | --- |
| None | `cannot open`, naming `etc/example.conf` | 2 |
| Configuration | `Waiting for reading 1` | 0 |
| Configuration and readings | New heading, Hanoi 28 C | not recorded |
| Configuration and all of `var` | `Waiting for reading 4` | not recorded |
| As above, with reading 4 supplied | New heading, Can Tho 31 C, cursor 4 | not recorded |
| After renaming `N` to the old name | `Waiting for reading 5` | not recorded |

Finally we moved `var` aside in the old tree and gave it a copy of the
current one. The old programs then printed `Waiting for reading 5`.

The third row is the control. With the cursor left behind, the sequence
began again at reading 1. The only file modified by a report in `G` was
`var/lib/example/cursor`.

We did not interrupt the copy or the exchange of names, and only one
instance of the program ran at a time.

## Absolute names

| Script and way of starting it | Result |
| --- | --- |
| `city-report` with `/usr/bin/grep`, read by Debian `dash` | `/usr/bin/grep: not found`, no report, status 0 |
| The same script with `grep` | Hanoi 9, Hanoi 28, Hanoi 31 |
| `which-shell` read by Debian `dash` | `KSH_VERSION` unset |
| `which-shell` started directly | `@(#)MIRBSD KSH R59 2020/10/31 Android` |

The device had no `/usr` directory. Its `/bin` was a link to
`/system/bin`.
