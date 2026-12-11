import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'adaptive_landscape.dart';
import 'background_video_diagnostics.dart';
import 'landscape_schedule.dart';
import 'location_coordinates.dart';
import 'document_files.dart';
import 'diagnostics_store.dart';
import 'remote_input_diagnostics.dart';
import 'tv_compatibility_report.dart';
import 'permission_recovery_diagnostics.dart';
import 'diagnostic_catalog.dart';
import 'media_capabilities.dart';
import 'information_placement.dart';
import 'panel_layout.dart';
import 'providers/apps_service.dart';
import 'providers/night_mode_service.dart';
import 'providers/memory_resources.dart';
import 'providers/remote_panel_service.dart';
import 'providers/settings_service.dart';
import 'providers/weather_service.dart';
import 'tile_appearance.dart';
import 'weather_sources.dart';

const _channel = MethodChannel('me.efesser.flauncher/method');
const _metadataTimeout = Duration(seconds: 5);
Future<void>? _pendingStart;
bool _diagnosticsReportBusy = false;
bool get diagnosticsReportBusy => _diagnosticsReportBusy;
bool get diagnosticsStartPending => _pendingStart != null;

Future<T?> runDiagnosticsReport<T>(Future<T> Function() task) async {
  if (diagnosticsReportBusy) return null;
  _diagnosticsReportBusy = true;
  try {
    return await task();
  } finally {
    _diagnosticsReportBusy = false;
  }
}

Future<void> startDiagnosticsRecording() => _pendingStart ??= _startRecording()
    .whenComplete(() => _pendingStart = null);

Future<void> _startRecording() async {
  final store = DiagnosticsStore.instance;
  if (store.recording.value != DiagnosticRecordingState.idle) return;
  final generation = store.generation;
  final remoteSession = RemoteInputDiagnostics.enabled
      ? DateTime.now().millisecondsSinceEpoch
      : null;
  try {
    final started = await _channel
        .invokeMethod<bool>('startNativeShellDiagnostics', remoteSession)
        .timeout(_metadataTimeout);
    if (started != true || generation != store.generation) {
      throw StateError('Could not start native diagnostics');
    }
  } catch (_) {
    await _controlNativeShell('clearNativeShellDiagnostics');
    rethrow;
  }
  if (RemoteInputDiagnostics.enabled) RemoteInputDiagnostics.start();
  store.startRecording(
    onStop: () {
      if (RemoteInputDiagnostics.enabled) RemoteInputDiagnostics.stop();
      unawaited(_controlNativeShell('stopNativeShellDiagnostics'));
    },
  );
}

Future<void> _controlNativeShell(String method) async {
  try {
    await _channel.invokeMethod<bool>(method).timeout(_metadataTimeout);
  } catch (_) {
    // The native recording has its own deadline.
  }
}

Future<String?> saveDiagnosticsReport(
  Map<String, Object?> report, {
  String kind = 'diagnostics',
  DocumentExporter? exporter,
}) async {
  final directory = await (await getTemporaryDirectory()).createTemp(
    'diagnostics-',
  );
  try {
    final name =
        'cutelauncher_${kind}_${DateTime.now().millisecondsSinceEpoch}.zip';
    final file = File('${directory.path}/$name');
    await file.writeAsBytes(await compute(_encodeDiagnosticsZip, report));
    return await (exporter ?? DocumentFiles.saveDiagnostics)(file, name: name);
  } finally {
    await directory.delete(recursive: true);
  }
}

List<int> _encodeDiagnosticsZip(Map<String, Object?> report) =>
    ZipEncoder().encode(
      Archive()..addFile(
        ArchiveFile.bytes(
          'report.json',
          utf8.encode(const JsonEncoder.withIndent('  ').convert(report)),
        ),
      ),
    );

Future<String?> finishAndSaveDiagnostics(
  Future<Map<String, Object>> Function() collect, {
  DocumentExporter exporter = DocumentFiles.saveDiagnosticsDownloads,
}) async {
  final store = DiagnosticsStore.instance;
  if (store.recording.value == DiagnosticRecordingState.idle) return null;
  return runDiagnosticsReport(() async {
    final generation = store.generation;
    final report = await collect();
    final path = await saveDiagnosticsReport(report, exporter: exporter);
    if (path == null) throw StateError('Diagnostics archive was not saved');
    if (store.generation == generation) await discardDiagnosticsRecording();
    return path;
  });
}

Future<Map<String, Object>> collectDiagnostics({
  bool extended = false,
  MemoryResources? memoryResources,
  AppsService? apps,
  SettingsService? settings,
  TileAppearance? appearance,
  RemotePanelService? remotePanel,
  NightModeService? nightMode,
  WeatherService? weather,
}) async {
  final store = DiagnosticsStore.instance;
  if (extended) {
    await BackgroundVideoDiagnostics.flush();
    store.finishRecording();
  }
  final capturedAt = DateTime.now();
  final diagnostics = store.snapshot(extended: extended)
    ..['reportMode'] = extended ? 'extended' : 'basic';
  final widgetDiagnostics = <String, Object>{
    'home': store.widgetDiagnostics.snapshot(),
    if (settings != null)
      'homeConfiguration': _homeWidgetConfiguration(settings, appearance),
    if (remotePanel != null)
      'quickPanelConfiguration': {
        for (final id in PanelLayout.remoteIds) id: remotePanel.visible(id),
      },
  };
  final quickPanel = _lastQuickPanelWidgets();
  String? version, build;
  Map<dynamic, dynamic>? environment;
  try {
    final info = await PackageInfo.fromPlatform().timeout(_metadataTimeout);
    version = info.version;
    build = info.buildNumber;
  } catch (_) {}
  try {
    environment = await _channel
        .invokeMapMethod('getDiagnosticEnvironment')
        .timeout(_metadataTimeout);
  } catch (_) {}
  if (await quickPanel case final panel?) widgetDiagnostics['quickPanel'] = panel;
  diagnostics['widgetDiagnostics'] = widgetDiagnostics;
  diagnostics.addAll(
    DiagnosticsStore.reportMetadata(
      version: version,
      build: build,
      environment: environment,
    ),
  );
  if (environment?['remoteRemapper'] case final Map history) {
    diagnostics['remoteRemapper'] = history;
  }
  if (!extended) {
    diagnostics
      ..remove('memory')
      ..['schemaVersion'] = 3
      ..['reportType'] = 'diagnostics'
      ..['capturedAt'] = capturedAt.toUtc().toIso8601String();
    return diagnostics;
  }
  if (RemoteInputDiagnostics.enabled) {
    final input = <String, Object>{
      'flutter': RemoteInputDiagnostics.snapshot(),
    };
    diagnostics['remoteInput'] = input;
    try {
      final native = await _channel
          .invokeMapMethod<String, Object>('getRemoteInputDiagnostics')
          .timeout(_metadataTimeout);
      if (native != null) input['android'] = native;
    } catch (_) {}
    try {
      final adb = await _channel
          .invokeMapMethod<String, Object>('getRemoteInputAdbLog')
          .timeout(const Duration(seconds: 8));
      input['adbLogcat'] = adb ?? const {'status': 'unavailable'};
    } catch (_) {
      input['adbLogcat'] = const {'status': 'unavailable'};
    }
  }
  diagnostics['flutterImageCache'] = store.decodedCacheSnapshot();
  if (memoryResources != null) {
    diagnostics['imageCaches'] = await memoryResources.imageCacheDiagnostics();
  }

  Map<String, Object>? compatibility;
  Map<String, Object>? permissionRecovery;
  Map<String, Object>? media;
  final sections = diagnosticSections(apps, settings);
  Map<String, Object>? landscape;
  if (settings != null && settings.backgroundSource == 'landscape') {
    final now = DateTime.now();
    final config = settings.landscape;
    final schedule = resolveLandscapeSchedule(now, config, nightMode, weather);
    landscape =
        landscapeLightingDiagnostics(
            now,
            config,
            solarDays: schedule.days,
            scheduleSource: schedule.source,
            demoActive: settings.landscapeDemo.value != null,
          )
          ..['locationAvailable'] =
              landscapeCoordinates(nightMode?.configuration, weather) != null;
  }
  final locations = locationSetupDiagnostics(
    nightMode?.configuration,
    weather?.configuration,
  );
  List<dynamic>? installed;
  try {
    installed = await _channel
        .invokeListMethod<dynamic>('getDiagnosticApplications')
        .timeout(const Duration(seconds: 15));
  } catch (_) {}
  Map<dynamic, dynamic>? memory;
  try {
    memory = await _channel
        .invokeMapMethod('getProcessMemoryUsage')
        .timeout(_metadataTimeout);
  } catch (_) {}
  try {
    final shell = await _channel
        .invokeMapMethod('getNativeShellDiagnostics')
        .timeout(_metadataTimeout);
    diagnostics['nativeShell'] = DiagnosticsStore.shellSnapshot(shell);
  } catch (_) {}
  try {
    final raw = await _channel
        .invokeMapMethod('getTvCompatibilityDiagnostics')
        .timeout(const Duration(seconds: 15));
    if (raw == null || raw['identity'] is! Map || raw['checks'] is! Map) {
      throw StateError('Compatibility snapshot unavailable');
    }
    if (raw['permissionRecovery'] is Map) {
      permissionRecovery = permissionRecoveryDiagnostics(
        raw['permissionRecovery'] as Map,
      );
    }
    media = mediaCapabilities(raw['mediaCapabilities']);
    compatibility = createTvCompatibilityReport(
      raw,
      capturedAt: capturedAt,
      version: version,
      build: build,
    );
  } catch (error, stack) {
    DiagnosticsStore.instance.recordException(
      'getTvCompatibilityDiagnostics',
      error,
      stack,
    );
  }
  diagnostics.addAll(
    DiagnosticsStore.reportMetadata(
      version: version,
      build: build,
      environment: environment,
      memory: memory,
    ),
  );
  if (permissionRecovery != null) {
    diagnostics['permissionRecovery'] = permissionRecovery;
  }
  if (media != null) diagnostics['mediaCapabilities'] = media;
  if (landscape != null) diagnostics['landscapeLighting'] = landscape;
  if (locations.isNotEmpty) diagnostics['locationSetup'] = locations;
  diagnostics['installedApplications'] = diagnosticApplications(
    installed,
    apps,
  );
  diagnostics['launcherSections'] = sections;
  diagnostics['privacy'] = <String, Object>{
    ...diagnostics['privacy'] as Map<String, Object>,
    'catalogIdentifiers': 'packageIdsAppLabelsAndSectionNamesIncluded',
  };
  return combineDiagnosticsReport(
    diagnostics,
    compatibility,
    capturedAt: capturedAt,
  );
}

Future<Map<String, dynamic>?> _lastQuickPanelWidgets() async {
  try {
    final value = await _channel.invokeMethod<String>(
      'getQuickPanelWidgetDiagnostics',
    ).timeout(_metadataTimeout);
    if (value != null) return jsonDecode(value) as Map<String, dynamic>;
  } catch (_) {
    // No quick panel snapshot is available on a host without the bridge.
  }
  return null;
}

Map<String, Object> _homeWidgetConfiguration(
  SettingsService settings,
  TileAppearance? appearance,
) => {
  if (appearance != null) ...InformationPlacement(appearance, settings).values,
  'inputs': settings.showInputsWidgetInStatusBar,
  'notifications': settings.showNotificationsWidgetInStatusBar,
  'sleepTimer': settings.showSleepTimerInStatusBar,
  'nightMode': settings.showNightModeInStatusBar,
  'nas': settings.showNasInStatusBar,
  'usb': settings.showUsbInStatusBar,
  'network': settings.showNetworkIndicatorInStatusBar,
  'vpn': settings.showVpnInStatusBar,
  'traffic': settings.showDataWidgetInStatusBar,
  'networkSpeed': settings.showNetworkSpeedInStatusBar,
  'system': settings.showSystemInStatusBar,
  'audio': settings.showVolumeInStatusBar,
  'remoteBattery': settings.showRemoteBatteryInStatusBar,
  'nowPlaying': settings.showNowPlaying,
  'settings': true,
  'systemSettings': settings.showSystemSettingsInStatusBar,
  PanelLayout.quickActions: settings.showQuickActionsInStatusBar,
};

/// Explains the normal scene's expected lighting without reading its pixels
/// or exposing coordinates, city, or installed applications.
Map<String, Object> landscapeLightingDiagnostics(
  DateTime now,
  LandscapeConfiguration config, {
  required List<Map<String, dynamic>> solarDays,
  required bool demoActive,
  String? scheduleSource,
}) {
  final sun = landscapeSunTimes(now, solarDays);
  final light = landscapeLight(now, config, solarDays: solarDays);
  return {
    'sampledAt': now.toUtc().toIso8601String(),
    'utcOffsetMinutes': now.timeZoneOffset.inMinutes,
    'variant': config.variant,
    'timeOfDay': config.timeOfDay,
    'demoActive': demoActive,
    'schedule': config.schedule.name,
    'sunSource':
        scheduleSource ??
        (sun.usesSchedule ? 'nightModeSchedule' : 'landscapeDefault'),
    'sunrise': sun.sunrise.toUtc().toIso8601String(),
    'sunset': sun.sunset.toUtc().toIso8601String(),
    'phase': landscapePhase(now, config, solarDays: solarDays).name,
    'paletteFrom': light.from.name,
    'paletteTo': light.to.name,
    'paletteMix': light.mix,
  };
}

/// Reports which location inputs are populated without exporting their values.
Map<String, Object> locationSetupDiagnostics(
  NightModeConfiguration? night,
  WeatherConfiguration? weather,
) => {
  if (night != null)
    'nightMode': {
      'cityConfigured': night.city.trim().isNotEmpty,
      'coordinatesStored': night.hasSavedCoordinates,
      'manualCoordinatesConfigured': night.hasManualCoordinates,
      'activeCoordinates':
          coordinatesFrom(night.latitude, night.longitude) != null,
      'automaticLocation': night.automaticLocation,
    },
  if (weather != null)
    'weather': {
      'cityConfigured': weather.location.trim().isNotEmpty,
      'coordinatesStored':
          weather.validCityCoordinates ||
          weather.manualCoordinates != null ||
          coordinatesFrom(weather.latitude, weather.longitude) != null,
      'manualCoordinatesConfigured': weather.manualCoordinates != null,
      'activeCoordinates': weather.selectedCoordinates != null,
      'automaticLocation':
          weather.locationMode == WeatherLocationMode.automatic,
    },
};

Future<void> discardDiagnosticsRecording() {
  DiagnosticsStore.instance.discardRecording();
  if (RemoteInputDiagnostics.enabled) RemoteInputDiagnostics.clear();
  return _controlNativeShell('clearNativeShellDiagnostics');
}

Future<void> clearDiagnostics() async {
  DiagnosticsStore.instance.clear();
  if (RemoteInputDiagnostics.enabled) RemoteInputDiagnostics.clear();
  await Future.wait([
    _controlNativeShell('clearNativeShellDiagnostics'),
    _controlNativeShell('clearQuickPanelWidgetDiagnostics'),
    _controlNativeShell('clearRemoteRemapDiagnostics'),
  ]);
}
