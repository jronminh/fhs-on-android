/* calls [-s] PROGRAM [ARG...]
 *
 * Print the AArch64 system calls a program makes, in order. If a seccomp
 * filter answers one with SIGSYS, name the call and let the signal act.
 * With -s, discard that signal and return ENOSYS to the program instead.
 * Follows a single process and a single thread.
 */
#include <elf.h>
#include <errno.h>
#include <signal.h>
#include <stdio.h>
#include <string.h>
#include <sys/ptrace.h>
#include <sys/uio.h>
#include <sys/wait.h>
#include <unistd.h>

struct regs {
    unsigned long long x[31], sp, pc, pstate;
};

static int fail(const char *what)
{
    perror(what);
    return 125;
}

int main(int argc, char **argv)
{
    int substitute = argc > 1 && strcmp(argv[1], "-s") == 0;
    char **command = argv + 1 + substitute;
    if (*command == NULL) {
        fprintf(stderr, "usage: calls [-s] PROGRAM [ARG...]\n");
        return 125;
    }
    setvbuf(stdout, NULL, _IOLBF, 0);

    pid_t child = fork();
    if (child == -1)
        return fail("fork");
    if (child == 0) {
        if (ptrace(PTRACE_TRACEME, 0, NULL, NULL) == -1)
            _exit(fail("PTRACE_TRACEME"));
        execv(command[0], command);
        _exit(fail("execv"));
    }

    int status;
    if (waitpid(child, &status, 0) == -1)
        return fail("waitpid");
    if (!WIFSTOPPED(status))
        return 125;
    if (ptrace(PTRACE_SETOPTIONS, child, NULL,
               (void *)(PTRACE_O_TRACESYSGOOD | PTRACE_O_EXITKILL)) == -1)
        return fail("PTRACE_SETOPTIONS");

    struct regs r;
    struct iovec v = { &r, sizeof r };
    int entering = 1;
    long deliver = 0;
    for (;;) {
        if (ptrace(PTRACE_SYSCALL, child, NULL, (void *)deliver) == -1)
            return fail("PTRACE_SYSCALL");
        if (waitpid(child, &status, 0) == -1)
            return fail("waitpid");
        if (WIFEXITED(status)) {
            printf("exited %d\n", WEXITSTATUS(status));
            return 0;
        }
        if (WIFSIGNALED(status)) {
            printf("killed by signal %d\n", WTERMSIG(status));
            return 0;
        }

        deliver = 0;
        int sig = WSTOPSIG(status);
        v.iov_len = sizeof r;
        if (ptrace(PTRACE_GETREGSET, child, (void *)NT_PRSTATUS, &v) == -1)
            return fail("PTRACE_GETREGSET");
        if (sig == (SIGTRAP | 0x80)) {
            if (entering)
                printf("call %llu\n", r.x[8]);
            else
                printf("  = %lld\n", (long long)r.x[0]);
            entering = !entering;
            continue;
        }

        siginfo_t info;
        if (ptrace(PTRACE_GETSIGINFO, child, NULL, &info) == -1)
            return fail("PTRACE_GETSIGINFO");
        if (sig == SIGSYS && info.si_code == 1 /* SYS_SECCOMP */) {
            printf("SIGSYS from call %d\n", info.si_syscall);
            if (substitute) {
                r.x[0] = (unsigned long long)-ENOSYS;
                if (ptrace(PTRACE_SETREGSET, child, (void *)NT_PRSTATUS, &v) == -1)
                    return fail("PTRACE_SETREGSET");
                continue;
            }
        } else {
            printf("signal %d\n", sig);
        }
        deliver = sig;
    }
}
