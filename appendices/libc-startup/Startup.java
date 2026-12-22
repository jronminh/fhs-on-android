package org.example.libcstartup;

import android.app.Activity;
import android.os.Bundle;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.PrintStream;

/** Run each build from the app process and write the results to files/log. */
public class Startup extends Activity {
    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        new Thread(this::runAll).start();
    }

    private void runAll() {
        String bin = getApplicationInfo().nativeLibraryDir + "/";
        String data = getFilesDir().getPath();
        String[] gnu = {bin + "libloader.so", "--library-path", data, bin + "libempty_gnu.so"};
        String calls = bin + "libcalls.so";
        try (PrintStream log = new PrintStream(new FileOutputStream(new File(data, "log")))) {
            try (InputStream in = getAssets().open("libc.so.6");
                 OutputStream out = new FileOutputStream(new File(data, "libc.so.6"))) {
                copy(in, out);
            }
            run(log, "/system/bin/id");
            run(log, "/system/bin/grep", "-E", "^(Seccomp|CapEff):", "/proc/self/status");
            run(log, bin + "libempty_android.so");
            run(log, gnu);
            run(log, bin + "libempty_static.so");
            run(log, calls, bin + "libempty_android.so");
            run(log, join(new String[] {calls}, gnu));
            run(log, calls, bin + "libempty_static.so");
            run(log, join(new String[] {calls, "-s"}, gnu));
            run(log, calls, "-s", bin + "libempty_static.so");
            log.println("done");
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    private static void run(PrintStream log, String... command) throws Exception {
        log.println("$ " + String.join(" ", command));
        Process p = new ProcessBuilder(command).redirectErrorStream(true).start();
        copy(p.getInputStream(), log);
        log.println("status " + p.waitFor());
    }

    private static String[] join(String[] a, String[] b) {
        String[] all = java.util.Arrays.copyOf(a, a.length + b.length);
        System.arraycopy(b, 0, all, a.length, b.length);
        return all;
    }

    private static void copy(InputStream in, OutputStream out) throws Exception {
        byte[] buffer = new byte[8192];
        for (int n; (n = in.read(buffer)) != -1; )
            out.write(buffer, 0, n);
    }
}
