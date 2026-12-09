import '../providers/new_year_service.dart';
import 'new_year_decorations.dart';
import 'settings/new_year_page.dart';
import '../information_placement.dart';
import '../diagnostics_store.dart';
import '../overlay_position.dart';
import '../key_sounds.dart';
import 'dart:async';
import 'audio_status_widget.dart';
import 'remote_battery_menu.dart';
import 'remote_battery_widget.dart';
import '../providers/storage_status_service.dart';
import 'storage_status_watch.dart';
import 'panel_tooltip.dart';
import 'panel_overlay_anchors.dart';
import 'system_status_widget.dart';
import 'system_status_menu.dart';
import 'traffic_usage_menu.dart';
import 'network_speed_widget.dart';
import 'network_speed_menu.dart';
import 'sleep_timer_label.dart';
import '../panel_layout.dart';
import 'information_menu.dart';
import 'panel_clock.dart';
import 'combined_information.dart';
import '../providers/remote_panel_service.dart';
import 'package:flauncher/widgets/launcher_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show OverflowBoxFit;
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../providers/appearance_service.dart';
import '../providers/settings_service.dart';
import '../providers/update_service.dart';
import '../providers/apps_service.dart';
import '../providers/tv_inputs_service.dart';
import '../providers/notifications_service.dart';
import '../providers/weather_service.dart';
import '../providers/network_service.dart';
import '../providers/vpn_service.dart';
import '../tile_appearance.dart';
import 'appearance_surface.dart';
import 'android_settings_icon.dart';
import 'daily_data_usage_widget.dart';
import 'date_time_widget.dart';
import 'network_widget.dart';
import 'vpn_widget.dart';
import 'weather_status_bar_widget.dart';
import 'top_panel_item.dart';
import 'settings/settings_panel.dart';
import 'settings/inputs_panel.dart';
import 'settings/notifications_panel.dart';
import '../l10n/app_localizations.dart';
import '../providers/sleep_timer_service.dart';
import 'sleep_timer_menu.dart';
import '../providers/night_mode_service.dart';
import 'night_mode_menu.dart';
import 'quick_actions_menu.dart';

class FocusAwareAppBar extends StatefulWidget implements PreferredSizeWidget {
  final RemotePanelService? remotePanel;
  final double height;
  const FocusAwareAppBar({
    super.key,
    this.remotePanel,
    this.height = kToolbarHeight,
  });

  double get toolbarHeight => remotePanel == null ? height : kToolbarHeight;

  @override
  State<FocusAwareAppBar> createState() => FocusAwareAppBarState();
  @override
  Size get preferredSize => Size.fromHeight(toolbarHeight);
}

class FocusAwareAppBarState extends State<FocusAwareAppBar> {
  bool focused = false;
  bool _settingsOpen = false;
  String? _activeWidget;
  void _setOpenWidget(String? id) => setState(() {
    _settingsOpen = id != null;
    _activeWidget = id;
  });
  final _holidayFocus = FocusNode();
  final _settingsFocusNode = FocusNode();
  final _systemSettingsFocusNode = FocusNode();
  final _inputsFocusNode = FocusNode();
  final _notificationsFocusNode = FocusNode();
  final _sleepTimerFocusNode = FocusNode();
  final _quickActionsFocusNode = FocusNode();
  final _trafficFocusNode = FocusNode();
  final _networkSpeedFocusNode = FocusNode();
  final _remoteBatteryFocusNode = FocusNode();
  final _systemFocusNode = FocusNode();
  final _vpnFocusNode = FocusNode();
  final _nasFocusNode = FocusNode();
  final _usbFocusNode = FocusNode();
  final _nightModeFocusNode = FocusNode();
  final _dateFocusNode = FocusNode();
  final _clockFocusNode = FocusNode();
  final _weatherFocusNode = FocusNode();
  FocusNode get dateFocusNode => _dateFocusNode;
  FocusNode get settingsFocusNode => _settingsFocusNode;
  FocusNode get systemSettingsFocusNode => _systemSettingsFocusNode;
  FocusNode get inputsFocusNode => _inputsFocusNode;
  FocusNode get notificationsFocusNode => _notificationsFocusNode;
  void focusSettings() => _settingsFocusNode.requestFocus();
  void focusFirst() {
    final nodes = {'settings': _settingsFocusNode, 'systemSettings': _systemSettingsFocusNode,
      'nas': _nasFocusNode, 'usb': _usbFocusNode, PanelLayout.quickActions: _quickActionsFocusNode,
      'inputs': _inputsFocusNode, 'notifications': _notificationsFocusNode,
      'networkSpeed': _networkSpeedFocusNode, 'remoteBattery': _remoteBatteryFocusNode, 'system': _systemFocusNode, 'traffic': _trafficFocusNode, 'vpn': _vpnFocusNode, 'sleepTimer': _sleepTimerFocusNode, 'nightMode': _nightModeFocusNode, 'weather': _weatherFocusNode, 'date': _dateFocusNode, 'time': _clockFocusNode, PanelLayout.informationGroup: _dateFocusNode};
    final layout = widget.remotePanel?.layout ??
        (context.read<AppearanceService?>()?.appearance ?? const TileAppearance()).panelLayout;
    final composition = _informationComposition();
    final (left, right) = layout.displayOrders(composition.combined, excluded: composition.excluded);
    for (final id in [...left, ...right]) {
      final node = nodes[id];
      if (node?.context != null) { node!.requestFocus(); return; }
    }
    FocusScope.of(context).nextFocus();
  }

  bool _buttonOnRight(FocusNode node) {
    final box = node.context?.findRenderObject();
    if (box is RenderBox && box.hasSize) {
      return box.localToGlobal(box.size.center(Offset.zero)).dx >
          MediaQuery.sizeOf(context).width / 2;
    }
    return false;
  }

  Future<void> _openButtonPanel(FocusNode node, bool inputs) async {
    final box = node.context?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final anchor = box.localToGlobal(Offset.zero) & box.size;
    final onRight = _buttonOnRight(node);
    _setOpenWidget(inputs ? 'inputs' : 'notifications');
    if (inputs) {
      unawaited(context.read<TvInputsService>().refreshInputs().catchError((Object e) {
        debugPrint('Unable to refresh TV inputs: $e');
      }));
    }
    try {
      await showLauncherDialog<void>(
        context: context,
        highlightRect: anchor,
        highlightRectResolver: () => launcherControlBounds(node),
        useSafeArea: false,
        styleDialog: false,
        barrierColor: Colors.transparent,
        builder: (_) => inputs
            ? InputsPanel(
                isRightSide: onRight,
                topInset: widget.toolbarHeight,
                anchor: anchor,
              )
            : NotificationsPanel(
                isRightSide: onRight,
                topInset: widget.toolbarHeight,
                anchor: anchor,
              ),
      );
    } finally {
      if (mounted) {
        _setOpenWidget(null);
        _returnToObject(node);
      }
    }
  }

  final _objectKeys = <String, GlobalKey>{};

  void _returnToObject(FocusNode node) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _activeWidget != null) return;
      if (node.context != null) {
        node.requestFocus();
      } else {
        focusFirst();
      }
    });
  }

  void _restoreFocusWhenHidden(List<(bool, FocusNode)> objects) {
    for (final (visible, node) in objects) {
      if (!visible && node.hasFocus) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && _activeWidget == null) focusFirst();
        });
        return;
      }
    }
  }

  KeyEventResult _cyclePanelFocus(FocusNode panel, KeyEvent event, bool enabled) {
    if (!enabled || _settingsOpen ||
        (event is! KeyDownEvent && event is! KeyRepeatEvent)) {
      return KeyEventResult.ignored;
    }
    final delta = event.logicalKey == LogicalKeyboardKey.arrowLeft ? -1
        : event.logicalKey == LogicalKeyboardKey.arrowRight ? 1 : 0;
    if (delta == 0) return KeyEventResult.ignored;
    final nodes = panel.traversalDescendants.where((node) {
      final context = node.context;
      final box = context?.findRenderObject();
      return context != null && node.canRequestFocus && !node.skipTraversal &&
          context.findAncestorWidgetOfExactType<TopPanelItem>() != null &&
          box is RenderBox && box.attached && box.hasSize;
    }).toList();
    double x(FocusNode node) {
      final box = node.context!.findRenderObject()! as RenderBox;
      return box.localToGlobal(box.size.center(Offset.zero)).dx;
    }
    nodes.sort((a, b) => x(a).compareTo(x(b)));
    final index = nodes.indexWhere((node) => node.hasFocus);
    if (index < 0 || nodes.isEmpty) return KeyEventResult.ignored;
    nodes[(index + delta) % nodes.length].requestFocus();
    playKeySound(context);
    return KeyEventResult.handled;
  }
  @override
  void dispose() {
    for (final node in [
      _holidayFocus,
      _settingsFocusNode,
      _systemSettingsFocusNode,
      _inputsFocusNode,
      _notificationsFocusNode,
      _sleepTimerFocusNode,
      _quickActionsFocusNode,
      _trafficFocusNode,
      _networkSpeedFocusNode,
      _remoteBatteryFocusNode,
      _systemFocusNode,
      _vpnFocusNode,
      _nasFocusNode,
      _usbFocusNode,
      _nightModeFocusNode,
      _dateFocusNode,
      _clockFocusNode,
      _weatherFocusNode,
    ]) {
      node.dispose();
    }
    super.dispose();
  }

  Future<void> _openSettings([String? initialRoute]) async {
    setState(() => _settingsOpen = true);
    await showLauncherDialog<void>(
      context: context,
      styleDialog: false,
      barrierColor: Colors.transparent,
      builder: (_) => SettingsPanel(initialRoute:initialRoute),
    );
    if (mounted) setState(() => _settingsOpen = false);
  }

  Future<void> _openCalendar() => _openInformation('calendar', _dateFocusNode);

  Future<void> _openInformation(String action, FocusNode node) async {
    final box = node.context?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final anchor = box.localToGlobal(Offset.zero) & box.size;
    _setOpenWidget(node == _weatherFocusNode ? 'weather' : node == _clockFocusNode ? 'time' : 'date');
    try {
      await showLauncherDialog<void>(
        context: context,
        highlightRect: anchor,
        highlightRectResolver: () => launcherControlBounds(node),
        barrierColor: Colors.transparent,
        useSafeArea: false,
        styleDialog: false,
        builder: (_) => InformationMenu(
          anchor: anchor,
          topInset: widget.toolbarHeight,
          initialAction: action,
          resolveAction: () {
            final composition = _informationComposition();
            final id = node == _weatherFocusNode ? 'weather' : node == _clockFocusNode ? 'time' : 'date';
            if (composition.combined) return composition.action;
            if (!composition.members.contains(id)) return null;
            return id == 'weather' ? 'weather' : 'calendar';
          },
          weatherOrigin: node == _weatherFocusNode,
        ),
      );
    } finally {
      if (mounted) {
        _setOpenWidget(null);
        if (node.context != null) {
          node.requestFocus();
        } else {
          focusFirst();
        }
      }
    }
  }

  Future<void> _openNightMode() async {
    final box = _nightModeFocusNode.context?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final anchor = box.localToGlobal(Offset.zero) & box.size;
    _setOpenWidget('nightMode');
    await showLauncherDialog<void>(
      context: context,
      highlightRect: anchor,
      highlightRectResolver: () => launcherControlBounds(_nightModeFocusNode),
      useSafeArea: false,
      styleDialog: false,
      barrierColor: Colors.transparent,
      builder: (_) => NightModeMenu(anchor: anchor),
    );
    if (mounted) {
      _setOpenWidget(null);
      if (_nightModeFocusNode.context != null) {
        _nightModeFocusNode.requestFocus();
      } else {
        _settingsFocusNode.requestFocus();
      }
    }
  }

  Future<void> _openSystem() async {
    final box = _systemFocusNode.context?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final anchor = box.localToGlobal(Offset.zero) & box.size;
    _setOpenWidget('system');
    try {
      await showLauncherDialog<void>(context: context, highlightRect: anchor,
        highlightRectResolver: () => launcherControlBounds(_systemFocusNode),
        useSafeArea: false, styleDialog: false, barrierColor: Colors.transparent,
        builder: (_) => SystemStatusMenu(anchor: anchor));
    } finally {
      if (mounted) {
        _setOpenWidget(null);
        if (_systemFocusNode.context != null) {
          _systemFocusNode.requestFocus();
        } else {
          _settingsFocusNode.requestFocus();
        }
      }
    }
  }

  Future<void> _openNetworkSpeed() async {
    final box = _networkSpeedFocusNode.context?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final anchor = box.localToGlobal(Offset.zero) & box.size;
    _setOpenWidget('networkSpeed');
    try {
      await showLauncherDialog<void>(context: context, highlightRect: anchor,
        highlightRectResolver: () => launcherControlBounds(_networkSpeedFocusNode),
        useSafeArea: false, styleDialog: false, barrierColor: Colors.transparent,
        builder: (_) => NetworkSpeedMenu(anchor: anchor));
    } finally {
      if (mounted) {
        _setOpenWidget(null);
        if (_networkSpeedFocusNode.context != null) {
          _networkSpeedFocusNode.requestFocus();
        } else {
          _settingsFocusNode.requestFocus();
        }
      }
    }
  }

  Future<void> _openTraffic() async {
    final box = _trafficFocusNode.context?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final anchor = box.localToGlobal(Offset.zero) & box.size;
    _setOpenWidget('traffic');
    try {
      await showLauncherDialog<void>(context: context, highlightRect: anchor,
        highlightRectResolver: () => launcherControlBounds(_trafficFocusNode),
        useSafeArea: false, styleDialog: false, barrierColor: Colors.transparent,
        builder: (_) => TrafficUsageMenu(anchor: anchor));
    } finally {
      if (mounted) {
        _setOpenWidget(null);
        _returnToObject(_trafficFocusNode);
      }
    }
  }

  Future<void> _openStorage(bool nas) async {
    final opened = await context.read<StorageStatusService>().open(nas);
    if (!mounted || opened) return;
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(SnackBar(
      content: Text(AppLocalizations.of(context)!.storageScreenUnavailable)));
  }

  Future<void> _openSleepTimer() async {
    final box = _sleepTimerFocusNode.context?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final anchor = box.localToGlobal(Offset.zero) & box.size;
    _setOpenWidget('sleepTimer');
    final timer = context.read<SleepTimerService>();
    unawaited(timer.refresh());
    await showLauncherDialog<void>(
      context: context,
      highlightRect: anchor,
      highlightRectResolver: () => launcherControlBounds(_sleepTimerFocusNode),
      useSafeArea: false,
      styleDialog: false,
      barrierColor: Colors.transparent,
      builder: (_) => SleepTimerMenu(anchor: anchor),
    );
    if (mounted) {
      _setOpenWidget(null);
      if (_sleepTimerFocusNode.context != null) {
        _sleepTimerFocusNode.requestFocus();
      } else {
        _settingsFocusNode.requestFocus();
      }
    }
  }

  Future<void> _openRemoteBattery() async {
    if (_settingsOpen) return;
    final node = _remoteBatteryFocusNode;
    final anchor = launcherControlBounds(node);
    if (anchor == null) return;
    _setOpenWidget('remoteBattery');
    try {
      await showLauncherDialog<void>(
        context: context,
        highlightRect: anchor,
        highlightRectResolver: () => launcherControlBounds(node),
        useSafeArea: false,
        styleDialog: false,
        barrierColor: Colors.transparent,
        builder: (_) => RemoteBatteryMenu(
          anchor: anchor,
          topInset: widget.toolbarHeight,
        ),
      );
    } finally {
      if (mounted) {
        _setOpenWidget(null);
        _returnToObject(node);
      }
    }
  }

  Future<void> _openQuickActions() async {
    if (_settingsOpen) return;
    final node = _quickActionsFocusNode;
    final anchor = launcherControlBounds(node);
    if (anchor == null) return;
    _setOpenWidget(PanelLayout.quickActions);
    try {
      await showLauncherDialog<void>(
        context: context,
        highlightRect: anchor,
        highlightRectResolver: () => launcherControlBounds(node),
        useSafeArea: false,
        styleDialog: false,
        barrierColor: Colors.transparent,
        builder: (_) => QuickActionsMenu(
          anchor: anchor,
          remotePanel: widget.remotePanel != null,
        ),
      );
    } finally {
      if (mounted) {
        _setOpenWidget(null);
        _returnToObject(node);
      }
    }
  }

  InformationPanelComposition _informationComposition({bool listen = false}) {
    final appearance = context.read<AppearanceService?>()?.appearance ?? const TileAppearance();
    final composition = InformationPanelComposition(appearance, context.read<SettingsService>(), remote: widget.remotePanel);
    if (widget.remotePanel == null && composition.members.contains('weather')) {
      final hidden = listen ? context.select<WeatherService, bool>((s) => s.hideHomeWeather)
          : context.read<WeatherService>().hideHomeWeather;
      if (hidden) composition.members.remove('weather');
    }
    return composition;
  }

  @override
  Widget build(BuildContext context) {
    final homeAppearance = context.watch<AppearanceService?>()?.appearance ?? const TileAppearance();
    final appearance = widget.remotePanel?.appearanceFor(homeAppearance) ?? homeAppearance;
    final settings = context.watch<SettingsService>();
    final composition = _informationComposition(listen: true);
    final informationText = homeAppearance.informationStyle.textStyle(appearance.panelTextStyleFor(Localizations.localeOf(context)), locale: Localizations.localeOf(context));
    final showInputs = widget.remotePanel?.visible('inputs') ?? settings.showInputsWidgetInStatusBar;
    final inputsVisible = showInputs && (_activeWidget == 'inputs' ||
        context.select<TvInputsService, bool>((service) => service.hasInputs));
    final showNotifications = widget.remotePanel?.visible('notifications') ?? settings.showNotificationsWidgetInStatusBar;
    final (notificationsVisible, notificationCount) = showNotifications
        ? context.select<NotificationsService, (bool, int)>((service) {
            final count = service.hasPermission ? service.notifications.length : 0;
            return (
              _activeWidget == 'notifications' ||
                  (service.hasPermission && (!settings.autoHideNotificationsWidget || count > 0)),
              count,
            );
          })
        : (false, 0);
    final showWeather = composition.members.contains('weather');
    final night = context.read<NightModeService?>();
    final (nightEnabled, nightPanelFill) = context.select<NightModeService?, (bool, bool)>(
      (service) => ((service?.intensity ?? 0) > 0, service?.panelFill ?? false),
    );
    final accentMoon = nightEnabled && nightPanelFill;
    final showVpn = widget.remotePanel?.visible('vpn') ?? settings.showVpnInStatusBar;
    final vpnVisible = showVpn && (_activeWidget == 'vpn' ||
        context.select<VpnService?, bool>((vpn) => vpn?.indicatorVisible ?? false));
    final hasStorage = context.read<StorageStatusService?>() != null;
    final showNas = hasStorage && (widget.remotePanel?.visible('nas') ?? settings.showNasInStatusBar);
    final showUsb = hasStorage && (widget.remotePanel?.visible('usb') ?? settings.showUsbInStatusBar);
    final storage = showNas || showUsb
        ? context.select<StorageStatusService?, StorageStatus>((service) => service?.state ?? noStorageStatus)
        : noStorageStatus;
    final nasVisible = showNas && storage.nasSupported && storage.nas;
    final usbVisible = showUsb && storage.usb;
    final showTraffic = widget.remotePanel?.visible('traffic') ?? settings.showDataWidgetInStatusBar;
    final trafficVisible = showTraffic && (_activeWidget == 'traffic' ||
        context.select<NetworkService, bool>((service) => service.hasUsageStatsPermission));
    final quickActionsVisible = widget.remotePanel?.visible(PanelLayout.quickActions) ??
        settings.showQuickActionsInStatusBar;
    final remoteBatteryVisible = widget.remotePanel?.visible('remoteBattery') ?? settings.showRemoteBatteryInStatusBar;
    final holidayVisible = widget.remotePanel == null &&
        context.select<NewYearService?, bool>((s) => s?.active ?? false);
    _restoreFocusWhenHidden([
      (holidayVisible,_holidayFocus),
      (quickActionsVisible, _quickActionsFocusNode),
      (remoteBatteryVisible, _remoteBatteryFocusNode),
      (nasVisible, _nasFocusNode), (usbVisible, _usbFocusNode),
      (inputsVisible, _inputsFocusNode), (notificationsVisible, _notificationsFocusNode),
      (trafficVisible, _trafficFocusNode), (vpnVisible, _vpnFocusNode),
    ]);
    final direction = TextDirection.ltr;
    final objects = <String, Widget>{
      if (nasVisible) 'nas': PanelTooltip(message: AppLocalizations.of(context)!.networkStorageTitle,
        child: TopPanelItem(key: const ValueKey('nas_button'), focusNode: _nasFocusNode,
          onPressed: () => _openStorage(true), child: const Icon(Icons.dns_outlined))),
      if (usbVisible) 'usb': PanelTooltip(message: AppLocalizations.of(context)!.usbStorageTitle,
        child: TopPanelItem(key: const ValueKey('usb_button'), focusNode: _usbFocusNode,
          onPressed: () => _openStorage(false), child: const Icon(Icons.usb))),
      if (widget.remotePanel?.visible('networkSpeed') ?? settings.showNetworkSpeedInStatusBar)
        'networkSpeed': NetworkSpeedWidget(focusNode: _networkSpeedFocusNode, selected: _activeWidget == 'networkSpeed',
          onPressed: _openNetworkSpeed, visible: widget.remotePanel != null ||
            !settings.autoHideAppBarEnabled || focused || _settingsOpen),
      if (widget.remotePanel?.visible('system') ?? settings.showSystemInStatusBar)
        'system': SystemStatusWidget(focusNode: _systemFocusNode, selected: _activeWidget == 'system',
          onPressed: _openSystem, visible: widget.remotePanel != null ||
            !settings.autoHideAppBarEnabled || focused || _settingsOpen),
      if (widget.remotePanel?.visible('audio') ?? settings.showVolumeInStatusBar)
        'audio': AudioStatusWidget(
          content: settings.volumeWidgetContent,
          visible: widget.remotePanel != null ||
              !settings.autoHideAppBarEnabled || focused || _settingsOpen,
        ),
      if (remoteBatteryVisible)
        'remoteBattery': RemoteBatteryWidget(
          focusNode: _remoteBatteryFocusNode,
          onPressed: _openRemoteBattery,
          selected: _activeWidget == 'remoteBattery',
          visible: widget.remotePanel != null ||
              !settings.autoHideAppBarEnabled || focused || _settingsOpen,
        ),
      if (widget.remotePanel?.visible('settings') ?? true) 'settings': FocusPanelTooltip(
        message: AppLocalizations.of(context)!.cuteLauncherSettings,
        child: TopPanelItem(
          focusNode: _settingsFocusNode,
          onPressed: _openSettings,
          child: Selector<UpdateService?, bool>(
            selector: (_, service) => service?.availableVersion != null,
            builder: (context, available, _) => available
                ? Icon(Icons.settings, color: Theme.of(context).colorScheme.primary)
                : const Icon(Icons.settings_outlined),
          ),
        ),
      ),
      if (holidayVisible)
        'holiday': FocusPanelTooltip(
          message: AppLocalizations.of(context)!.newYearTitle,
          child: TopPanelItem(
            roundHolidayButton: true,
            focusNode: _holidayFocus,
            onPressed: () async {
              await _openSettings(NewYearPage.routeName);
              if (!mounted) return;
              if (_holidayFocus.context != null) {
                _holidayFocus.requestFocus();
              } else {
                focusSettings();
              }
            },
            child: const FittedBox(
              fit: BoxFit.scaleDown,
              child: HolidayToy.tree(size: 24),
            ),
          ),
        ),
      if (quickActionsVisible)
        PanelLayout.quickActions: PanelTooltip(
          message: AppLocalizations.of(context)!.quickActionsTitle,
          child: TopPanelItem(
            key: const ValueKey('quick_actions_button'),
            focusNode: _quickActionsFocusNode,
            selected: _activeWidget == PanelLayout.quickActions,
            onPressed: _openQuickActions,
            child: const Icon(Icons.bolt_outlined),
          ),
        ),
      if ((widget.remotePanel?.visible('systemSettings') ?? settings.showSystemSettingsInStatusBar))
        'systemSettings': FocusPanelTooltip(
          message: AppLocalizations.of(context)!.systemSettings,
          child: TopPanelItem(
            focusNode: _systemSettingsFocusNode,
            onPressed: () => context.read<AppsService>().openSettings(),
            child: AndroidSettingsIcon(
              size: appearance.panelTextSize,
              color: appearance.panelTextColor,
            ),
          ),
        ),
      if (inputsVisible)
        'inputs': TopPanelItem(
          focusNode: _inputsFocusNode,
          selected: _activeWidget == 'inputs',
          onPressed: () => _openButtonPanel(_inputsFocusNode, true),
          child: const Icon(Icons.tv_outlined),
        ),
      if (notificationsVisible)
        'notifications': TopPanelItem(
          focusNode: _notificationsFocusNode,
          selected: _activeWidget == 'notifications',
          onPressed: () => _openButtonPanel(_notificationsFocusNode, false),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            textDirection: direction,
            children: [
              Icon(
                notificationCount > 0
                    ? Icons.notifications_active_outlined
                    : Icons.notifications_outlined,
              ),
              if (notificationCount > 0) ...[
                const SizedBox(width: 4),
                Text('$notificationCount'),
              ],
            ],
          ),
        ),
      if ((widget.remotePanel?.visible('sleepTimer') ?? settings.showSleepTimerInStatusBar))
        'sleepTimer': Semantics(
          label: AppLocalizations.of(context)?.sleepTimer,
          child: TopPanelItem(
            focusNode: _sleepTimerFocusNode,
            selected: _activeWidget == 'sleepTimer',
            onPressed: _openSleepTimer,
            child: Selector<SleepTimerService?, (bool, int)>(
              selector: (_, timer) => (timer?.active ?? false, timer?.remainingSeconds ?? 0),
              builder: (context, state, _) {
                final timer = context.read<SleepTimerService?>();
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  textDirection: direction,
                  children: [
                    if (state.$1) ...[
                      Text(sleepTimerActiveLabel(context, timer!, settings.sleepTimerConfiguration)),
                      const SizedBox(width: 4),
                    ],
                    Icon(state.$1 ? Icons.power_settings_new : Icons.timer_outlined),
                  ],
                );
              },
            ),
          ),
        ),
      if ((widget.remotePanel?.visible('nightMode') ?? settings.showNightModeInStatusBar) && night != null)
        'nightMode': Semantics(
          label: AppLocalizations.of(context)?.nightModeTitle,
          toggled: nightEnabled,
          child: TopPanelItem(
            key: const ValueKey('night_mode_button'),
            focusNode: _nightModeFocusNode,
            selected: _activeWidget == 'nightMode',
            onPressed: _openNightMode,
            child: Icon(
              nightEnabled ? Icons.nightlight_round : Icons.nightlight_outlined,
              color: accentMoon ? Theme.of(context).colorScheme.primary : null,
            ),
          ),
        ),
      if ((widget.remotePanel?.visible('network') ?? settings.showNetworkIndicatorInStatusBar))
        'network': NetworkWidget(onMenuChanged: (open) => _setOpenWidget(open ? 'network' : null)),
      if (vpnVisible)
        'vpn': VpnWidget(focusNode: _vpnFocusNode, onMenuChanged: (open) {
          _setOpenWidget(open ? 'vpn' : null);
          if (!open) _returnToObject(_vpnFocusNode);
        }),
      if (trafficVisible)
        'traffic': TopPanelItem(key: const ValueKey('traffic_button'), focusNode: _trafficFocusNode, selected: _activeWidget == 'traffic',
          onPressed: _openTraffic, child: DailyDataUsageWidget(showUnavailable: true,
            visible: widget.remotePanel != null || !settings.autoHideAppBarEnabled || focused || _settingsOpen)),
      if (showWeather)
        'weather': Semantics(label: AppLocalizations.of(context)?.weather, child: WeatherStatusBarWidget(
          showWeather: true,
          textStyle: informationText,
          focusNode: _weatherFocusNode,
          selected: _activeWidget == 'weather',
          onPressed: () => _openInformation('weather', _weatherFocusNode),
        )),
      if (composition.members.contains('date'))
        'date': TopPanelItem(
          focusNode: _dateFocusNode,
          selected: _activeWidget == 'date',
          onPressed: _openCalendar,
          textStyle: informationText,
          child: DateTimeWidget(
            settings.dateFormat,
            key: const Key('statusbar_date'),
            textStyle: appearance.dateTextStyle(informationText),
          ),
        ),
      if (composition.members.contains('time'))
        'time': PanelClock(
          style: homeAppearance.renderedInformationStyle(),
          focusNode: _clockFocusNode,
          selected: _activeWidget == 'time',
          onPressed: () => _openInformation('calendar', _clockFocusNode),
          format: settings.timeFormat,
        ),
    };
    DiagnosticsStore.instance.widgetDiagnostics.observeLayout(
      objects,
      nightActive: night != null ? nightEnabled : null,
      nightPanelFill: night != null ? nightPanelFill : null,
    );
    if (composition.combined) {
      final layout = widget.remotePanel?.layout ?? appearance.panelLayout;
      final ids = [...layout.left, ...layout.right]
          .where((id) => const ['time', 'date', 'weather'].contains(id) && objects.containsKey(id)).toList();
      if (ids.isNotEmpty) {
        final weather = showWeather ? context.watch<WeatherService>() : null;
        final combined = CombinedInformation(
          appearance: appearance,
          showTime: objects.containsKey('time'), showDate: objects.containsKey('date'),
          showWeather: objects.containsKey('weather'), weather: weather?.weatherData,
          weatherTextFormat: settings.weatherTextFormat,
          weatherMissingAsDash: settings.informationWeather().missingAsDash,
          weatherCityOnly: settings.informationWeather().cityOnly,
          weatherAlignment: settings.informationWeather().panelAlignment,
          weatherIconScale: settings.informationWeather().iconScale,
          showWarnings: settings.showWeatherWarnings && weather?.stale == false,
          weatherStale: weather?.stale ?? false,
          useFahrenheit: settings.useFahrenheit,
          timeFormat: settings.timeFormat, dateFormat: settings.dateFormat,
          focusNode: _dateFocusNode, selected: _activeWidget == 'date',
          onPressed: () => _openInformation(composition.action, _dateFocusNode),
        );
        for (final id in ids) { objects.remove(id); }
        objects[PanelLayout.informationGroup] = combined;
      }
    }
    Widget group(String key) {
      final layout = widget.remotePanel?.layout ?? appearance.panelLayout;
      final (left, right) = layout.displayOrders(composition.combined, excluded: composition.excluded);
      final order = (key == 'panelButtonsOrder' ? left : right)
          .where(objects.containsKey)
          .toList();
      if (holidayVisible && (order.contains('settings') || (key=='panelButtonsOrder' && !right.contains('settings') && !left.contains('settings')))) {
        order.insert(order.indexOf('settings')+1,'holiday');
      }
      final row = Row(
        mainAxisSize: MainAxisSize.min,
        textDirection: direction,
        children: [
          for (var i = 0; i < order.length; i++) ...[
            if (i > 0) const SizedBox(width: 12),
            KeyedSubtree(
              key: _objectKeys.putIfAbsent(order[i], () => GlobalKey()),
              child: objects[order[i]]!,
            ),
          ],
        ],
      );
      return widget.remotePanel != null || order.isEmpty ? row : HolidayPanelGroup(child: row);
    }

    final left = group('panelButtonsOrder');
    final right = group('panelInfoOrder');
    final showHomePanel = widget.remotePanel == null &&
        (!settings.autoHideAppBarEnabled || focused || _settingsOpen);
    final audioKey = _objectKeys['audio'];
    final sleepTimerKey = _objectKeys['sleepTimer'];
    final overlayWidgets = <String, GlobalKey>{
      if (showHomePanel && objects.containsKey('audio') && audioKey != null &&
          settings.volumeOverlayPosition == OverlayPosition.widget)
        'volume': audioKey,
      if (showHomePanel && objects.containsKey('sleepTimer') && sleepTimerKey != null &&
          settings.sleepTimerConfiguration.overlayPosition == OverlayPosition.widget)
        'sleepTimer': sleepTimerKey,
    };
    final hasSystemInset = MediaQuery.paddingOf(context).top > 0;
    final title = LayoutBuilder(
      builder: (context, constraints) => FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: constraints.maxWidth),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            textDirection: TextDirection.ltr,
            children: [left, const SizedBox(width: 12), right],
          ),
        ),
      ),
    );
    final panel = PanelAppearanceScope(appearance: appearance, child: RepaintBoundary(
      child: AppBar(
        toolbarHeight: widget.toolbarHeight,
        flexibleSpace: widget.remotePanel != null ? ColoredBox(
          color: (appearance.color('panelColor') ?? Colors.black).withValues(alpha: appearance.number('panelOpacity') ?? 0),
          child: const SizedBox.expand()) : PanelAppearanceSurface(
          appearance: appearance,
          child: const SizedBox.expand(),
        ),
        titleSpacing: 24,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        title: PanelOverlayAnchors(widgets: overlayWidgets,
          publishAppearance: widget.remotePanel == null,
          // Keep the button row's scale when the system bar takes up part of the panel.
          child: widget.remotePanel == null
              ? LayoutBuilder(builder: (context, constraints) {
                  final height = constraints.maxHeight;
                  if (hasSystemInset && height > 0 && height < kToolbarHeight) {
                    return OverflowBox(
                      minHeight: 0,
                      maxHeight: kToolbarHeight,
                      fit: OverflowBoxFit.deferToChild,
                      child: title,
                    );
                  }
                  return ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: kToolbarHeight),
                    child: title,
                  );
                })
              : title,
        ),
      ),
    ));
    return StorageStatusWatch(
      visible: (showNas || showUsb) && (widget.remotePanel != null ||
          !settings.autoHideAppBarEnabled || focused || _settingsOpen),
      child: Focus(
      canRequestFocus: false,
      onKeyEvent: (node, event) => _cyclePanelFocus(node, event, appearance.panelWrapNavigation),
      onFocusChange: (value) => setState(() => focused = value),
      child: AnimatedContainer(
        key: const Key('top_panel_visibility'),
        duration: const Duration(milliseconds: 150),
        curve: Curves.decelerate,
        height: widget.remotePanel == null && settings.autoHideAppBarEnabled && !focused && !_settingsOpen
            ? 0
            : widget.toolbarHeight,
        clipBehavior: Clip.hardEdge,
        decoration: const BoxDecoration(),
        child: panel,
      ),
    ));
  }
}
