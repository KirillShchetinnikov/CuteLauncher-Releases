package com.leanbitlab.ltvL;

final class RemoteAdbCommand {
    static String captureScreenshot(android.content.Context context, String folder, LocalAdbSessions.Caller caller,
                                    java.util.function.BooleanSupplier active) throws Exception {
        String path = caller.run(context, shell -> {
            if (!active.getAsBoolean()) return null;
            if (!AdbShellIdentity.supported(shell.execute("id -u").trim())) {
                throw new IllegalStateException("ADB unavailable");
            }
            return saveScreenshot(shell, folder);
        });
        if (path != null) {
            try {
                android.media.MediaScannerConnection.scanFile(context,
                    new String[]{path}, new String[]{"image/png"}, null);
            } catch (RuntimeException ignored) {
                // The file is already saved even if Android cannot index it.
            }
        }
        return path;
    }

    static String saveScreenshot(AdbBridge.Shell shell, String folder) throws Exception {
        String stamp = java.time.LocalDateTime.now().format(
            java.time.format.DateTimeFormatter.ofPattern("yyyy-MM-dd_HH-mm-ss-SSS", java.util.Locale.ROOT));
        String name = "CuteLauncher_" + stamp + ".png";
        String directory = quote(folder);
        String prepare = folder.equals(RemoteScreenshotSettings.DEFAULT_FOLDER)
            ? "mkdir -p " + directory + " && " : "";
        // Publish the final name only after screencap has written the whole PNG.
        shell.execute(bounded(prepare + "cd " + directory + " || exit 1\n"
            + "tmp=$(mktemp .cutelauncher-XXXXXX) || exit 1\n"
            + "trap 'rm -f \"$tmp\"' EXIT\n"
            + "screencap -p > \"$tmp\" && test -s \"$tmp\" && test ! -e " + name
            + " && mv -n \"$tmp\" " + name + " && test ! -e \"$tmp\" && test -f " + name));
        return folder + "/" + name;
    }

    static String bounded(String script) {
        // Quote the script as one argument and keep its output out of the ADB client.
        return "/system/bin/timeout -k 1s 8s /system/bin/sh -c " + quote(script) + " >/dev/null 2>&1";
    }

    private static String quote(String value) {
        return "'" + value.replace("'", "'\\''") + "'";
    }
}
