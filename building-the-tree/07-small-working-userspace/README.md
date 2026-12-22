# 7. Building a small working userspace

At the end of Chapter 6, Debian's `dash` used Android's `mv` to put
the cursor in place. That division of work suited our first report.
We now want to choose the programs at both ends of a pipe.

We will use three unmodified Debian executables to answer a question
about the readings. Which temperatures were recorded in Hanoi, in
ascending order? The result is short enough to check by inspection.
The interesting part is how a shell running on Android finds two
other Debian programs and connects them.

Continue with the Debian host workspace from Chapter 6 and a fresh
directory on the phone. The [device record](../../appendices/debian-pipeline.md)
includes the unsuccessful launch as well as the working pipeline.

## Contents

- [7.1 Choosing programs for a pipeline](7.1-programs.md)
- [7.2 Assembling the executables and their shared libraries](7.2-dependencies.md)
- [7.3 Finding a command and starting it](7.3-command-search.md)
- [7.4 Providing a launcher for each command](7.4-launchers.md)
- [7.5 Passing readings through a pipe](7.5-pipeline.md)

---

[Part II](../README.md) | [Book contents](../../README.md#contents)
