import '../category_appearance.dart';
import '../sleep_timer_configuration.dart';
import '../quick_actions.dart';
import '../application_info_configuration.dart';
import '../overlay_appearance.dart';
import '../overlay_position.dart';
import '../remote_battery_preferences.dart';
import '../volume_widget_content.dart';
import '../launcher_defaults.dart';
import '../native_wallpaper_video.dart';
import '../tv_inputs_configuration.dart';
import 'online_wallpaper_service.dart';
import '../adaptive_landscape.dart';
import '../diagnostics/screenshot_scene.dart';
import '../weather_text_format.dart';
import '../information_formats.dart';
import '../tile_appearance.dart';
import '../file_browser_options.dart';
// Historical constants and enum names are preserved for upstream and serialized data compatibility.
// ignore_for_file: constant_identifier_names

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

import 'service_lifecycle.dart';
import 'dart:async';
import '../feed_format.dart';
import 'dart:convert';
import '../watch_next_selection.dart';
import '../settings_import.dart';
import '../l10n/app_localizations.dart';

import 'package:flauncher/widgets/settings/back_button_actions.dart';
import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';

const _appHighlightAnimationEnabledKey = "app_highlight_animation_enabled";
const _memorySaverEnabledKey = "memory_saver_enabled";
const _appKeyClickEnabledKey = "app_key_click_enabled";
const _homeKeyClickEnabledKey = 'home_key_click_enabled';
const _autoHideAppBarKey = "auto_hide_app_bar";
const _gradientUuidKey = "gradient_uuid";
const _backButtonActionKey = "back_button_action";
const _dateFormatKey = "date_format";
const _showCategoryTitlesKey = "show_category_titles";
const _showAppNamesBelowIconsKey = "show_app_names_below_icons";
const _themesKey = "app_banner_shape";
const _hideHighlightOutlineOnHomescreenKey = "hide_highlight_outline_on_homescreen";
const _appSelectorTransitionAnimationEnabledKey = "app_selector_transition_animation_enabled";
const _showDateInStatusBarKey = "show_date_in_status_bar";
const _showTimeInStatusBarKey = "show_time_in_status_bar";
const _timeFormatKey = "time_format";
const _dataUsagePeriodKey = "wifi_usage_period";
const _showDataWidgetInStatusBarKey = "show_wifi_widget_in_status_bar";
const String _showNetworkIndicatorInStatusBarKey = "show_network_indicator_in_status_bar";
const String _accentColorKey = "accent_color";
const String _screensaverClockStyleKey = "screensaver_clock_style";
const String _timeBasedWallpaperEnabledKey = "time_based_wallpaper_enabled";
const String _showInputsWidgetInStatusBarKey = "show_inputs_widget_in_status_bar";
const String _showSystemSettingsInStatusBarKey = "show_system_settings_in_status_bar";
const String _hideLauncherTileKey = "hide_launcher_tile";
const String _hideAndroidSettingsTileKey = "hide_android_settings_tile";
const String _showContinueWatchingKey = "show_continue_watching";
const String _continueWatchingMaxItemsKey = "continue_watching_max_items";
const String _continueWatchingShowProgressKey = "continue_watching_show_progress";
const String _continueWatchingShowDescriptionKey = "continue_watching_show_description";
const String _continueWatchingOrderKey = "continue_watching_order";
const String _hiddenWatchNextProgramIdsKey = "hidden_watch_next_program_ids";
const String _hiddenWatchNextPackagesKey = "hidden_watch_next_packages";
const String _startOnBootKey = "start_on_boot";
const String _showNotificationsWidgetInStatusBarKey = "show_notifications_widget_in_status_bar";
const String _autoHideNotificationsWidgetKey = "auto_hide_notifications_widget";
const String _appLanguageKey = "app_language";
const String _showWeatherInStatusBarKey = "show_weather_in_status_bar";
const String _showWeatherWarningsKey = "show_weather_warnings";
const String _temperatureUnitKey = "temperature_unit";

const String TEMPERATURE_UNIT_CELSIUS = "celsius";
const String TEMPERATURE_UNIT_FAHRENHEIT = "fahrenheit";

// WiFi usage period options
const String DATA_USAGE_DAILY = "daily";
const String DATA_USAGE_WEEKLY = "weekly";
const String DATA_USAGE_MONTHLY = "monthly";

// Accent color presets (hex values)
const String ACCENT_COLOR_PURPLE = "7C4DFF";
const String ACCENT_COLOR_TEAL = "00BFA5";
const String ACCENT_COLOR_BLUE = "2979FF";
const String ACCENT_COLOR_ORANGE = "FF6D00";
const String ACCENT_COLOR_PINK = "F50057";
const String ACCENT_COLOR_GREEN = "00C853";
const String ACCENT_COLOR_WHITE = "FFFFFF";
const String ACCENT_COLOR_YELLOW = "FFD600";
const String ACCENT_COLOR_RED = "D50000";
const String ACCENT_COLOR_CYAN = "00E5FF";
const String ACCENT_COLOR_INDIGO = "536DFE";
const String ACCENT_COLOR_LIME = "AEEA00";
const String ACCENT_COLOR_AMBER = "FFAB00";
const String ACCENT_COLOR_ROSE = "FF4081";
const String ACCENT_COLOR_ICE_BLUE = "80D8FF";

enum CardFocusMode { remember, first, settings }

enum FileManagerPreference { ask, builtIn, external }

enum MemoryLimit {
  feedRam('poster_cache_feeds_ram', 4, 1, [4, 8, 16, 32, 64, 128]),
  feedDisk('poster_cache_feeds_disk', 32, 32, [0, 8, 16, 32, 64, 128]),
  watchRam('poster_cache_watch_next_ram', 4, 1, [4, 8, 16, 32, 64, 128]),
  watchDisk('poster_cache_watch_next_disk', 32, 32, [0, 8, 16, 32, 64, 128]),
  artworkDisk('memory_limit_artwork_disk', 32, 32, [0, 4, 8, 16, 32, 64]),
  icons('memory_limit_icons', 2, 1, [1, 2, 4, 8]),
  banners('memory_limit_banners', 6, 2, [2, 4, 6, 8, 16]),
  decodedApps('memory_limit_decoded_apps', 20, 8, [8, 16, 20, 32]),
  decodedPosters('memory_limit_decoded_posters', 30, 8, [8, 16, 30, 48, 64]),
  preload('memory_limit_preload', 32, 16, [0, 4, 8, 16, 32]);

  bool get isDisk => this == feedDisk || this == watchDisk || this == artworkDisk;

  const MemoryLimit(this.key, this.normal, this.economy, this.choices);
  final String key;
  final int normal, economy;
  final List<int> choices;
}

enum PosterCacheSection {
  appChannels(MemoryLimit.feedRam, MemoryLimit.feedDisk),
  watchNext(MemoryLimit.watchRam, MemoryLimit.watchDisk);

  const PosterCacheSection(this.ram, this.disk);
  final MemoryLimit ram, disk;
}

class SettingsService extends ChangeNotifier with ServiceLifecycle {
  static const _clearOnBackgroundKey = 'memory_limit_clear_on_background';
  static const minAppChannelCardLimit = 20;
  static const maxAppChannelCardLimit = 50;
  static const _appChannelCardLimitKey = 'app_channel_card_limit';
  static const _settingsStyleKeys = [
    _appKeyClickEnabledKey,
    'settings_menu_on_right',
    'panel_tooltips_enabled',
  ];
  static const _backgroundStyleKeys = [
    _gradientUuidKey,
    _timeBasedWallpaperEnabledKey,
    'background_source',
    newYearWallpaperIntervalKey,
    wallpaperSourceBeforeNewYearKey,
    landscapeSettingsKey,
  ];
  static const _wallpaperDisplayKeys = [
    'wallpaper_fit',
    'wallpaper_brightness',
    'wallpaper_saturation',
    'wallpaper_dimming',
    wallpaperPrecipitationKey,
  ];
  final landscapeDemo = ValueNotifier<LandscapeDemoFrame?>(null);
  ScreenshotScene? _screenshotScene = screenshotBuild
      ? ScreenshotScene.initial()
      : null;
  ScreenshotScene? get screenshotScene => _screenshotScene;

  void setScreenshotScene(ScreenshotScene? value) {
    if (!screenshotBuild) return;
    _screenshotScene = value;
    notifyListeners();
  }


  @override
  void dispose() {
    landscapeDemo.dispose();
    super.dispose();
  }

  static const defaultDateFormat = defaultInformationDateFormat;
  static const defaultTimeFormat = defaultInformationTimeFormat;
  final SharedPreferences _sharedPreferences;

  late bool _appHighlightAnimationEnabled;
  late bool _appKeyClickEnabled;
  late bool _memorySaverEnabled;
  bool get memorySaverEnabled => _memorySaverEnabled;
  late bool _autoHideAppBarEnabled;
  late bool _showCategoryTitles;
  late bool _showAppNamesBelowIcons;
  late bool _hideHighlightOutlineOnHomescreen;
  late bool _appSelectorTransitionAnimationEnabled;
  late bool _showDateInStatusBar;
  late bool _showTimeInStatusBar;
  late String? _gradientUuid;
  late String _backButtonAction;
  late String _dateFormat;
  late String _timeFormat;
  late String _dataUsagePeriod;
  late bool _showDataWidgetInStatusBar;
  late bool _showNetworkIndicatorInStatusBar;
  late String _accentColorHex;
  late String _screensaverClockStyle;
  late bool _timeBasedWallpaperEnabled;
  late bool _showInputsWidgetInStatusBar;
  late bool _showSystemSettingsInStatusBar;
  late bool _hideLauncherTile;
  late bool _hideAndroidSettingsTile;
  late bool _showContinueWatching;
  late String _continueWatchingCardSize;
  late int _continueWatchingMaxItems;
  late bool _continueWatchingShowProgress;
  late bool _continueWatchingShowDescription;
  late int _continueWatchingOrder;
  late List<String> _hiddenWatchNextProgramIds;
  late List<String> _hiddenWatchNextPackages;
  late bool _startOnBoot;
  late bool _showNotificationsWidgetInStatusBar;
  late bool _autoHideNotificationsWidget;
  late String _appLanguage;
  late bool _showWeatherInStatusBar;
  late bool _showWeatherWarnings;
  late String _temperatureUnit;
  late WeatherTextFormat _weatherTextFormat;

  bool get appHighlightAnimationEnabled => _appHighlightAnimationEnabled;

  bool get appKeyClickEnabled => _appKeyClickEnabled;
  bool get homeKeyClickEnabled => _sharedPreferences.getBool(_homeKeyClickEnabledKey) ?? false;

  bool get autoHideAppBarEnabled => _autoHideAppBarEnabled;

  bool get showCategoryTitles => _showCategoryTitles;

  bool get showAppNamesBelowIcons => _showAppNamesBelowIcons;

  String get themes => 'modern';
  LandscapeConfiguration get landscape => LandscapeConfiguration.decode(_sharedPreferences.getString(landscapeSettingsKey));
  Future<void> setLandscape(LandscapeConfiguration value) async {
    await _sharedPreferences.setString(landscapeSettingsKey, value.encode());
    notifyListeners();
  }
  String get wallpaperFit => _sharedPreferences.getString('wallpaper_fit') ?? 'cover';
  WallpaperVideoEngine get wallpaperVideoEngine => WallpaperVideoEngine.fromPreference(
    _sharedPreferences.getString(WallpaperVideoEngine.preferenceKey),
  );

  Future<void> setWallpaperVideoEngine(WallpaperVideoEngine engine) async {
    await _sharedPreferences.setString(WallpaperVideoEngine.preferenceKey, engine.name);
    notifyListeners();
  }
  String? get appIconPack => _sharedPreferences.getString('app_icon_pack');

  Future<void> setAppIconPack(String package) async {
    await _sharedPreferences.setString('app_icon_pack', package);
    notifyListeners();
  }
  double get wallpaperBrightnessMax =>
      backgroundSource == 'landscape' && landscape.motion ? 1.0 : 2.0;
  double get _storedWallpaperBrightness =>
      _sharedPreferences.getDouble('wallpaper_brightness') ?? 1.0;
  double get wallpaperBrightness =>
      _storedWallpaperBrightness.clamp(0.0, wallpaperBrightnessMax);
  double get wallpaperSaturation => _sharedPreferences.getDouble('wallpaper_saturation') ?? 1;
  double get wallpaperDimming => _sharedPreferences.getDouble('wallpaper_dimming') ?? 1;
  bool get wallpaperPrecipitation => _sharedPreferences.getBool(wallpaperPrecipitationKey) ?? false;

  Future<void> setWallpaperPrecipitation(bool enabled) async {
    await _sharedPreferences.setBool(wallpaperPrecipitationKey, enabled);
    notifyListeners();
  }

  Future<void> setWallpaperFit(String value) async {
    if (!['cover', 'contain', 'blurred'].contains(value)) return;
    await _sharedPreferences.setString('wallpaper_fit', value);
    notifyListeners();
  }

  Future<void> setWallpaperAdjustment(String key, double value) async {
    if (!['wallpaper_brightness', 'wallpaper_saturation', 'wallpaper_dimming'].contains(key) ||
        !value.isFinite || value < 0 || value > 2 ||
        (key == 'wallpaper_brightness' && value > wallpaperBrightnessMax)) {
      return;
    }
    await _sharedPreferences.setDouble(key, value);
    notifyListeners();
  }
  String get backgroundSource => _sharedPreferences.getString('background_source') ??
      (OnlineWallpaperConfiguration.decode(_sharedPreferences.getString(onlineWallpaperKey)).enabled
          ? 'online' : timeBasedWallpaperEnabled ? 'scheduled' : 'picture');
  String get wallpaperSourceBeforeNewYear {
    final saved = _sharedPreferences.get(wallpaperSourceBeforeNewYearKey);
    return saved is String && regularWallpaperSources.contains(saved) ? saved : LauncherDefaults.backgroundSource;
  }

  Future<void> selectWallpaperSource(String value, OnlineWallpaperService online) async {
    await setBackgroundSource(value);
    if (backgroundSource != value) return;
    final config = online.configuration;
    final enabled = value == 'online';
    final provider = enabled && !config.validUrl ? 'bing' : config.source;
    if (config.enabled != enabled || config.source != provider) {
      await online.configure(config.copyWith(enabled: enabled, source: provider));
    }
  }

  Future<void> setBackgroundSource(String source) async {
    if (source != newYearWallpaperSource && !regularWallpaperSources.contains(source)) return;
    final previous = backgroundSource;
    if (source == newYearWallpaperSource && previous != newYearWallpaperSource) {
      if (!await _sharedPreferences.setString(wallpaperSourceBeforeNewYearKey, previous)) {
        throw StateError('Unable to remember the previous wallpaper source');
      }
    }
    if (!await _sharedPreferences.setString('background_source', source)) {
      throw StateError('Unable to change the wallpaper source');
    }
    await setTimeBasedWallpaperEnabled(source == 'scheduled');
    notifyListeners();
  }
  Future<void> resetAppearanceSettings() => _resetAppearancePreferences([
    'app_icon_pack',
    _accentColorKey,
    _themesKey,
    _showAppNamesBelowIconsKey,
    _showCategoryTitlesKey,
    _hideHighlightOutlineOnHomescreenKey,
    _appHighlightAnimationEnabledKey,
    _appSelectorTransitionAnimationEnabledKey,
    _screensaverClockStyleKey,
    ..._settingsStyleKeys,
    ..._backgroundStyleKeys,
    ..._wallpaperDisplayKeys,
  ]);

  Future<void> resetAppearanceSection(String section) =>
      _resetAppearancePreferences(switch (section) {
        'tiles' => [_themesKey, _showAppNamesBelowIconsKey, 'app_icon_pack'],
        'focus' => [
          _hideHighlightOutlineOnHomescreenKey,
          _appHighlightAnimationEnabledKey,
          _appSelectorTransitionAnimationEnabledKey,
        ],
        'settings' => _settingsStyleKeys,
        'accent' => [_accentColorKey],
        'clock' => [_screensaverClockStyleKey],
        'wallpaperDisplay' => _wallpaperDisplayKeys,
        'background' => _backgroundStyleKeys,
        'panel' => [_autoHideAppBarKey],
        _ => <String>[],
      });

  // Apply the current profile only on explicit reset, never while reading old data.
  Future<void> _resetAppearancePreferences(List<String> keys) async {
    final defaults = LauncherDefaults.preferences;
    for (final key in keys) {
      final saved = switch (defaults[key]) {
        String v => await _sharedPreferences.setString(key, v),
        bool v => await _sharedPreferences.setBool(key, v),
        int v => await _sharedPreferences.setInt(key, v),
        double v => await _sharedPreferences.setDouble(key, v),
        _ => await _sharedPreferences.remove(key),
      };
      if (!saved) throw StateError('Unable to reset appearance preference');
    }
    reload();
    notifyListeners();
  }

  bool get hideHighlightOutlineOnHomescreen => _hideHighlightOutlineOnHomescreen;

  bool get appSelectorTransitionAnimationEnabled => _appSelectorTransitionAnimationEnabled;

  bool get showDateInStatusBar => _showDateInStatusBar;

  bool get showTimeInStatusBar => _showTimeInStatusBar;

  String? get gradientUuid => _gradientUuid;

  String get backButtonAction => _backButtonAction;

  String get dateFormat => informationDateTime().date;

  String get timeFormat => informationDateTime().time;

  String get dataUsagePeriod => _dataUsagePeriod;

  bool get showDataWidgetInStatusBar => _showDataWidgetInStatusBar;

  bool get showNetworkIndicatorInStatusBar => _showNetworkIndicatorInStatusBar;
  bool get showNasInStatusBar => _sharedPreferences.getBool('show_nas_in_status_bar') ?? true;
  bool get showUsbInStatusBar => _sharedPreferences.getBool('show_usb_in_status_bar') ?? true;
  Future<void> setShowNasInStatusBar(bool value) => _setSystemOption('show_nas_in_status_bar', value);
  Future<void> setShowUsbInStatusBar(bool value) => _setSystemOption('show_usb_in_status_bar', value);
  bool get showVpnInStatusBar => _sharedPreferences.getBool('show_vpn_in_status_bar') ?? true;
  bool get showSystemInStatusBar => _sharedPreferences.getBool('show_system_in_status_bar') ?? false;
  bool get showNetworkSpeedInStatusBar => _sharedPreferences.getBool('show_network_speed_in_status_bar') ?? false;
  int get networkSpeedInterval => (_sharedPreferences.getInt('network_speed_interval') ?? 3).clamp(1, 10);
  Future<void> setShowNetworkSpeedInStatusBar(bool value) => _setSystemOption('show_network_speed_in_status_bar', value);
  Future<void> setNetworkSpeedInterval(int value) async {
    if (!await _sharedPreferences.setInt('network_speed_interval', value.clamp(1, 10))) {
      throw StateError('Panel settings unavailable');
    }
    notifyListeners();
  }
  bool get systemShowCpu => _sharedPreferences.getBool('system_show_cpu') ?? true;
  int get systemUpdateInterval => (_sharedPreferences.getInt('system_update_interval') ?? 5).clamp(1, 10);
  Future<void> setSystemUpdateInterval(int value) async {
    if (!await _sharedPreferences.setInt('system_update_interval', value.clamp(1, 10))) {
      throw StateError('Panel settings unavailable');
    }
    notifyListeners();
  }
  bool get systemShowRam => _sharedPreferences.getBool('system_show_ram') ?? true;
  bool get systemShowTemperature => _sharedPreferences.getBool('system_show_temperature') ?? false;
  Future<void> _setSystemOption(String key, bool value) async {
    if (!await _sharedPreferences.setBool(key, value)) throw StateError('Panel settings unavailable');
    notifyListeners();
  }
  Future<void> setShowSystemInStatusBar(bool value) => _setSystemOption('show_system_in_status_bar', value);
  Future<void> setSystemShowCpu(bool value) => _setSystemOption('system_show_cpu', value);
  Future<void> setSystemShowRam(bool value) => _setSystemOption('system_show_ram', value);
  Future<void> setSystemShowTemperature(bool value) => _setSystemOption('system_show_temperature', value);
  bool get showVolumeInStatusBar => _sharedPreferences.getBool('show_volume_in_status_bar') ?? true;
  bool get showRemoteBatteryInStatusBar => _sharedPreferences.getBool('show_remote_battery_in_status_bar') ?? false;
  Future<void> setShowRemoteBatteryInStatusBar(bool value) => _setSystemOption('show_remote_battery_in_status_bar', value);
  bool get showRemoteBatteryPercent =>
      _sharedPreferences.getBool(showRemoteBatteryPercentKey) ?? true;
  Future<void> setShowRemoteBatteryPercent(bool value) =>
      _setSystemOption(showRemoteBatteryPercentKey, value);
  // A stored zero was the disabled option before the switch was added.
  bool get remoteBatteryLowColorEnabled =>
      _sharedPreferences.getBool(remoteBatteryLowColorEnabledKey) ??
      (_sharedPreferences.get(remoteBatteryLowThresholdKey) != 0);
  Future<void> setRemoteBatteryLowColorEnabled(bool value) =>
      _setSystemOption(remoteBatteryLowColorEnabledKey, value);
  int get remoteBatteryLowThreshold {
    final value = _sharedPreferences.get(remoteBatteryLowThresholdKey);
    return isRemoteBatteryLowThreshold(value)
        ? value as int
        : remoteBatteryDefaultLowThreshold;
  }
  Future<void> setRemoteBatteryLowThreshold(int value) async {
    RangeError.checkValueInInterval(value, 1, remoteBatteryMaxLowThreshold);
    if (!await _sharedPreferences.setInt(remoteBatteryLowThresholdKey, value)) {
      throw StateError('Panel settings unavailable');
    }
    notifyListeners();
  }
  VolumeWidgetContent get volumeWidgetContent =>
      VolumeWidgetContent.parse(_sharedPreferences.get(volumeWidgetContentKey)) ??
      VolumeWidgetContent.both;
  Future<void> setVolumeWidgetContent(VolumeWidgetContent value) async {
    if (!await _sharedPreferences.setString(volumeWidgetContentKey, value.name)) {
      throw StateError('Panel settings unavailable');
    }
    notifyListeners();
  }
  bool get showVolumeOverlay => _sharedPreferences.getBool('show_volume_overlay') ?? false;
  Future<void> setShowVolumeOverlay(bool value) => _setSystemOption('show_volume_overlay', value);
  OverlayPosition get volumeOverlayPosition =>
      OverlayPosition.parse(_sharedPreferences.getString(volumeOverlayPositionKey)) ?? OverlayPosition.topRight;
  Future<void> setVolumeOverlayPosition(OverlayPosition value) async {
    if (!await _sharedPreferences.setString(volumeOverlayPositionKey, value.name)) {
      throw StateError('Panel settings unavailable');
    }
    notifyListeners();
  }
  OverlayAppearance get volumeOverlayAppearance =>
      OverlayAppearance.parse(_sharedPreferences.getString(volumeOverlayAppearanceKey)) ??
      OverlayAppearance.topPanel;
  Future<void> setVolumeOverlayAppearance(OverlayAppearance value) async {
    if (!await _sharedPreferences.setString(volumeOverlayAppearanceKey, value.name)) {
      throw StateError('Panel settings unavailable');
    }
    notifyListeners();
  }
  int get volumeUpdateInterval => (_sharedPreferences.getInt('volume_update_interval') ?? 3).clamp(1, 10);
  Future<void> setVolumeUpdateInterval(int value) async {
    if (!await _sharedPreferences.setInt('volume_update_interval', value.clamp(1, 10))) {
      throw StateError('Panel settings unavailable');
    }
    notifyListeners();
  }
  Future<void> setShowVolumeInStatusBar(bool show) async {
    if (!await _sharedPreferences.setBool('show_volume_in_status_bar', show)) {
      throw StateError('Panel settings unavailable');
    }
    notifyListeners();
  }
  Future<void> setShowVpnInStatusBar(bool show) async {
    await _sharedPreferences.setBool('show_vpn_in_status_bar', show);
    notifyListeners();
  }

  bool get showInputsWidgetInStatusBar => _showInputsWidgetInStatusBar;
  bool get showSystemSettingsInStatusBar => _showSystemSettingsInStatusBar;
  bool get hideLauncherTile => _hideLauncherTile;
  bool get hideAndroidSettingsTile => _hideAndroidSettingsTile;
  bool get settingsMenuOnRight => _sharedPreferences.getBool('settings_menu_on_right') ?? false;
  bool get panelTooltipsEnabled => _sharedPreferences.getBool('panel_tooltips_enabled') ?? false;

  Future<void> setPanelTooltipsEnabled(bool value) async {
    if (!await _sharedPreferences.setBool('panel_tooltips_enabled', value)) {
      throw StateError('Unable to save panel tooltips setting');
    }
    notifyListeners();
  }

  Future<void> setSettingsMenuOnRight(bool value) async {
    await _sharedPreferences.setBool('settings_menu_on_right', value);
    notifyListeners();
  }
  bool get showContinueWatching => _showContinueWatching;

  int _savedLimit(MemoryLimit limit) {
    final saved = _sharedPreferences.get(limit.key);
    return saved is int && limit.choices.contains(saved) ? saved : limit.normal;
  }

  int memoryLimit(MemoryLimit limit) =>
      memorySaverEnabled && !limit.isDisk ? limit.economy : _savedLimit(limit);

  bool get clearCachesOnBackground =>
      memorySaverEnabled || _sharedPreferences.get(_clearOnBackgroundKey) == true;

  Future<void> setClearCachesOnBackground(bool value) async {
    if (memorySaverEnabled) return;
    if (!await _sharedPreferences.setBool(_clearOnBackgroundKey, value)) {
      throw StateError('Unable to save background cache setting');
    }
    if (!isDisposed) notifyListeners();
  }

  Future<void> resetMemoryLimits() async {
    if (memorySaverEnabled) return;
    try {
      for (final key in [...MemoryLimit.values.map((limit) => limit.key), _clearOnBackgroundKey]) {
        if (_sharedPreferences.containsKey(key) && !await _sharedPreferences.remove(key)) {
          throw StateError('Unable to reset memory limit');
        }
      }
    } finally {
      if (!isDisposed) notifyListeners();
    }
  }

  int posterCacheLimit(PosterCacheSection section, {required bool disk}) =>
      _savedLimit(disk ? section.disk : section.ram);

  Future<void> setPosterCacheLimit(
    PosterCacheSection section,
    int value, {
    required bool disk,
  }) => setMemoryLimit(disk ? section.disk : section.ram, value);

  Future<void> setMemoryLimit(MemoryLimit limit, int value) async {
    if (memorySaverEnabled && !limit.isDisk) return;
    if (!limit.choices.contains(value)) throw ArgumentError.value(value, limit.key);
    if (value == _savedLimit(limit)) return;
    if (!await _sharedPreferences.setInt(limit.key, value)) throw StateError('Unable to save memory limit');
    if (!isDisposed) notifyListeners();
  }

  int get appChannelCardLimit {
    final saved = _sharedPreferences.get(_appChannelCardLimitKey);
    return saved is int
        ? saved.clamp(minAppChannelCardLimit, maxAppChannelCardLimit)
        : minAppChannelCardLimit;
  }

  Future<void> setAppChannelCardLimit(int value) async {
    RangeError.checkValueInInterval(
      value,
      minAppChannelCardLimit,
      maxAppChannelCardLimit,
      'value',
    );
    if (value == appChannelCardLimit) return;
    if (!await _sharedPreferences.setInt(_appChannelCardLimitKey, value)) {
      throw StateError('Unable to save feed card limit');
    }
    notifyListeners();
  }

  FeedFormat appChannelFormat(String key, {bool detected = false}) {
    final values =
        _sharedPreferences.getStringList(
          detected ? 'app_channel_detected_formats' : 'app_channel_formats',
        ) ??
        [];
    final saved = values.where((v) => v.startsWith('$key=')).firstOrNull;
    return FeedFormat.values
            .where((v) => saved == '$key=${v.name}')
            .firstOrNull ??
        FeedFormat.auto;
  }

  Future<void> setAppChannelFormat(
    String key,
    FeedFormat format, {
    bool detected = false,
  }) async {
    if (!RegExp(r'^[a-zA-Z0-9_.]+:\d+$').hasMatch(key)) {
      throw const FormatException('Invalid app channel');
    }
    if (appChannelFormat(key, detected: detected) == format) return;
    final preference = detected
        ? 'app_channel_detected_formats'
        : 'app_channel_formats';
    final values = (_sharedPreferences.getStringList(preference) ?? [])
        .where((v) => !v.startsWith('$key='))
        .toList();
    if (format != FeedFormat.auto) values.add('$key=${format.name}');
    if (!await _sharedPreferences.setStringList(
      preference,
      values.reversed.take(128).toList().reversed.toList(),
    )) {
      throw StateError('Unable to save feed format');
    }
    notifyListeners();
  }

  bool get showAppNameInFeedTitles =>
      _sharedPreferences.get(showAppNameInFeedTitlesKey) != false;

  bool get showGenreInAppFeeds =>
      _sharedPreferences.get(showGenreInAppFeedsKey) != false;

  FeedRatingFormat get appFeedRatingFormat {
    final saved = _sharedPreferences.get(appFeedRatingFormatKey);
    return FeedRatingFormat.values.where((format) => format.name == saved)
            .firstOrNull ??
        FeedRatingFormat.outOfTen;
  }

  bool? appNameInFeedTitleOverride(String channelKey) =>
      _sharedPreferences.getBool('$feedTitleAppNameOverridePrefix$channelKey');

  Future<void> setShowGenreInAppFeeds(bool show) =>
      _setAppFeedDisplaySetting(showGenreInAppFeedsKey, show);

  Future<void> setAppFeedRatingFormat(FeedRatingFormat format) =>
      _setAppFeedDisplaySetting(appFeedRatingFormatKey, format.name);

  Future<void> setShowAppNameInFeedTitles(bool show) =>
      _setAppFeedDisplaySetting(showAppNameInFeedTitlesKey, show);

  Future<void> setAppNameInFeedTitleOverride(String channelKey, bool? show) =>
      _setAppFeedDisplaySetting(
        '$feedTitleAppNameOverridePrefix$channelKey',
        show,
      );

  Future<void> _appFeedDisplayWrite = Future.value();

  Future<void> _setAppFeedDisplaySetting(String key, Object? value) {
    final write = _appFeedDisplayWrite.then(
      (_) => _persistAppFeedDisplaySetting(key, value),
    );
    _appFeedDisplayWrite = write.catchError((Object _) {});
    return write;
  }

  Future<void> _persistAppFeedDisplaySetting(String key, Object? value) async {
    final previous = _sharedPreferences.get(key);
    if (previous == value) return;
    Future<bool> store(Object? setting) => switch (setting) {
      bool flag => _sharedPreferences.setBool(key, flag),
      String name => _sharedPreferences.setString(key, name),
      _ => _sharedPreferences.remove(key),
    };
    try {
      if (!await store(value)) {
        throw StateError('Unable to save app feed display setting');
      }
    } catch (_) {
      await store(previous);
      rethrow;
    }
    if (!isDisposed) notifyListeners();
  }

  String? appChannelName(String key) {
    final prefix = '$key=';
    final entry = _sharedPreferences
        .getStringList(appChannelNamesKey)
        ?.where((value) => value.startsWith(prefix))
        .firstOrNull;
    return entry?.substring(prefix.length);
  }

  Future<void> setAppChannelName(String key, String name) async {
    final trimmed = name.trim();
    if (!RegExp(r'^[a-zA-Z0-9_.]+:\d+$').hasMatch(key) || trimmed.isEmpty) {
      throw const FormatException('Invalid app channel name');
    }
    if (appChannelName(key) == trimmed) return;
    final previous = _sharedPreferences.getStringList(appChannelNamesKey);
    final names = [
      ...?previous?.where((value) => !value.startsWith('$key=')),
      '$key=$trimmed',
    ];
    try {
      if (!await _sharedPreferences.setStringList(appChannelNamesKey, names)) {
        throw StateError('Unable to save feed name');
      }
    } catch (_) {
      if (previous == null) {
        await _sharedPreferences.remove(appChannelNamesKey);
      } else {
        await _sharedPreferences.setStringList(appChannelNamesKey, previous);
      }
      rethrow;
    }
    notifyListeners();
  }

  // An empty entry separates the two groups in a single local preference.
  ({List<String> visible, List<String> hidden}) get appChannelsOrder {
    final saved = _sharedPreferences.getStringList(appChannelsOrderKey);
    if (saved == null) {
      return (
        visible:
            _sharedPreferences.getStringList('selected_app_channels') ?? [],
        hidden: <String>[],
      );
    }
    return (
      visible: saved.takeWhile((key) => key.isNotEmpty).toList(),
      hidden: saved.skipWhile((key) => key.isNotEmpty).skip(1).toList(),
    );
  }

  List<String> get selectedAppChannels =>
      List.unmodifiable(appChannelsOrder.visible);

  Future<void> setSelectedAppChannels(List<String> keys) =>
      setAppChannelsOrder(keys, appChannelsOrder.hidden);

  Future<void> setAppChannelsOrder(
    List<String> visible,
    List<String> hidden,
  ) async {
    final channelKey = RegExp(r'^[a-zA-Z0-9_.]+:\d+$');
    if (visible.length > 16 ||
        [...visible, ...hidden].any((key) => !channelKey.hasMatch(key))) {
      throw const FormatException('Invalid app channel selection');
    }
    final selected = visible.toSet();
    final order = [...selected, '', ...hidden.toSet().difference(selected)];
    final previous = _sharedPreferences.getStringList(appChannelsOrderKey);
    try {
      if (!await _sharedPreferences.setStringList(appChannelsOrderKey, order)) {
        throw StateError('Unable to save app channels');
      }
    } catch (_) {
      // SharedPreferences updates its cache before the platform confirms the write.
      if (previous == null) {
        await _sharedPreferences.remove(appChannelsOrderKey);
      } else {
        await _sharedPreferences.setStringList(appChannelsOrderKey, previous);
      }
      rethrow;
    }
    notifyListeners();
  }
  bool get showNowPlaying => _sharedPreferences.getBool('show_now_playing') ?? false;
  Future<void> setShowNowPlaying(bool value) async {
    await _sharedPreferences.setBool('show_now_playing', value);
    notifyListeners();
  }
  String get continueWatchingCardSize => _continueWatchingCardSize;
  int get continueWatchingMaxItems => _continueWatchingMaxItems;
  CardFocusMode get cardFocusMode {
    final saved = _sharedPreferences.getString('card_focus_mode');
    return CardFocusMode.values.where((mode) => mode.name == saved).firstOrNull ??
        CardFocusMode.first;
  }
  // Legacy backup field; Home and section-entry policies are independent.
  bool get rememberCategoryFocus => _sharedPreferences.getBool('remember_category_focus') ?? false;

  Future<void> setCardFocusMode(CardFocusMode mode) async {
    await _sharedPreferences.setString('card_focus_mode', mode.name);
    notifyListeners();
  }

  Future<void> setRememberCategoryFocus(bool value) async {
    await _sharedPreferences.setBool('remember_category_focus', value);
    notifyListeners();
  }

  Map<String, int> get watchNextAppLimits => Map.unmodifiable(
      parseWatchNextAppLimits(_sharedPreferences.getString(watchNextAppLimitsKey) ?? '{}') ?? {});

  Future<void> setWatchNextAppLimit(String package, int limit) async {
    if (package.isEmpty || limit < 0 || limit > 10000) throw ArgumentError('Invalid source limit');
    final limits = Map<String, int>.from(watchNextAppLimits);
    if (limit == 0) { limits.remove(package); } else { limits[package] = limit; }
    await _sharedPreferences.setString(watchNextAppLimitsKey, jsonEncode(limits));
    notifyListeners();
  }
  bool get continueWatchingShowProgress => _continueWatchingShowProgress;
  bool get continueWatchingShowDescription => _continueWatchingShowDescription;
  int get continueWatchingOrder => _continueWatchingOrder;
  List<String> get hiddenWatchNextProgramIds => List.unmodifiable(_hiddenWatchNextProgramIds);
  List<String> get hiddenWatchNextPackages => List.unmodifiable(_hiddenWatchNextPackages);
  bool get startOnBoot => _startOnBoot;
  bool get showNotificationsWidgetInStatusBar => _showNotificationsWidgetInStatusBar;
  bool get showSleepTimerInStatusBar => _sharedPreferences.getBool('show_sleep_timer_in_status_bar') ?? true;
  bool get showQuickActionsInStatusBar => _sharedPreferences.get(quickActionsVisibleKey) == true;
  String? get storedApplicationInfoConfiguration {
    final value = _sharedPreferences.get(applicationInfoConfigurationKey);
    return value is String ? value : null;
  }

  Future<void> setApplicationInfoConfiguration(ApplicationInfoConfiguration value) async {
    final previous = storedApplicationInfoConfiguration;
    final encoded = value.encode();
    if (previous == encoded) return;
    try {
      if (!await _sharedPreferences.setString(applicationInfoConfigurationKey, encoded)) {
        throw StateError('Unable to save application info configuration');
      }
    } catch (_) {
      if (previous == null) {
        await _sharedPreferences.remove(applicationInfoConfigurationKey);
      } else {
        await _sharedPreferences.setString(applicationInfoConfigurationKey, previous);
      }
      rethrow;
    }
    notifyListeners();
  }
  List<QuickAction> get quickActionsOrder =>
      QuickAction.orderFromSettings(_sharedPreferences.get(quickActionsOrderKey));
  List<QuickAction> get _enabledQuickActions =>
      QuickAction.fromSettings(_sharedPreferences.get(quickActionsItemsKey));
  List<QuickAction> get quickActions {
    final enabled = _enabledQuickActions;
    return quickActionsOrder.where(enabled.contains).toList();
  }
  Future<void> setShowQuickActionsInStatusBar(bool value) async {
    await _sharedPreferences.setBool(quickActionsVisibleKey, value);
    notifyListeners();
  }
  Future<void> setQuickActions(List<QuickAction> actions) async {
    await _sharedPreferences.setStringList(quickActionsItemsKey, [
      for (final action in QuickAction.values)
        if (actions.contains(action)) action.name,
    ]);
    notifyListeners();
  }
  Future<void> setQuickActionsOrder(List<QuickAction> order) async {
    final previous = _sharedPreferences.getStringList(quickActionsOrderKey);
    try {
      final saved = await _sharedPreferences.setStringList(quickActionsOrderKey, [
        for (final action in {...order, ...QuickAction.values}) action.name,
      ]);
      if (!saved) throw StateError('Unable to save quick action order');
    } catch (_) {
      if (previous == null) {
        await _sharedPreferences.remove(quickActionsOrderKey);
      } else {
        await _sharedPreferences.setStringList(quickActionsOrderKey, previous);
      }
      rethrow;
    }
    notifyListeners();
  }
  bool get showNightModeInStatusBar => _sharedPreferences.getBool('show_night_mode_in_status_bar') ?? true;
  Future<void> setShowNightModeInStatusBar(bool value) async {
    await _sharedPreferences.setBool('show_night_mode_in_status_bar', value);
    notifyListeners();
  }
  Future<void> setShowSleepTimerInStatusBar(bool value) async {
    await _sharedPreferences.setBool('show_sleep_timer_in_status_bar', value);
    notifyListeners();
  }
  bool get autoHideNotificationsWidget => _autoHideNotificationsWidget;
  bool get showWeatherInStatusBar => _showWeatherInStatusBar;
  bool get showWeatherWarnings => informationWeather().warnings;
  String get temperatureUnit => useFahrenheit ? TEMPERATURE_UNIT_FAHRENHEIT : TEMPERATURE_UNIT_CELSIUS;
  bool get useFahrenheit => informationWeather().fahrenheit;
  WeatherTextFormat get weatherTextFormat => informationWeather().format;

  InformationDateTimeFormat? _informationDates;
  WeatherDisplayOptions? _informationWeather;
  InformationDateTimeFormat informationDateTime() =>
      _informationDates ?? InformationDateTimeFormat(time: _timeFormat, date: _dateFormat);
  WeatherDisplayOptions informationWeather() =>
      _informationWeather ?? WeatherDisplayOptions(format: _weatherTextFormat,
        fahrenheit: _temperatureUnit == TEMPERATURE_UNIT_FAHRENHEIT, warnings: _showWeatherWarnings);

  Future<void> setInformationDateTime(InformationDateTimeFormat value) async {
    final encoded = value.encode();
    if (InformationDateTimeFormat.decode(encoded) == null) throw const FormatException('Invalid date/time format');
    if (!await _sharedPreferences.setString(sharedInformationDateTimeKey, encoded)) {
      throw StateError('Unable to save information format');
    }
    _informationDates = value;
    notifyListeners();
  }

  Future<void> setInformationWeather(WeatherDisplayOptions value) async {
    if (!await _sharedPreferences.setString(sharedInformationWeatherKey, value.encode())) {
      throw StateError('Unable to save weather display');
    }
    _informationWeather = value;
    notifyListeners();
  }

  String get appLanguage => _appLanguage;

  FileBrowserOptions get fileBrowserOptions =>
      FileBrowserOptions.tryDecode(
        _sharedPreferences.get(fileBrowserOptionsKey),
      ) ??
      const FileBrowserOptions();

  Future<void> setFileBrowserOptions(FileBrowserOptions value) async {
    if (!await _sharedPreferences.setString(
      fileBrowserOptionsKey,
      value.encode(),
    )) {
      throw StateError('Unable to save file browser options');
    }
    notifyListeners();
  }

  Map<String, String> _fileBrowserLocations() {
    try {
      final data = jsonDecode(
        _sharedPreferences.getString(fileBrowserLocationsKey) ?? '{}',
      );
      return data is Map
          ? {
              for (final entry in data.entries)
                if (entry.key is String && entry.value is String)
                  entry.key as String: entry.value as String,
            }
          : {};
    } catch (_) {
      return {};
    }
  }

  String? fileBrowserLocation(String key) => _fileBrowserLocations()[key];

  Future<void> rememberFileBrowserLocation(String key, String? path) async {
    final locations = _fileBrowserLocations();
    if (locations[key] == path) return;
    locations.remove(key);
    if (path != null) locations[key] = path;
    while (locations.length > 100) {
      locations.remove(locations.keys.first);
    }
    // Local navigation history does not notify preference/synchronization listeners.
    await _sharedPreferences.setString(
      fileBrowserLocationsKey,
      jsonEncode(locations),
    );
  }

  FileManagerPreference get fileManagerPreference =>
      FileManagerPreference.values
          .where((value) => value.name == _sharedPreferences.get('file_manager_preference'))
          .firstOrNull ??
      FileManagerPreference.ask;

  Future<void> setFileManagerPreference(FileManagerPreference value) async {
    if (!await _sharedPreferences.setString('file_manager_preference', value.name)) {
      throw StateError('Unable to save file manager preference');
    }
    notifyListeners();
  }

  Locale? get appLocale {
    if (_appLanguage.isEmpty || !AppLocalizations.supportedLocales.any(
      (locale) => locale.languageCode == _appLanguage,
    )) {
      return null;
    }
    return Locale(_appLanguage);
  }

  String get accentColorHex => _accentColorHex;

  String get screensaverClockStyle => _screensaverClockStyle;

  Color get accentColor {
    final hex = accentColorHex;
    return Color(int.parse("0xFF$hex"));
  }

  SettingsService(this._sharedPreferences) {
    reload();
  }

  static Map<String, String> _legacyInformationFormats(SharedPreferences preferences) {
    if (!legacyInformationFormatKeys.any(preferences.containsKey)) return {};
    return migrateInformationFormats({
      for (final key in preferences.getKeys()) key: preferences.get(key),
    });
  }

  static Future<void> upgradeInformationFormats(SharedPreferences preferences) async {
    final migrated = _legacyInformationFormats(preferences);
    if (decodeInformationClockBehavior(preferences.get(sharedInformationClockBehaviorKey)) == null) {
      final behavior = legacyInformationClockBehavior(
        TileAppearance.decode(preferences.getString(tileAppearanceKey)),
        showTime: preferences.getBool(_showTimeInStatusBarKey) ?? true,
      );
      migrated[sharedInformationClockBehaviorKey] = jsonEncode(behavior.toMap());
    }
    for (final entry in migrated.entries) {
      if (!await preferences.setString(entry.key, entry.value)) {
        await preferences.reload();
        throw StateError('Unable to migrate information formats');
      }
    }
  }

  void reload() {
    final migrated = _legacyInformationFormats(_sharedPreferences);
    _informationDates = InformationDateTimeFormat.decode(_sharedPreferences.get(sharedInformationDateTimeKey)) ??
        InformationDateTimeFormat.decode(migrated[sharedInformationDateTimeKey]);
    _informationWeather = WeatherDisplayOptions.decode(_sharedPreferences.get(sharedInformationWeatherKey)) ??
        WeatherDisplayOptions.decode(migrated[sharedInformationWeatherKey]);
    _memorySaverEnabled = _sharedPreferences.getBool(_memorySaverEnabledKey) ?? false;
    _appHighlightAnimationEnabled = _sharedPreferences.getBool(_appHighlightAnimationEnabledKey) ?? true;
    _appKeyClickEnabled = _sharedPreferences.getBool(_appKeyClickEnabledKey) ?? false;
    _autoHideAppBarEnabled = _sharedPreferences.getBool(_autoHideAppBarKey) ?? false;
    _showCategoryTitles = _sharedPreferences.getBool(_showCategoryTitlesKey) ?? true;
    _showAppNamesBelowIcons = _sharedPreferences.getBool(_showAppNamesBelowIconsKey) ?? false;
    _hideHighlightOutlineOnHomescreen = _sharedPreferences.getBool(_hideHighlightOutlineOnHomescreenKey) ?? false;
    _appSelectorTransitionAnimationEnabled = _sharedPreferences.getBool(_appSelectorTransitionAnimationEnabledKey) ?? true;
    _showDateInStatusBar = _sharedPreferences.getBool(_showDateInStatusBarKey) ?? true;
    _showTimeInStatusBar = _sharedPreferences.getBool(_showTimeInStatusBarKey) ?? true;
    _gradientUuid = _sharedPreferences.getString(_gradientUuidKey);
    _backButtonAction = _sharedPreferences.getString(_backButtonActionKey) ?? BACK_BUTTON_ACTION_NOTHING;
    _dateFormat = _sharedPreferences.getString(_dateFormatKey) ?? defaultDateFormat;
    _timeFormat = _sharedPreferences.getString(_timeFormatKey) ?? defaultTimeFormat;
    _dataUsagePeriod = _sharedPreferences.getString(_dataUsagePeriodKey) ?? DATA_USAGE_DAILY;
    _showDataWidgetInStatusBar = _sharedPreferences.getBool(_showDataWidgetInStatusBarKey) ?? false;
    _showNetworkIndicatorInStatusBar = _sharedPreferences.getBool(_showNetworkIndicatorInStatusBarKey) ?? true;
    _accentColorHex = _sharedPreferences.getString(_accentColorKey) ?? ACCENT_COLOR_PURPLE;
    _screensaverClockStyle = _sharedPreferences.getString(_screensaverClockStyleKey) ?? "minimal";
    _timeBasedWallpaperEnabled = _sharedPreferences.getBool(_timeBasedWallpaperEnabledKey) ?? false;
    _showInputsWidgetInStatusBar = _sharedPreferences.getBool(_showInputsWidgetInStatusBarKey) ?? true;
    _showSystemSettingsInStatusBar = _sharedPreferences.getBool(_showSystemSettingsInStatusBarKey) ?? true;
    _hideLauncherTile = _sharedPreferences.getBool(_hideLauncherTileKey) ?? false;
    _hideAndroidSettingsTile = _sharedPreferences.getBool(_hideAndroidSettingsTileKey) ?? true;
    _showContinueWatching = _sharedPreferences.getBool(_showContinueWatchingKey) ?? false;
    _continueWatchingCardSize = _sharedPreferences.getString(legacyWatchNextCardSizeKey) ?? "normal";
    _continueWatchingMaxItems = _sharedPreferences.getInt(_continueWatchingMaxItemsKey) ?? 15;
    _continueWatchingShowProgress = _sharedPreferences.getBool(_continueWatchingShowProgressKey) ?? true;
    _continueWatchingShowDescription = _sharedPreferences.getBool(_continueWatchingShowDescriptionKey) ?? true;
    _continueWatchingOrder = _sharedPreferences.getInt(_continueWatchingOrderKey) ?? 0;
    _hiddenWatchNextProgramIds = _sharedPreferences.getStringList(_hiddenWatchNextProgramIdsKey) ?? [];
    _hiddenWatchNextPackages = _sharedPreferences.getStringList(_hiddenWatchNextPackagesKey) ?? [];
    _startOnBoot = _sharedPreferences.getBool(_startOnBootKey) ?? false;
    _showNotificationsWidgetInStatusBar = _sharedPreferences.getBool(_showNotificationsWidgetInStatusBarKey) ?? true;
    _autoHideNotificationsWidget = _sharedPreferences.getBool(_autoHideNotificationsWidgetKey) ?? false;
    _appLanguage = _sharedPreferences.getString(_appLanguageKey) ?? "";
    _showWeatherInStatusBar = _sharedPreferences.getBool(_showWeatherInStatusBarKey) ?? false;
    _showWeatherWarnings = _sharedPreferences.getBool(_showWeatherWarningsKey) ?? true;
    _temperatureUnit = _sharedPreferences.getString(_temperatureUnitKey) ?? TEMPERATURE_UNIT_CELSIUS;
    _weatherTextFormat = WeatherTextFormat.tryDecode(_sharedPreferences.get(weatherTextFormatKey)) ??
        WeatherTextFormat.standard;
    notifyListeners();
  }

  (String?, SleepTimerConfiguration)? _sleepTimerCache;
  SleepTimerConfiguration get sleepTimerConfiguration {
    final source = _sharedPreferences.getString(sleepTimerConfigurationKey);
    final cached = _sleepTimerCache;
    if (cached != null && cached.$1 == source) return cached.$2;
    final configuration = SleepTimerConfiguration.decode(source);
    _sleepTimerCache = (source, configuration);
    return configuration;
  }

  Future<void> setSleepTimerConfiguration(SleepTimerConfiguration value) async {
    if (!await _sharedPreferences.setString(sleepTimerConfigurationKey, value.encode())) {
      throw StateError('Unable to save timer configuration');
    }
    notifyListeners();
  }

  Map<String, dynamic> exportSettingsMap() {
    return {
      sleepTimerConfigurationKey: sleepTimerConfiguration.encode(),
      quickActionsVisibleKey: showQuickActionsInStatusBar,
      quickActionsItemsKey: _enabledQuickActions.map((action) => action.name).toList(),
      quickActionsOrderKey: quickActionsOrder.map((action) => action.name).toList(),
      applicationInfoConfigurationKey: ApplicationInfoConfiguration.decode(storedApplicationInfoConfiguration).encode(),
      tvInputsConfigurationKey: _sharedPreferences.getString(tvInputsConfigurationKey) ?? const TvInputsConfiguration().encode(),
      _memorySaverEnabledKey: _memorySaverEnabled,
      _appHighlightAnimationEnabledKey: _appHighlightAnimationEnabled,
      _appKeyClickEnabledKey: _appKeyClickEnabled,
      if (_informationDates case final dates?)
        sharedInformationDateTimeKey: dates.encode(),
      if (_informationWeather case final weather?)
        sharedInformationWeatherKey: weather.encode(),
      sharedInformationClockBehaviorKey: ?validateInformationFormat(
        sharedInformationClockBehaviorKey,
        _sharedPreferences.get(sharedInformationClockBehaviorKey),
      ),
      _homeKeyClickEnabledKey: homeKeyClickEnabled,
      _autoHideAppBarKey: _autoHideAppBarEnabled,
      _showCategoryTitlesKey: _showCategoryTitles,
      _showAppNamesBelowIconsKey: _showAppNamesBelowIcons,
      'background_source': backgroundSource,
      if (backgroundSource == newYearWallpaperSource) wallpaperSourceBeforeNewYearKey: wallpaperSourceBeforeNewYear,
      landscapeSettingsKey: landscape.encode(),
      'wallpaper_fit': wallpaperFit,
      'app_icon_pack': appIconPack ?? '',
      'wallpaper_brightness': _storedWallpaperBrightness,
      'wallpaper_saturation': wallpaperSaturation,
      'wallpaper_dimming': wallpaperDimming,
      wallpaperPrecipitationKey: wallpaperPrecipitation,
      _hideHighlightOutlineOnHomescreenKey: _hideHighlightOutlineOnHomescreen,
      _appSelectorTransitionAnimationEnabledKey: _appSelectorTransitionAnimationEnabled,
      _showDateInStatusBarKey: _showDateInStatusBar,
      _showTimeInStatusBarKey: _showTimeInStatusBar,
      if (_gradientUuid != null) _gradientUuidKey: _gradientUuid,
      _backButtonActionKey: _backButtonAction,
      _dateFormatKey: _dateFormat,
      _timeFormatKey: _timeFormat,
      _dataUsagePeriodKey: _dataUsagePeriod,
      _showDataWidgetInStatusBarKey: _showDataWidgetInStatusBar,
      _showNetworkIndicatorInStatusBarKey: _showNetworkIndicatorInStatusBar,
      'show_vpn_in_status_bar': showVpnInStatusBar,
      'show_volume_in_status_bar': showVolumeInStatusBar,
      'show_remote_battery_in_status_bar': showRemoteBatteryInStatusBar,
      showRemoteBatteryPercentKey: showRemoteBatteryPercent,
      remoteBatteryLowColorEnabledKey: remoteBatteryLowColorEnabled,
      remoteBatteryLowThresholdKey: remoteBatteryLowThreshold,
      volumeWidgetContentKey: volumeWidgetContent.name,
      'show_volume_overlay': showVolumeOverlay,
      volumeOverlayPositionKey: volumeOverlayPosition.name,
      volumeOverlayAppearanceKey: volumeOverlayAppearance.name,
      'show_nas_in_status_bar': showNasInStatusBar,
      'show_usb_in_status_bar': showUsbInStatusBar,
      'show_system_in_status_bar': showSystemInStatusBar,
      'show_network_speed_in_status_bar': showNetworkSpeedInStatusBar,
      'network_speed_interval': networkSpeedInterval,
      'volume_update_interval': volumeUpdateInterval,
      'system_show_cpu': systemShowCpu,
      'system_update_interval': systemUpdateInterval,
      'system_show_ram': systemShowRam,
      'system_show_temperature': systemShowTemperature,
      _accentColorKey: _accentColorHex,
      _screensaverClockStyleKey: _screensaverClockStyle,
      _timeBasedWallpaperEnabledKey: _timeBasedWallpaperEnabled,
      _showInputsWidgetInStatusBarKey: _showInputsWidgetInStatusBar,
      _showSystemSettingsInStatusBarKey: _showSystemSettingsInStatusBar,
      _hideLauncherTileKey: _hideLauncherTile,
      _hideAndroidSettingsTileKey: _hideAndroidSettingsTile,
      _showContinueWatchingKey: _showContinueWatching,
      'show_now_playing': showNowPlaying,
      legacyWatchNextCardSizeKey: _continueWatchingCardSize,
      _continueWatchingMaxItemsKey: _continueWatchingMaxItems,
      'remember_category_focus': rememberCategoryFocus,
      'card_focus_mode': cardFocusMode.name,
      'settings_menu_on_right': settingsMenuOnRight,
      'panel_tooltips_enabled': panelTooltipsEnabled,
      watchNextAppLimitsKey: jsonEncode(watchNextAppLimits),
      _continueWatchingShowProgressKey: _continueWatchingShowProgress,
      _continueWatchingShowDescriptionKey: _continueWatchingShowDescription,
      _continueWatchingOrderKey: _continueWatchingOrder,
      _hiddenWatchNextProgramIdsKey: _hiddenWatchNextProgramIds,
      _hiddenWatchNextPackagesKey: _hiddenWatchNextPackages,
      _startOnBootKey: _startOnBoot,
      _showNotificationsWidgetInStatusBarKey: _showNotificationsWidgetInStatusBar,
      'show_sleep_timer_in_status_bar': showSleepTimerInStatusBar,
      'show_night_mode_in_status_bar': showNightModeInStatusBar,
      _autoHideNotificationsWidgetKey: _autoHideNotificationsWidget,
      _appLanguageKey: _appLanguage,
      'file_manager_preference': fileManagerPreference.name,
      fileBrowserOptionsKey: fileBrowserOptions.encode(),
      _showWeatherInStatusBarKey: _showWeatherInStatusBar,
      _showWeatherWarningsKey: _showWeatherWarnings,
      _temperatureUnitKey: _temperatureUnit,
      weatherTextFormatKey: _weatherTextFormat.encode(),
    };
  }

  Future<void> importSettingsMap(Map<String, dynamic> settingsMap) async {
    final expected = {
      for (final key in _sharedPreferences.getKeys()) key: _sharedPreferences.get(key),
      ...exportSettingsMap(),
    };
    for (final entry in compatibleSettingsForRestore(settingsMap, expected).entries) {
      final key = entry.key;
      final value = entry.value;
      if (value is bool) {
        await _sharedPreferences.setBool(key, value);
      } else if (value is int) {
        await _sharedPreferences.setInt(key, value);
      } else if (value is double) {
        await _sharedPreferences.setDouble(key, value);
      } else if (value is String) {
        await _sharedPreferences.setString(key, value);
      } else if (value is List) {
        await _sharedPreferences.setStringList(key, value.cast<String>());
      }
    }
    reload();
  }

  Future<void> setAppLanguage(String value) async {
    await _sharedPreferences.setString(_appLanguageKey, value);
    _appLanguage = value;
    notifyListeners();
  }

  Future<void> setAppHighlightAnimationEnabled(bool value) async {
    await _sharedPreferences.setBool(_appHighlightAnimationEnabledKey, value);
    _appHighlightAnimationEnabled = value;
    notifyListeners();
  }

  Future<void> setAppKeyClickEnabled(bool value) async {
    await _sharedPreferences.setBool(_appKeyClickEnabledKey, value);
    _appKeyClickEnabled = value;
    notifyListeners();
  }

  Future<void> setHomeKeyClickEnabled(bool value) async {
    if (!await _sharedPreferences.setBool(_homeKeyClickEnabledKey, value)) {
      throw StateError('Unable to save Home key sounds');
    }
    notifyListeners();
  }

  Future<void> setAutoHideAppBarEnabled(bool value) async {
    await _sharedPreferences.setBool(_autoHideAppBarKey, value);
    _autoHideAppBarEnabled = value;
    notifyListeners();
  }

  Future<void> setGradientUuid(String value) async {
    await _sharedPreferences.setString(_gradientUuidKey, value);
    _gradientUuid = value;
    notifyListeners();
  }

  Future<void> setBackButtonAction(String value) async {
    await _sharedPreferences.setString(_backButtonActionKey, value);
    _backButtonAction = value;
    notifyListeners();
  }

  Future<void> setDateTimeFormat(String dateFormatString, String timeFormatString) async {
    await Future.wait([
      _sharedPreferences.setString(_dateFormatKey, dateFormatString),
      _sharedPreferences.setString(_timeFormatKey, timeFormatString)
    ]);
    _dateFormat = dateFormatString;
    _timeFormat = timeFormatString;
    notifyListeners();
  }

  Future<void> setShowCategoryTitles(bool show) async {
    await _sharedPreferences.setBool(_showCategoryTitlesKey, show);
    _showCategoryTitles = show;
    notifyListeners();
  }

  Future<void> setShowAppNamesBelowIcons(bool show) async {
    await _sharedPreferences.setBool(_showAppNamesBelowIconsKey, show);
    _showAppNamesBelowIcons = show;
    notifyListeners();
  }

  Future<void> setHideHighlightOutlineOnHomescreen(bool enabled) async {
    await _sharedPreferences.setBool(_hideHighlightOutlineOnHomescreenKey, enabled);
    _hideHighlightOutlineOnHomescreen = enabled;
    notifyListeners();
  }

  Future<void> setAppSelectorTransitionAnimationEnabled(bool enabled) async {
    await _sharedPreferences.setBool(_appSelectorTransitionAnimationEnabledKey, enabled);
    _appSelectorTransitionAnimationEnabled = enabled;
    notifyListeners();
  }

  Future<void> setShowDateInStatusBar(bool show) async {
    await _sharedPreferences.setBool(_showDateInStatusBarKey, show);
    _showDateInStatusBar = show;
    notifyListeners();
  }

  Future<void> setMemorySaverEnabled(bool value) async {
    if (!await _sharedPreferences.setBool(_memorySaverEnabledKey, value)) throw StateError('Unable to save memory profile');
    if (isDisposed) return;
    _memorySaverEnabled = value;
    notifyListeners();
  }

  Future<void> setShowTimeInStatusBar(bool show) async {
    await _sharedPreferences.setBool(_showTimeInStatusBarKey, show);
    _showTimeInStatusBar = show;
    notifyListeners();
  }

  Future<void> setDataUsagePeriod(String period) async {
    await _sharedPreferences.setString(_dataUsagePeriodKey, period);
    _dataUsagePeriod = period;
    notifyListeners();
  }

  Future<void> setShowDataWidgetInStatusBar(bool show) async {
    await _sharedPreferences.setBool(_showDataWidgetInStatusBarKey, show);
    _showDataWidgetInStatusBar = show;
    notifyListeners();
  }

  Future<void> setShowNetworkIndicatorInStatusBar(bool show) async {
    await _sharedPreferences.setBool(_showNetworkIndicatorInStatusBarKey, show);
    _showNetworkIndicatorInStatusBar = show;
    notifyListeners();
  }

  Future<void> setAccentColor(String colorHex) async {
    await _sharedPreferences.setString(_accentColorKey, colorHex);
    _accentColorHex = colorHex;
    notifyListeners();
  }

  Future<void> setScreensaverClockStyle(String style) async {
    await _sharedPreferences.setString(_screensaverClockStyleKey, style);
    _screensaverClockStyle = style;
    notifyListeners();
  }

  bool get timeBasedWallpaperEnabled => _timeBasedWallpaperEnabled;

  Future<void> setTimeBasedWallpaperEnabled(bool enabled) async {
    await _sharedPreferences.setBool(_timeBasedWallpaperEnabledKey, enabled);
    _timeBasedWallpaperEnabled = enabled;
    notifyListeners();
  }

  Future<void> setShowInputsWidgetInStatusBar(bool show) async {
    await _sharedPreferences.setBool(_showInputsWidgetInStatusBarKey, show);
    _showInputsWidgetInStatusBar = show;
    notifyListeners();
  }

  Future<void> setShowSystemSettingsInStatusBar(bool show) async {
    await _sharedPreferences.setBool(_showSystemSettingsInStatusBarKey, show);
    _showSystemSettingsInStatusBar = show;
    notifyListeners();
  }

  Future<void> setHideLauncherTile(bool hide) async {
    await _sharedPreferences.setBool(_hideLauncherTileKey, hide);
    _hideLauncherTile = hide;
    notifyListeners();
  }

  Future<void> setHideAndroidSettingsTile(bool hide) async {
    await _sharedPreferences.setBool(_hideAndroidSettingsTileKey, hide);
    _hideAndroidSettingsTile = hide;
    notifyListeners();
  }

  Future<void> setShowContinueWatching(bool show) async {
    await _sharedPreferences.setBool(_showContinueWatchingKey, show);
    _showContinueWatching = show;
    notifyListeners();
  }

  Future<void> setContinueWatchingCardSize(String size) async {
    await _sharedPreferences.setString(legacyWatchNextCardSizeKey, size);
    _continueWatchingCardSize = size;
    notifyListeners();
  }

  Future<void> setContinueWatchingMaxItems(int count) async {
    await _sharedPreferences.setInt(_continueWatchingMaxItemsKey, count);
    _continueWatchingMaxItems = count;
    notifyListeners();
  }

  Future<void> setContinueWatchingShowProgress(bool show) async {
    await _sharedPreferences.setBool(_continueWatchingShowProgressKey, show);
    _continueWatchingShowProgress = show;
    notifyListeners();
  }

  Future<void> setContinueWatchingShowDescription(bool show) async {
    await _sharedPreferences.setBool(_continueWatchingShowDescriptionKey, show);
    _continueWatchingShowDescription = show;
    notifyListeners();
  }

  Future<void> setContinueWatchingOrder(int order) async {
    await _sharedPreferences.setInt(_continueWatchingOrderKey, order);
    _continueWatchingOrder = order;
    notifyListeners();
  }

  Future<void> hideWatchNextProgram(int id) async {
    final strId = id.toString();
    if (!_hiddenWatchNextProgramIds.contains(strId)) {
      _hiddenWatchNextProgramIds = List<String>.from(_hiddenWatchNextProgramIds)..add(strId);
      await _sharedPreferences.setStringList(_hiddenWatchNextProgramIdsKey, _hiddenWatchNextProgramIds);
      notifyListeners();
    }
  }

  Future<void> unhideWatchNextProgram(int id) async {
    final strId = id.toString();
    if (_hiddenWatchNextProgramIds.contains(strId)) {
      _hiddenWatchNextProgramIds = List<String>.from(_hiddenWatchNextProgramIds)..remove(strId);
      await _sharedPreferences.setStringList(_hiddenWatchNextProgramIdsKey, _hiddenWatchNextProgramIds);
      notifyListeners();
    }
  }

  Future<void> hideWatchNextPackage(String packageName) async {
    if (!_hiddenWatchNextPackages.contains(packageName)) {
      _hiddenWatchNextPackages = List<String>.from(_hiddenWatchNextPackages)..add(packageName);
      await _sharedPreferences.setStringList(_hiddenWatchNextPackagesKey, _hiddenWatchNextPackages);
      notifyListeners();
    }
  }

  Future<void> unhideWatchNextPackage(String packageName) async {
    if (_hiddenWatchNextPackages.contains(packageName)) {
      _hiddenWatchNextPackages = List<String>.from(_hiddenWatchNextPackages)..remove(packageName);
      await _sharedPreferences.setStringList(_hiddenWatchNextPackagesKey, _hiddenWatchNextPackages);
      notifyListeners();
    }
  }

  Future<void> unhideAllWatchNextPackages() async {
    _hiddenWatchNextPackages = [];
    await _sharedPreferences.remove(_hiddenWatchNextPackagesKey);
    notifyListeners();
  }

  Future<void> clearHiddenWatchNextPrograms() async {
    _hiddenWatchNextProgramIds = [];
    await _sharedPreferences.remove(_hiddenWatchNextProgramIdsKey);
    notifyListeners();
  }

  Future<void> clearAllHiddenWatchNext() async {
    _hiddenWatchNextProgramIds = [];
    _hiddenWatchNextPackages = [];
    await _sharedPreferences.remove(_hiddenWatchNextProgramIdsKey);
    await _sharedPreferences.remove(_hiddenWatchNextPackagesKey);
    notifyListeners();
  }

  Future<void> setStartOnBoot(bool enabled) async {
    await _sharedPreferences.setBool(_startOnBootKey, enabled);
    _startOnBoot = enabled;
    notifyListeners();
  }

  Future<void> setShowNotificationsWidgetInStatusBar(bool show) async {
    await _sharedPreferences.setBool(_showNotificationsWidgetInStatusBarKey, show);
    _showNotificationsWidgetInStatusBar = show;
    notifyListeners();
  }

  Future<void> setAutoHideNotificationsWidget(bool value) async {
    await _sharedPreferences.setBool(_autoHideNotificationsWidgetKey, value);
    _autoHideNotificationsWidget = value;
    notifyListeners();
  }

  Future<void> setShowWeatherInStatusBar(bool show) async {
    await _sharedPreferences.setBool(_showWeatherInStatusBarKey, show);
    _showWeatherInStatusBar = show;
    notifyListeners();
  }

  Future<void> setShowWeatherWarnings(bool show) async {
    await _sharedPreferences.setBool(_showWeatherWarningsKey, show);
    _showWeatherWarnings = show;
    notifyListeners();
  }

  Future<void> setWeatherTextFormat(WeatherTextFormat format) async {
    if (!await _sharedPreferences.setString(weatherTextFormatKey, format.encode())) {
      throw StateError('Could not save the weather text format');
    }
    if (isDisposed) return;
    _weatherTextFormat = format;
    notifyListeners();
  }

  Future<void> setTemperatureUnit(String unit) async {
    await _sharedPreferences.setString(_temperatureUnitKey, unit);
    _temperatureUnit = unit;
    notifyListeners();
  }
}
