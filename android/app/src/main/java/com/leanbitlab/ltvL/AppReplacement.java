package com.leanbitlab.ltvL;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.Process;
import java.io.File;
import java.util.Map;
import java.util.regex.Pattern;
import java.util.zip.ZipFile;

final class AppReplacement {
    static final String MIME = "application/vnd.android.package-archive";
    static final long MAX_BYTES = 1024L * 1024 * 1024;
    private static final Pattern SESSION = Pattern.compile("Success: created install session \\[(\\d+)\\]");

    private static ApplicationInfo installed(Context context, String pkg) {
        try { return context.getPackageManager().getApplicationInfo(pkg, 0); }
        catch (PackageManager.NameNotFoundException missing) { return null; }
    }

    static boolean compatibleLibraries(File apk, String[] supported) throws java.io.IOException {
        boolean hasLibraries = false;
        try (ZipFile zip = new ZipFile(apk)) {
            var entries = zip.entries();
            while (entries.hasMoreElements()) {
                String name = entries.nextElement().getName();
                if (!name.startsWith("lib/") || !name.endsWith(".so")) continue;
                int slash = name.indexOf('/', 4);
                if (slash < 0 || name.indexOf('/', slash + 1) >= 0) continue;
                hasLibraries = true;
                String abi = name.substring(4, slash);
                for (String candidate : supported) if (abi.equals(candidate)) return true;
            }
        }
        return !hasLibraries;
    }

    private static String checkTargets(Context context, String oldPkg, String newPkg) {
        ApplicationInfo old = installed(context, oldPkg);
        if (old == null || oldPkg.equals(context.getPackageName()) || newPkg.equals(context.getPackageName())
                || (old.flags & (ApplicationInfo.FLAG_SYSTEM | ApplicationInfo.FLAG_UPDATED_SYSTEM_APP)) != 0)
            return "denied";
        if (!newPkg.equals(oldPkg) && installed(context, newPkg) != null) return "alreadyInstalled";
        return "ready";
    }

    static Map<String, String> handle(Context context, String method, String path, String oldPkg,
                                      String expectedPkg) throws Exception {
        File apk = new File(path).getCanonicalFile();
        if (!context.getCacheDir().getCanonicalFile().equals(apk.getParentFile())
                || !apk.getName().startsWith("selected-document-") || !apk.getName().endsWith(".apk")
                || !apk.isFile() || apk.length() == 0 || apk.length() > MAX_BYTES
                || !TvCleanerPolicy.packageId(oldPkg)) return Map.of("status", "invalidApk");
        var pm = context.getPackageManager();
        var info = pm.getPackageArchiveInfo(apk.getPath(), 0);
        if (info == null || info.applicationInfo == null || !TvCleanerPolicy.packageId(info.packageName)
                || info.applicationInfo.minSdkVersion > Build.VERSION.SDK_INT
                || !compatibleLibraries(apk, Build.SUPPORTED_ABIS)
                || (info.applicationInfo.flags & ApplicationInfo.FLAG_TEST_ONLY) != 0)
            return Map.of("status", "invalidApk");
        String pkg = info.packageName;
        String status = checkTargets(context, oldPkg, pkg);
        if (!status.equals("ready")) return Map.of("status", status);
        if ("inspectReplacementApk".equals(method)) {
            info.applicationInfo.sourceDir = info.applicationInfo.publicSourceDir = apk.getPath();
            return Map.of("status", "ready", "package", pkg, "name", info.applicationInfo.loadLabel(pm).toString());
        }
        try {
            if (!pkg.equals(expectedPkg) || VerifiedApkSigners.read(apk, Build.VERSION.SDK_INT).length == 0)
                return Map.of("status", "invalidApk");
        } catch (Exception invalid) { return Map.of("status", "invalidApk"); }
        return Map.of("status", replace(context, apk, oldPkg, pkg));
    }

    static String replace(Context context, File apk, String oldPkg, String pkg) {
        boolean connected = false;
        boolean removalRequested = false;
        boolean removed = false;
        try (var adb = LocalAdbSessions.get(context).manual.open(5000, 120000)) {
            connected = true;
            int user = Integer.parseInt(adb.execute("am get-current-user").trim());
            String own = context.getPackageName();
            if (user < 0 || !TvCleanerPolicy.packageId(own) ||
                    !AdbLauncherPolicy.lines(adb.execute("pm list packages --user " + user + " -U " + own))
                        .contains("package:" + own + " uid:" + Process.myUid())) return "denied";
            var match = SESSION.matcher(adb.execute("pm install-create -R --user " + user
                + " --pkg " + pkg + " -S " + apk.length()).trim());
            if (!match.matches()) return "operation_failed";
            int session = Integer.parseInt(match.group(1));
            boolean committed = false;
            try {
                if (!adb.writeInstallSession(session, apk).trim().startsWith("Success")) return "operation_failed";
                String targets = checkTargets(context, oldPkg, pkg);
                if (!targets.equals("ready")) return targets;
                removalRequested = true;
                if (!adb.execute("pm uninstall --user " + user + " " + oldPkg).trim().equals("Success"))
                    return "denied";
                removed = true;
                committed = adb.execute("pm install-commit " + session).trim().equals("Success");
                return committed ? "success" : "partial";
            } finally {
                if (!committed) {
                    try { adb.execute("pm install-abandon " + session); }
                    catch (Exception ignored) { /* Android also expires abandoned sessions. */ }
                }
            }
        } catch (dadb.AdbAuthException denied) { return "authorization"; }
        catch (LocalAdbSession.UnsupportedIdentity denied) { return "denied"; }
        catch (Exception failure) {
            if (removed) return "partial";
            if (removalRequested) return installed(context, oldPkg) == null ? "partial" : "operation_failed";
            return connected ? "operation_failed" : "unavailable";
        }
    }
}
