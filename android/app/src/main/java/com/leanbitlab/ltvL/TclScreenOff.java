package com.leanbitlab.ltvL;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.Build;
import java.util.regex.Pattern;

/** Entry point for the firmware's own Audio Only countdown. */
final class TclScreenOff {
    private static final String ACTION = "com.tcl.settings.SHOW_WINDOW";
    private static final ComponentName SERVICE = new ComponentName(
        "com.android.tv.settings", "com.tcl.settings.ShowWindowService");
    private static final String TYPE = "Type";
    private static final String AUDIO_ONLY = "AudioOnly";
    static final String SHELL_COMMAND = "am startservice -a " + ACTION + " -n "
        + SERVICE.flattenToShortString() + " --es " + TYPE + " " + AUDIO_ONLY;
    static final String POWER_STATE_COMMAND = "dumpsys -t 2 power | grep -E '^  m(Wakefulness|LastSleepTime|LastSleepReason)='";
    private static final Pattern NON_INTERACTIVE = Pattern.compile("(?m)^ *mWakefulness=(?:Asleep|Dozing)$");
    private static final Pattern SLEEP_REASON = Pattern.compile("(?m)^ *mLastSleepReason=(\\S+)$");
    private static final Pattern LAST_SLEEP_TIME = Pattern.compile("(?m)^ *mLastSleepTime=(\\d{1,18})\\b");

    static Intent intent() {
        return new Intent(ACTION).setComponent(SERVICE).putExtra(TYPE, AUDIO_ONLY);
    }

    static boolean available(Context context) {
        if (!isTcl()) return false;
        var resolved = context.getPackageManager().resolveService(intent(), PackageManager.MATCH_SYSTEM_ONLY);
        return resolved != null && resolved.serviceInfo.exported && resolved.serviceInfo.permission == null;
    }

    static boolean isTcl() {
        return "TCL".equalsIgnoreCase(Build.MANUFACTURER);
    }

    static boolean isAudioOnlyPowerState(String dump) {
        // After a wake the last sleep reason can still be only_screen_off.
        return NON_INTERACTIVE.matcher(dump).find() && wasAudioOnly(dump);
    }

    static boolean wasAudioOnly(String dump) {
        var reason = SLEEP_REASON.matcher(dump);
        return reason.find() && reason.group(1).equals("only_screen_off");
    }

    static boolean sleptSince(String dump, long armedUptime) {
        if (armedUptime < 0) return false;
        var reason = SLEEP_REASON.matcher(dump);
        var sleep = LAST_SLEEP_TIME.matcher(dump);
        return reason.find() && !reason.group(1).equals("only_screen_off")
            && sleep.find() && Long.parseLong(sleep.group(1)) > armedUptime;
    }
}
