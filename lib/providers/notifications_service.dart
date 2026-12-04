import '../home_widget_lifecycle.dart';
import '../diagnostics_store.dart';
import 'service_lifecycle.dart';
import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flauncher/flauncher_channel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationItem {
  final String key;
  final String packageName;
  final String title;
  final String text;
  final bool isClearable;
  final bool hasContentIntent;

  NotificationItem({
    required this.key,
    required this.packageName,
    required this.title,
    required this.text,
    required this.isClearable,
    this.hasContentIntent = false,
  });

  factory NotificationItem.fromMap(Map<dynamic, dynamic> map) {
    return NotificationItem(
      key: map['key'] as String? ?? '',
      packageName: map['packageName'] as String? ?? '',
      title: map['title'] as String? ?? '',
      text: map['text'] as String? ?? '',
      isClearable: map['isClearable'] as bool? ?? false,
      hasContentIntent: map['hasContentIntent'] as bool? ?? false,
    );
  }
}

class NotificationsService extends ChangeNotifier with ServiceLifecycle, WidgetsBindingObserver {
  final FLauncherChannel _channel;
  Map<String, int> _notificationCounts = {};
  List<NotificationItem> _notifications = [];
  List<Map<dynamic, dynamic>> _rawList = [];
  bool _hasPermission = false;
  bool _hasOverlayPermission = false;
  bool _systemPopupEnabled = false;
  bool _hidePersistentNotifications = false;
  Set<String> _blockedPackages = {};
  bool _initialized = false;
  StreamSubscription? _subscription;
  int _callCount = 0;
  int _overlayCallCount = 0;
  int _eventRevision = 0;
  late final Future<void> _initialization;
  SharedPreferences? _prefs;

  NotificationsService(this._channel) {
    _initialization = _init();
    HomeWidgetLifecycle.addObserver(this);
  }

  Map<String, int> get notificationCounts => Map.unmodifiable(_notificationCounts);
  List<NotificationItem> get notifications => List.unmodifiable(_notifications);
  bool get hasPermission => _hasPermission;
  bool get hasOverlayPermission => _hasOverlayPermission;
  bool get systemPopupEnabled => _systemPopupEnabled;
  bool get hidePersistentNotifications => _hidePersistentNotifications;
  Set<String> get blockedPackages => Set.unmodifiable(_blockedPackages);
  bool get initialized => _initialized;

  bool isPackageBlocked(String packageName) => _blockedPackages.contains(packageName);

  int getNotificationCount(String packageName) {
    return _notificationCounts[packageName] ?? 0;
  }

  Future<void> _init() async {
    try {
      await _loadInitialState();
    } catch (error, diagnosticStack) {
      DiagnosticsStore.instance.recordException(
        'notificationsService', error, diagnosticStack,
      );
      debugPrint('Unable to initialize notifications: $error');
    } finally {
      if (!isDisposed) {
        _initialized = true;
        notifyListeners();
      }
    }
  }

  Future<void> _loadInitialState() async {
    if (isDisposed) return;
    final localCallCount = ++_callCount;
    _prefs = await SharedPreferences.getInstance();
    if (isDisposed || localCallCount != _callCount) return;

    _systemPopupEnabled = _prefs?.getBool('system_notifications_popup') ?? false;
    _hidePersistentNotifications = _prefs?.getBool('hide_persistent_notifications') ?? false;
    final blockedList = _prefs?.getStringList('blocked_notification_packages') ?? [];
    _blockedPackages = blockedList.toSet();
    await _syncPopupFilters();
    if (isDisposed || localCallCount != _callCount) return;

    final bool allowed = await _channel.checkNotificationListenerPermission();
    if (isDisposed || localCallCount != _callCount) return;

    _hasPermission = allowed;

    final bool overlayAllowed = await _channel.checkOverlayPermission();
    if (isDisposed || localCallCount != _callCount) return;

    _hasOverlayPermission = overlayAllowed;

    if (_hasPermission) {
      final eventRevision = _eventRevision;
      final List<Map<dynamic, dynamic>> list = await _channel.getActiveNotifications();
      if (isDisposed || localCallCount != _callCount) return;
      if (eventRevision == _eventRevision) _updateNotificationCounts(list);
      _listen();
    }
  }

  void _listen() {
    _subscription ??= _channel.addNotificationsChangedListener((list) {
      if (isDisposed || !_hasPermission) return;
      ++_eventRevision;
      _updateNotificationCounts(list);
    });
  }

  Future<void> checkPermission() async {
    await _initialization;
    if (isDisposed) return;
    final localCallCount = ++_callCount;
    final bool allowed = await _channel.checkNotificationListenerPermission();
    if (isDisposed || localCallCount != _callCount) return;

    final wasAllowed = _hasPermission;
    _hasPermission = allowed;

    if (!allowed) {
      _subscription?.cancel();
      _subscription = null;
      ++_eventRevision;
      _updateNotificationCounts([]);
    }

    if (allowed && (!wasAllowed || _subscription == null)) {
      final eventRevision = _eventRevision;
      try {
        final List<Map<dynamic, dynamic>> list = await _channel.getActiveNotifications();
        if (localCallCount == _callCount && eventRevision == _eventRevision) {
          _updateNotificationCounts(list);
        }
      } catch (e, diagnosticStack) {
        DiagnosticsStore.instance.recordException(
          'notificationsService', e, diagnosticStack,
        );
        // ignore
      }
      if (isDisposed || localCallCount != _callCount) return;
      _listen();
    }

    notifyListeners();
  }

  Future<bool> openNotification(String key) => _channel.openNotification(key);

  Future<void> refreshNotifications() async {
    await _initialization;
    if (!_hasPermission) return;

    if (isDisposed) return;
    final localCallCount = ++_callCount;
    final eventRevision = _eventRevision;
    final List<Map<dynamic, dynamic>> list = await _channel.getActiveNotifications();
    if (isDisposed || localCallCount != _callCount || eventRevision != _eventRevision) return;

    _updateNotificationCounts(list);
  }

  void _updateNotificationCounts(List<Map<dynamic, dynamic>> list) {
    if (isDisposed) return;
    _rawList = list;
    _processNotifications();
  }

  void _processNotifications({bool forceNotify = false}) {
    if (isDisposed) return;
    final Map<String, int> newCounts = {};
    final List<NotificationItem> newNotifications = [];

    for (final item in _rawList) {
      final String? pkg = item['packageName'] as String?;
      final int? count = item['count'] as int?;
      if (pkg == null) continue;

      if (_blockedPackages.contains(pkg)) {
        continue;
      }

      if (count != null) {
        newCounts[pkg] = count;
        for (int i = 0; i < count; i++) {
          newNotifications.add(NotificationItem(
            key: '${pkg}_$i',
            packageName: pkg,
            title: 'Notification',
            text: 'Content',
            isClearable: true,
          ));
        }
      } else {
        final notification = NotificationItem.fromMap(item);
        if (_hidePersistentNotifications && !notification.isClearable) {
          continue;
        }
        newNotifications.add(notification);
        if (notification.isClearable) {
          newCounts[pkg] = (newCounts[pkg] ?? 0) + 1;
        }
      }
    }

    // Direct comparison to avoid unnecessary notifies
    bool changed = false;
    if (_notificationCounts.length != newCounts.length) {
      changed = true;
    } else {
      for (final key in newCounts.keys) {
        if (_notificationCounts[key] != newCounts[key]) {
          changed = true;
          break;
        }
      }
    }

    if (!changed) {
      if (_notifications.length != newNotifications.length) {
        changed = true;
      } else {
        for (int i = 0; i < _notifications.length; i++) {
          if (_notifications[i].key != newNotifications[i].key ||
              _notifications[i].title != newNotifications[i].title ||
              _notifications[i].text != newNotifications[i].text ||
              _notifications[i].hasContentIntent != newNotifications[i].hasContentIntent ||
              _notifications[i].isClearable != newNotifications[i].isClearable) {
            changed = true;
            break;
          }
        }
      }
    }

    if (changed || !_initialized || forceNotify) {
      _notificationCounts = newCounts;
      _notifications = newNotifications;
      notifyListeners();
    }
  }

  Future<void> setHidePersistentNotifications(bool hide) async {
    _hidePersistentNotifications = hide;
    await _prefs?.setBool('hide_persistent_notifications', hide);
    await _syncPopupFilters();
    _processNotifications(forceNotify: true);
  }

  Future<void> toggleBlockPackage(String packageName) async {
    if (_blockedPackages.contains(packageName)) {
      _blockedPackages.remove(packageName);
    } else {
      _blockedPackages.add(packageName);
    }
    await _prefs?.setStringList('blocked_notification_packages', _blockedPackages.toList());
    await _syncPopupFilters();
    _processNotifications(forceNotify: true);
  }

  Future<void> blockPackage(String packageName) async {
    if (!_blockedPackages.contains(packageName)) {
      _blockedPackages.add(packageName);
      await _prefs?.setStringList('blocked_notification_packages', _blockedPackages.toList());
      await _syncPopupFilters();
      _processNotifications(forceNotify: true);
    }
  }

  Future<void> unblockPackage(String packageName) async {
    if (_blockedPackages.contains(packageName)) {
      _blockedPackages.remove(packageName);
      await _prefs?.setStringList('blocked_notification_packages', _blockedPackages.toList());
      await _syncPopupFilters();
      _processNotifications(forceNotify: true);
    }
  }

  Future<void> unblockAllPackages() async {
    if (_blockedPackages.isNotEmpty) {
      _blockedPackages.clear();
      await _prefs?.setStringList('blocked_notification_packages', []);
      await _syncPopupFilters();
      _processNotifications(forceNotify: true);
    }
  }

  Future<bool> requestPermission() async {
    return await _channel.requestNotificationListenerPermission();
  }

  Future<bool> openAppNotificationSettings() async {
    return await _channel.openAppNotificationSettings();
  }

  Future<void> checkOverlayPermission() async {
    await _initialization;
    if (isDisposed) return;
    final localCallCount = ++_overlayCallCount;
    final bool allowed = await _channel.checkOverlayPermission();
    if (isDisposed || localCallCount != _overlayCallCount) return;

    if (_hasOverlayPermission != allowed) {
      _hasOverlayPermission = allowed;
      notifyListeners();
    }
  }

  Future<bool> requestOverlayPermission() async {
    return await _channel.requestOverlayPermission();
  }

  Future<void> setSystemPopupEnabled(bool enabled) async {
    _systemPopupEnabled = enabled;
    await _prefs?.setBool('system_notifications_popup', enabled);
    notifyListeners();
  }

  Future<void> _syncPopupFilters() async {
    // A derived JSON value avoids depending on Android plugin StringList encoding.
    final encoded = jsonEncode(_blockedPackages.toList()..sort());
    if (_prefs?.getString('notification_popup_blocked_packages') != encoded) {
      await _prefs?.setString('notification_popup_blocked_packages', encoded);
    }
  }

  Future<void> dismiss(String key) async {
    final bool success = await _channel.dismissNotification(key);
    if (success) {
      await refreshNotifications();
    }
  }

  Future<void> dismissAll() async {
    final bool success = await _channel.dismissAllNotifications();
    if (success) {
      await refreshNotifications();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      checkPermission();
      checkOverlayPermission();
    }
  }

  @override
  void dispose() {
    ++_callCount;
    ++_overlayCallCount;
    HomeWidgetLifecycle.removeObserver(this);
    _subscription?.cancel();
    super.dispose();
  }
}
