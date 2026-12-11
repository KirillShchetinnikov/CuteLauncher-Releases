/*
 * FLauncher
 * Copyright (C) 2021  Oscar Rojas
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */

package com.leanbitlab.ltvL;

import android.content.Context;
import android.content.Intent;
import android.content.pm.*;
import android.content.res.Configuration;
import android.os.Build;
import android.provider.Settings;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import java.io.ByteArrayOutputStream;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
/** Native ApplicationCatalog operations; channel names and payloads remain owned by MainActivity. */
final class ApplicationCatalog {
    private final Context context;

    final IconPacks iconPacks;
    ApplicationCatalog(Context context) {
        this.context = context;
        iconPacks = new IconPacks(context.getPackageManager());
    }

    byte[] packedIcon(String pack, String target) {
        Drawable icon = iconPacks.icon(pack, target);
        return icon == null ? new byte[0] : drawableToByteArray(icon, 512);
    }

    List<Map<String, Serializable>> getApplications() {
        return getApplications(false);
    }

    List<Map<String, Serializable>> getLauncherApplications() {
        return getApplications(true);
    }

    List<Map<String, Serializable>> getDiagnosticApplications() {
        List<Map<String, Serializable>> apps = getApplications();
        PackageManager manager = context.getPackageManager();
        for (Map<String, Serializable> app : apps) {
            String name = (String) app.get("packageName");
            try {
                PackageInfo info = manager.getPackageInfo(name, 0);
                app.put("enabled", info.applicationInfo.enabled);
                app.put("enabledSetting", manager.getApplicationEnabledSetting(name));
                app.put("versionCode", info.getLongVersionCode());
            } catch (PackageManager.NameNotFoundException | IllegalArgumentException ignored) {
                // Package changed during collection: unknown state stays absent.
            }
        }
        return apps;
    }

    private List<Map<String, Serializable>> getApplications(boolean launchableOnly) {
        // The complete query runs on the shared worker pool, never the platform thread.
        var labels = labelBatch();
        List<ResolveInfo> tvActivitiesInfo = queryIntentActivities(false);
        List<ResolveInfo> nonTvActivitiesInfo = queryIntentActivities(true);
        if (tvActivitiesInfo == null || nonTvActivitiesInfo == null) {
            throw new IllegalStateException("PackageManager returned no query result");
        }
        List<Map<String, Serializable>> applications = new ArrayList<>();
        java.util.Set<String> packages = new java.util.HashSet<>();
        boolean settingsPresent = false;
        for (ResolveInfo info : tvActivitiesInfo) {
            if (info == null || info.activityInfo == null) continue;
            String name = info.activityInfo.packageName;
            if (packages.add(name)) applications.add(buildAppMap(info.activityInfo, false, null, labels));
            settingsPresent |= name.equals("com.android.tv.settings");
        }
        for (ResolveInfo info : nonTvActivitiesInfo) {
            if (info == null || info.activityInfo == null) continue;
            String name = info.activityInfo.packageName;
            if (packages.add(name)) applications.add(buildAppMap(info.activityInfo, true, null, labels));
            settingsPresent |= name.equals("com.android.settings");
        }

        if (!settingsPresent) {
            ActivityInfo activityInfo = RemoteTvActions.settingsActivity(context);

            if (activityInfo != null) {
                if (packages.add(activityInfo.packageName)) {
                    applications.add(buildAppMap(activityInfo, false, Settings.ACTION_SETTINGS, labels));
                }
            }
        }

        if (!launchableOnly) {
            // Launcher queries omit service packages such as Google Partner Setup.
            for (PackageInfo info : context.getPackageManager().getInstalledPackages(0)) {
                if (info.applicationInfo != null && packages.add(info.packageName)) {
                    applications.add(buildInstalledAppMap(info, labels));
                }
            }
        }
        labels.save(this::labelEnvironment);
        return applications;
    }

    private AppLabelCache.Batch labelBatch() {
        return AppLabelCache.forDirectory(context.getCacheDir()).batch(labelEnvironment());
    }

    private String labelEnvironment() {
        Configuration config = context.getResources().getConfiguration();
        return Build.FINGERPRINT + ":" + config.getLocales().toLanguageTags() + ":" + config.uiMode;
    }

    private static String artworkRevision(PackageInfo info) {
        return info.getLongVersionCode() + ":" + info.firstInstallTime + ":" + info.lastUpdateTime;
    }

    Map<String, Serializable> getApplication(String packageName) {
        var labels = labelBatch();
        Map<String, Serializable> map = new java.util.HashMap<>();
        PackageManager packageManager = context.getPackageManager();
        Intent intent = packageManager.getLeanbackLaunchIntentForPackage(packageName);

        boolean sideloaded = intent == null;
        if (sideloaded) {
            intent = packageManager.getLaunchIntentForPackage(packageName);
        }

        if (intent != null) {
            ActivityInfo activityInfo = intent.resolveActivityInfo(context.getPackageManager(), 0);

            if (activityInfo != null) {
                map = buildAppMap(activityInfo, sideloaded, null, labels);
            }
        }

        if (map.isEmpty()) {
            try {
                map = buildInstalledAppMap(packageManager.getPackageInfo(packageName, 0), labels);
            } catch (PackageManager.NameNotFoundException ignored) {
            }
        }
        labels.save(this::labelEnvironment);
        return map;
    }

    byte[] getApplicationBanner(String packageName) {
        PackageManager packageManager = context.getPackageManager();
        try {
            ApplicationInfo info = packageManager.getApplicationInfo(packageName, 0);
            return loadArtwork(info, packageManager, true, 960);
        } catch (PackageManager.NameNotFoundException ignored) {
            return new byte[0];
        }
    }

    byte[] getApplicationIcon(String packageName) {
        return getApplicationIcon(packageName, 960);
    }

    byte[] getApplicationIcon(String packageName, int maxDimension) {
        PackageManager packageManager = context.getPackageManager();
        try {
            ApplicationInfo info = packageManager.getApplicationInfo(packageName, 0);
            return loadArtwork(info, packageManager, false, maxDimension);
        } catch (PackageManager.NameNotFoundException ignored) {
            return new byte[0];
        }
    }

    private int artworkLimit() {
        var prefs = context.getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE);
        long limit;
        try {
            limit = prefs.getLong("flutter.memory_limit_artwork_disk", 32);
        } catch (ClassCastException invalid) {
            return 32;
        }
        return limit == 0 || limit == 4 || limit == 8 || limit == 16 || limit == 64 ? (int) limit : 32;
    }

    Map<String, Long> manageArtwork(String action) throws java.io.IOException {
        int limit = artworkLimit();
        return AppArtworkCache.shared(context.getCacheDir(), limit)
                .manage(limit, "clear".equals(action), "sync".equals(action));
    }

    byte[] getCachedArtwork(String packageName, boolean banner) {
        PackageManager manager = context.getPackageManager();
        try {
            int limit = artworkLimit();
            AppArtworkCache cache = limit == 0 ? null : AppArtworkCache.shared(context.getCacheDir(), limit);
            long generation = cache == null ? 0 : cache.generation();
            PackageInfo info = manager.getPackageInfo(packageName, 0);
            if (cache == null) return loadArtwork(info.applicationInfo, manager, banner, 960);
            Configuration config = context.getResources().getConfiguration();
            String revision = Build.FINGERPRINT + ":" + artworkRevision(info) + ":"
                    + config.getLocales().toLanguageTags() + ":"
                    + config.densityDpi + ":" + config.uiMode + ":" + config.orientation + ":"
                    + config.screenLayout + ":" + config.smallestScreenWidthDp + ":"
                    + config.screenWidthDp + ":" + config.screenHeightDp + ":" + config.colorMode;
            byte[] cached = cache.read(packageName, banner, revision);
            if (cached != null) return cached;

            byte[] bytes = loadArtwork(info.applicationInfo, manager, banner, 960);
            if (banner || bytes.length != 0) cache.save(packageName, banner, revision, bytes, generation);
            return bytes;
        } catch (PackageManager.NameNotFoundException ignored) {
            return new byte[0];
        }
    }

    private byte[] loadArtwork(ApplicationInfo info, PackageManager manager, boolean banner, int maxDimension) {
        if (info == null) return new byte[0];
        Drawable drawable = banner ? info.loadBanner(manager) : info.loadIcon(manager);
        return drawable == null ? new byte[0] : drawableToByteArray(drawable, maxDimension);
    }

    private List<ResolveInfo> queryIntentActivities(boolean sideloaded) {
        String category;
        if (sideloaded) {
            category = Intent.CATEGORY_LAUNCHER;
        } else {
            category = Intent.CATEGORY_LEANBACK_LAUNCHER;
        }

        // NOTE: Would be nice to query the applications that match *either* of the
        // above categories
        // but from the addCategory function documentation, it says that it will "use
        // activities
        // that provide *all* the requested categories"
        Intent intent = new Intent(Intent.ACTION_MAIN)
                .addCategory(category);

        return context.getPackageManager()
                .queryIntentActivities(intent, 0);
    }

    private Map<String, Serializable> buildAppMap(ActivityInfo activityInfo, boolean sideloaded, String action,
                                                   AppLabelCache.Batch labels) {
        PackageManager packageManager = context.getPackageManager();

        String applicationVersionName = "";
        String revision = null;
        try {
            PackageInfo info = packageManager.getPackageInfo(activityInfo.packageName, 0);
            applicationVersionName = info.versionName;
            revision = artworkRevision(info);
        } catch (PackageManager.NameNotFoundException ignored) {
        }

        Map<String, Serializable> appMap = new HashMap<>();
        String source = "activity:" + activityInfo.packageName + "/" + activityInfo.name
                + ":" + activityInfo.labelRes;
        appMap.put("name", labels.resolve(source, revision,
                () -> activityInfo.loadLabel(packageManager).toString()));
        appMap.put("packageName", activityInfo.packageName);
        appMap.put("version", applicationVersionName == null ? "" : applicationVersionName);
        if (revision != null) appMap.put("artworkRevision", revision);
        appMap.put("sideloaded", sideloaded);
        appMap.put("launchable", true);
        appMap.put("system", (activityInfo.applicationInfo.flags
                & (ApplicationInfo.FLAG_SYSTEM | ApplicationInfo.FLAG_UPDATED_SYSTEM_APP)) != 0);

        if (action != null) {
            appMap.put("action", action);
        }
        return appMap;
    }

    private Map<String, Serializable> buildInstalledAppMap(PackageInfo info, AppLabelCache.Batch labels) {
        ApplicationInfo applicationInfo = info.applicationInfo;
        Map<String, Serializable> app = new HashMap<>();
        app.put("packageName", info.packageName);
        String revision = artworkRevision(info);
        app.put("name", labels.resolve("package:" + info.packageName, revision,
                () -> applicationInfo.loadLabel(context.getPackageManager()).toString()));
        app.put("version", info.versionName == null ? "" : info.versionName);
        app.put("artworkRevision", revision);
        app.put("system", (applicationInfo.flags
                & (ApplicationInfo.FLAG_SYSTEM | ApplicationInfo.FLAG_UPDATED_SYSTEM_APP)) != 0);
        app.put("launchable", false);
        app.put("sideloaded", true);
        return app;
    }

    private byte[] drawableToByteArray(Drawable drawable, int maxDimension) {
        if (drawable.getIntrinsicWidth() <= 0 || drawable.getIntrinsicHeight() <= 0) return new byte[0];
        Bitmap bitmap = drawableToBitmap(drawable, maxDimension);
        try {
            ByteArrayOutputStream stream = new ByteArrayOutputStream();
            if (!bitmap.compress(Bitmap.CompressFormat.PNG, 100, stream)) return new byte[0];
            return stream.toByteArray();
        } finally { bitmap.recycle(); }
    }

    Bitmap drawableToBitmap(Drawable drawable) {
        return drawableToBitmap(drawable, 960);
    }

    Bitmap drawableToBitmap(Drawable drawable, int maxDimension) {
        double scale = Math.min(1.0, maxDimension / (double) Math.max(drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight()));
        int width = Math.max(1, (int) Math.ceil(drawable.getIntrinsicWidth() * scale));
        int height = Math.max(1, (int) Math.ceil(drawable.getIntrinsicHeight() * scale));
        Bitmap bitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmap);
        drawable.setBounds(0, 0, width, height);
        drawable.draw(canvas);
        return bitmap;
    }

}
