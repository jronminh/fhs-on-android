# 11. The loader, libraries and the first instruction

In Part II we started each Debian program by naming its loader. This
chapter looks at what the loader does and how far that arrangement can be
taken. We work with programs exactly as Debian built them.

## How far to read

Sections 11.1 to 11.4 cover what an ordinary Debian program needs. The end of
Section 11.5 and all of Section 11.6 deal with unusual programs and callers,
and can be left for a second reading.

## Contents

- [11.1 From execve to the first instruction](11.1-from-execve.md)
- [11.2 How the loader finds libraries](11.2-library-search.md)
- [11.3 A launcher that reads the interpreter from the program](11.3-general-launcher.md)
- [11.4 Programs that start other programs](11.4-child-programs.md)
- [11.5 Programs without a loader](11.5-static-programs.md)
- [11.6 Starting a program when execve is refused](11.6-refused-execve.md)

Earlier guide: [The loader](../../_draft/methods/loader.md), [static binaries](../../_draft/methods/static-binary.md), [userland exec](../../_draft/methods/exec.md)

---

[Part III](../README.md) | [Book contents](../../README.md#contents)
