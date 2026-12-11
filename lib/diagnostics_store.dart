import 'dart:convert';
import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';

import 'diagnostic_redactor.dart';
import 'diagnostic_settings.dart';
import 'home_tile_diagnostics.dart';
import 'launcher_image_cache.dart';
import 'diagnostics/poster_loads.dart';
import 'diagnostics/widget_diagnostics.dart';

/// Bounded diagnostics with structured causes and redacted technical excerpts.
enum DiagnosticRecordingState { idle, recording, stopped }

enum DiagnosticRecordingStop { manual, timeLimit, eventLimit }

class DiagnosticsStore {
  static final instance = DiagnosticsStore();
  static const basicCapacity = 20;
  static const capacity = 50;
  static const failureCapacity = 100;
  static const recordingDuration = Duration(minutes: 10);
  static const recordingEventLimit = 4096;
  static const _channels = {
    'me.efesser.flauncher/method': 'android',
    'cutelauncher/adb': 'adb',
    'cutelauncher/night': 'night',
    'cutelauncher/updates': 'updates',
    'cutelauncher/auto_launch': 'autoLaunch',
    'cutelauncher/cloud_account': 'cloudAccount',
    'cutelauncher/drive_account': 'driveAccount',
    'cutelauncher/yandex_account': 'yandexAccount',
    'cutelauncher/smb_backup': 'smbBackup',
    'cutelauncher/app_permissions': 'appPermissions',
    'cutelauncher/weather_location': 'weatherLocation',
    'cutelauncher/tcl_blue_light': 'tclBlueLight',
    'cutelauncher/remote_buttons': 'remoteButtons',
    'cutelauncher/remote_mappings': 'remoteMappings',
    'cutelauncher/media': 'media',
    'cutelauncher/sleep_timer': 'sleepTimer',
    'cutelauncher/tv_power': 'tvPower',
    'cutelauncher/tv_ime_editor': 'tvImeEditor',
    'cutelauncher/remote_panel': 'remotePanel',
    'cutelauncher/audio_status': 'audio_status',
    'cutelauncher/remote_battery': 'remote_battery',
    'cutelauncher/network_speed': 'network_speed',
    'cutelauncher/storage_status': 'storage_status',
    'cutelauncher/system_status': 'system_status',
    'cutelauncher/vpn': 'vpn',
    'cutelauncher/recent_apps': 'recent_apps',
    'dart': 'dart',
  };
  static const _methods = {
    'weatherImport',
    'wallpaperService',
    'systemStatusService',
    'storageStatusService',
    'remoteBattery',
    'bluetoothPermission',
    'requestBluetoothPermission',
    'networkSpeedService',
    'backupStorage',
    'audioStatusService',
    'access',
    'applyRenderCompatibility',
    'backgroundInfo',
    'backgroundSetApp',
    'getAppChannels',
    'getBackupDeviceIdentity',
    'getLauncherApplications',
    'icon',
    'launchAppChannelProgram',
    'mode',
    'open',
    'openNotification',
    'pickWebhookDocument',
    'pickAdbCommandDocument',
    'requestAppChannelsPermission',
    'resetApplicationData',
    'setup',

    'watch',
    'command',
    'openNas',
    'openUsb',
    'appsService',
    'appChannelsService',
    'automaticBackupService',
    'backgroundStartupService',
    'backupAutomationService',
    'backupService',
    'brightnessService',
    'networkService',
    'nightModeService',
    'notificationsService',
    'nowPlayingService',
    'remotePanelService',
    'settingsSyncService',
    'sleepTimerService',
    'slideshowService',
    'tvInputsService',
    'vpnService',
    'watchNextService',
    'watchNextPoster',

    'pickCleanerDocument',
    'getDiagnosticEnvironment',
    'getTvCompatibilityDiagnostics',
    'getProcessMemoryUsage',
    'artworkCache',
    'getApplications',
    'getDiagnosticApplications',
    'getApplicationIcon',
    'getApplicationBanner',
    'launchApp',
    'launchActivityFromAction',
    'openUrl',
    'openSettings',
    'openScreensaverSettings',
    'openAppInfo',
    'uninstallApp',
    'isDefaultLauncher',
    'checkForGetContentAvailability',
    'startAmbientMode',
    'getActiveNetworkInformation',
    'getDailyDataUsage',
    'getWeeklyDataUsage',
    'getMonthlyDataUsage',
    'checkUsageStatsPermission',
    'requestUsageStatsPermission',
    'checkWriteSettingsPermission',
    'requestWriteSettingsPermission',
    'restoreSystemBrightness',
    'setSystemBrightness',
    'openDefaultLauncherSettings',
    'openWifiSettings',
    'openVpnSettings',
    'getTvInputs',
    'launchTvInput',
    'checkNotificationListenerPermission',
    'requestNotificationListenerPermission',
    'openAppNotificationSettings',
    'getActiveNotifications',
    'dismissNotification',
    'dismissAllNotifications',
    'checkOverlayPermission',
    'requestOverlayPermission',
    'checkAccessibilityPermission',
    'requestAccessibilityPermission',
    'checkWatchNextPermission',
    'requestWatchNextPermission',
    'getWatchNextPrograms',
    'deleteWatchNextProgram',
    'getWatchNextPoster',
    'launchWatchNextProgram',
    'getLatestWeatherData',
    'isBreezyWeatherInstalled',
    'openBreezyWeather',
    'getPackageName',
    'playClickSound',
    'filePickerAvailable',
    'requestFileStorage',
    'browseLocalFiles',
    'localDocumentOperation',
    'pickImageDocument',
    'pickWallpaperDocument',
    'pickBackupDocument',
    'pickDriveClientDocument',
    'saveBackupDocument',
    'saveBackupDownloads',
    'pickBackupFolder',
    'backupFolderOperation',
    'action',
    'configure',
    'permission',
    'notifications',
    'environment',
    'install',
    'actionNotice',
    'cloudTransfer',
    'backupTransfer',
    'driveConnect',
    'getNativeShellDiagnostics',
    'clearNativeShellDiagnostics',
    'framework',
    'unhandled',
    'startup',
    'weatherFetch',
    'onlineWallpaperRefresh',
    'weatherInitialize',
    'backgroundVideoValidate',
    'backgroundVideoPlayback',
    'backgroundVideoNative',
    'backgroundVideoRecovery',
    'enableBackgroundVideoCompatibility',
    'getVideoPlaybackLog',
    'weatherParse',
    'updateInitialize',
    'updateCheck',
    'updateDownloadInstall',
    'authorization',
    'batterySettings',
    'cancel',
    'cancelLearn',
    'cities',
    'close',
    'closed',
    'disconnect',
    'editing',
    'fatal',
    'focus',
    'getScreensaverCapabilities',
    'getTrafficUsage',
    'homeOverride',
    'persistentBackgroundSession',
    'persistentManualSession',
    'setSeparateAdbSession',
    'info',
    'invalidate',
    'learn',
    'listWallpaperFolder',
    'listWallpaperVideos',
    'locate',
    'next',
    'pause',
    'pickCleanerListDocument',
    'pickWallpaperFolder',
    'pictureMode',
    'play',
    'port',
    'read',
    'readWallpaperFolderImage',
    'ready',
    'reboot',
    'releaseWallpaperFolder',
    'requestExact',
    'save',
    'saveDiagnosticsDocument',
    'saveDiagnosticsDownloads',
    'set',
    'setNotificationPopupPresentation',
    'show',
    'shutdown',
    'sleep',
    'snapshot',
    'solarCache',
    'solarRefresh',
    'start',
    'startDuration',
    'startTest',
    'state',
    'status',
    'usagePermission',
  };
  static const _statuses = {
    'success',
    'denied',
    'unsupported',
    'error',
    'cancelled',
  };
  // Values must be fixed protocol enums, never exception messages or payload text.
  static const nativeCodes = {
    'wifiOwned',
    'wifiUnknown',
    'authorization',
    'denied',
    'invalid',
    'noRecovery',
    'changed',
    'unavailable',
    'unsupported',
    'success',
    'ready',
    'permission',
    'launched',
    'play',
    'invalid_argument',
    'permission_denied',
    'PERMISSION_DENIED',
    'document_too_large',
    'document_unavailable',
    'document_busy',
    'already_requesting',
    'applications_unavailable',
    'memory_unavailable',
    'diagnostics_unavailable',
    'operation_failed',
    'noSnapshot',
    'snapshotFailed',
    'partial',
    'failed',
    'cancelled',
  };
  static const adbActions = {
    'appProcessStatus',
    'stopApp',
    'cleanerInventory',
    'cleanerSnapshot',
    'cleanerApply',
    'cleanerRestore',
    'cleanerManualSave',
    'cleanerManualDelete',
    'cleanerManualRestore',
    'cleanerManualExport',
    'check',
    'preview',
    'disableSystem',
    'enableSystem',
    'home',
    'accessibility',
    'disableAccessibility',
    'restoreAccessibility',
    'overlay',
    'notifications',
    'watchNext',
    'usage',
    'writeSettings',
    'restore',
  };
  static const _detailEnums = {
    'recovery': {'enabled', 'unavailable', 'succeeded', 'failed'},
    'availability': {'unsupported'},
    'wallpaperSource': {'aerial', 'bing', 'wallhaven', 'reddit', 'url', 'apod'},
    'stage': {
      'wallpaper_initialize',
      'wallpaper_metadata',
      'wallpaper_download',
      'wallpaper_validation',
      'wallpaper_save',
      'connect',
      'dispatch',
      'plan',
      'apply',
      'wifiSafety',
      'verify',
      'rollback',
      'videoInitialize',
      'videoMetadata',
      'videoConfigure',
      'videoPlay',
      'videoPause',
      'videoDispose',
    },
    'command': {
      'wifi_configurations',
      'current_user',
      'shell_identity',
      'resolve_home',
      'query_home',
      'package_state',
      'set_home',
      'settings',
      'appops',
      'notification',
      'permission',
      'process',
      'other',
    },
    'reason': {
      'wallpaper_dns',
      'wallpaper_connection',
      'wallpaper_tls',
      'wallpaper_timeout',
      'wallpaper_http',
      'wallpaper_redirect',
      'wallpaper_insecureUrl',
      'wallpaper_tooLarge',
      'wallpaper_dimensions',
      'wallpaper_invalidResponse',
      'wallpaper_noImage',
      'wallpaper_noVideo',
      'wallpaper_invalidVideo',
      'wallpaper_invalidImage',
      'wallpaper_storage',
      'wallpaper_unknown',

      'wifi_owner_setup',
      'wifi_safe',
      'wifi_not_required',
      'wifi_dump_missing',
      'wifi_section_missing',
      'wifi_section_incomplete',
      'wifi_section_duplicate',
      'wifi_no_records',
      'wifi_owner_missing',
      'wifi_owner_invalid',
      'wifi_owner_ambiguous',
      'wifi_query_failed',
      'weather_coordinates',
      'weather_cityNotFound',
      'weather_keyRequired',
      'weather_authorization',
      'weather_rateLimit',
      'weather_unavailable',
      'weather_invalidResponse',
      'weather_import_read',
      'weather_import_encoding',
      'weather_import_too_large',
      'weather_import_format',
      'weather_import_save',
      'video_timeout',
      'video_player',
      'video_metadata',
      'video_resolution',
    },
    'exception': {
      'timeout',
      'connection',
      'io',
      'security',
      'argument',
      'state',
      'format',
      'type',
      'assertion',
      'unsupported',
      'linkage',
      'other',
    },
  };
  static const _codes = {
    'ok',
    'permission_denied',
    'unsupported',
    'invalid_argument',
    'busy',
    'unavailable',
    'operation_failed',
    'document_too_large',
    'invalid_response',
    'cancelled',
  };
  final Stopwatch _clock = Stopwatch()..start();
  late final homeTiles = HomeTileDiagnostics(
    () => _clock.elapsedMilliseconds,
    acceptEvent: _acceptDetailedEvent,
  );
  PosterLoads? _posterLoads;
  PosterLoads? get activePosterLoads => isRecording
      ? (_posterLoads ??= PosterLoads(() => _clock.elapsedMilliseconds))
      : null;
  final _decodedKeys = <(String, String)>{};
  final _decodedCounts = <String, int>{};

  void decodedImage(String source, String key) {
    if (!isRecording) return;
    final kind = (source, key);
    _decodedCounts.update(source, (count) => count + 1, ifAbsent: () => 1);
    if (_decodedKeys.contains(kind)) {
      _decodedCounts.update('${source}Repeated', (count) => count + 1, ifAbsent: () => 1);
    } else if (_decodedKeys.length < 512) {
      _decodedKeys.add(kind);
    }
  }

  Map<String, Object> decodedCacheSnapshot() {
    final cache = PaintingBinding.instance.imageCache;
    return {
      'bytes': cache.currentSizeBytes,
      'maximumBytes': cache.maximumSizeBytes,
      'entries': cache.currentSize,
      'maximumEntries': cache.maximumSize,
      'live': cache.liveImageCount,
      if (cache is LauncherImageCache) 'partitions': cache.partitions,
      'decodes': Map<String, int>.of(_decodedCounts),
      'repeatTrackingSaturated': _decodedKeys.length == 512,
    };
  }
  final _recording = ValueNotifier(DiagnosticRecordingState.idle);
  ValueListenable<DiagnosticRecordingState> get recording => _recording;
  bool get isRecording =>
      _recording.value == DiagnosticRecordingState.recording;
  Timer? _recordingTimer;
  VoidCallback? _onRecordingStop;
  DiagnosticRecordingStop? _stopReason;
  int _startedElapsedMs = 0, _stoppedElapsedMs = 0, _acceptedEvents = 0;
  int _generation = 0;
  int get generation => _generation;
  final List<Map<String, Object>> _basicEvents = [];
  final List<Map<String, Object>> _events = [];
  final List<Map<String, Object>> _failures = [];
  final List<Map<String, Object>> _audioRouting = [];
  final List<Map<String, Object?>> _backgroundVideo = [];
  final widgetDiagnostics = WidgetDiagnostics();
  final Map<String, int> _counts = {};
  Map<dynamic, dynamic> Function()? settingsProvider;
  final Map<int, Map<String, Object>> _settings = {};
  int _settingsSequence = 0;
  String? _lastSettingsValue;
  int? _lastSettingsId;

  void startRecording({VoidCallback? onStop}) {
    if (_recording.value != DiagnosticRecordingState.idle) return;
    _generation++;
    _startedElapsedMs = _clock.elapsedMilliseconds;
    _onRecordingStop = onStop;
    _recordingTimer = Timer(recordingDuration, () {
      finishRecording(DiagnosticRecordingStop.timeLimit);
    });
    _recording.value = DiagnosticRecordingState.recording;
  }

  void finishRecording([
    DiagnosticRecordingStop reason = DiagnosticRecordingStop.manual,
  ]) {
    if (!isRecording) return;
    _recordingTimer?.cancel();
    _recordingTimer = null;
    _stoppedElapsedMs = _clock.elapsedMilliseconds;
    _stopReason = reason;
    _posterLoads?.freeze();
    _onRecordingStop?.call();
    _onRecordingStop = null;
    _recording.value = DiagnosticRecordingState.stopped;
  }

  bool _acceptDetailedEvent() {
    if (!isRecording || _acceptedEvents == recordingEventLimit) return false;
    _acceptedEvents++;
    if (_acceptedEvents == recordingEventLimit) {
      final generation = _generation;
      // Tile selections can reach the limit during a widget build.
      scheduleMicrotask(() {
        if (generation == _generation) {
          finishRecording(DiagnosticRecordingStop.eventLimit);
        }
      });
    }
    return true;
  }

  Map<String, Object>? _captureSettings() {
    try {
      final raw = settingsProvider?.call();
      return raw == null ? null : DiagnosticSettings.sanitize(raw);
    } catch (_) {
      return null;
    }
  }

  void record(
    String channel,
    String method,
    String status,
    String code, {
    Map<String, Object?> context = const {},
  }) {
    final scope = _channels[channel];
    if (scope == null) return;
    final safeStatus = _statuses.contains(status) ? status : 'error';
    final event = <String, Object>{
      'elapsedMs': _clock.elapsedMilliseconds,
      'operation': '$scope.${_methods.contains(method) ? method : 'unknown'}',
      'status': safeStatus,
      'code': _codes.contains(code) ? code : 'operation_failed',
    };
    final duration = context['durationMs'];
    if (duration is int && duration >= 0 && duration <= 86400000) {
      event['durationMs'] = duration;
    }
    final details = context['details'];
    if (details is Map && safeStatus != 'success') {
      for (final key in const ['reason', 'exception', 'stage']) {
        final value = details[key];
        if (value is String && (_detailEnums[key]?.contains(value) ?? false)) {
          event['reason'] = value;
          break;
        }
      }
    }
    widgetDiagnostics.record(event, context['response']);
    final detailed = _acceptDetailedEvent();
    _basicEvents.add(detailed ? Map<String, Object>.of(event) : event);
    if (_basicEvents.length > basicCapacity) _basicEvents.removeAt(0);
    if (!detailed) return;
    _counts[safeStatus] = (_counts[safeStatus] ?? 0) + 1;
    for (final key in ['action', 'requestedOperation']) {
      if (scope == 'adb' && adbActions.contains(context[key])) {
        event[key] = context[key]!;
      }
    }
    final nativeCode = context['nativeCode'];
    if (nativeCode is String &&
        (nativeCodes.contains(nativeCode) ||
            RegExp(r'^[A-Za-z][A-Za-z0-9_]{0,63}$').hasMatch(nativeCode))) {
      event['nativeCode'] = DiagnosticRedactor.text(nativeCode);
    }
    if (details is Map) {
      final safe = <String, Object>{};
      for (final entry in _detailEnums.entries) {
        if (entry.value.contains(details[entry.key])) {
          safe[entry.key] = details[entry.key];
        }
      }
      for (final key in [
        'networkCount',
        'knownOwnerCount',
        'setupOwnerCount',
        'exitCode',
      ]) {
        final value = details[key];
        if (value is int && value >= -1 && value <= 65535) safe[key] = value;
      }
      {
        final status = details['httpStatus'];
        if (status is int && status >= 100 && status <= 599) {
          safe['httpStatus'] = status;
        }
        final osCode = details['osErrorCode'];
        if (osCode is int && osCode >= -65535 && osCode <= 65535) {
          safe['osErrorCode'] = osCode;
        }
        for (final key in ['timeoutMs', 'offset']) {
          final value = details[key];
          if (value is int && value >= 0 && value <= 9007199254740991) {
            safe[key] = value;
          }
        }
      }
      if (safe.isNotEmpty) event['details'] = safe;
      if (method.startsWith('backgroundVideo')) {
        for (final key in [
          'fileBytes',
          'width',
          'height',
          'durationMs',
          'positionMs',
          'attempt',
        ]) {
          final value = details[key];
          if (value is int && value >= 0 && value <= 9007199254740991) {
            safe[key] = value;
          }
        }
        for (final key in [
          'playing',
          'buffering',
          'initialized',
          'visible',
          'resumed',
        ]) {
          if (details[key] is bool) safe[key] = details[key];
        }
        if (safe.isNotEmpty) event['details'] = safe;
      }
      if (details['shell'] is List) {
        event['shell'] = (details['shell'] as List)
            .take(8)
            .whereType<Map>()
            .map(
              (item) => {
                for (final key in ['command', 'stdout', 'stderr'])
                  if (item[key] is String)
                    key: DiagnosticRedactor.text(item[key] as String),
                if (item['exitCode'] is int) 'exitCode': item['exitCode'],
              },
            )
            .toList();
      }
      if (details['exceptionText'] is String) {
        event['nativeException'] = DiagnosticRedactor.text(
          details['exceptionText'] as String,
        );
      }
    }
    if (safeStatus != 'success' && safeStatus != 'cancelled') {
      for (final key in [
        'arguments',
        'response',
        'errorText',
        'errorDetails',
      ]) {
        if (context.containsKey(key)) {
          event[key] = DiagnosticRedactor.excerpt(context[key]);
        }
      }
    }
    final frames = context['frames'];
    if (context['exceptionType'] is String) {
      event['exceptionType'] = DiagnosticRedactor.text(
        context['exceptionType'] as String,
      );
    }
    if (frames is List<String>) {
      final safe = frames
          .where(
            (frame) => RegExp(
              r'^(?:package:(?:flauncher|flutter)/[a-zA-Z0-9_/]+\.dart|dart:[a-z_]+)(?::\d{1,7}){1,2}$',
            ).hasMatch(frame),
          )
          .take(12)
          .toList();
      if (safe.isNotEmpty) event['frames'] = safe;
    }
    _events.add(event);
    if (safeStatus != 'success' && safeStatus != 'cancelled') {
      final settings = _captureSettings();
      if (settings != null) {
        final encoded = jsonEncode(settings);
        if (_lastSettingsValue != encoded ||
            !_settings.containsKey(_lastSettingsId)) {
          _lastSettingsId = ++_settingsSequence;
          _lastSettingsValue = encoded;
          _settings[_lastSettingsId!] = {
            'id': _lastSettingsId!,
            'capturedElapsedMs': _clock.elapsedMilliseconds,
            'values': settings,
          };
        }
        event['settingsRef'] = _lastSettingsId!;
      } else {
        event['settingsStatus'] = 'unavailable';
      }
      _failures.add(event);
      if (_failures.length > failureCapacity) _failures.removeAt(0);
    }
    if (_events.length > capacity) _events.removeAt(0);
    final retained = {
      ..._events,
      ..._failures,
    }.map((event) => event['settingsRef']).toSet();
    _settings.removeWhere((id, _) => !retained.contains(id));
  }

  static String exceptionKind(Object error) => switch (error) {
    TimeoutException() => 'timeout',
    SocketException() => 'connection',
    IOException() => 'io',
    FormatException() => 'format',
    ArgumentError() => 'argument',
    StateError() => 'state',
    TypeError() => 'type',
    AssertionError() => 'assertion',
    UnsupportedError() => 'unsupported',
    _ => 'other',
  };

  void recordException(
    String operation,
    Object error,
    StackTrace? stack, {
    String? reason,
  }) {
    record(
      'dart',
      operation,
      'error',
      'operation_failed',
      context: {
        'details': {
          'exception': exceptionKind(error),
          'reason': reason,
          if (error is SocketException) 'osErrorCode': error.osError?.errorCode,
          if (error is FileSystemException)
            'osErrorCode': error.osError?.errorCode,
          if (error is TimeoutException)
            'timeoutMs': error.duration?.inMilliseconds,
          if (error is FormatException) 'offset': error.offset,
        },
        'exceptionType': error.runtimeType.toString(),
        if (error is PlatformException) 'nativeCode': error.code,
        if (error is PlatformException) 'errorDetails': error.details,
        if (isRecording) 'frames': safeFrames(stack),
        if (isRecording) 'errorText': error.toString(),
      },
    );
  }

  static List<String> safeFrames(StackTrace? stack) => stack == null
      ? []
      : RegExp(
              r'(?:package:(?:flauncher|flutter)/[a-zA-Z0-9_/]+\.dart|dart:[a-z_]+)(?::\d{1,7}){1,2}',
            )
            .allMatches(stack.toString())
            .take(12)
            .map((m) => m.group(0)!)
            .toList();

  void recordAudioRouting(Map<Object?, Object?> raw, String output) {
    if (!isRecording) return;
    final sample = <String, Object>{};
    for (final key in const [
      'api',
      'selectedRouteCount',
      'selectedRouteType',
      'legacyRouteType',
    ]) {
      final value = raw[key];
      if (value is int && value >= 0 && value <= 1000) sample[key] = value;
    }
    for (final key in const [
      'legacyBluetooth',
      'routerAvailable',
      'hdmiSelected',
      'routeNameMentionsHdmi',
      'routeNameMentionsArc',
      'frameworkHdmiLabelAvailable',
      'routeTypeUnavailable',
      'routeReadFailed',
      'outputsReadFailed',
      'legacyRouteReadFailed',
      'legacyRouteMatchesHdmiLabel',
    ]) {
      final value = raw[key];
      if (value is bool) sample[key] = value;
    }
    final types = raw['availableOutputTypes'];
    if (types is List) {
      sample['availableOutputTypes'] = types
          .whereType<int>()
          .where((type) => type >= 0 && type <= 1000)
          .take(32)
          .toList();
    }
    if (sample.isEmpty) return;
    sample['widgetOutput'] =
        const {
          'tv',
          'arc',
          'earc',
          'hdmi',
          'bluetooth',
          'usb',
          'headphones',
          'spdif',
          'line',
          'multiple',
        }.contains(output)
        ? output
        : 'unknown';
    final previous = _audioRouting.lastOrNull;
    if (previous != null &&
        jsonEncode(sample) == jsonEncode({...previous}..remove('elapsedMs'))) {
      return;
    }
    if (_audioRouting.length == 16) _audioRouting.removeAt(0);
    _audioRouting.add({...sample, 'elapsedMs': _clock.elapsedMilliseconds});
  }

  void discardRecording() {
    finishRecording();
    _generation++;
    homeTiles.clear();
    _posterLoads?.clear();
    _posterLoads = null;
    _decodedKeys.clear();
    _decodedCounts.clear();
    _events.clear();
    _failures.clear();
    _audioRouting.clear();
    _backgroundVideo.clear();
    _counts.clear();
    _settings.clear();
    _lastSettingsId = null;
    _lastSettingsValue = null;
    _settingsSequence = 0;
    _acceptedEvents = 0;
    _stopReason = null;
    _recording.value = DiagnosticRecordingState.idle;
  }

  void clear() {
    discardRecording();
    _basicEvents.clear();
    widgetDiagnostics.clear();
    _clock.reset();
  }

  void recordBackgroundVideo(int generation, Map<String, Object?> event) {
    if (!isRecording || generation != _generation) return;
    if (_backgroundVideo.length == 96) _backgroundVideo.removeAt(0);
    _backgroundVideo.add({'elapsedMs': _clock.elapsedMilliseconds, ...event});
  }

  Map<String, Object> snapshot({
    bool extended = false,
    String? version,
    String? build,
    Map<dynamic, dynamic>? environment,
    Map<dynamic, dynamic>? nativeShell,
    Map<dynamic, dynamic>? memory,
  }) => {
    'schemaVersion': 2,
    'privacy': {
      'redaction': 'best_effort',
      'sharing': 'direct_message',
      'automaticUpload': false,
    },
    'scope': 'current_session',
    'sessionElapsedMs': _clock.elapsedMilliseconds,
    ...reportMetadata(
      version: version,
      build: build,
      environment: environment,
      memory: memory,
    ),
    'settingsAtExport': _captureSettings() ?? {'status': 'unavailable'},
    'recentOperations': extended
        ? jsonDecode(jsonEncode(_events))
        : _copyBasicEvents(),
    if (extended) ...{
      'recentBasicOperations': _copyBasicEvents(),
      'settingsSnapshots': jsonDecode(jsonEncode(_settings.values.toList())),
      'operationCounts': Map<String, int>.from(_counts),
      'failures': jsonDecode(jsonEncode(_failures)),
      'posterLoads': (_posterLoads ??= PosterLoads(
        () => _clock.elapsedMilliseconds,
      )).snapshot(),
      'homeTileImages': homeTiles.snapshot(),
      if (_audioRouting.isNotEmpty)
        'audioRouting': jsonDecode(jsonEncode(_audioRouting)),
      if (_backgroundVideo.isNotEmpty)
        'backgroundVideoPlayback': List.of(_backgroundVideo),
      'nativeShell': shellSnapshot(nativeShell),
      if (_recording.value != DiagnosticRecordingState.idle)
        'recording': {
          'startedElapsedMs': _startedElapsedMs,
          'endedElapsedMs': _stopReason == null ? null : _stoppedElapsedMs,
          'stopReason': _stopReason?.name,
          'operationsAndTileEvents': _acceptedEvents,
          'eventLimit': recordingEventLimit,
          'durationLimitMs': recordingDuration.inMilliseconds,
        },
    },
  };

  List<Map<String, Object>> _copyBasicEvents() => [
    for (final event in _basicEvents) Map<String, Object>.of(event),
  ];

  static Map<String, Object> reportMetadata({
    String? version,
    String? build,
    Map<dynamic, dynamic>? environment,
    Map<dynamic, dynamic>? memory,
  }) {
    final system = <String, Object>{};
    final api = environment?['androidApi'];
    if (api is int && api >= 1 && api <= 1000) system['androidApi'] = api;
    for (final key in [
      'defaultHome',
      'overlayAllowed',
      'notificationsAllowed',
      'notificationListenerAllowed',
      'accessibilityEnabled',
      'writeSettingsAllowed',
      'watchNextAllowed',
    ]) {
      final value = environment?[key];
      if (value is bool) system[key] = value;
    }
    final metrics = <String, num>{};
    final device = <String, String>{};
    final rawDevice = environment?['device'];
    if (rawDevice is Map) {
      for (final key in [
        'manufacturer',
        'model',
        'androidRelease',
        'buildId',
        'firmware',
      ]) {
        final value = rawDevice[key];
        if (value is String &&
            RegExp(r'^[A-Za-z0-9][A-Za-z0-9 ._()+/-]{0,95}$').hasMatch(value) &&
            !RegExp(r'\b\d{1,3}(?:\.\d{1,3}){3}\b').hasMatch(value)) {
          device[key] = value;
        }
      }
    }
    for (final key in ['pssBytes', 'rssBytes', 'graphicsBytes']) {
      final value = memory?[key];
      if (value is num && value.isFinite && value >= 0 && value <= (1 << 50)) {
        metrics[key] = value;
      }
    }
    return {
      'app': {
        'version':
            version != null &&
                RegExp(r'^\d{1,6}(\.\d{1,6}){1,3}(?:-test\.\d{1,6})?$')
                    .hasMatch(version)
            ? version
            : 'unknown',
        'build': build != null && RegExp(r'^\d{1,10}$').hasMatch(build)
            ? build
            : 'unknown',
      },
      'system': system,
      'device': device,
      'memory': metrics,
    };
  }

  static Map<String, Object> shellSnapshot(
    Map<dynamic, dynamic>? nativeShell,
  ) => {
    for (final key in ['recent', 'failures'])
      key: (nativeShell?[key] is List ? nativeShell![key] as List : const [])
          .take(key == 'recent' ? 30 : 50)
          .whereType<Map>()
          .map(
            (item) => {
              for (final field in ['command', 'stdout', 'stderr', 'errorText'])
                if (item[field] is String)
                  field: DiagnosticRedactor.text(item[field] as String),
              for (final field in ['exitCode', 'elapsedMs', 'durationMs'])
                if (item[field] is int) field: item[field],
              if (const {
                'adb',
                'recovery',
                'cleanerRecovery',
                'sleepTimer',
                'tvPower',
                'networkUsage',
              }.contains(item['source']))
                'source': item['source'],
              if (const {'success', 'error'}.contains(item['status']))
                'status': item['status'],
              if (_detailEnums['exception']!.contains(item['exception']))
                'exception': item['exception'],
            },
          )
          .toList(),
  };

  String encode(Map<String, Object> report) =>
      const JsonEncoder.withIndent('  ').convert(report);
}
