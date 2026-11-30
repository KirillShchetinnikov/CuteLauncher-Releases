package com.leanbitlab.ltvL;

import android.content.SharedPreferences;
import androidx.annotation.Nullable;
import java.time.ZoneId;
import java.time.Instant;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/** The Home and quick panel engines share these observations in the Android process. */
final class RemoteBatteryHistory {
    private RemoteBatteryHistory() {}

    static synchronized void attach(SharedPreferences prefs, Map<String, Object> snapshot,
                                    @Nullable String id, @Nullable String address, @Nullable String name,
                                    @Nullable Integer level, long now) {
        boolean lastDevice = id == null;
        if (lastDevice) id = prefs.getString("lastDevice", null);
        if (id == null || id.isEmpty()) return;
        // Android can expose keyboard and consumer-control inputs for one Bluetooth remote.
        if (!lastDevice) {
            String inputKey = "input/" + id;
            String knownId = prefs.getString(inputKey, null);
            id = address != null ? "bluetooth/" + address : knownId != null ? knownId : inputKey;
            if (level != null && address != null && !id.equals(knownId)) {
                var edit = prefs.edit().putString(inputKey, id);
                String prior = prefs.getString("device/" + inputKey, null);
                if (prior != null && !prefs.contains("device/" + id)) {
                    edit.putString("device/" + id, prior).remove("device/" + inputKey);
                }
                edit.apply();
            }
        }
        String key = "device/" + id;
        String saved = prefs.getString(key, null);
        try {
            JSONObject data;
            try {
                data = saved == null ? new JSONObject() : new JSONObject(saved);
            } catch (JSONException unreadable) {
                data = new JSONObject();
            }
            if (level != null && !lastDevice) {
                int day = Math.toIntExact(Instant.ofEpochMilli(now).atZone(ZoneId.systemDefault())
                    .toLocalDate().toEpochDay());
                observe(data, day, level, now);
                data.put("name", name);
                String encoded = data.toString();
                boolean changedDevice = !id.equals(prefs.getString("lastDevice", null));
                if (!encoded.equals(saved) || changedDevice) {
                    var edit = prefs.edit();
                    if (!encoded.equals(saved)) edit.putString(key, encoded);
                    if (changedDevice) edit.putString("lastDevice", id);
                    edit.apply();
                }
                saved = encoded;
            }
            if (saved != null && data.has("points")) snapshot.put("history", saved);
        } catch (JSONException ignored) {
            // An unreadable optional history must never hide the live battery level.
        }
    }

    private static void startCycle(JSONObject data, int day, int level) throws JSONException {
        data.put("startDay", day).put("startLevel", level).put("since", day)
            .put("low", level).put("drops", 0);
        data.remove("lastDrop");
        data.remove("riseTime");
        data.remove("riseDay");
        data.remove("riseLevel");
    }

    private static void observe(JSONObject data, int day, int level, long now) throws JSONException {
        JSONArray points = data.optJSONArray("points");
        if (points == null) points = new JSONArray();
        JSONArray last = points.optJSONArray(points.length() - 1);
        if (last != null && last.getInt(0) > day) return;
        if (last == null) startCycle(data, day, level);
        int low = data.getInt("low");
        if (level >= low + 5) {
            if (!data.has("riseTime") || now < data.getLong("riseTime")) {
                data.put("riseTime", now).put("riseDay", day).put("riseLevel", level);
            } else if (now - data.getLong("riseTime") >= 60_000) {
                // Two panel engines can report the very same read seconds apart.
                int firstRise = data.getInt("riseLevel");
                if (level > firstRise) startCycle(data, day, level);
                else startCycle(data, data.getInt("riseDay"), firstRise);
            }
        } else {
            data.remove("riseTime");
            data.remove("riseDay");
            data.remove("riseLevel");
        }
        if (level < data.getInt("low")) {
            data.put("low", level);
            if (data.optInt("lastDrop", -1) != day) {
                data.put("drops", data.getInt("drops") + 1).put("lastDrop", day);
            }
        }
        if (last != null && last.getInt(1) != level) data.put("since", day);
        while (points.length() > 0 && points.getJSONArray(0).getInt(0) <= day - 56) {
            points.remove(0);
        }
        var point = new JSONArray().put(day).put(level);
        if (last != null && last.getInt(0) == day) points.put(points.length() - 1, point);
        else points.put(point);
        data.put("points", points);
    }
}
