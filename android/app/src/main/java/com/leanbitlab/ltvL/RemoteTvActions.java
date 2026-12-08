package com.leanbitlab.ltvL;

import android.content.Context;
import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.media.AudioManager;
import android.media.tv.TvContract;
import android.provider.Settings;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Objects;

final class RemoteTvActions {
    static final ComponentName TV_SETTINGS =
        new ComponentName("com.android.tv.settings", "com.android.tv.settings.MainSettings");
    static final ComponentName XIAOMI_PICTURE_SETTINGS =
        new ComponentName("com.android.tv.settings", "com.xiaomi.mitv.settings.picture.PictureActivity");
    private static final ComponentName TCL_EPG = new ComponentName("com.tcl.tv", "com.tcl.player.TVActivity");
    static final String TCL_EPG_COMMAND = "am start -a android.intent.action.VIEW -d 'app://com.tcl.tv/epg' -n "
        + TCL_EPG.flattenToString();
    private static final List<String> ACTIONS = List.of(
        "live_tv", "display_settings", "wifi_settings", "bluetooth_settings", "mute",
        "sound_settings", "manage_apps_settings", "storage_settings", "accessibility_settings", "captioning_settings");

    static List<String> available(Context context) {
        var available = new ArrayList<String>();
        for (String action : ACTIONS) {
            try {
                if (action.equals("mute") ? mutableAudio(context) != null : !activities(context, action).isEmpty()) {
                    available.add(action);
                }
            } catch (RuntimeException unavailable) { /* Keep other actions on this firmware. */ }
        }
        if (tclEpgAvailable(context)) available.add("tcl_epg");
        return available;
    }

    static boolean tclEpgAvailable(Context context) {
        try {
            ActivityInfo info = context.getPackageManager().getActivityInfo(TCL_EPG, 0);
            return info.enabled && info.applicationInfo.enabled
                && (info.applicationInfo.flags & (ApplicationInfo.FLAG_SYSTEM | ApplicationInfo.FLAG_UPDATED_SYSTEM_APP)) != 0;
        } catch (PackageManager.NameNotFoundException | RuntimeException unavailable) {
            return false;
        }
    }

    static boolean open(Context context, String action) {
        for (Intent intent : activities(context, action)) {
            if (start(context, intent)) return true;
        }
        return false;
    }

    static boolean openAccessibilitySettings(Context context) {
        Intent intent = new Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        try {
            ComponentName target = intent.resolveActivity(context.getPackageManager());
            // Android TV may resolve the action to a stub that only displays an unsupported-action toast.
            if ((target == null || !"com.google.android.tv.frameworkpackagestubs".equals(target.getPackageName()))
                && start(context, intent)) return true;
        } catch (RuntimeException unavailable) {
            // Try the general settings if the direct route cannot be resolved or opened.
        }
        try {
            return openSettings(context);
        } catch (RuntimeException unavailable) {
            return false;
        }
    }

    static boolean openSettings(Context context) {
        return launchSettings(context, null).result() == LaunchResult.STARTED;
    }

    record SettingsLaunch(String route, LaunchResult result) {}

    static SettingsLaunch launchSettings(Context context, String targetPackage) {
        Intent settings = new Intent(Settings.ACTION_SETTINGS).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        if (targetPackage != null) settings.setPackage(targetPackage);
        LaunchResult result = tryStartActivity(context, settings);
        if (result != LaunchResult.STARTED && (targetPackage == null || TV_SETTINGS.getPackageName().equals(targetPackage))
                && tvSettingsActivity(context) != null) {
            Intent component = new Intent().setComponent(TV_SETTINGS).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            return new SettingsLaunch("settings_component", tryStartActivity(context, component));
        }
        return new SettingsLaunch("settings_action", result);
    }

    static ActivityInfo settingsActivity(Context context) {
        ActivityInfo info = new Intent(Settings.ACTION_SETTINGS).resolveActivityInfo(context.getPackageManager(), 0);
        return info != null ? info : tvSettingsActivity(context);
    }

    static boolean isSettingsPackage(Context context, String targetPackage) {
        try {
            ActivityInfo info = settingsActivity(context);
            return (info != null && targetPackage.equals(info.packageName) && enabledSystemActivity(context, info))
                || (TV_SETTINGS.getPackageName().equals(targetPackage) && tvSettingsActivity(context) != null);
        } catch (RuntimeException unavailable) {
            return false;
        }
    }

    private static ActivityInfo tvSettingsActivity(Context context) {
        return systemActivity(context, TV_SETTINGS);
    }

    enum LaunchResult {
        STARTED, NO_LAUNCH_INTENT, ACTIVITY_NOT_FOUND, SECURITY_EXCEPTION;

        String code() { return name().toLowerCase(Locale.ROOT); }
    }

    static LaunchResult tryStartActivity(Context context, Intent intent) {
        try {
            context.startActivity(intent);
            return LaunchResult.STARTED;
        } catch (android.content.ActivityNotFoundException unavailable) {
            return LaunchResult.ACTIVITY_NOT_FOUND;
        } catch (SecurityException unavailable) {
            return LaunchResult.SECURITY_EXCEPTION;
        }
    }

    private static boolean start(Context context, Intent intent) {
        return tryStartActivity(context, intent) == LaunchResult.STARTED;
    }

    static boolean toggleMute(Context context) {
        AudioManager audio = mutableAudio(context);
        if (audio == null) return false;
        audio.adjustStreamVolume(AudioManager.STREAM_MUSIC, AudioManager.ADJUST_TOGGLE_MUTE, 0);
        return true;
    }

    private static AudioManager mutableAudio(Context context) {
        AudioManager audio = context.getSystemService(AudioManager.class);
        return audio == null || audio.isVolumeFixed() ? null : audio;
    }

    static Intent request(String action) {
        return switch (action) {
            case "display_settings" -> new Intent(Settings.ACTION_DISPLAY_SETTINGS);
            case "wifi_settings" -> new Intent(Settings.ACTION_WIFI_SETTINGS);
            case "bluetooth_settings" -> new Intent(Settings.ACTION_BLUETOOTH_SETTINGS);
            case "sound_settings" -> new Intent(Settings.ACTION_SOUND_SETTINGS);
            case "manage_apps_settings" -> new Intent(Settings.ACTION_MANAGE_APPLICATIONS_SETTINGS);
            case "storage_settings" -> new Intent(Settings.ACTION_INTERNAL_STORAGE_SETTINGS);
            case "accessibility_settings" -> new Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS);
            case "captioning_settings" -> new Intent(Settings.ACTION_CAPTIONING_SETTINGS);
            case "live_tv" -> new Intent(Intent.ACTION_VIEW).setType(TvContract.Channels.CONTENT_TYPE);
            default -> null;
        };
    }

    private static List<Intent> activities(Context context, String action) {
        Intent intent = request(action);
        if (intent == null) return List.of();
        var result = new ArrayList<Intent>();
        if ("live_tv".equals(action)) result.addAll(TvInputLaunch.tclTunerRoutes(context));
        if ("display_settings".equals(action) && systemActivity(context, XIAOMI_PICTURE_SETTINGS) != null) {
            result.add(new Intent().setComponent(XIAOMI_PICTURE_SETTINGS).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
        }
        PackageManager packages = context.getPackageManager();
        packages.queryIntentActivities(intent,
                PackageManager.MATCH_DEFAULT_ONLY | PackageManager.MATCH_SYSTEM_ONLY).stream()
            .map(match -> match.activityInfo)
            .filter(Objects::nonNull)
            .filter(info -> accessible(context, info))
            .findFirst()
            .ifPresent(info -> result.add(intent.setClassName(info.packageName, info.name)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)));
        return result;
    }

    private static ActivityInfo systemActivity(Context context, ComponentName component) {
        try {
            ActivityInfo info = context.getPackageManager().getActivityInfo(component, 0);
            return enabledSystemActivity(context, info) ? info : null;
        } catch (PackageManager.NameNotFoundException unavailable) {
            return null;
        }
    }

    private static boolean enabledSystemActivity(Context context, ActivityInfo info) {
        return info.enabled && info.applicationInfo != null && info.applicationInfo.enabled
            && (info.applicationInfo.flags & (ApplicationInfo.FLAG_SYSTEM | ApplicationInfo.FLAG_UPDATED_SYSTEM_APP)) != 0
            && accessible(context, info);
    }

    private static boolean accessible(Context context, ActivityInfo info) {
        return info.exported && (info.permission == null
            || context.checkSelfPermission(info.permission) == PackageManager.PERMISSION_GRANTED);
    }
}
