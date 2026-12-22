package org.example.citytemp;

import android.app.Activity;
import android.os.Bundle;
import android.widget.TextView;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;

/** Run city-root from two places and show the results. */
public class Report extends Activity {
    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        TextView view = new TextView(this);
        view.setTextIsSelectable(true);
        setContentView(view);
        try {
            view.setText(report());
        } catch (Exception e) {
            view.setText(e.toString());
        }
    }

    private String report() throws Exception {
        File root = getFilesDir();
        File packaged = new File(getApplicationInfo().nativeLibraryDir, "libcity-root.so");

        // Configuration and readings are installed once and then left alone.
        installIfMissing("etc/example.conf", root);
        installIfMissing("var/lib/example/readings.txt", root);

        // The same program, copied to a directory that the app can write.
        File copy = new File(root, "usr/bin/city-root");
        copy.getParentFile().mkdirs();
        try (InputStream in = new FileInputStream(packaged)) {
            Files.copy(in, copy.toPath(), StandardCopyOption.REPLACE_EXISTING);
        }
        copy.setExecutable(true);

        File runs = new File(root, "var/lib/example/runs");
        int count = runs.exists() ? Integer.parseInt(read(runs).trim()) + 1 : 1;
        Files.write(runs.toPath(), (count + "\n").getBytes());

        String text = "version " + getPackageManager().getPackageInfo(getPackageName(), 0).versionName
            + ", run " + count + "\n"
            + run(root, "/system/bin/id", "-Z")
            + run(root, packaged.getPath())
            + run(root, copy.getPath())
            + run(root, "/system/bin/linker64", copy.getPath());
        Files.write(new File(root, "log").toPath(), text.getBytes());
        return text;
    }

    private void installIfMissing(String name, File root) throws IOException {
        File target = new File(root, name);
        if (target.exists())
            return;
        target.getParentFile().mkdirs();
        try (InputStream in = getAssets().open(name)) {
            Files.copy(in, target.toPath());
        }
    }

    private static String run(File root, String... command) throws Exception {
        String text = "$ " + String.join(" ", command) + "\n";
        ProcessBuilder builder = new ProcessBuilder(command).redirectErrorStream(true);
        builder.environment().put("EXAMPLE_ROOT", root.getPath());
        try {
            Process process = builder.start();
            text += read(process.getInputStream());
            return text + "status " + process.waitFor() + "\n";
        } catch (IOException e) {
            return text + e.getMessage() + "\n";
        }
    }

    private static String read(File file) throws IOException {
        return new String(Files.readAllBytes(file.toPath()));
    }

    private static String read(InputStream in) throws IOException {
        java.io.ByteArrayOutputStream out = new java.io.ByteArrayOutputStream();
        byte[] buffer = new byte[4096];
        for (int n; (n = in.read(buffer)) != -1; )
            out.write(buffer, 0, n);
        return out.toString();
    }
}
