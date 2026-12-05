import 'information_formats.dart';
import 'overlay_appearance.dart';
import 'overlay_position.dart';
import 'volume_widget_content.dart';
import 'remote_battery_preferences.dart';
import 'quick_actions.dart';
import 'application_info_configuration.dart';

/// Local subscription; included in packets only to describe their contents.
const backupSyncGroupsKey = 'backup_sync_disabled_groups';

enum BackupSyncGroup {
  sections,
  homeOptions,
  continueWatching,
  topPanel,
  background,
  tiles,
  accent,
  animations,
  menuLayout,
  clockStyle,
  weatherSource,
  weatherDisplay,
  nightMode,
  brightness,
  notificationSettings,
  startup,
  language,
  updates,
  memory,
  other,
}

enum BackupSyncSection {
  home,
  appearance,
  weather,
  display,
  notifications,
  controls,
  general,
}

const backupSyncSections = {
  BackupSyncSection.home: [
    BackupSyncGroup.sections,
    BackupSyncGroup.homeOptions,
    BackupSyncGroup.continueWatching,
    BackupSyncGroup.topPanel,
  ],
  BackupSyncSection.appearance: [
    BackupSyncGroup.background,
    BackupSyncGroup.tiles,
    BackupSyncGroup.accent,
    BackupSyncGroup.animations,
    BackupSyncGroup.menuLayout,
    BackupSyncGroup.clockStyle,
  ],
  BackupSyncSection.weather: [
    BackupSyncGroup.weatherSource,
    BackupSyncGroup.weatherDisplay,
  ],
  BackupSyncSection.display: [
    BackupSyncGroup.nightMode,
    BackupSyncGroup.brightness,
  ],
  BackupSyncSection.notifications: [BackupSyncGroup.notificationSettings],
  BackupSyncSection.controls: [BackupSyncGroup.startup],
  BackupSyncSection.general: [
    BackupSyncGroup.language,
    BackupSyncGroup.updates,
    BackupSyncGroup.memory,
    BackupSyncGroup.other,
  ],
};

// Old broad choices expand into their children without resetting local data.
const _legacyGroups = {
  'home': [
    BackupSyncGroup.sections,
    BackupSyncGroup.homeOptions,
    BackupSyncGroup.continueWatching,
    BackupSyncGroup.topPanel,
  ],
  'appearance': [
    BackupSyncGroup.background,
    BackupSyncGroup.tiles,
    BackupSyncGroup.accent,
    BackupSyncGroup.animations,
    BackupSyncGroup.menuLayout,
  ],
  'weather': [BackupSyncGroup.weatherSource, BackupSyncGroup.weatherDisplay],
  'display': [
    BackupSyncGroup.nightMode,
    BackupSyncGroup.brightness,
    BackupSyncGroup.clockStyle,
  ],
  'notifications': [
    BackupSyncGroup.notificationSettings,
    BackupSyncGroup.updates,
  ],
  'controls': [BackupSyncGroup.homeOptions, BackupSyncGroup.startup],
  'general': [
    BackupSyncGroup.language,
    BackupSyncGroup.updates,
    BackupSyncGroup.memory,
    BackupSyncGroup.other,
  ],
};

bool hasLegacyBackupSyncGroups(Object? value) =>
    value is List && value.any(_legacyGroups.containsKey);

Set<BackupSyncGroup> disabledBackupSyncGroups(Object? value) {
  if (value == null) return {};
  if (value is! List ||
      value.any(
        (v) =>
            v is! String ||
            (!_legacyGroups.containsKey(v) &&
                !BackupSyncGroup.values.any((group) => group.name == v)),
      )) {
    throw const FormatException('Invalid sync groups');
  }
  return {
    for (final group in BackupSyncGroup.values)
      if (value.contains(group.name)) group,
    for (final name in value) ...?_legacyGroups[name],
  };
}

BackupSyncGroup? backupSyncPartGroup(String part) {
  if (part == 'database') return BackupSyncGroup.sections;
  if (part == 'resources') return BackupSyncGroup.background;
  if (part.startsWith('appearance:')) {
    final field = part.substring('appearance:'.length);
    if (field.startsWith('panelBackground') ||
        field == 'backgroundInformationAppearance') {
      return BackupSyncGroup.background;
    }
    if (field.startsWith('panel') || field == 'weatherIconPack') {
      return BackupSyncGroup.topPanel;
    }
    if (field.startsWith('settings')) return BackupSyncGroup.menuLayout;
    if (field.startsWith('notification')) {
      return BackupSyncGroup.notificationSettings;
    }
    if (field.startsWith('section')) return BackupSyncGroup.sections;
    return BackupSyncGroup.tiles;
  }
  final key = part.substring('setting:'.length);
  if (key.startsWith('sync_member_')) return null;
  if (key.startsWith('native_secret_weather_')) {
    return BackupSyncGroup.weatherSource;
  }
  if (key == 'native_config_vpn_widget') return BackupSyncGroup.topPanel;
  if (key == 'remote_panel_configuration') return BackupSyncGroup.topPanel;
  if (key == 'native_config_auto_launch' ||
      key == 'native_config_background_startup') {
    return BackupSyncGroup.startup;
  }
  if (key == 'native_config_launcher_control' ||
      key == 'native_config_recent_apps' ||
      key == 'native_secret_remote_mappings') {
    return BackupSyncGroup.homeOptions;
  }
  if (key == backupSyncGroupsKey) return null;
  if (key == sharedInformationDateTimeKey ||
      key == sharedInformationClockBehaviorKey ||
      key == 'information_panel_datetime' ||
      key == 'information_background_datetime') {
    return BackupSyncGroup.topPanel;
  }
  if (key == 'weather_configuration') return BackupSyncGroup.weatherSource;
  if (key.startsWith('weather_') ||
      key == 'show_weather_in_status_bar' ||
      key == 'show_weather_warnings' ||
      key == 'temperature_unit') {
    return BackupSyncGroup.weatherDisplay;
  }
  if (key == 'sleep_timer_configuration') return BackupSyncGroup.topPanel;
  if (key.startsWith('night_')) return BackupSyncGroup.nightMode;
  if (key.startsWith('brightness_')) return BackupSyncGroup.brightness;
  if (key.startsWith('screensaver_')) return BackupSyncGroup.clockStyle;
  if (const {
    'automatic_update_checks',
    'update_prereleases',
    'show_update_notifications',
  }.contains(key)) {
    return BackupSyncGroup.updates;
  }
  if (key.contains('notification')) return BackupSyncGroup.notificationSettings;
  if (key == 'app_language') return BackupSyncGroup.language;
  if (key == 'memory_saver_enabled') return BackupSyncGroup.memory;
  if (key == 'start_on_boot') return BackupSyncGroup.startup;
  if (key == 'tile_appearance' || key == 'app_banner_shape' || key == 'app_icon_pack') {
    return BackupSyncGroup.tiles;
  }
  if (key == 'accent_color') return BackupSyncGroup.accent;
  if (key == 'settings_menu_on_right' ||
      key == 'app_key_click_enabled' ||
      key == 'panel_tooltips_enabled') {
    return BackupSyncGroup.menuLayout;
  }
  if (const {
    'app_highlight_animation_enabled',
    'hide_highlight_outline_on_homescreen',
    'app_selector_transition_animation_enabled',
  }.contains(key)) {
    return BackupSyncGroup.animations;
  }
  if (key.startsWith('wallpaper_') ||
      key.startsWith('slideshow_') ||
      key.startsWith('custom_banner_') ||
      const {
        'background_source',
        'gradient_uuid',
        'time_based_wallpaper_enabled',
        'online_wallpaper',
        'new_year_wallpaper_interval',
      }.contains(key)) {
    return BackupSyncGroup.background;
  }
  if (key == 'category_appearance' ||
      key == 'app_channel_card_limit' ||
      key == 'show_app_name_in_feed_titles' ||
      key == 'show_genre_in_app_feeds' ||
      key == 'app_feed_rating_format' ||
      key.startsWith('tv_apps_section_')) {
    return BackupSyncGroup.sections;
  }
  if (key.startsWith('continue_watching_') ||
      key.startsWith('hidden_watch_next_') ||
      key.startsWith('watch_next_') ||
      key == 'show_continue_watching') {
    return BackupSyncGroup.continueWatching;
  }
  if (const {
    'auto_hide_app_bar',
    'show_date_in_status_bar',
    'show_time_in_status_bar',
    'date_format',
    'time_format',
    'wifi_usage_period',
    'show_wifi_widget_in_status_bar',
    'show_network_indicator_in_status_bar',
    'show_vpn_in_status_bar',
    'show_volume_in_status_bar',
    'show_remote_battery_in_status_bar',
    showRemoteBatteryPercentKey,
    remoteBatteryLowColorEnabledKey,
    remoteBatteryLowThresholdKey,
    volumeWidgetContentKey,
    'show_volume_overlay',
    volumeOverlayPositionKey,
    volumeOverlayAppearanceKey,
    'volume_update_interval',
    'show_nas_in_status_bar',
    'show_usb_in_status_bar',
    'show_system_in_status_bar',
    'show_network_speed_in_status_bar',
    'network_speed_interval',
    'system_show_cpu',
    'system_update_interval',
    'system_show_ram',
    'system_show_temperature',
    'show_inputs_widget_in_status_bar',
    'tv_inputs_configuration',
    'show_system_settings_in_status_bar',
    'show_sleep_timer_in_status_bar',
    quickActionsVisibleKey,
    quickActionsItemsKey,
    quickActionsOrderKey,
    'show_night_mode_in_status_bar',
    'show_now_playing',
  }.contains(key)) {
    return BackupSyncGroup.topPanel;
  }
  if (const {
    'back_button_action',
    'home_key_click_enabled',
    'card_focus_mode',
    'remember_category_focus',
    'show_category_titles',
    'show_app_names_below_icons',
    'hide_launcher_tile',
    'hide_android_settings_tile',
    applicationInfoConfigurationKey,
  }.contains(key)) {
    return BackupSyncGroup.homeOptions;
  }
  return BackupSyncGroup.other;
}

bool backupSyncPartEnabled(String part, Map settings) =>
    !disabledBackupSyncGroups(settings[backupSyncGroupsKey])
        .contains(backupSyncPartGroup(part));
