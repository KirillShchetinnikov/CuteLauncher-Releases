import 'package:flauncher/providers/new_year_service.dart';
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

import 'providers/memory_resources.dart';
import 'initial_settings_profile.dart';
import 'package:path_provider/path_provider.dart';
import 'providers/audio_status_service.dart';
import 'providers/remote_battery_service.dart';
import 'providers/storage_status_service.dart';
import 'providers/system_status_service.dart';
import 'providers/network_speed_service.dart';
import 'providers/foreground_work.dart';
import 'providers/app_catalog_cache.dart';
import 'poster_disk_cache.dart';
import 'launcher_image_cache.dart';
import 'widgets/deferred_launcher_services.dart';
import 'providers/screensaver_service.dart';
import 'diagnostics/economy_diagnostics.dart';
import 'diagnostics/startup_trace.dart';
import 'providers/settings_sync_service.dart';
import 'providers/sleep_timer_service.dart';
import 'providers/automatic_backup_service.dart';
import 'providers/cloud_backup_service.dart';
import 'providers/drive_backup_service.dart';
import 'providers/backup_automation_service.dart';
import 'widgets/settings/backup_restore_actions.dart';
import 'providers/update_service.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:io' show Directory, Platform;

import 'package:flauncher/database.dart';
import 'package:flauncher/flauncher_channel.dart';
import 'package:flauncher/providers/apps_service.dart';
import 'package:flauncher/providers/launcher_state.dart';
import 'package:flauncher/providers/network_service.dart';
import 'package:flauncher/providers/vpn_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/providers/brightness_service.dart';
import 'package:flauncher/providers/wallpaper_service.dart';
import 'package:flauncher/providers/tv_inputs_service.dart';
import 'package:flauncher/providers/notifications_service.dart';
import 'package:flauncher/providers/watch_next_service.dart';
import 'package:flauncher/providers/app_channels_service.dart';
import 'package:flauncher/providers/weather_service.dart';
import 'package:flauncher/providers/online_wallpaper_service.dart';
import 'package:flauncher/providers/backup_service.dart';
import 'package:flutter/material.dart';
import 'providers/slideshow_service.dart';
import 'media_folder_settings.dart';
import 'providers/video_folder_service.dart';
import 'providers/now_playing_service.dart';
import 'providers/background_startup_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'providers/night_mode_service.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'providers/appearance_service.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'flauncher_app.dart';
import 'diagnostics_store.dart';
import 'diagnostic_settings.dart';
import 'providers/remote_panel_service.dart';
import 'widgets/remote_panel.dart';
import 'package:flauncher/l10n/app_localizations.dart';

const _crashGuard = MethodChannel('cutelauncher/crash_guard');
Future<void> _reportFatal() async {
  try { await _crashGuard.invokeMethod<bool>('fatal'); } catch (_) { /* Native journal is best effort. */ }
}
Future<void> main() async {
  LauncherWidgetsBinding.ensureInitialized();
  PlatformDispatcher.instance.onError = (error, stack) {
    DiagnosticsStore.instance.recordException('unhandled', error, stack);
    debugPrint('Unhandled launcher error: $error');
    unawaited(_reportFatal());
    return false;
  };
  try { await _runLauncher(); }
  catch (error, stack) {
    DiagnosticsStore.instance.recordException('startup', error, stack);
    await _reportFatal(); Error.throwWithStackTrace(error, stack);
  }
}

@pragma('vm:entry-point')
Future<void> remotePanelMain() => _runLauncher(remotePanel: true);
@pragma('vm:entry-point')
Future<void> recentAppsMain() => _runLauncher(remotePanel: true, recentApps: true);
@pragma('vm:entry-point')
Future<void> allAppsMain() => _runLauncher(remotePanel: true, allApps: true);

Future<void> _runLauncher({bool remotePanel = false, bool recentApps = false, bool allApps = false}) async {
  StartupTrace.mark('main');
  if (remotePanel && Platform.isAndroid) {
    LauncherWidgetsBinding.ensureInitialized(secondaryEngine: true);
  } else {
    WidgetsFlutterBinding.ensureInitialized();
  }
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks(['dadb'],
        await rootBundle.loadString('docs/DADB_LICENSE.txt'));
    yield LicenseEntryWithLineBreaks(['dadb', 'Okio', 'Kotlin', 'Kotlinx Coroutines',
        'JetBrains annotations', 'AndroidX', 'ReLinker', 'Guava ListenableFuture', 'JSpecify',
        'SMBJ', 'ASN.1', 'MBassador', 'SLF4J', 'Bouncy Castle'],
        await rootBundle.loadString('assets/licenses/android_runtime.txt'));
    yield LicenseEntryWithLineBreaks(['GeoNames'],
        await rootBundle.loadString('assets/licenses/geonames.txt'));
    for (final family in ['medeo', 'roboto', 'notoserif', 'robotomono', 'robotocondensed', 'outfit', 'manrope', 'onest', 'googlesans']) {
      yield LicenseEntryWithLineBreaks([family],
          await rootBundle.loadString('assets/fonts/LICENSE_$family.txt'));
    }
    yield LicenseEntryWithLineBreaks(['Medeo authors'],
        await rootBundle.loadString('assets/fonts/AUTHORS_medeo.txt'));
    yield LicenseEntryWithLineBreaks(['Google Sans trademarks'],
        await rootBundle.loadString('assets/fonts/TRADEMARKS_googlesans.txt'));
  });
  initializeDateFormatting();

  configureLauncherImageCache(secondaryEngine: remotePanel);

  // Global Error Boundary & Crash Protection
  FlutterError.onError = (FlutterErrorDetails details) {
    DiagnosticsStore.instance.recordException('framework', details.exception, details.stack);
    FlutterError.presentError(details);
    debugPrint('FLauncher Error Boundary: ${details.exception}');
  };

  ErrorWidget.builder = (FlutterErrorDetails details) {
    return Material(
      color: const Color(0xFF0F0F0F),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.warning_amber_rounded, color: Colors.amber, size: 48),
              const SizedBox(height: 12),
              Builder(builder: (context) => Text(
                AppLocalizations.of(context)?.appError ?? 'Something went wrong',
                style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              )),
              const SizedBox(height: 8),
              Text(
                details.exceptionAsString(),
                style: const TextStyle(color: Colors.white70, fontSize: 11),
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  };

  final fLauncherChannel = FLauncherChannel();
  final (sharedPreferences, ownPackageName) = await (
    SharedPreferences.getInstance(),
    fLauncherChannel.getPackageName(),
  ).wait;
  FLauncherDatabase? database;
  FLauncherDatabase launcherDatabase() => database ??= FLauncherDatabase(connect());
  // Both entry points that open the app database need the profile initialized.
  final canInitializeProfile = !remotePanel || allApps;
  final profileState = sharedPreferences.getString(initialProfileStateKey);
  if (profileState == 'pending' ||
      (canInitializeProfile && profileState != 'complete' && profileState != 'legacy')) {
    await initializeSettingsProfile(sharedPreferences,
      await getApplicationDocumentsDirectory(), launcherDatabase,
      primaryEngine: canInitializeProfile);
  }
  StartupTrace.mark('preferences');
  final settingsSync = SettingsSyncService(sharedPreferences);
  try { if (!remotePanel) await settingsSync.recover(); }
  catch (_) { debugPrint('Settings exchange recovery will be retried.'); }
  try {
    if (!remotePanel) await SettingsService.upgradeInformationFormats(sharedPreferences);
  } catch (_) {
    debugPrint('Information format migration will be retried.');
  }
  try {
    if (!remotePanel) await migrateMediaFolderPreferences(sharedPreferences);
  } catch (_) {
    debugPrint('Media folder migration will be retried.');
  }
  final settingsService = SettingsService(sharedPreferences);
  DiagnosticsStore.instance.settingsProvider = () => {
    ...settingsService.exportSettingsMap(),
    for (final key in DiagnosticSettings.preferenceKeys)
      if (sharedPreferences.containsKey(key)) key: sharedPreferences.get(key),
    'effective': {
      'memorySaver': settingsService.memorySaverEnabled,
      'focusAnimation': settingsService.appHighlightAnimationEnabled && !settingsService.memorySaverEnabled,
      'wallpaperFit': settingsService.memorySaverEnabled && settingsService.wallpaperFit == 'blurred'
          ? 'contain' : settingsService.wallpaperFit,
    },
  };
  final work = remotePanel ? null : ForegroundWork();
  PosterDiskCache posterDisk(String name) => PosterDiskCache(() async =>
      Directory('${(await getApplicationCacheDirectory()).path}/$name'));
  final disks = <MemoryCacheKind, PosterDiskCache>{
    if (!remotePanel) MemoryCacheKind.watchNextPosters: posterDisk('watch-next-posters-v1'),
    if (!remotePanel) MemoryCacheKind.appChannelPosters: posterDisk('app-feed-posters-v1'),
  };

  if (remotePanel) {
    bool closing = false;
    remotePanelChannel.setMethodCallHandler((call) async {
      if (call.method != 'dispose' || closing) return;
      closing = true;
      final widgetReport = DiagnosticsStore.instance.widgetDiagnostics.snapshot();
      runApp(const SizedBox.shrink());
      if (WidgetsBinding.instance.framesEnabled) {
        await WidgetsBinding.instance.endOfFrame;
      }
      await database?.close();
      await remotePanelChannel.invokeMethod<void>(
        'closed',
        jsonEncode(widgetReport),
      );
    });
  }
  StartupTrace.mark('runApp');
  // Inspect only services that have already started. A hidden Home must not
  // initialize backup or update services just to decide whether it can close.
  AutomaticBackupService? localBackups;
  BackupAutomationService? backups;
  UpdateService? updates;
  final app = FLauncherApp(remotePanel: remotePanel, recentApps: recentApps, allApps: allApps,
    backgroundOperationBusy: () =>
        localBackups?.busy == true || backups?.busy == true ||
        backups?.synchronization?.busy == true || updates?.busy == true);
  runApp(MultiProvider(
      providers: [
        Provider<ForegroundWork?>(create: (_) => work, dispose: (_, value) => value?.dispose()),
        ChangeNotifierProvider(create: (_) => NewYearService(sharedPreferences)),
        ChangeNotifierProvider(create: (_) => RemotePanelService(sharedPreferences)),
        ChangeNotifierProvider(create: (_) => CloudBackupService()),
        ChangeNotifierProvider(create: (_) => DriveBackupService()),
        ChangeNotifierProvider(create: (_) => NightModeService(sharedPreferences, remotePanel: remotePanel), lazy: false),
        ChangeNotifierProvider(create: (_) => updates = UpdateService(sharedPreferences)),
        ChangeNotifierProvider(create: (_) => AppearanceService(sharedPreferences)),
        Provider<BackupService>(
          create: (_) => BackupService(launcherDatabase(), sharedPreferences),
        ),
        ChangeNotifierProvider(
            create: (_) => settingsService,
            lazy: false),
        ChangeNotifierProvider(create: (context) => localBackups = AutomaticBackupService(
            context.read<BackupService>(), context.read<SettingsService>(), sharedPreferences)),
        ChangeNotifierProvider(create: (context) => MemoryResources(settings: context.read<SettingsService>(), secondaryEngine: remotePanel, posterDisks: disks,
            artworkCache: remotePanel ? null : FLauncherChannel.artworkCache), lazy: remotePanel),
        ChangeNotifierProvider(create: (context) => AppsService(fLauncherChannel, launcherDatabase(),
          settingsService: context.read<SettingsService>(), ownPackageName: ownPackageName, memoryResources: context.read<MemoryResources>(),
          catalogCache: remotePanel ? null : AppCatalogCache(), work: work, fastInitialCatalog: !remotePanel,
          onAppLaunched: allApps ? closeAllApps : null)),
        ChangeNotifierProvider(create: (_) => LauncherState()),
        ChangeNotifierProvider(create: (_) => ScreensaverService(work: work)..refresh()),
        ChangeNotifierProvider(create: (_) {
          final timer = SleepTimerService();
          if (!remotePanel) timer.refresh();
          return timer;
        }, lazy: remotePanel),
        ChangeNotifierProvider(create: (_) => NetworkService(fLauncherChannel, work: work)),
        ChangeNotifierProvider(create: (context) => AudioStatusService(settings: context.read<SettingsService>())),
        ChangeNotifierProvider(create: (_) => RemoteBatteryService(work: work)),
        ChangeNotifierProvider(create: (_) => StorageStatusService(work: work)),
        ChangeNotifierProvider(create: (context) => SystemStatusService(work: work, settings: context.read<SettingsService>())),
        ChangeNotifierProvider(create: (context) => NetworkSpeedService(work: work, settings: context.read<SettingsService>())),
        ChangeNotifierProvider(create: (_) => BackgroundStartupService()),
        ChangeNotifierProvider(create: (context) => VpnService(context.read<NetworkService>(), work: work)),
        ChangeNotifierProvider(
            create: (context) {
              SettingsService settingsService = Provider.of(context, listen: false);
              return WallpaperService(fLauncherChannel, settingsService);
            }
        ),
        ChangeNotifierProvider(
            create: (context) => BrightnessService(sharedPreferences, nightMode: context.read<NightModeService>()),
            lazy: remotePanel),
        ChangeNotifierProvider(create: (context) => TvInputsService(fLauncherChannel, preferences: sharedPreferences, settings: context.read<SettingsService>(), work: work)),
        ChangeNotifierProvider(create: (_) => NotificationsService(fLauncherChannel)),
        ChangeNotifierProvider(create: (context) => NowPlayingService(context.read<SettingsService>())),
        ChangeNotifierProvider(create: (context) => WatchNextService(fLauncherChannel, onAppLaunched: context.read<AppsService>().recordAppLaunch, memoryResources: context.read<MemoryResources>(), work: work, settings: context.read<SettingsService>(),
          disk: disks[MemoryCacheKind.watchNextPosters])),
        ChangeNotifierProvider(create: (context) => AppChannelsService(fLauncherChannel, context.read<SettingsService>(),
          apps: context.read<AppsService>(),
          onAppLaunched: context.read<AppsService>().recordAppLaunch, memory: context.read<MemoryResources>(), work: work,
          disk: disks[MemoryCacheKind.appChannelPosters])),
        ChangeNotifierProvider(create: (_) => WeatherService(fLauncherChannel, preferences: sharedPreferences, work: work)),
        ChangeNotifierProvider(create: (context) => OnlineWallpaperService(sharedPreferences, work: work, videoImport: context.read<WallpaperService>().videoImport)),
        ChangeNotifierProvider(create: (_) => NewYearWallpaperService(sharedPreferences, settingsService, work: work)),
        ChangeNotifierProvider(create: (context) => SlideshowService(sharedPreferences, context.read<SettingsService>())),
        ChangeNotifierProvider(create: (context) => VideoFolderService(
            sharedPreferences, context.read<SettingsService>(), context.read<LauncherState>())),
        ChangeNotifierProvider(create: (context) => backups = BackupAutomationService(
          sharedPreferences, context.read<BackupService>(), context.read<SettingsService>(),
          context.read<AutomaticBackupService>(), context.read<CloudBackupService>(), context.read<DriveBackupService>(),
          fixedMode: BackupMode.backup, createSynchronization: true,
          sources: [context.read<TvInputsService>(), context.read<SettingsService>(), context.read<AppearanceService>(), context.read<AppsService>(),
              context.read<RemotePanelService>(), context.read<VpnService>(), context.read<BackgroundStartupService>(),
            context.read<WallpaperService>(), context.read<BrightnessService>(), context.read<NightModeService>(),
            context.read<WeatherService>(), context.read<SlideshowService>(), context.read<VideoFolderService>(), context.read<OnlineWallpaperService>(),
            context.read<NotificationsService>(), context.read<WatchNextService>(), context.read<UpdateService>()],
          databaseSources: [context.read<AppsService>()],
          resourceSources: [context.read<WallpaperService>(), context.read<AppsService>()],
          apply: (file) => restoreBackupAndRefresh(context, file,
            restoreAction: () => context.read<BackupService>().replaceBackup(file, context.read<SettingsService>())),
          work: work,
        )),
      ],
      child: const bool.fromEnvironment('CUTE_PERFORMANCE_PROBE')
          ? EconomyDiagnostics(child: DeferredLauncherServices(child: app))
          : StartupTrace.enabled ? StartupDiagnostics(child: DeferredLauncherServices(child: app)) : DeferredLauncherServices(child: app)
    )
  );
}
