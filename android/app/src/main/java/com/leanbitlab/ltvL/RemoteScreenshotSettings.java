package com.leanbitlab.ltvL;

import android.content.Context;
import android.content.SharedPreferences;
import java.io.IOException;
import java.util.Map;
import java.util.Set;

/** The destination belongs to this device, independently of exported button assignments. */
record RemoteScreenshotSettings(String folder, int delay) {
    static final String DEFAULT_FOLDER = "/sdcard/Download";
    private static final Set<Integer> DELAYS = Set.of(0, 1, 2, 3, 5, 10, 15, 30);

    private static SharedPreferences preferences(Context context) {
        return context.getSharedPreferences("remote_screenshot", Context.MODE_PRIVATE);
    }

    static RemoteScreenshotSettings load(Context context) {
        var values = preferences(context).getAll();
        String folder = values.get("folder") instanceof String path ? path : DEFAULT_FOLDER;
        int delay = values.get("delay") instanceof Integer seconds && DELAYS.contains(seconds) ? seconds : 0;
        return new RemoteScreenshotSettings(folder, delay);
    }

    static RemoteScreenshotSettings save(Context context, Map<?, ?> values) throws IOException {
        if (values == null || !(values.get("folder") instanceof String rawFolder)
                || !(values.get("delay") instanceof Integer delay) || !DELAYS.contains(delay)) {
            throw new IllegalArgumentException("Invalid screenshot settings");
        }
        String folder = rawFolder.trim();
        if (!folder.startsWith("/") || folder.length() > 2048 || folder.chars().anyMatch(Character::isISOControl)) {
            throw new IllegalArgumentException("Invalid screenshot directory");
        }
        if (!DEFAULT_FOLDER.equals(folder)) {
            try {
                folder = LocalWallpaperFiles.sharedFile(folder).getPath();
                if (folder.equals("/storage")) throw new IllegalArgumentException("Choose a storage volume");
            } catch (IOException | SecurityException invalid) {
                throw new IllegalArgumentException("Invalid screenshot directory", invalid);
            }
        }
        if (!preferences(context).edit().putString("folder", folder).putInt("delay", delay).commit()) {
            throw new IOException("Screenshot settings could not be saved");
        }
        return new RemoteScreenshotSettings(folder, delay);
    }

    Map<String, Object> toMap() {
        return Map.of("folder", folder, "delay", delay);
    }
}
