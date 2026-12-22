# 13. Intercepting library calls and tracing system calls

We can leave a program unchanged and alter the answer to its request. This
chapter tries that in two places, inside the process, where it calls the C
library, and outside it, where its system calls can be stopped. The second
place also lets us return to the app in which a glibc program ended before
`main`.

## How far to read

Sections 13.1 to 13.3 are enough if you want to redirect a few files for an
ordinary program. From Section 13.4 one process controls another at each
system call. That is the hardest material in Part III and can be left for a
second reading. The tracer is short enough to print whole, and we take it a
few lines at a time. Section 13.7 is for the curious. It makes the tracer
faster by changing machine code, and nothing later depends on it.

## Contents

- [13.1 Two places to answer a request](13.1-two-places.md)
- [13.2 Redirecting a file with a preloaded library](13.2-preloaded-library.md)
- [13.3 Requests that a preloaded library misses](13.3-missed-calls.md)
- [13.4 Following a program with ptrace](13.4-ptrace.md)
- [13.5 Redirecting a file from the tracer](13.5-redirecting-paths.md)
- [13.6 Answering a call that the app filter rejects](13.6-rejected-calls.md)
- [13.7 Avoiding a stop by changing the code in memory](13.7-patching-calls.md)

Earlier guide: [A preloaded library](../../_draft/recipes/preload-shim.md), [the tracer](../../_draft/methods/tracer.md)

---

[Part III](../README.md) | [Book contents](../../README.md#contents)
