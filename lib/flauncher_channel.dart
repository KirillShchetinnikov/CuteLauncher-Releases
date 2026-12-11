import 'package:flauncher/bridge_result.dart';
/*
 * FLauncher
 * Copyright (C) 2021  Étienne Fesser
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

import 'dart:async';

import 'package:flutter/services.dart';

class FLauncherChannel {
  static const _methodChannel = BridgeChannel('me.efesser.flauncher/method');
  static const _appsEventChannel = EventChannel('me.efesser.flauncher/event_apps');
  static const _networkEventChannel = EventChannel('me.efesser.flauncher/event_network');
  static const _notificationsEventChannel = EventChannel('me.efesser.flauncher/event_notifications');
  static const _weatherEventChannel = EventChannel('me.efesser.flauncher/event_weather');
  static const _watchNextEventChannel = EventChannel('me.efesser.flauncher/event_watch_next');

  Future<String?> getPackageName() => _methodChannel.invokeMethod<String>('getPackageName');

  Future<void> setOverlayWidgetCenter(String id, int x, int y) =>
      _methodChannel.invokeMethod<void>('setOverlayWidgetCenter', {
        'id': id,
        'x': x,
        'y': y,
      });

  Future<void> setOverlayPanelAppearance(String appearance) =>
      _methodChannel.invokeMethod<void>('setOverlayPanelAppearance', appearance);

  /// Requests Android's complete app data reset; acceptance ends this process.
  Future<bool> resetApplicationData() async =>
      await _methodChannel.invokeMethod<bool>('resetApplicationData') == true;

  static Future<Map<String, int>?> artworkCache(String action) =>
      _methodChannel.invokeMapMethod<String, int>('artworkCache', action);

  Future<Map<String, dynamic>> getProcessMemoryUsage() async {
    final data = await _methodChannel.invokeMapMethod<String, dynamic>('getProcessMemoryUsage');
    return data ?? {};
  }

  Future<List<Map<dynamic, dynamic>>> getApplications() async {
    List<Map<dynamic, dynamic>>? applications = await _methodChannel.invokeListMethod("getApplications");
    return applications!;
  }

  Future<List<Map<dynamic, dynamic>>> getLauncherApplications() async =>
      (await _methodChannel.invokeListMethod<Map<dynamic, dynamic>>('getLauncherApplications'))!;

  Future<Uint8List> getApplicationBanner(String packageName) async {
    Uint8List bytes = await _methodChannel.invokeMethod("getApplicationBanner", packageName);
    return bytes;
  }

  Future<Uint8List> getApplicationIcon(String packageName) async {
    Uint8List bytes = await _methodChannel.invokeMethod("getApplicationIcon", packageName);
    return bytes;
  }

  Future<Map<String, String>> getIconPacks() async =>
      await _methodChannel.invokeMapMethod<String, String>('getIconPacks') ?? {};

  Future<Uint8List> getPackedIcon(String pack, String package) async {
    try {
      return await _methodChannel.invokeMethod<Uint8List>('getPackedIcon',
          {'pack': pack, 'package': package}) ?? Uint8List(0);
    } on PlatformException {
      return Uint8List(0);
    }
  }

  Future<bool> launchActivityFromAction(String action) async =>
      await _methodChannel.invokeMethod<bool>('launchActivityFromAction', action) ?? false;

  Future<bool> launchApp(String packageName) async =>
      await _methodChannel.invokeMethod<bool>('launchApp', packageName) ?? false;

  Future<bool> openUrl(String url) async {
    try {
      final bool? success = await _methodChannel.invokeMethod("openUrl", url);
      return success ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<void> openSettings() async => await _methodChannel.invokeMethod('openSettings');

  Future<void> openAppInfo(String packageName) async => await _methodChannel.invokeMethod('openAppInfo', packageName);

  Future<void> uninstallApp(String packageName) async => await _methodChannel.invokeMethod('uninstallApp', packageName);

  Future<bool> isDefaultLauncher() async => await _methodChannel.invokeMethod('isDefaultLauncher');

  Future<bool> checkForGetContentAvailability() async =>
      await _methodChannel.invokeMethod("checkForGetContentAvailability");

  Future<Map<String, dynamic>> getActiveNetworkInformation() async {
    Map<dynamic, dynamic> map = await _methodChannel.invokeMethod("getActiveNetworkInformation");
    return map.cast<String, dynamic>();
  }

  Future<Map<String, dynamic>> getTrafficUsage(String period) async {
    final map = await _methodChannel.invokeMapMethod<String, dynamic>('getTrafficUsage', {'period': period});
    if (map == null) throw const FormatException('Traffic snapshot unavailable');
    return map;
  }

  Future<int> getDailyDataUsage() async {
    try {
      final int usage = await _methodChannel.invokeMethod("getDailyDataUsage");
      return usage;
    } on PlatformException catch (_) {
      return -1;
    }
  }

  Future<int> getWeeklyDataUsage() async {
    try {
      final int usage = await _methodChannel.invokeMethod("getWeeklyDataUsage");
      return usage;
    } on PlatformException catch (_) {
      return -1;
    }
  }

  Future<int> getMonthlyDataUsage() async {
    try {
      final int usage = await _methodChannel.invokeMethod("getMonthlyDataUsage");
      return usage;
    } on PlatformException catch (_) {
      return -1;
    }
  }

  Future<bool> checkUsageStatsPermission() async =>
      await _methodChannel.invokeMethod("checkUsageStatsPermission");

  Future<void> requestUsageStatsPermission() async =>
      await _methodChannel.invokeMethod("requestUsageStatsPermission");

  Future<void> openWifiSettings() async =>
      await _methodChannel.invokeMethod("openWifiSettings");

  Future<void> openVpnSettings() async {
    try {
      await _methodChannel.invokeMethod("openVpnSettings");
    } catch (_) {
      // Ignore error in non-Android or test environments
    }
  }

  Future<void> openDefaultLauncherSettings() async =>
      await _methodChannel.invokeMethod("openDefaultLauncherSettings");

  Future<void> newYearSound(String cue) async {
    await _methodChannel.invokeResult<void>('newYearSound', {'cue': cue});
  }

  Future<void> playClickSound() async {
    try {
      await _methodChannel.invokeMethod("playClickSound");
    } catch (_) {
      // Ignore error in non-Android or test environments
    }
  }

  Future<void> startAmbientMode() async => await _methodChannel.invokeMethod("startAmbientMode");

  StreamSubscription<dynamic>? addAppsChangedListener(void Function(Map<String, dynamic>) listener) =>
      _appsEventChannel.receiveBroadcastStream().listen((event) {
        Map<dynamic, dynamic> eventMap = event;
        listener(eventMap.cast<String, dynamic>());
      });

  StreamSubscription<dynamic>? addNetworkChangedListener(void Function(Map<String, dynamic>) listener) =>
      _networkEventChannel.receiveBroadcastStream().listen((event) {
        Map<dynamic, dynamic> eventMap = event;
        listener(eventMap.cast<String, dynamic>());
      });

  Future<List<Map<dynamic, dynamic>>> getTvInputs() async {
    try {
      final List<dynamic> inputs = await _methodChannel.invokeMethod("getTvInputs");
      return inputs.cast<Map<dynamic, dynamic>>();
    } catch (_) {
      return [];
    }
  }

  Future<bool> launchTvInput(String inputId) async {
    try {
      final bool success = await _methodChannel.invokeMethod("launchTvInput", inputId);
      return success;
    } catch (_) {
      return false;
    }
  }

  Future<bool> checkNotificationListenerPermission() async =>
      await _methodChannel.invokeMethod("checkNotificationListenerPermission");

  Future<bool> requestNotificationListenerPermission() async {
    final bool? success = await _methodChannel.invokeMethod<bool>("requestNotificationListenerPermission");
    return success ?? false;
  }

  Future<bool> openAppNotificationSettings() async {
    final bool? success = await _methodChannel.invokeMethod<bool>("openAppNotificationSettings");
    return success ?? false;
  }

  Future<bool> checkOverlayPermission() async =>
      await _methodChannel.invokeMethod("checkOverlayPermission");

  Future<bool> requestOverlayPermission() async {
    final bool? success = await _methodChannel.invokeMethod<bool>("requestOverlayPermission");
    return success ?? false;
  }

  Future<bool> checkAccessibilityPermission() async =>
      await _methodChannel.invokeMethod("checkAccessibilityPermission");

  Future<bool> requestAccessibilityPermission() async {
    final bool? success = await _methodChannel.invokeMethod<bool>("requestAccessibilityPermission");
    return success ?? false;
  }

  Future<List<Map<dynamic, dynamic>>> getActiveNotifications() async {
    try {
      final List<dynamic> list = await _methodChannel.invokeMethod("getActiveNotifications");
      return list.cast<Map<dynamic, dynamic>>();
    } catch (_) {
      return [];
    }
  }

  StreamSubscription addNotificationsChangedListener(void Function(List<Map<dynamic, dynamic>>) listener) =>
      _notificationsEventChannel.receiveBroadcastStream().listen((event) {
        final List<dynamic> eventList = event;
        listener(eventList.cast<Map<dynamic, dynamic>>());
      });

  Future<bool> openNotification(String key) async {
    try {
      return await _methodChannel.invokeMethod<bool>('openNotification', {'key': key}) ?? false;
    } on PlatformException {
      return false;
    }
  }

  Future<bool> dismissNotification(String key) async {
    try {
      final bool success = await _methodChannel.invokeMethod("dismissNotification", {"key": key});
      return success;
    } catch (_) {
      return false;
    }
  }

  Future<bool> dismissAllNotifications() async {
    try {
      final bool success = await _methodChannel.invokeMethod("dismissAllNotifications");
      return success;
    } catch (_) {
      return false;
    }
  }

  Future<List<Map<dynamic, dynamic>>> getAppChannels(List<String> selected) async {
    final list = await _methodChannel.invokeListMethod<dynamic>('getAppChannels', {'selected': selected});
    return list?.cast<Map<dynamic, dynamic>>() ?? [];
  }

  Future<bool> requestAppChannelsPermission() async =>
      await _methodChannel.invokeMethod<bool>('requestAppChannelsPermission') ?? false;

  Future<bool> launchAppChannelProgram(String intentUri, String packageName) async =>
      await _methodChannel.invokeMethod<bool>('launchAppChannelProgram',
          {'intentUri': intentUri, 'packageName': packageName}) ?? false;

  StreamSubscription<dynamic> addAppChannelsChangedListener(void Function(dynamic) onEvent) =>
      const EventChannel('me.efesser.flauncher/event_app_channels')
          .receiveBroadcastStream().listen(onEvent, onError: (_) {});

  Future<List<Map<dynamic, dynamic>>> getWatchNextPrograms() async {
      final List<dynamic>? list = await _methodChannel.invokeMethod("getWatchNextPrograms");
      return list?.cast<Map<dynamic, dynamic>>() ?? [];
  }

  Future<Uint8List?> getWatchNextPoster(String posterArtUri) async {
    try {
      final Uint8List? bytes = await _methodChannel.invokeMethod("getWatchNextPoster", {"posterArtUri": posterArtUri});
      return bytes;
    } catch (_) {
      return null;
    }
  }

  Future<bool> launchWatchNextProgram(String intentUri) async {
    try {
      final bool success = await _methodChannel.invokeMethod("launchWatchNextProgram", {"intentUri": intentUri});
      return success;
    } catch (_) {
      return false;
    }
  }

  Future<bool> deleteWatchNextProgram(int id) async {
    try {
      final bool? success = await _methodChannel.invokeMethod<bool>("deleteWatchNextProgram", {"id": id});
      return success ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<bool> checkWatchNextPermission() async {
    try {
      final bool? allowed = await _methodChannel.invokeMethod<bool>("checkWatchNextPermission");
      return allowed ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<bool> requestWatchNextPermission() async {
    try {
      final bool? allowed = await _methodChannel.invokeMethod<bool>("requestWatchNextPermission");
      return allowed ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<String?> getLatestWeatherData() async {
    try {
      final String? json = await _methodChannel.invokeMethod("getLatestWeatherData");
      return json;
    } catch (_) {
      return null;
    }
  }

  Future<bool> isBreezyWeatherInstalled() async {
    try {
      final bool? installed = await _methodChannel.invokeMethod<bool>("isBreezyWeatherInstalled");
      return installed ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<bool> openBreezyWeather() async {
    try {
      final bool? opened = await _methodChannel.invokeMethod<bool>("openBreezyWeather");
      return opened ?? false;
    } catch (_) {
      return false;
    }
  }

  StreamSubscription<dynamic> addWeatherChangedListener(void Function(dynamic) onEvent) =>
      _weatherEventChannel.receiveBroadcastStream().listen(onEvent);

  StreamSubscription<dynamic> addWatchNextChangedListener(void Function(dynamic) onEvent) =>
      _watchNextEventChannel.receiveBroadcastStream().listen(onEvent);
}

