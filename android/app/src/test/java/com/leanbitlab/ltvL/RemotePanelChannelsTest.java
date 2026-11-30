package com.leanbitlab.ltvL;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.Notification;
import android.app.PendingIntent;
import android.content.Intent;
import android.os.Looper;
import android.os.PowerManager;
import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.StandardMethodCodec;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.TimeUnit;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import static org.junit.Assert.*;
import static org.robolectric.Shadows.shadowOf;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = {28, 36})
public class RemotePanelChannelsTest {
    private static final String SYSTEM = "cutelauncher/system_status";

    private static final class Messenger implements BinaryMessenger {
        final Map<String, BinaryMessageHandler> handlers = new HashMap<>();
        final ArrayList<MethodCall> events = new ArrayList<>();
        @Override public void send(String channel, ByteBuffer message) {
            if (SYSTEM.equals(channel)) {
                message.flip();
                events.add(StandardMethodCodec.INSTANCE.decodeMethodCall(message));
            }
        }
        @Override public void send(String channel, ByteBuffer message, BinaryReply reply) {
            send(channel, message);
            if (reply != null) reply.reply(null);
        }
        @Override public void setMessageHandler(String channel, BinaryMessageHandler handler) {
            if (handler == null) handlers.remove(channel);
            else handlers.put(channel, handler);
        }
        CompletableFuture<Object> call(String method, Object arguments) {
            return call(SYSTEM, method, arguments);
        }
        CompletableFuture<Object> call(String channel, String method, Object arguments) {
            var handler = handlers.get(channel);
            assertNotNull("The overlay engine must register " + channel, handler);
            var reply = new CompletableFuture<Object>();
            var request = StandardMethodCodec.INSTANCE.encodeMethodCall(new MethodCall(method, arguments));
            request.flip();
            handler.onMessage(request, response -> {
                if (response == null) {
                    reply.completeExceptionally(new AssertionError("Missing system status method"));
                    return;
                }
                response.flip();
                try { reply.complete(StandardMethodCodec.INSTANCE.decodeEnvelope(response)); }
                catch (RuntimeException error) { reply.completeExceptionally(error); }
            });
            return reply;
        }
    }

    @Test public void screenshotButtonUsesSavedDelayWithoutRemappingAndCanRetryAfterFailure() throws Exception {
        var context = org.robolectric.RuntimeEnvironment.getApplication();
        RemoteScreenshotSettings.save(context, Map.of("folder", "/sdcard/Download", "delay", 3));
        var messenger = new Messenger();
        var main = shadowOf(Looper.getMainLooper());
        String channel = "cutelauncher/remote_mappings";
        try (var bridge = new RemoteMappingsBridge(context, messenger, Runnable::run, () -> false)) {
            var first = messenger.call(channel, "takeScreenshot", null);
            var duplicate = messenger.call(channel, "takeScreenshot", null);
            var busy = assertThrows(java.util.concurrent.CompletionException.class, duplicate::join);
            assertEquals("already_requesting", ((io.flutter.plugin.common.FlutterException) busy.getCause()).code);
            main.idleFor(java.time.Duration.ofMillis(2999));
            assertFalse(first.isDone());
            main.idleFor(java.time.Duration.ofMillis(1));
            assertTrue(first.isDone());
            var failed = assertThrows(java.util.concurrent.CompletionException.class, first::join);
            assertEquals("unavailable", ((io.flutter.plugin.common.FlutterException) failed.getCause()).code);
            var retry = messenger.call(channel, "takeScreenshot", null);
            assertFalse(retry.isDone());
        }
    }

    @Test public void openingNotificationSendsItsContentIntentAndDismissesOverlay() throws Exception {
        var listener = Robolectric.buildService(LauncherNotificationListenerService.class).create();
        try (var activity = Robolectric.buildActivity(Activity.class).setup()) {
            var context = activity.get();
            var target = new Intent("com.example.OPEN_EPISODE").putExtra("episode", "chosen-episode");
            var pending = PendingIntent.getActivity(context, 1, target, PendingIntent.FLAG_IMMUTABLE);
            var notification = new Notification.Builder(context, "test").setContentIntent(pending).build();
            String key = shadowOf(listener.get()).addActiveNotification("com.example.player", 1, notification);
            var messenger = new Messenger();
            int[] dismissed = {0};
            try (var channels = new RemotePanelChannels(context, messenger, () -> dismissed[0]++)) {
                assertEquals(true, await(messenger.call("me.efesser.flauncher/method",
                        "openNotification", Map.of("key", key))));
                shadowOf(Looper.getMainLooper()).idle();
                Intent opened = shadowOf(org.robolectric.RuntimeEnvironment.getApplication()).getNextStartedActivity();
                assertNotNull(opened);
                assertEquals("com.example.OPEN_EPISODE", opened.getAction());
                assertEquals("chosen-episode", opened.getStringExtra("episode"));
                assertEquals(1, dismissed[0]);
            }
        } finally { listener.destroy(); }
    }

    @Test public void unavailableNotificationDoesNotLaunchOrDismissOverlay() throws Exception {
        var listener = Robolectric.buildService(LauncherNotificationListenerService.class).create();
        try (var activity = Robolectric.buildActivity(Activity.class).setup()) {
            var context = activity.get();
            var pending = PendingIntent.getActivity(context, 2,
                    new Intent("com.example.CANCELLED_EPISODE"), PendingIntent.FLAG_IMMUTABLE);
            var notification = new Notification.Builder(context, "test").setContentIntent(pending).build();
            String cancelled = shadowOf(listener.get()).addActiveNotification("com.example.player", 2, notification);
            pending.cancel();
            String noIntent = shadowOf(listener.get()).addActiveNotification("com.example.player", 3,
                    new Notification.Builder(context, "test").build());
            var messenger = new Messenger();
            int[] dismissed = {0};
            try (var channels = new RemotePanelChannels(context, messenger, () -> dismissed[0]++)) {
                for (String key : new String[]{cancelled, noIntent, "unknown-key"}) {
                    assertEquals(false, await(messenger.call("me.efesser.flauncher/method",
                            "openNotification", Map.of("key", key))));
                    shadowOf(Looper.getMainLooper()).idle();
                    assertNull(shadowOf(org.robolectric.RuntimeEnvironment.getApplication()).getNextStartedActivity());
                    assertEquals(0, dismissed[0]);
                }
            }
        } finally { listener.destroy(); }
    }

    private static Object await(CompletableFuture<Object> reply) throws Exception {
        long deadline = System.nanoTime() + TimeUnit.SECONDS.toNanos(5);
        while (!reply.isDone() && System.nanoTime() < deadline) {
            shadowOf(Looper.getMainLooper()).idle();
            Thread.sleep(5);
        }
        return reply.get(1, TimeUnit.SECONDS);
    }

    @Test public void overlayReadsRamAndReleasesSystemChannelAndScreenReceiverOnClose() throws Exception {
        try (var activity = Robolectric.buildActivity(Activity.class).setup()) {
            var context = activity.get();
            var memory = new ActivityManager.MemoryInfo();
            memory.totalMem = 4096;
            memory.availMem = 1024;
            shadowOf(context.getSystemService(ActivityManager.class)).setMemoryInfo(memory);
            var power = shadowOf(context.getSystemService(PowerManager.class));
            var messenger = new Messenger();
            // Closing and reopening uses fresh engine-scoped handlers and receivers.
            for (int i = 0; i < 2; i++) {
                power.setIsInteractive(true);
                try (var channels = new RemotePanelChannels(context, messenger, () -> {})) {
                    await(messenger.call("watch", true));
                    var state = (Map<?, ?>) await(messenger.call("snapshot", true));
                    assertEquals(4096L, state.get("ramTotalBytes"));
                    assertEquals(1024L, state.get("ramAvailableBytes"));
                    assertTrue(state.containsKey("cpuPercent"));
                    assertTrue(state.containsKey("uptimeMinutes"));
                    power.setIsInteractive(false);
                    context.sendBroadcast(new Intent(Intent.ACTION_SCREEN_OFF));
                    shadowOf(Looper.getMainLooper()).idle();
                    assertEquals("changed", messenger.events.get(messenger.events.size() - 1).method);
                    assertEquals(false, messenger.events.get(messenger.events.size() - 1).arguments);
                    state = (Map<?, ?>) await(messenger.call("snapshot", false));
                    assertEquals(false, state.get("screenOn"));
                    assertFalse(state.containsKey("ramTotalBytes"));
                }
                assertFalse(messenger.handlers.containsKey(SYSTEM));
                int events = messenger.events.size();
                context.sendBroadcast(new Intent(Intent.ACTION_SCREEN_ON));
                shadowOf(Looper.getMainLooper()).idle();
                assertEquals("Closed overlays must not receive screen events", events, messenger.events.size());
            }
        }
    }
}
