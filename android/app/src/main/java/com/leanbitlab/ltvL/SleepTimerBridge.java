package com.leanbitlab.ltvL;

import android.accessibilityservice.AccessibilityService;
import android.app.Activity;
import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.os.SystemClock;
import android.provider.Settings;
import java.io.File;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import dadb.AdbKeyPair;
import dadb.Dadb;
import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.MethodChannel;

/** One-shot elapsed-time alarm, independent of Flutter and the foreground app. */
final class SleepTimerBridge {
    private static final String ARMED_UPTIME = "armedUptime";
    private static final long STALE_DELIVERY = Long.MIN_VALUE;
    static SharedPreferences prefs(Context c) { return c.getSharedPreferences("sleep_timer", 0); }
    private static AlarmManager alarms(Context c) { return c.getSystemService(AlarmManager.class); }
    private static int boot(Context c) { return Settings.Global.getInt(c.getContentResolver(), Settings.Global.BOOT_COUNT, -1); }
    private static PendingIntent alarm(Context c, long deadline) {
        return PendingIntent.getBroadcast(c, 0,
            new Intent(c, SleepTimerReceiver.class).putExtra("deadline", deadline),
            PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
    }
    static synchronized void cancel(Context c) {
        alarms(c).cancel(alarm(c, 0));
        // Explicit removal delivers the deadline change to listeners on Android 9 and 10.
        prefs(c).edit().remove("deadline").remove("boot").remove("error").remove("firing").remove(ARMED_UPTIME).commit();
    }
    static void observeStandby(Context application) {
        var receiver = new BroadcastReceiver() {
            @Override public void onReceive(Context context, Intent intent) {
                long deadline = activeDeadline(application);
                if (deadline == 0) return;
                if (!TclScreenOff.isTcl()) {
                    cancelPending(application, deadline);
                    return;
                }
                PendingResult result = goAsync();
                new Thread(() -> {
                    try {
                        if (!TclScreenOff.wasAudioOnly(readTclPowerState(application)))
                            cancelPending(application, deadline);
                    } finally { result.finish(); }
                }, "SleepTimerStandby").start();
            }
        };
        IntentFilter filter = new IntentFilter(Intent.ACTION_SCREEN_OFF);
        if (Build.VERSION.SDK_INT >= 33) application.registerReceiver(receiver, filter, Context.RECEIVER_NOT_EXPORTED);
        else application.registerReceiver(receiver, filter);
    }
    private static synchronized void cancelPending(Context c, long deadline) {
        if (deadline == activeDeadline(c)) cancel(c);
    }
    private static boolean exact(Context c) {
        return Build.VERSION.SDK_INT < 31 || alarms(c).canScheduleExactAlarms();
    }
    static synchronized long activeDeadline(Context c) {
        var p = prefs(c);
        long deadline = p.getLong("deadline", 0);
        return deadline > 0 && p.getInt("boot", -2) == boot(c) ? deadline : 0;
    }
    static synchronized Map<String, Object> state(Context c) {
        SharedPreferences p = prefs(c);
        if (p.getLong("deadline", 0) != 0 && p.getInt("boot", -2) != boot(c)) cancel(c);
        return Map.of("remainingMs", Math.max(0, p.getLong("deadline", 0) - SystemClock.elapsedRealtime()),
            "exactAllowed", exact(c), "error", p.getString("error", ""));
    }
    static Runnable register(Context activity, BinaryMessenger messenger, ExecutorService executor) {
        Context c = activity.getApplicationContext();
        var channel = new MethodChannel(messenger, "cutelauncher/sleep_timer");
        SharedPreferences.OnSharedPreferenceChangeListener changes = (preferences, key) -> {
            if ("deadline".equals(key)) channel.invokeMethod("changed", null);
        };
        prefs(c).registerOnSharedPreferenceChangeListener(changes);
        channel.setMethodCallHandler((call, result) -> {
            switch (call.method) {
                case "state" -> result.success(state(c));
                case "cancel" -> { cancel(c); result.success(state(c)); }
                case "requestExact" -> {
                    try {
                        if (Build.VERSION.SDK_INT >= 31) activity.startActivity(new Intent(
                            Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM, Uri.parse("package:" + c.getPackageName())));
                        result.success(true);
                    } catch (RuntimeException e) { result.success(false); }
                }
                case "start", "startTest", "startDuration" -> {
                    boolean test = call.method.equals("startTest");
                    Object raw = call.argument(call.method.equals("startDuration") ? "seconds" : "minutes");
                    if (!test && !(raw instanceof Integer || raw instanceof Long)) {
                        result.error("INVALID", "Invalid duration", null); return;
                    }
                    long seconds = test ? 30L : ((Number) raw).longValue();
                    if (!test && call.method.equals("start")) {
                        if (seconds <= 0 || seconds > 3599999999L / 60) {
                            result.error("INVALID", "Invalid duration", null); return;
                        }
                        seconds *= 60;
                    }
                    if (!SleepTimerPolicy.validSeconds(seconds)) {
                        result.error("INVALID", "Invalid duration", null); return;
                    }
                    long duration = seconds;
                    executor.execute(() -> {
                        final String failure = startDuration(c, duration);
                        new Handler(Looper.getMainLooper()).post(() -> {
                            if (failure.isEmpty()) result.success(state(c));
                            else result.error(failure, "Sleep timer unavailable", null);
                        });
                    });
                }
                default -> result.notImplemented();
            }
        });
        return () -> prefs(c).unregisterOnSharedPreferenceChangeListener(changes);
    }
    static String startPreset(Context c, String id) {
        try {
            String config = c.getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
                .getString("flutter.sleep_timer_configuration", null);
            long seconds = presetSeconds(config, id);
            if (!SleepTimerPolicy.validSeconds(seconds)) return "unavailable";
            String error = startDuration(c, seconds);
            if (!error.isEmpty()) return error;
            return "success";
        } catch (RuntimeException | org.json.JSONException malformed) {
            return "unavailable";
        }
    }
    static long presetSeconds(String config, String id) throws org.json.JSONException {
        if (config == null) {
            for (int seconds : new int[]{30, 600, 1200, 1800, 2400, 3000, 3600, 5400, 7200, 10800, 14400, 18000, 21600})
                if (id.equals("default_" + seconds)) return seconds;
            return 0;
        }
        var presets = new org.json.JSONObject(config).getJSONArray("presets");
        for (int i = 0; i < presets.length(); i++) {
            var preset = presets.getJSONObject(i);
            if (id.equals(preset.getString("id"))) return preset.getLong("seconds");
        }
        return 0;
    }
    private static String startDuration(Context c, long seconds) {
        String error = "";
        try {
            if (!exact(c)) error = "exact";
            else if (!LauncherAccessibilityService.canSleep() && !adb(c, 0, false)) error = "access";
            if (error.isEmpty()) start(c, seconds * 1000L);
        } catch (Exception | LinkageError e) {
            NativeShellDiagnostics.failure("sleepTimer", e);
            error = "unavailable";
        }
        return error;
    }

    private static synchronized void start(Context c, long delayMillis) {
        long deadline = SystemClock.elapsedRealtime() + delayMillis;
        long old = prefs(c).getLong("deadline", 0);
        long oldArmedUptime = prefs(c).getLong(ARMED_UPTIME, -1);
        if (!prefs(c).edit().putLong("deadline", deadline).putLong(ARMED_UPTIME, SystemClock.uptimeMillis())
                .putInt("boot", boot(c)).remove("error").remove("firing").commit())
            throw new IllegalStateException("Cannot save timer");
        try { alarms(c).setExactAndAllowWhileIdle(AlarmManager.ELAPSED_REALTIME_WAKEUP, deadline, alarm(c, deadline)); }
        catch (RuntimeException e) {
            prefs(c).edit().putLong("deadline", old).putLong(ARMED_UPTIME, oldArmedUptime).commit();
            alarm(c, old); // Restore extras of the previous PendingIntent as well.
            throw e;
        }
    }
    private static synchronized long claim(Context c, long deadline) {
        SharedPreferences p = prefs(c);
        if (!SleepTimerPolicy.due(p.getLong("deadline", 0), deadline,
                p.getInt("boot", -2), boot(c), SystemClock.elapsedRealtime())) return STALE_DELIVERY;
        long armedUptime = p.getLong(ARMED_UPTIME, -1);
        return p.edit().remove("deadline").putLong("firing", deadline).commit() ? armedUptime : STALE_DELIVERY;
    }
    static void expire(Context c, long deadline, Runnable done) {
        new Handler(Looper.getMainLooper()).post(() -> {
            long armedUptime = claim(c, deadline);
            if (armedUptime == STALE_DELIVERY) { done.run(); return; }
            PowerManager power = c.getSystemService(PowerManager.class);
            boolean checkAudioOnly = !power.isInteractive();
            boolean tcl = TclScreenOff.isTcl();
            if (!tcl && (checkAudioOnly || LauncherAccessibilityService.sleep())) {
                finish(c, deadline, ""); done.run(); return;
            }
            Thread worker = new Thread(() -> {
                try {
                    // TCL may only deliver the alarm after wake, when the process missed SCREEN_OFF.
                    boolean standbyAfterArming = tcl && !checkAudioOnly && armedUptime >= 0
                        && TclScreenOff.sleptSince(readTclPowerState(c), armedUptime);
                    boolean useInteractiveSleep = !checkAudioOnly && power.isInteractive();
                    boolean ok = standbyAfterArming || !isFiring(c, deadline) || (!tcl && !useInteractiveSleep)
                        || (tcl && useInteractiveSleep && LauncherAccessibilityService.sleep())
                        || adb(c, deadline, tcl && !useInteractiveSleep);
                    finish(c, deadline, ok ? "" : "access");
                } catch (Exception | LinkageError e) {
                    NativeShellDiagnostics.failure("sleepTimer", e);
                    finish(c, deadline, "unavailable");
                }
                finally { done.run(); }
            }, "SleepTimerPower");
            worker.start();
        });
    }
    private static synchronized void finish(Context c, long deadline, String error) {
        if (isFiring(c, deadline))
            prefs(c).edit().remove("firing").remove(ARMED_UPTIME).putString("error", error).commit();
    }
    private static boolean isFiring(Context c, long deadline) {
        return prefs(c).getLong("firing", 0) == deadline;
    }
    private static Dadb openAdb(Context c) throws Exception {
        File privateKey = new File(c.getNoBackupFilesDir(), "adb/private-key");
        File publicKey = new File(c.getNoBackupFilesDir(), "adb/public-key");
        if (!privateKey.exists() || !publicKey.exists()) return null;
        int port = c.getSharedPreferences("adb_connection", 0).getInt("port", 5555);
        return Dadb.create("127.0.0.1", port, AdbKeyPair.read(privateKey, publicKey), 2000, 3000);
    }
    private static boolean authorized(Context c, Dadb adb) throws Exception {
        var user = NativeShellDiagnostics.execute(adb, "id -u", "sleepTimer");
        return user.getExitCode() == 0 && AdbShellIdentity.supported(c, user.getOutput().trim());
    }
    private static String readTclPowerState(Dadb adb) throws Exception {
        var state = NativeShellDiagnostics.execute(adb, TclScreenOff.POWER_STATE_COMMAND, "sleepTimer");
        return state.getExitCode() == 0 ? state.getOutput() : "";
    }
    private static String readTclPowerState(Context c) {
        try (Dadb adb = openAdb(c)) {
            return adb != null && authorized(c, adb) ? readTclPowerState(adb) : "";
        } catch (Exception | LinkageError failure) {
            NativeShellDiagnostics.failure("sleepTimer", failure);
            return "";
        }
    }
    private static boolean adb(Context c, long deadline, boolean checkAudioOnly) throws Exception {
        boolean audioOnlyConfirmed = false;
        try (Dadb adb = openAdb(c)) {
            if (adb == null) {
                if (checkAudioOnly) return true;
                throw new IllegalStateException("ADB keys unavailable");
            }
            if (!authorized(c, adb)) return checkAudioOnly;
            if (deadline == 0) return true;
            if (checkAudioOnly) {
                if (!TclScreenOff.isAudioOnlyPowerState(readTclPowerState(adb))) return true;
                audioOnlyConfirmed = true;
            }
            if (!isFiring(c, deadline)) return true;
            if (checkAudioOnly) {
                if (c.getSystemService(PowerManager.class).isInteractive() || LauncherAccessibilityService.sleep()) return true;
                // TCL ignores synthetic SLEEP keys in Audio Only; the lock action invokes standby directly.
                String command = "cmd accessibility call-system-action " + AccessibilityService.GLOBAL_ACTION_LOCK_SCREEN;
                return NativeShellDiagnostics.execute(adb, command, "sleepTimer").getExitCode() == 0;
            }
            return NativeShellDiagnostics.execute(adb, "input keyevent KEYCODE_SLEEP", "sleepTimer").getExitCode() == 0;
        } catch (Exception | LinkageError failure) {
            if (!checkAudioOnly || audioOnlyConfirmed) throw failure;
            NativeShellDiagnostics.failure("sleepTimer", failure);
            return true;
        }
    }
}
