package com.leanbitlab.ltvL;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.PixelFormat;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.util.Map;

/** A capture can finish over another app, even without a visible Flutter engine. */
final class ScreenshotNotice {
    private final Context service;
    private final WindowManager windows;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Runnable expiry = this::close;
    private View card;

    ScreenshotNotice(Context service) {
        this.service = service;
        windows = service.getSystemService(WindowManager.class);
    }

    void show(String path) {
        close();
        String language = service.getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
            .getString("flutter.app_language", "");
        var locale = new Configuration();
        locale.setLocale(LauncherDateFormat.locale(language));
        String title = service.createConfigurationContext(locale).getString(R.string.screenshot_saved);
        if (NotificationPopupBridge.deliver(Map.of("key", "screenshot:" + path, "title", title, "text", path))) return;
        if (!(service instanceof android.accessibilityservice.AccessibilityService)) {
            Toast.makeText(service, title + "\n" + path, Toast.LENGTH_LONG).show();
            return;
        }
        try {
            var style = service.getSharedPreferences("notification_popup_style", Context.MODE_PRIVATE);
            int foreground = style.getInt("foreground", 0xFFF4F5F8);
            float textSize = style.getFloat("textSize", 16);
            var surface = new GradientDrawable();
            surface.setColor(style.getInt("surface", 0xFF1C2029));
            surface.setCornerRadius(dp(style.getFloat("radius", 24)));
            surface.setStroke(dp(1), style.getInt("border", 0x1FF4F5F8));

            var layout = new LinearLayout(service);
            layout.setOrientation(LinearLayout.VERTICAL);
            layout.setBackground(surface);
            layout.setPadding(dp(16), dp(14), dp(16), dp(14));
            layout.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
            var heading = new TextView(service);
            heading.setText(title);
            heading.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
            heading.setTextColor(foreground);
            heading.setTextSize(textSize);
            layout.addView(heading);
            var body = new TextView(service);
            body.setText(path);
            body.setTextDirection(View.TEXT_DIRECTION_LTR);
            body.setTextColor(foreground);
            body.setTextSize(textSize);
            body.setPadding(0, dp(4), 0, 0);
            layout.addView(body);

            var params = new WindowManager.LayoutParams(dp(style.getFloat("width", 360)),
                WindowManager.LayoutParams.WRAP_CONTENT, WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY,
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE | WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE,
                PixelFormat.TRANSLUCENT);
            params.gravity = (style.getBoolean("left", false) ? Gravity.LEFT : Gravity.RIGHT)
                | (style.getBoolean("top", false) ? Gravity.TOP : Gravity.BOTTOM);
            params.x = dp(24);
            params.y = dp(24);
            params.setTitle(title);
            windows.addView(layout, params);
            card = layout;
            main.postDelayed(expiry, 5000);
        } catch (RuntimeException unavailable) {
            Toast.makeText(service, title + "\n" + path, Toast.LENGTH_LONG).show();
        }
    }

    private int dp(float value) {
        return Math.round(value * service.getResources().getDisplayMetrics().density);
    }

    void close() {
        main.removeCallbacks(expiry);
        if (card == null) return;
        try {
            windows.removeViewImmediate(card);
        } catch (IllegalArgumentException ignored) {
            // The accessibility window may already be detached by Android.
        } finally {
            card = null;
        }
    }
}
