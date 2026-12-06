import 'package:flauncher/widgets/settings/new_year_page.dart';
import 'traffic_settings_page.dart';
import 'settings_destinations.dart';
import 'file_browser_settings_page.dart';
import 'volume_widget_settings_page.dart';
import 'widget_placement_page.dart';
import 'network_speed_settings_page.dart';
import 'app_channels_order_page.dart';
import 'app_channels_settings_page.dart';
import 'system_widget_settings_page.dart';
import 'vpn_settings_page.dart';
import 'sleep_timer_settings_page.dart';
import 'tv_power_page.dart';
import 'quick_actions_settings_page.dart';
import '../landscape_demo_presentation.dart';
import 'information_settings_page.dart';
import 'panel_clock_style_page.dart';
import 'remote_panel_page.dart';
import 'remote_battery_settings_page.dart';
import '../../models/category.dart';
import '../../providers/apps_service.dart';
import '../../providers/launcher_state.dart';
import '../../providers/remote_panel_service.dart';
import 'inputs_settings_page.dart';
import 'settings_style_page.dart';
import 'settings_panel_style.dart';
import 'automatic_backup_page.dart';
import 'settings_menu_layout.dart';
import '../../information_settings_geometry.dart';
import '../../providers/appearance_service.dart';
import 'settings_panel_presentation.dart';
import '../launcher_dialog.dart';
import 'package:provider/provider.dart';
import '../../providers/settings_service.dart';
import 'watch_next_limits_page.dart';

import 'package:flauncher/theme/launcher_style.dart';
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

import 'appearance_settings_page.dart';
import 'settings_route.dart';
import 'recent_apps_page.dart';
import 'memory_page.dart';
import 'memory_settings_page.dart';
import 'diagnostics_page.dart';
import 'updates_page.dart';
import 'adb_page.dart';
import 'auto_launch_page.dart';
import 'background_startup_page.dart';
import 'remote_buttons_page.dart';

import 'cloud_backup_page.dart';
import 'night_mode_page.dart';
import 'brightness_page.dart';
import 'appearance_page.dart';
import 'weather_page.dart';
import 'online_wallpaper_page.dart';

import 'package:flauncher/widgets/side_panel_dialog.dart';
import 'package:flauncher/widgets/settings/applications_panel_page.dart';
import 'package:flauncher/widgets/settings/launcher_sections_panel_page.dart';
import 'package:flauncher/widgets/settings/gradient_panel_page.dart';
import 'package:flauncher/widgets/settings/launcher_section_panel_page.dart';
import 'package:flauncher/widgets/settings/settings_panel_page.dart';
import 'package:flauncher/widgets/settings/status_bar_panel_page.dart';
import 'panel_order_page.dart';
import 'package:flauncher/widgets/settings/wallpaper_panel_page.dart';
import 'package:flauncher/widgets/settings/data_usage_period_page.dart';
import 'package:flauncher/widgets/settings/date_time_format_page.dart';
import 'package:flauncher/widgets/settings/app_details_page.dart';
import 'package:flauncher/widgets/settings/accent_color_page.dart';
import 'package:flauncher/widgets/settings/misc_panel_page.dart';
import 'package:flauncher/widgets/settings/interface_settings_page.dart';
import 'package:flauncher/widgets/settings/general_settings_page.dart';
import 'package:flauncher/widgets/settings/screensaver_clock_style_page.dart';
import 'package:flauncher/widgets/settings/accessibility_page.dart';
import 'package:flauncher/widgets/settings/backup_restore_page.dart';
import 'package:flauncher/widgets/settings/app_language_page.dart';
import 'package:flauncher/widgets/settings/blocked_notifications_page.dart';
import 'package:flauncher/widgets/settings/display_settings_page.dart';
import 'package:flauncher/widgets/settings/notifications_settings_page.dart';
import 'package:flauncher/widgets/settings/continue_watching_settings_page.dart';
import 'package:flauncher/widgets/settings/continue_watching_max_items_page.dart';
import 'package:flauncher/widgets/settings/continue_watching_apps_page.dart';
import 'package:flauncher/models/app.dart';
import 'package:flutter/material.dart';

class SettingsPanel extends StatefulWidget {
  final String? initialRoute;
  final VoidCallback? onClose;

  const SettingsPanel({super.key, this.initialRoute, this.onClose});

  @override
  State<SettingsPanel> createState() => _SettingsPanelState();
}

class _SettingsPanelState extends State<SettingsPanel> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  late final _observer = _SettingsRouteObserver(_routeChanged);
  bool _topPanel = false;
  bool _backgroundEditing = false;
  int? _editedSectionId;
  String? _editedFeedKey;
  bool _editingSpacer = false;
  (int?, String?) _preview = (null, null);
  bool? _informationSide;
  RemotePanelService? _previewService;
  LauncherState? _launcherState;

  @override
  void initState() {
    super.initState();
    _topPanel = _isTopPanelRoute(widget.initialRoute);
    _backgroundEditing = widget.initialRoute == BackgroundInformationSettingsPage.routeName;
    if (widget.initialRoute == ContinueWatchingSettingsPage.routeName) {
      _editedSectionId = ContinueWatchingSection.sectionId;
    }
  }

  @override
  void dispose() {
    final preview = _previewService;
    if (preview != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => preview.setSettingsPreview(this, false));
    }
    final launcher = _launcherState;
    if (launcher != null) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => launcher.setSectionPreview(this, null),
      );
    }
    super.dispose();
  }

  static bool _isTopPanelRoute(String? name) => name?.startsWith('information_') == true || {
      StatusBarPanelPage.routeName,
      RemotePanelPage.routeName,
      StatusBarObjectsPage.routeName,
      QuickActionsSettingsPage.routeName,
      QuickActionsOrderPage.routeName,
      InformationSettingsPage.routeName,
      BackgroundInformationSettingsPage.routeName,
      PanelInformationSettingsPage.routeName,
      InformationDataSettingsPage.routeName,
      InputsSettingsPage.routeName,
      SleepTimerSettingsPage.routeName,
      SleepTimerOptionsPage.routeName,
      SleepTimerOptionsPage.displayRouteName,
      SleepTimerPresetsPage.routeName,
      SleepTimerEditorPage.routeName,
      TrafficSettingsPage.routeName,
      NetworkSpeedSettingsPage.routeName,
      WidgetPlacementPage.routeName,
      RemoteBatterySettingsPage.routeName,
      VolumeWidgetSettingsPage.routeName,
      VolumeOverlaySettingsPage.routeName,
      SystemWidgetSettingsPage.routeName,
      VpnSettingsPage.routeName,
      PanelOrderPage.routeName,
      'panel_appearance',
      PanelClockStylePage.routeName,
      DateTimeFormatPage.routeName,
      DataUsagePeriodPage.routeName,
      WeatherPage.routeName,
      NotificationsSettingsPage.routeName,
      BlockedNotificationsPage.routeName,
    }.contains(name);

  void _routeChanged(
    String? name,
    bool remotePreview,
    bool backgroundEditing,
    _SectionSettingsRoute? sectionRoute,
    String? feedKey,
  ) {
    final topPanel = remotePreview || _isTopPanelRoute(name);
    final sectionId = sectionRoute?.sectionId;
    final editingSpacer = sectionRoute?.editingSpacer == true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (remotePreview) {
        _previewService ??= context.read<RemotePanelService?>();
      }
      _previewService?.setSettingsPreview(this, remotePreview);
      if (_topPanel != topPanel ||
          _backgroundEditing != backgroundEditing ||
          _editedSectionId != sectionId ||
          _editedFeedKey != feedKey ||
          _editingSpacer != editingSpacer) {
        setState(() {
          _topPanel = topPanel;
          _backgroundEditing = backgroundEditing;
          _editedSectionId = sectionId;
          _editedFeedKey = feedKey;
          _editingSpacer = editingSpacer;
        });
      }
    });
  }

  void _updateSectionPreview(int? sectionId) {
    final feedKey = sectionId == null ? null : _editedFeedKey;
    final preview = (sectionId, feedKey);
    if (_preview == preview) return;
    _preview = preview;
    _launcherState ??= context.read<LauncherState?>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _preview == preview) {
        _launcherState?.setSectionPreview(this, sectionId, feedKey: feedKey);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final preferredRight = context.select<SettingsService, bool>(
      (settings) => settings.settingsMenuOnRight,
    );
    final sectionId = _editedSectionId;
    final sectionVisible = switch (sectionId) {
      null => false,
      ContinueWatchingSection.sectionId =>
        context.select<SettingsService, bool>(
          (settings) => settings.showContinueWatching,
        ),
      _ => context.select<AppsService, bool>(
        (apps) => apps.launcherSections.any(
          (section) =>
              section is Category && section.id == sectionId && section.visible,
        ),
      ),
    };
    _updateSectionPreview(sectionVisible ? sectionId : null);
    final sectionOnRight = _editingSpacer || sectionVisible;
    final onRight = sectionOnRight || preferredRight;
    final service = context.watch<AppearanceService?>();
    if (service == null) {
      return _layout(context, onRight, false);
    }
    return ValueListenableBuilder<Rect?>(valueListenable: service.informationBounds,
      builder: (context, bounds, _) {
        if (!_backgroundEditing || sectionOnRight) {
          _informationSide = null;
          return _layout(context, onRight, false);
        }
        final side = informationSettingsSide(screen: MediaQuery.sizeOf(context),
          panelWidth: LauncherStyle.of(context).settingsWidth, block: bounds, preferredRight: _informationSide ?? preferredRight);
        _informationSide = side.onRight;
        return _layout(context, side.onRight, side.obscured);
      });
  }

  Widget _layout(BuildContext context, bool onRight, bool obscured) {
    final remotePreview = context.select<RemotePanelService?, bool>(
      (service) => service?.previewActive ?? false,
    );
    final panelHeight = remotePreview
        ? kToolbarHeight
        : (context.read<AppearanceService?>()?.appearance.panelHeight ?? kToolbarHeight);
    final topInset = _topPanel ? panelHeight : 0.0;
    return SettingsPanelStyle(
      builder: (context) => SettingsMenuLayout(
        onRight: onRight,
        informationObscured: obscured,
        topInset: topInset,
        child: SettingsPanelPresentation(
          child: LandscapeDemoPresentation(
            child: Builder(
              builder: (context) => _buildPanel(context, onRight, topInset),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPanel(BuildContext context, bool onRight, double topInset) {
    final demoActive = LandscapeDemoScope.activeOf(context);
    final panel = Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          children: [
            Positioned.fill(
              top: topInset,
              child: const LauncherPanelBackdrop(),
            ),
            // Tap outside to close
            GestureDetector(
              onTap: widget.onClose ?? () => Navigator.of(context).pop(),
              child: Container(color: Colors.transparent),
            ),
            // The side panel
            SidePanelDialog(
              seasonalFrame: true,
              topInset: topInset,
              width: LauncherStyle.of(context).settingsWidth,
              isRightSide: onRight,
              child: Navigator(
                observers: [_observer],
                key: _navigatorKey,
                initialRoute:
                    widget.initialRoute ?? SettingsPanelPage.routeName,
                onGenerateRoute: (settings) {
                  switch (settings.name) {
                    case NewYearPage.routeName:
                      return SettingsRoute(settings:settings,builder:(_)=>const NewYearPage());
                    case RecentAppsPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const RecentAppsPage());
                    case RemotePanelPage.routeName:
                      return SettingsRoute(settings: settings,
                        builder: (_) => const RemotePanelPage());
                    case SettingsStylePage.routeName:
                      return SettingsRoute(settings: settings,
                        builder: (_) => const SettingsStylePage());
                    case SettingsStylePage.notificationsRouteName:
                      return SettingsRoute(settings: settings,
                        builder: (_) => const SettingsStylePage(notifications: true));
                    case AppearanceSettingsPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const AppearanceSettingsPage(),
                      );
                    case 'panel_appearance':
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const AppearancePage(section: 'panel'),
                      );
                    case AppearancePage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const AppearancePage(),
                      );
                    case BrightnessPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const BrightnessPage(),
                      );
                    case SettingsPanelPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => SettingsPanelPage(),
                      );
                    case MemoryPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const MemoryPage(),
                      );
                    case 'memory_saver':
                    case MemorySettingsPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const MemorySettingsPage(),
                      );
                    case MemoryAdvancedPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const MemoryAdvancedPage(),
                      );
                    case DiagnosticsPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const DiagnosticsPage(),
                      );
                    case GeneralSettingsPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const GeneralSettingsPage(),
                      );
                    case LauncherFunctionsPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const LauncherFunctionsPage());
                    case LauncherAccessPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const LauncherAccessPage());
                    case LauncherDiagnosticsPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const LauncherDiagnosticsPage());
                    case WidgetsAndPanelsPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const WidgetsAndPanelsPage());
                    case WidgetSettingsPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const WidgetSettingsPage());
                    case FileBrowserSettingsPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const FileBrowserSettingsPage());
                    case UpdatesPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const UpdatesPage(),
                      );
                    case AdbPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const AdbPage(),
                      );
                    case AdbPage.connectionRouteName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const AdbPage(section: 'connection'),
                      );
                    case TvPowerPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const TvPowerPage());
                    case QuickActionsSettingsPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const QuickActionsSettingsPage());
                    case QuickActionsOrderPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const QuickActionsOrderPage());
                    case AutoLaunchPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const AutoLaunchPage());
                    case BackgroundStartupPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const BackgroundStartupPage());
                    case RemoteButtonsPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => RemoteButtonsPage.fromRoute(settings));
                    case CloudBackupPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const CloudBackupPage());

                    case SystemWidgetSettingsPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const SystemWidgetSettingsPage());
                    case NetworkSpeedSettingsPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const NetworkSpeedSettingsPage());
                    case RemoteBatterySettingsPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const RemoteBatterySettingsPage());
                    case VolumeWidgetSettingsPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const VolumeWidgetSettingsPage());
                    case TrafficSettingsPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const TrafficSettingsPage());
                    case VpnSettingsPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const VpnSettingsPage());
                    case SleepTimerSettingsPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const SleepTimerSettingsPage());
                    case InputsSettingsPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const InputsSettingsPage());
                    case NightModePage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const NightModePage(),
                      );
                    case InterfaceSettingsPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => InterfaceSettingsPage(),
                      );
                    case WallpaperPanelPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => WallpaperPanelPage(),
                      );
                    case StatusBarPanelPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => StatusBarPanelPage(),
                      );
                    case StatusBarObjectsPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const StatusBarObjectsPage(),
                      );
                    case PanelOrderPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const PanelOrderPage(),
                      );
                    case WeatherPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const WeatherPage(),
                      );
                    case OnlineWallpaperPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const OnlineWallpaperPage(),
                      );
                    case GradientPanelPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => GradientPanelPage(),
                      );
                    case ApplicationsPanelPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => ApplicationsPanelPage(),
                      );
                    case LauncherSectionsPanelPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => LauncherSectionsPanelPage(),
                      );
                    case LauncherSectionPanelPage.routeName:
                      final index = settings.arguments as int?;
                      final sections = context.read<AppsService>().launcherSections;
                      final section = index != null && index >= 0 && index < sections.length
                          ? sections[index]
                          : null;
                      return _SectionSettingsRoute(
                        settings: settings,
                        sectionId: section is Category ? section.id : null,
                        editingSpacer: section is LauncherSpacer,
                        builder: (_) => LauncherSectionPanelPage(
                          sectionIndex: index,
                        ),
                      );
                    case DataUsagePeriodPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => DataUsagePeriodPage(),
                      );
                    case PanelInformationSettingsPage.routeName:
                    case PanelClockStylePage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const PanelInformationSettingsPage());
                    case InformationSettingsPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const InformationSettingsPage());
                    case BackgroundInformationSettingsPage.routeName:
                      return SettingsRoute(settings: settings, builder: (_) => const BackgroundInformationSettingsPage());
                    case InformationDataSettingsPage.routeName:
                    case DateTimeFormatPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const InformationDataSettingsPage(),
                      );
                    case MiscPanelPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => MiscPanelPage(),
                      );
                    case ScreensaverClockStylePage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const ScreensaverClockStylePage(),
                      );
                    case AccentColorPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => AccentColorPage(),
                      );
                    case AccessibilityPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const AccessibilityPage(),
                      );
                    case BackupRestorePage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const BackupRestorePage(),
                      );
                    case AppLanguagePage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const AppLanguagePage(),
                      );
                    case BlockedNotificationsPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const BlockedNotificationsPage(),
                      );
                    case DisplaySettingsPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const DisplaySettingsPage(),
                      );
                    case NotificationsSettingsPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const NotificationsSettingsPage(),
                      );
                    case ContinueWatchingSettingsPage.routeName:
                      return _SectionSettingsRoute(
                        settings: settings,
                        sectionId: ContinueWatchingSection.sectionId,
                        builder: (_) => const ContinueWatchingSettingsPage(),
                      );
                    case AppChannelsOrderPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const AppChannelsOrderPage(),
                      );
                    case ContinueWatchingMaxItemsPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const ContinueWatchingMaxItemsPage(),
                      );
                    case AutomaticBackupPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const AutomaticBackupPage(),
                      );
                    case WatchNextLimitsPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const WatchNextLimitsPage(),
                      );
                    case ContinueWatchingAppsPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => const ContinueWatchingAppsPage(),
                      );
                    case AppDetailsPage.routeName:
                      return SettingsRoute(
                        settings: settings,
                        builder: (_) => AppDetailsPage(
                          application: settings.arguments as App,
                        ),
                      );
                    default:
                      throw ArgumentError.value(
                        settings.name,
                        "settings.name",
                        "Route not supported.",
                      );
                  }
                },
              ),
            ),
          ],
        ),
    );
    if (widget.onClose case final close?) {
      return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) async {
          if (!didPop && !(await _navigatorKey.currentState!.maybePop(result)) &&
              mounted) {
            close();
          }
        },
        child: panel,
      );
    }
    return NavigatorPopHandler(
      enabled: !demoActive,
      onPopWithResult: (_) {
        if (!demoActive) _navigatorKey.currentState!.maybePop();
      },
      child: panel,
    );
  }
}

class _SectionSettingsRoute extends SettingsRoute<dynamic> {
  final int? sectionId;
  final bool editingSpacer;

  _SectionSettingsRoute({
    required super.settings,
    required super.builder,
    required this.sectionId,
    this.editingSpacer = false,
  });
}

class _SettingsRouteObserver extends NavigatorObserver {
  final void Function(String?, bool, bool, _SectionSettingsRoute?, String?) changed;
  final _routes = <Route<dynamic>>[];
  _SettingsRouteObserver(this.changed);
  void _notify() => changed(_routes.lastOrNull?.settings.name,
      _routes.any((route) => route.settings.name == RemotePanelPage.routeName),
      _routes.any((route) => route.settings.name == BackgroundInformationSettingsPage.routeName),
      _routes.whereType<_SectionSettingsRoute>().lastOrNull,
      _routes.where((route) => route.settings.name == AppChannelEditorPage.routeName)
          .lastOrNull?.settings.arguments as String?);
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _routes.add(route);
    _notify();
  }
  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _routes.remove(route);
    _notify();
  }
  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _routes.remove(route);
    _notify();
  }
  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    final index = _routes.indexWhere((route) => identical(route, oldRoute));
    if (index >= 0) {
      if (newRoute == null) { _routes.removeAt(index); }
      else { _routes[index] = newRoute; }
    }
    _notify();
  }
}
