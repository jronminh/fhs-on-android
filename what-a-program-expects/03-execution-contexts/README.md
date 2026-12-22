# 3. Execution contexts for apps, the ADB shell and root

In Chapter 2 we asked whether a program could find its configuration.
Now suppose a shell installs the file and an application tries to read
it. Which properties of the file and of the calling process determine
the outcome?

The request itself has not changed. The program still issues `openat`
with the same pathname. We now look at who is making the call, because
the kernel takes that into account before it answers.

We begin with an ordinary file permission check, then examine the
identities under which Android applications and shell commands run.
Section 3.5 shows how to record the credentials and security settings of a
process. The last two sections ask what a process passes to the programs it
starts, and how long it can expect to live.

The [device experiments](../../appendices/credentials.md)
reuse the configuration and Android executable from Chapter 2. The
owner permission exercise runs in an ordinary ADB shell. We used a
root shell for the privileged comparison and the app process snapshot.

## Contents

- [3.1 Process credentials, user IDs and group membership](3.1-process-credentials.md)
- [3.2 Application identities and the Android sandbox](3.2-application-sandbox.md)
- [3.3 The ADB shell and UID 2000](3.3-adb-shell.md)
- [3.4 UID 0 and Linux capabilities](3.4-root-and-capabilities.md)
- [3.5 Inspecting credentials, SELinux context and seccomp status](3.5-inspecting-processes.md)
- [3.6 When one program starts another](3.6-child-processes.md)
- [3.7 How long a process lives](3.7-process-lifetime.md)

[Earlier guide](../../_draft/reference/domains.md)

---

[Part I](../README.md) | [Book contents](../../README.md#contents)
