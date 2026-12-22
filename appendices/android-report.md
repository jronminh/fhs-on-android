# A reporting tree in the Android shell

This experiment follows [Chapter 6](../building-the-tree/06-android-tools/README.md).
The readings are sample inputs. The observations concern file access,
report selection and the contents of the cursor.

## Environment

| Item | Observation |
| --- | --- |
| Device | LG G8, LM-G820N, LineageOS 21 (Android 14, API 34), `userdebug` build |
| Kernel | `4.14.355-openela-perf+` |
| Caller | ADB shell, UID 2000, `u:r:shell:s0`, SELinux enforcing |
| Process status | `CapEff: 0000000000000000`, `Seccomp: 0` |
| Commands | `sh`, `mktemp`, `mkdir`, `cat` and `mv` all resolved under `/system/bin` |
| Toybox | `0.8.10-android` |

The observations come from the device in the table. We had earlier run the
same exercises on a Samsung Galaxy S21 FE, SM-G990E, with Android 15 and
kernel `5.4.242-30976065-abG990EXXUDGYD4`. The report sequence and the
test with a missing template gave the same results there.

We passed the device-side shell blocks from Sections 6.2 through 6.5 to
`adb shell -T sh -s`, one session for each section, and carried the name of
the directory from one to the next. The setup created a fresh directory under `/data/local/tmp`. The syntax check
of the installed script succeeded.

## Report sequence

We compared standard output with the four expected outputs in
[Section 6.5](../building-the-tree/06-android-tools/6.5-second-run.md).
All four commands exited successfully.

| Invocation | Condition | Reading or message | Cursor after the run |
| --- | --- | --- | --- |
| 1 | Working directory `/`, no cursor | Hanoi 28 C | 1 |
| 2 | Working directory `$T/usr/share/example` | Hue 30 C | 2 |
| 3 | No file numbered 3 | Waiting for reading 3 | 2 |
| 4 | Added file numbered 3 | Da Nang 29 C | 3 |

Each successful report began with `Temperature report`. The waiting
message appeared without a heading.

## A missing template

We also tested the case where a reading is ready but the program cannot
format it. To reproduce the test, continue in the Chapter 6 shell after
the cursor reaches 3. Use only the sample configuration from the exercise.

```sh
printf '%s\n' 'Can Tho 31 C' > "$T/var/lib/example/input/4"
printf '%s\n' 'template=/usr/share/example/absent.tpl' > "$T/etc/example.conf"
if /system/bin/sh "$T/usr/bin/example"; then
    echo 'Unexpected success'
else
    echo "missing template: $?"
fi
cat "$T/var/lib/example/cursor"
printf '%s\n' 'template=/usr/share/example/report.tpl' > "$T/etc/example.conf"
/system/bin/sh "$T/usr/bin/example"
cat "$T/var/lib/example/cursor"
```

The shell reported that it could not open `absent.tpl`. The script
exited with status 1 and the cursor remained at 3. After restoring
the original setting, the reader printed `Can Tho 31 C` under the
report heading and advanced the cursor to 4.

This checks a failure before output begins. We did not interrupt a
cursor replacement or start concurrent readers. A restart of the phone is
covered in [another record](rebuild-tree.md#restarting-the-phone).
