# FHS on Android — book draft

Keep FHS at the centre. What does a Linux program expect to find, what does
Android already supply, and when should we build a tree or adapt the program?

## 0. Preserve the guide

- [x] Preserve the guide in [`_draft/`](_draft/README.md). [s] Base commit `41aa9de`.
  [m] On 2026-12-22 all 137 file hashes and relative paths matched after
  the move, including 50 local files under `_draft/pending/`. Keep those
  files local. Check with `git check-ignore -v _draft/pending/`.
- [x] Retain the [old backlog](_draft/TODO.md), [evidence](_draft/reference/evidence.md),
  [project rules](_draft/AGENTS.md) and [contribution rules](_draft/CONTRIBUTING.md).

## 1. Agree on the reading order — in review

- [x] Draft the [preface and contents](README.md) with links to the earlier guide.
- [x] Use the part title as its directory name. Give each chapter a
  directory and each section a Markdown file. Number chapters
  continuously across parts.
- [x] Draft the [Part I introduction and outline](what-a-program-expects/README.md).
- [x] Create four chapter indexes and twenty section stubs for Part I.
- [x] Draft [Chapter 1](what-a-program-expects/01-filesystem-hierarchy/README.md),
  sections 1.1 through 1.5. On Debian WSL the exercise in 1.2 printed
  `/etc` twice. Replacing `cd /etc` with `cd etc` failed at the last
  directory change (exit 1).
- [x] Review Chapter 1 together before continuing to Chapter 2.
- [x] Draft [Chapter 2](what-a-program-expects/02-android-kernel-and-userspace/README.md).
  On Debian WSL (x86-64), compile the program in 2.2 and run the commands
  in 2.4. The sample returned 39 bytes, a missing file failed at open
  (exit 1), and /dev/null returned 0 bytes. All four ELF fields matched.
  The Android layout in 2.5 comes from AOSP build rules.
- [x] Compare the two AArch64 builds on [Galaxy S21 FE, Android 15](appendices/first-block.md).
  Reproduce the loader, library and configuration failures separately.
- [x] Review Chapter 2 together before continuing to Chapter 3.
- [x] Draft [Chapter 3](what-a-program-expects/03-execution-contexts/README.md)
  and record the [S21 FE permission checks](appendices/credentials.md).
  The application sample covers process metadata only.
- [x] Review Chapter 3 together before continuing to Chapter 4.
- [x] Draft [Chapter 4](what-a-program-expects/04-kernel-and-android-policy/README.md).
  [Compare openat and openat2](appendices/compare-open.md) on the S21 FE
  and Debian WSL. Restore and verify the test directory and file modes.
- [x] Review Chapter 4 and the closing section of Part I together.
- [x] Draft the [Part II introduction and outline](building-the-tree/README.md).
  Insert a small working userspace before the Debian base system so readers
  can study command lookup and cooperation separately from package management.
- [x] Review the Part II outline before drafting Chapter 6.
- [x] Draft [Chapter 6](building-the-tree/06-android-tools/README.md).
  [S21 FE checks](appendices/android-report.md) reproduced the cursor
  sequence 1, 2, 2, 3 and a missing template left the cursor at 3.
- [x] Review Chapter 6 before proceeding to the glibc tree.
- [x] Draft [Chapter 7](building-the-tree/07-glibc-userspace/README.md).
  [Three S21 FE runs](appendices/debian-dash.md) used Debian dash and
  Android sh with the same script and cursor. Each produced 1, 2, 2.
- [x] Review Chapter 7 and select a three-command pipeline for Chapter 8.
- [x] Draft [Chapter 8](building-the-tree/08-small-working-userspace/README.md).
  [Two S21 FE runs](appendices/debian-pipeline.md) reproduced exit 127
  before the launchers and the expected three sorted readings afterwards.
- [x] Add a chapter on the C library at the end of Part I. Renumber the
  former Chapters 5 to 27 as 6 to 28, with their directories and links.
- [x] Draft [Chapter 5](what-a-program-expects/05-c-library/README.md).
  [S21 FE runs](appendices/libc-startup.md) started an empty program from
  the ADB shell and from a test app. In the app both glibc builds received
  SIGSYS from set_robust_list. The Bionic build exited with status 0.
- [x] Review Chapter 5 and the new transition from Section 4.5.
- [x] Slow the pace of Chapter 5. Section 5.2 now follows a call into the
  library, the ABI is defined in 5.5 before it is used, and 5.6 explains
  threads and robust mutexes before the rejected call.
- [x] Settle the reader. A hobbyist who could follow Linux From Scratch.
  Its [prerequisites](https://www.linuxfromscratch.org/lfs/view/stable/prologue/prerequisites.html)
  ask for the shell and installing software, not for C. Explain each C
  program in words, and explain system calls, the dynamic linker, seccomp
  and SELinux from the beginning. Do not teach the shell.
- [x] Make the system call the thread of Part I. Show each thing before
  naming it. A new Section 2.3 traces `first-block`, Chapter 4 follows the
  order of the kernel's checks (seccomp before permissions and SELinux)
  and Chapter 5 accounts for the calls we did not write. Check on a Debian
  host by running the commands in 2.3. The program's own `openat` was
  line 30 of the trace, after `set_robust_list` and `rseq`.
- [x] Review Chapters 2, 4 and 5 after this revision, reading 2.2 to 2.4,
  4.5, 5.1 and 5.6 in sequence.
- [x] Move the Debian base system from Chapter 9 to Chapter 16, at the end
  of Part III. Package scripts call programs by absolute name and change
  file owners, which the launchers in 8.4 cannot provide. Storage becomes
  Chapter 9 and ends with a call by absolute name that fails (9.6). Users
  and ownership move to Chapter 15. Chapters 17 to 28 keep their numbers.
- [x] Draft Sections 9.3, 9.5 and 9.6. [S21 FE runs](appendices/rebuild-tree.md)
  repeated the blocks of Chapters 6 to 9 as printed. After replacing the
  installed files the report resumed at reading 4. Without the cursor it
  began again at 1. A call to `/usr/bin/grep` failed and the same script
  with `grep` succeeded.
- [x] Let each part be read on its own. A part states what it needs, ends
  with a working result and links back for explanations. Part II has a
  "Before you begin" section and
  [prepare-trees.sh](building-the-tree/prepare-trees.sh), which repeats the
  files of Chapters 6 to 8. After changing either, build the trees both
  ways and compare them with `diff -r --no-dereference`.
- [x] State why the book uses Debian, in the introduction to Chapter 7. The
  main reasons are its stability and its close adherence to the FHS.
- [x] Outline [Part III](starting-a-program/README.md). Chapters 10 to 15 have
  35 section stubs, each naming the question it will answer.
- [x] Organize Chapter 10 by two choices, the C library and the execution
  context. Absolute names are a separate matter in every combination. The
  chapter assumes existing source. Code of one's own gets a passage in 10.1
  and 10.4 only, and Chapter 25 covers a whole native app.
- [x] Place programs without a C library in an advanced passage of 11.5 and
  mention them in 13.3. Measure an empty one in the test app, and check a
  source before naming Go as an example.
- [x] Review the Part III outline before drafting Chapter 10.
- [x] Draft [Chapter 10](starting-a-program/10-rebuilding-for-android/README.md).
  [LG G8 runs](appendices/rebuild.md) covered both C libraries in the ADB
  shell, and an app that could start a program from its package but not from
  its private directory. An update kept the configuration and the state.
- [x] Close Part I with [Section 5.8](what-a-program-expects/05-c-library/5.8-where-to-intervene.md).
  Part I explains why each kind of method exists. Later chapters recall the
  idea in a sentence, with a link, before they use it.
- [x] Give Part I the remaining ideas that later parts need. Section 2.7
  covers devices, `/proc` and other processes, Section 3.6 child processes
  and Section 3.7 lifetimes. [Phone results](appendices/processes.md).
- [x] Stop apologizing for C. Print the code, point to one or two lines worth a
  closer look, explain what they do and not the syntax, and suggest a change
  whose result we have seen. Follow this from Chapter 11 onwards.
- [ ] Review Chapter 10.
- [ ] Replace the city temperature example with one closer to general
  programming. The owner leans towards a very simple one, a "hello world" that
  uses the hierarchy. The details are not settled.
  - Proposed, not yet approved: `hello` with `/etc/hello.conf`,
    `/usr/share/hello/greeting`, a run count in `/var/lib/hello/count` and a
    call to `/usr/bin/grep`. Try it in one section of Part I and in Chapter 6
    before changing the rest.
  - It should keep a configuration file, installed data, state between runs
    and a call to another command by absolute name. The numeric sort and the
    name with a space can go.
  - About 38 files use the present example, mostly Sections 8.1, 8.5, 9.5 and
    9.6 and Chapter 10. Part I hardly uses it.
  - Rerun the printed blocks of Chapters 6 to 11 afterwards. The test app
    needs a new name, so ask before installing it.
- [x] Draft Sections 11.1 to 11.4 with small examples suggested by the results
  in dn-runtime and deb-native. [LG G8 runs](appendices/glibc-loader.md).
- [ ] Draft Sections 11.5 and 11.6. They need the test app, so ask before
  installing it.
- [ ] Draft Section 13.7 from the dn-runtime work on patching system calls in
  memory. Choose the smallest example and measure it again on the LG G8.
- [ ] Eight links from `_draft` to files of the old deb-native repository return
  404. The files are not in dn-runtime.
- [ ] In Part III let a reader choose one method. Give Chapters 10 to 14
  common example programs, such as `city-report` and `first-block`.
- [x] Review Chapters 6 to 8 and Sections 9.3, 9.5 and 9.6.
- [x] Keep Part II in the ADB shell. Leave the app's storage, its updates and
  the part SELinux domains play in them to Chapter 10.
- [x] Draft Sections 9.1 and 9.2. [S21 FE runs](appendices/storage-places.md)
  compared `/data/local/tmp` with `/sdcard`, where programs do not start,
  links fail and names differing only in case share one file.
- [ ] Review Sections 9.1 and 9.2 and the new paragraph in 6.2.
- [x] Draft Section 9.4. One restart of an [LG G8](appendices/rebuild-tree.md)
  left the tree identical. A system update is described from sources only.
- [x] Make the LG G8 with LineageOS 21 the main device, because it is closer
  to AOSP. Keep the S21 FE for comparison. Chapters name only the Android
  version ("a phone running Android 14"). Models belong in the appendices.
- [x] Rerun Chapters 6 to 9 on the LG G8.
- [x] Rerun the Part I experiments (Chapters 2 to 5) on the LG G8. The shell,
  test app and Magisk results agree with those from the S21 FE.
- [x] Rename the device in Part I. Chapters 2 to 5 say "a phone running
  Android 14". Models, builds and kernels are in the appendices.
- [ ] Review the proposed case studies.
- [ ] Map each old page to a chapter, reference entry or forwarding page.
  Inventory published paths and cited anchors before moving material back.

## 2. Rebuild the guide chapter by chapter

For now, place a parenthesized source link immediately after each factual
claim, e.g. `Claim ([source, section](URL)).` Keep the existing evidence
labels in the earlier guide until the book's citation format is settled.
Omit experiment dates from the book's appendices.

- [ ] Separate execution context from compatibility method. Cover app UIDs,
  shell UID 2000, UID 0, SELinux, seccomp and effective capabilities.
- [ ] Revisit levels 0–5 and their existing citations. Compare isolation
  and runtime overhead independently using tracer and chroot.
- [ ] Cover native APK + NDK under rebuild. Distinguish packaged native
  libraries from executing files in writable app data. Check target SDK
  claims against the specific launch path.
- [ ] Compare fixed functions, running new scripts and installing packages
  after deployment. Describe computational capability separately.
- [ ] Compare app lifetime, detached processes and supervisors. Check
  disconnect, adbd restart, framework restart and reboot separately.
- [ ] Explain what chroot changes. Account separately for mounts, PID
  visibility, networking, IPC and access to Android services and hardware.
- [ ] Split the comparison table into build, deployment, execution and
  maintenance costs. Distinguish startup measurements from running costs.

## 3. Bring in implementation evidence

- [ ] Review related projects in `E:\Code` and select cases for each chapter.
- [ ] Add DCAU to [derivatives](_draft/derivatives.md). Trace chroot,
  mount policy and host access to a pinned revision.
- [ ] Review DCAU package tests, kernel differences, mount failures and
  timings. Separate earlier graft trials from native DCAU. Record the
  actual checks passed, device, Android version, kernel, build and date.
  Provide reproducible evidence for any result drawn from local logs.
- [ ] Reconcile the old backlog and [recipe backlog](_draft/recipes/backlog.md)
  with chapter gaps. Keep untested questions visible.

## 4. Check each pass and prepare for publication

- [ ] Give each rule one home. Mark claims [m] measured, [s] sourced or
  [u] unverified. Limit device claims to the configurations tested.
- [ ] Restore licences, project instructions, Git settings, tools and
  [CI](_draft/.github/workflows/checks.yml) at their intended paths.
- [ ] Verify old URLs and fragments, run the link checker and regression
  fixtures, then run shell and C syntax checks on examples.
- [ ] Review the migration map and Git diff together. Account for every
  old file and keep local experiments out of the publication set.
