package com.leanbitlab.ltvL;

import java.net.URI;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/** Device-local mappings. Essential navigation is protected; Home allows hold only. */
final class RemoteMappingConfiguration {
    record Step(String action, String target, long delayMillis) {
        static Step parse(Map<?, ?> row, long delayMillis) {
            if (!(row.get("action") instanceof String storedAction)
                    || !(row.get("target") instanceof String target)) throw new IllegalArgumentException();
            String action = switch (storedAction) {
                case "diagnostics_start", "diagnostics_save" -> "diagnostics_toggle";
                default -> storedAction;
            };
            if (!ACTIONS.contains(action)) throw new IllegalArgumentException();
            boolean validTarget = switch (action) {
                case "pause" -> pauseMillis(target) > 0;
                case "app" -> target.matches("[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z0-9_]+)+");
                case "webhook" -> webhook(target);
                case "adb_shell" -> adbTarget(target);
                case "hdmi", "sleep_timer" -> validIdentifier(target);
                default -> target.isEmpty();
            };
            if (!validTarget)
                throw new IllegalArgumentException();
            return new Step(action, target, delayMillis);
        }
        Map<String, Object> toMap() {
            Number seconds;
            if (delayMillis % 1000 == 0) seconds = (int)(delayMillis / 1000);
            else seconds = delayMillis / 1000.0;
            return Map.of("action", action, "target", target, "delaySeconds", seconds);
        }
    }
    record Binding(int keyCode, boolean enabled, List<Step> steps, String trigger, String name) {
        Binding { steps = List.copyOf(steps); }
        Binding(int keyCode, boolean enabled, String action, String target, String trigger, String name) {
            this(keyCode, enabled, List.of(new Step(action, target, 0)), trigger, name);
        }
        String action() { return steps.get(0).action(); }
        String target() { return steps.get(0).target(); }
        boolean contains(String action) { return steps.stream().anyMatch(step -> step.action().equals(action)); }
        Binding(int keyCode, boolean enabled, String action, String target, String trigger) { this(keyCode, enabled, action, target, trigger, ""); }
        Binding(int keyCode, boolean enabled, String action, String target) { this(keyCode, enabled, action, target, "press"); }
        String slot() { return keyCode + ":" + trigger; }
        Map<String, Object> toMap() {
            var row = new LinkedHashMap<String, Object>(Map.of("keyCode", keyCode, "enabled", enabled,
                "action", action(), "target", target(), "trigger", trigger, "name", name));
            if (steps.size() > 1) {
                var following = new ArrayList<Map<String, Object>>();
                for (int i = 1; i < steps.size(); i++) following.add(steps.get(i).toMap());
                row.put("following", following);
            }
            return row;
        }
    }
    static final Set<String> ACTIONS = Set.of("app", "home", "back", "webhook", "panel", "recents", "all_apps", "ignore",
        "pause", "dpad_up", "dpad_down", "dpad_left", "dpad_right", "dpad_center",
        "settings", "menu", "info", "page_up", "page_down", "copy", "paste", "channel_up", "channel_down", "last_channel",
        "media_play_pause", "media_play", "media_pause", "media_stop", "media_next", "media_previous", "media_rewind", "media_fast_forward",
        "media_record", "media_audio_track", "captions",
        "prog_green", "prog_red", "prog_blue", "prog_yellow",
        "media_play_pause_adb", "media_play_adb", "media_pause_adb", "media_stop_adb",
        "media_next_adb", "media_previous_adb", "media_rewind_adb",
        "media_fast_forward_adb", "media_record_adb",
        "sleep", "sleep_immediate", "reboot", "reboot_immediate", "shutdown", "black_overlay", "tcl_screen_off", "hdmi", "live_tv",
        "display_settings", "wifi_settings", "bluetooth_settings", "sound_settings", "manage_apps_settings",
        "storage_settings", "accessibility_settings", "captioning_settings", "mute", "toggle_night_mode", "tcl_epg",
        "adb_shell", "screenshot", "sleep_timer", "diagnostics_toggle", "launcher_update");
    static long pauseMillis(String target) {
        switch (target) {
            case "0.1": return 100;
            case "0.3": return 300;
            case "0.5": return 500;
        }
        try {
            int seconds = Integer.parseInt(target);
            return seconds > 0 && Integer.toString(seconds).equals(target) ? seconds * 1000L : -1;
        }
        catch (NumberFormatException invalid) { return -1; }
    }
    static boolean adbTarget(String target) {
        return target.length() <= 4096
            && target.chars().anyMatch(c -> !Character.isWhitespace(c) && !Character.isSpaceChar(c))
            && target.chars().noneMatch(c -> Character.isISOControl(c) && c != '\n' && c != '\t');
    }
    private static boolean validIdentifier(String target) {
        return !target.trim().isEmpty() && target.length() <= 512
            && target.chars().noneMatch(Character::isISOControl);
    }
    static boolean assignable(int code, String trigger) { return assignable(code) || code == 3 && "hold".equals(trigger); }
    final boolean enabled;
    final String volumeMode;
    final int volumePauseSeconds;
    final Map<String, Binding> bindings;
    RemoteMappingConfiguration(boolean enabled, Map<String, Binding> bindings) {
        this(enabled, bindings, "auto", 5);
    }
    RemoteMappingConfiguration(boolean enabled, Map<String, Binding> bindings, String volumeMode, int volumePauseSeconds) {
        this.enabled = enabled;
        this.bindings = Map.copyOf(bindings);
        this.volumeMode = volumeMode;
        this.volumePauseSeconds = volumePauseSeconds;
    }
    static RemoteMappingConfiguration empty() { return new RemoteMappingConfiguration(false, Map.of()); }
    static boolean assignable(int code) {
        return code > 0 && code <= 65535 && !Set.of(3, 4, 19, 20, 21, 22, 23, 24, 25, 26,
            66, 84, 96, 97, 109, 111, 160, 177, 179, 181, 219, 223, 224, 231,
            276, 280, 281, 282, 283).contains(code);
    }
    static boolean webhook(String value) {
        try {
            if (value.length() > 4096 || value.chars().anyMatch(c -> c < 32 || c == 127)) return false;
            URI uri = new URI(value);
            if (uri.getHost() == null || uri.getRawUserInfo() != null || uri.getRawFragment() != null
                    || uri.getPort() == 0 || uri.getPort() > 65535 || uri.getRawPath().isEmpty()) return false;
            if ("https".equalsIgnoreCase(uri.getScheme())) return true;
            if (!"http".equalsIgnoreCase(uri.getScheme())) return false;
            String host = uri.getHost().toLowerCase(java.util.Locale.ROOT);
            if (host.equals("localhost") || host.endsWith(".local") || host.endsWith(".lan")) return true;
            if (!host.matches("[0-9]+\\.[0-9]+\\.[0-9]+\\.[0-9]+")) return false;
            String[] parts = host.split("\\.");
            int a = Integer.parseInt(parts[0]), b = Integer.parseInt(parts[1]);
            for (String part : parts) if (Integer.parseInt(part) > 255) return false;
            return a == 10 || a == 127 || a == 192 && b == 168 || a == 172 && b >= 16 && b <= 31;
        } catch (Exception ignored) { return false; }
    }
    static RemoteMappingConfiguration fromMap(Map<?, ?> source) {
        return fromMap(source, false);
    }
    static RemoteMappingConfiguration fromMap(Map<?, ?> source, boolean migrateStoredIgnore) {
        if (!(source.get("enabled") instanceof Boolean enabled)
                || !(source.get("bindings") instanceof List<?> entries) || entries.size() > 64)
            throw new IllegalArgumentException();
        Map<String, Binding> bindings = new LinkedHashMap<>();
        for (Object entry : entries) {
            if (!(entry instanceof Map<?, ?> row) || !(row.get("keyCode") instanceof Number number)
                    || !(row.get("enabled") instanceof Boolean active)) throw new IllegalArgumentException();
            int code = number.intValue();
            if (row.containsKey("trigger") && !(row.get("trigger") instanceof String)) throw new IllegalArgumentException();
            String trigger = row.containsKey("trigger") ? (String)row.get("trigger") : "press";
            String slot = code + ":" + trigger;
            if (number.doubleValue() != code || !assignable(code, trigger)
                    || !Set.of("press", "hold").contains(trigger) || bindings.containsKey(slot)) throw new IllegalArgumentException();
            var steps = new ArrayList<Step>();
            steps.add(Step.parse(row, 0));
            if (row.containsKey("following")) {
                if (!(row.get("following") instanceof List<?> rest) || rest.size() > 9) throw new IllegalArgumentException();
                for (Object item : rest) {
                    if (!(item instanceof Map<?, ?> step) || !(step.get("delaySeconds") instanceof Number delay))
                        throw new IllegalArgumentException();
                    double seconds = delay.doubleValue();
                    long millis = Math.round(seconds * 1000);
                    if (seconds != millis / 1000.0 || millis < 0 || seconds > Integer.MAX_VALUE ||
                            (millis % 1000 != 0 && pauseMillis(Double.toString(seconds)) < 0))
                        throw new IllegalArgumentException();
                    steps.add(Step.parse(step, millis));
                }
            }
            String name = row.containsKey("name") && row.get("name") instanceof String text ? text : "";
            if (steps.size() > 1 && steps.stream().anyMatch(step -> step.action().equals("ignore"))) {
                if (!migrateStoredIgnore) throw new IllegalArgumentException("Ignore must be the only action");
                steps = withoutRedundantIgnore(steps);
            }
            if (name.length() > 80) throw new IllegalArgumentException();
            bindings.put(slot, new Binding(code, active, steps, trigger, name));
        }
        Object modeValue = source.containsKey("volumeMode") ? source.get("volumeMode") : "auto";
        Object secondsValue = source.containsKey("volumePauseSeconds") ? source.get("volumePauseSeconds") : 5;
        if (!(modeValue instanceof String mode) || !Set.of("off", "auto", "timed", "repeat").contains(mode)
                || !(secondsValue instanceof Number seconds) || seconds.doubleValue() != seconds.intValue()
                || !Set.of(3, 5, 10, 15, 30).contains(seconds.intValue())) throw new IllegalArgumentException();
        return new RemoteMappingConfiguration(enabled, bindings, mode, seconds.intValue());
    }
    private static ArrayList<Step> withoutRedundantIgnore(List<Step> steps) {
        var commands = new ArrayList<Step>();
        long delay = 0;
        for (var step : steps) {
            delay += step.delayMillis();
            if (step.action().equals("ignore")) continue;
            long before = commands.isEmpty() ? 0 : Math.min(Integer.MAX_VALUE * 1000L, delay);
            commands.add(new Step(step.action(), step.target(), before));
            delay = 0;
        }
        if (commands.isEmpty()) commands.add(steps.get(0));
        return commands;
    }
    Binding binding(int code) {
        return binding(code, "press");
    }
    Binding pressBinding(int code) {
        return code == 3 && binding(code, "hold") != null ? new Binding(code, true, "home", "") : binding(code);
    }
    Binding binding(int code, String trigger) {
        Binding binding = bindings.get(code + ":" + trigger);
        return enabled && binding != null && binding.enabled() ? binding : null;
    }
    Map<String, Object> toMap() { return toMap(true); }

    Map<String, Object> toMap(boolean includeLocalCommands) {
        List<Map<String, Object>> rows = new ArrayList<>();
        bindings.values().stream().filter(binding -> includeLocalCommands || !binding.contains("adb_shell"))
            .sorted(java.util.Comparator.comparingInt(Binding::keyCode).thenComparing(Binding::trigger))
            .forEach(binding -> rows.add(binding.toMap()));
        return Map.of("enabled", enabled, "bindings", rows, "volumeMode", volumeMode, "volumePauseSeconds", volumePauseSeconds);
    }
}
