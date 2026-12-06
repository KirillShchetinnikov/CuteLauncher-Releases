import 'tv_power_page.dart';
import '../remote_text_input.dart';

import 'package:flauncher/widgets/launcher_dialog.dart';

import 'dart:convert';

import 'auto_launch_page.dart';
import 'app_permissions_page.dart';
import 'remote_buttons_page.dart';
import 'recent_apps_page.dart';
import 'tv_cleaner_page.dart';
import 'adb_notice.dart';

import 'package:flauncher/bridge_result.dart';
import 'package:flauncher/flauncher_channel.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/providers/apps_service.dart';
import 'package:flauncher/providers/launcher_state.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../rounded_switch_list_tile.dart';
import '../action_notice.dart';
import 'access_settings_links.dart';
import 'adb_action_confirmation.dart';
import 'focusable_settings_tile.dart';
import 'settings_page_layout.dart';
import 'settings_help.dart';
import 'settings_information.dart';
import 'settings_route.dart';
import '../panel_tooltip.dart';

class AdbPage extends StatefulWidget {
  static const routeName = 'adb_panel';
  static const connectionRouteName = 'adb_connection';
  final String? section;
  const AdbPage({super.key, this.section});
  @override
  State<AdbPage> createState() => _AdbPageState();
}

class _AdbPageState extends State<AdbPage> with WidgetsBindingObserver {
  static const _channel = BridgeChannel('cutelauncher/adb');
  int _port = 5555;
  bool _busy = false, _verified = false;
  bool? _overrideHome;
  static const _backgroundSession = 'persistentBackgroundSession';
  static const _manualSession = 'persistentManualSession';
  final _sessionModes = <String, bool?>{};
  bool _savingSessionMode = false;
  int _sessionModeRevision = 0;
  bool? _isHome, _accessibility;
  Map<String, dynamic> _snapshot = {};
  Map _compatibility = {};
  String? _status, _currentHomeName;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && !_busy) _load();
  }

  Future<void> _load() async {
    final sessionModeRevision = _sessionModeRevision;
    try {
      final info = await _channel.invokeMapMethod<String, dynamic>('info');
      if (!mounted) return;
      if (info != null) {
        setState(() {
          _port = info['port'] as int? ?? 5555;
          _overrideHome = info['homeOverride'] as bool?;
          if (!_savingSessionMode &&
              sessionModeRevision == _sessionModeRevision) {
            _sessionModes[_backgroundSession] = info[_backgroundSession] as bool?;
            _sessionModes[_manualSession] = info[_manualSession] as bool?;
          }
          _compatibility = info['compatibility'] as Map? ?? {};
          final saved = info['connectionSnapshot'];
          _snapshot = saved is String && saved.isNotEmpty
              ? Map<String, dynamic>.from(jsonDecode(saved) as Map)
              : {};
          _status = _snapshot['status'] as String?;
          _verified = _status == 'ready' && _snapshot['launchers'] is List;
          _isHome = _snapshot['isHome'] as bool?;
          final launcher = info['launcherStatus'] as Map?;
          _currentHomeName = launcher?['name'] as String?;
          _isHome = launcher?['isHome'] as bool? ?? _isHome;
        });
      }
    } catch (_) {}
    if (!mounted) return;
    bool? home, accessibility;
    try {
      final apps = context.read<AppsService?>();
      final launcher = context.read<LauncherState?>();
      if (apps != null && launcher != null) {
        await launcher.refresh(apps);
        home = launcher.isDefaultLauncher;
      } else {
        home = await apps?.isDefaultLauncher();
      }
    } catch (_) {}
    try {
      accessibility = await FLauncherChannel().checkAccessibilityPermission();
    } catch (_) {}
    if (mounted) {
      setState(() {
        _isHome = home ?? _isHome;
        _accessibility = accessibility ?? _snapshot['accessibility'] as bool?;
      });
    }
  }

  Future<void> _refreshLauncherState() async {
    if (!mounted) return;
    final apps = context.read<AppsService?>();
    final launcher = context.read<LauncherState?>();
    if (apps != null && launcher != null) {
      try {
        await launcher.refresh(apps);
      } catch (_) {}
    }
  }

  Future<Map<String, dynamic>> _call(
    String action, [
    Map<String, dynamic> extra = const {},
  ]) async =>
      await _channel.invokeMapMethod<String, dynamic>('action', {
        'action': action,
        'port': _port,
        'tls': false,
        ...extra,
      }) ??
      {};
  Future<void> _check() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _verified = false;
      _status = null;
      _snapshot = {};
    });
    try {
      final value = await _call('check');
      if (!mounted) return;
      final valid =
          value['status'] == 'ready' &&
          value['isHome'] is bool &&
          value['accessibility'] is bool &&
          value['launchers'] is List;
      setState(() {
        _verified = valid;
        _status = valid
            ? 'ready'
            : value['status'] == 'ready'
            ? 'unavailable'
            : value['status'] as String?;
        if (valid) {
          _snapshot = value;
          _compatibility = value['compatibility'] as Map? ?? _compatibility;
          _isHome = value['isHome'];
          _accessibility = value['accessibility'];
        }
      });
    } catch (_) {
      if (mounted) setState(() => _status = 'unavailable');
    } finally {
      if (mounted) {
        setState(() => _busy = false);
        showAdbNotice(
          context,
          _status,
          title: AppLocalizations.of(context)!.adbCheck,
        );
      }
    }
  }

  Widget _sessionModeTile(String method, String title) {
    final value = _sessionModes[method];
    if (value == null) {
      return FocusableSettingsTile(
        enabled: false,
        title: Text(title),
        trailing: const Text('—'),
      );
    }
    return RoundedSwitchListTile(
      value: value,
      busy: _busy || _savingSessionMode,
      title: Text(title),
      onChanged: (enabled) => _setSessionMode(method, title, enabled),
    );
  }

  Future<void> _setSessionMode(String method, String title, bool enabled) async {
    if (_savingSessionMode) return;
    setState(() => _savingSessionMode = true);
    final saved = await _channel.invokeResult<bool>(
      method,
      {'enabled': enabled},
    );
    if (!mounted) return;
    setState(() {
      _sessionModeRevision++;
      _savingSessionMode = false;
      if (saved.isSuccess) _sessionModes[method] = enabled;
    });
    if (!saved.isSuccess) {
      showAdbNotice(context, 'operation_failed', title: title);
    }
  }

  Future<void> _editPort() async {
    final l = AppLocalizations.of(context)!;
    final controller = RemoteTextEditingController(text: '$_port');
    final okFocus = FocusNode();
    String? error;
    final value = await showLauncherDialog<int>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, update) => LauncherAlertDialog(
          title: Text(l.adbPort),
          content: RemoteTextInput(
            child: TextField(
              autofocus: true,
              controller: controller,
              textInputAction: TextInputAction.done,
              onEditingComplete: () => okFocus.requestFocus(),
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(errorText: error),
            ),
          ),
          actions: [
            LauncherDialogButton(
              onPressed: () => Navigator.pop(ctx),
              isCancel: true,
              child: Text(l.cancel),
            ),
            LauncherDialogButton(
              primary: true,
              focusNode: okFocus,
              onPressed: () {
                final port = int.tryParse(controller.text);
                if (port == null || port < 1024 || port > 65535) {
                  update(() => error = l.adbInvalid);
                  return;
                }
                Navigator.pop(ctx, port);
              },
              child: Text(l.ok),
            ),
          ],
        ),
      ),
    );
    // Dispose after the closing dialog finishes its transition.
    await Future<void>.delayed(const Duration(milliseconds: 300));
    controller.dispose();
    okFocus.dispose();
    if (mounted && value != null && value != _port) {
      try {
        if (await _channel.invokeMethod<bool>('port', {'port': value}) !=
            true) {
          return;
        }
      } catch (_) {
        if (mounted) setState(() => _status = 'unavailable');
        return;
      }
      if (!mounted) return;
      setState(() {
        _port = value;
        _verified = false;
        _status = null;
        _snapshot = {};
      });
    }
  }

  Future<void> _run(String action, String title) async {
    if (_busy || !_verified) return;
    var report = false;
    setState(() => _busy = true);
    try {
      var plan = await _call('preview', {
        'operation': action,
      });
      if (!mounted) return;
      var allowOwnedWifi = false;
      String? target;
      if (action == 'home' && plan['status'] == 'wifiOwned') {
        if (!await confirmAdbWifiRisk(context) || !mounted) return;
        allowOwnedWifi = true;
        target = plan['target'] as String?;
        if (target == null || target.isEmpty) {
          report = true;
          setState(() => _status = 'changed');
          return;
        }
        plan = await _call('preview', {
          'operation': action,
          'target': target,
          'allowOwnedWifi': true,
        });
        if (!mounted) return;
      }
      if (plan['status'] != 'ready' || plan['commands'] is! List) {
        report = true;
        setState(() {
          _status = plan['status'] as String? ?? 'unavailable';
          if (!_keepsConnection(_status)) _verified = false;
        });
        return;
      }
      final commands = (plan['commands'] as List).cast<String>();
      if (!allowOwnedWifi && (!await confirmAdbAction(
            context,
            plan['targetName'] is String &&
                    (plan['targetName'] as String).isNotEmpty
                ? '$title: ${plan['targetName']}'
                : title,
            action,
            commands,
            disablesBuiltin: action == 'home' &&
                plan['target'] is String && (plan['target'] as String).isNotEmpty,
          ) ||
          !mounted)) {
        return;
      }
      if (!mounted) return;
      report = true;
      final result = await _call(action, {
        if (allowOwnedWifi) 'allowOwnedWifi': true,
        'target': ?target,
        'commands': commands,
      });
      if (!mounted) return;
      final refresh = result['status'] == 'success' ||
          ((action == 'home' || action == 'restore') &&
              _keepsConnection(result['status']));
      final value = refresh ? await _call('check') : result;
      await _refreshLauncherState();
      if (!mounted) return;
      setState(() {
        _status =
            (value['status'] == 'ready' ? result['status'] : value['status'])
                as String? ??
            'unavailable';
        _verified =
            refresh &&
            value['status'] == 'ready' &&
            value['isHome'] is bool &&
            value['accessibility'] is bool &&
            value['launchers'] is List;
        if (_verified) {
          _snapshot = value;
          _compatibility = value['compatibility'] as Map? ?? _compatibility;
          _isHome = value['isHome'];
          _accessibility = value['accessibility'];
        }
      });
    } catch (_) {
      report = true;
      if (mounted) {
        setState(() {
          _verified = false;
          _status = 'unavailable';
        });
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
        if (report && _status != 'homeUnchanged') {
          showAdbNotice(context, _status, title: title);
        }
      }
    }
  }

  String _stateText(AppLocalizations l) => _busy
      ? l.adbPermissionChecking
      : switch (_status) {
          'ready' => l.adbReady,
          'success' => l.adbReady,
          'authorization' => l.adbAuthorization,
          'denied' => l.adbDenied,
          'invalid' => l.adbInvalid,
          'noRecovery' => l.adbNoRecovery,
          'changed' => l.adbChanged,
          'unavailable' => l.adbUnavailable,
          'operation_failed' => l.appError,
          'unsupported' => l.adbUnsupported,
          'dependencyProtected' => l.adbHomeDependencyProtected,
          'wifiOwned' => l.adbWifiOwned,
          'wifiUnknown' => l.adbWifiUnknown,
          _ => l.adbNotChecked,
        };
  bool _keepsConnection(Object? status) => switch (status) {
    'homeUnchanged' || 'denied' || 'changed' || 'unsupported' ||
    'noRecovery' || 'dependencyProtected' || 'wifiOwned' || 'wifiUnknown' => true,
    _ => false,
  };

  bool _supported(String action) =>
      (_compatibility['actions'] as Map?)?[action] == true &&
      (action != 'restore' || _snapshot['restoreSupported'] != false);
  Future<void> _openSection(String section) async {
    await Navigator.of(context).push(
      SettingsRoute<void>(
        builder: (_) => Material(
          type: MaterialType.transparency,
          child: AdbPage(section: section),
        ),
      ),
    );
    if (mounted) await _load();
  }

  Future<void> _openPage(String route) async {
    await Navigator.of(context).pushNamed(route);
    if (mounted) await _load();
  }

  Widget _menuTile(
    String title,
    IconData icon,
    bool? value,
    VoidCallback onPressed, {
    bool autofocus = false,
    bool showStatus = true,
    String? statusLabel,
  }) {
    final l = AppLocalizations.of(context)!;
    final state = value == null
        ? l.nightPermissionUnknown
        : value
        ? l.enabled
        : l.disabled;
    return FocusableSettingsTile(
      autofocus: autofocus,
      title: Text(title),
      leading: Icon(icon),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showStatus) ...[
            PanelTooltip(
              message: '${statusLabel ?? title}: $state',
              child: Icon(
                value == null
                    ? Icons.help_outline
                    : value
                    ? Icons.check_circle_outline
                    : Icons.cancel_outlined,
                semanticLabel: '${statusLabel ?? title}: $state',
              ),
            ),
            const SizedBox(width: 8),
          ],
          const Icon(Icons.chevron_right_rounded, size: 20),
        ],
      ),
      onPressed: onPressed,
    );
  }

  Widget _block(String title, List<Widget> children) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      border: Border.all(color: Theme.of(context).colorScheme.outline),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        ...children,
      ],
    ),
  );
  Widget _statusBox(String text, bool? value) => _block(text, [
    Row(
      children: [
        Icon(
          value == null
              ? Icons.help_outline
              : value
              ? Icons.check_circle_outline
              : Icons.cancel_outlined,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value == null
                ? AppLocalizations.of(context)!.nightPermissionUnknown
                : value
                ? AppLocalizations.of(context)!.enabled
                : AppLocalizations.of(context)!.disabled,
          ),
        ),
      ],
    ),
  ]);
  Widget _launcherStatus(AppLocalizations l) {
    final current = (_snapshot['launchers'] as List? ?? [])
        .whereType<Map>()
        .where((item) => item['component'] == _snapshot['currentHome']);
    final name = _isHome == true
        ? 'CuteLauncher'
        : current.isNotEmpty
        ? current.first['name']
        : _currentHomeName ?? _snapshot['currentHome'];
    return _statusBox(
      '${_isHome == null
          ? l.nightPermissionUnknown
          : _isHome!
          ? l.defaultLauncherIsDefault
          : l.defaultLauncherNotDefault}${name == null ? '' : '\n$name'}',
      _isHome,
    );
  }

  Widget _accessibilityStatus(AppLocalizations l) =>
      _statusBox(l.accessibilityPermission, _accessibility);

  Future<void> _openAndroidAccessibility() async {
    final l = AppLocalizations.of(context)!;
    final open = await showLauncherDialog<bool>(
      context: context,
      builder: (dialog) => LauncherAlertDialog(
        title: Text(l.adbAccessibilitySettings),
        content: Text(l.adbAccessibilityGuide),
        actions: [
          LauncherDialogButton(
            isCancel: true,
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(l.cancel),
          ),
          LauncherDialogButton(
            autofocus: true,
            primary: true,
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(l.openAndroidSettings),
          ),
        ],
      ),
    );
    if (open != true || !mounted) return;
    try {
      if (await FLauncherChannel().requestAccessibilityPermission()) return;
    } catch (_) {}
    if (mounted) showActionNotice(context, l.appError, error: true);
  }

  Widget _action(
    String title,
    String action,
    bool applied, {
    bool available = true,
    bool showAppliedState = false,
    bool autofocus = false,
    Key? key,
  }) {
    final l = AppLocalizations.of(context)!;
    final supported = _supported(action);
    final enabled = _verified && available && supported;
    return Column(
      key: key ?? ValueKey(action),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Opacity(
          opacity: enabled ? 1 : 0.45,
          child: FocusableSettingsTile(
            autofocus: autofocus,
            leading: const Icon(Icons.terminal),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title),
                if (!supported || !_verified || showAppliedState)
                  Text(
                    !supported
                        ? l.memoryUnavailable
                        : !_verified
                        ? l.adbNotChecked
                        : applied
                        ? l.adbApplied
                        : l.adbNotApplied,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
              ],
            ),
            busy: _busy,
            onPressed: enabled ? () => _run(action, title) : null,
          ),
        ),
        if (!supported) Text(l.adbUnsupported),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final settings = context.watch<SettingsService?>();
    final restoring = _isHome == true || _snapshot['homeRecoverySaved'] == true;
    final restoreAvailable =
        (_snapshot['restoreTarget'] as String? ?? '').isNotEmpty;
    final adbAction = restoring ? 'restore' : 'home';
    final adbActionAvailable = !restoring || restoreAvailable;
    final adbActionReady =
        _verified && adbActionAvailable && _supported(adbAction);
    return SettingsPageLayout(
      title: Text(
        widget.section == 'launcher'
            ? l.adbDefaultBlock
            : widget.section == 'home'
            ? l.adbHomeBlock
            : widget.section == 'accessibility'
            ? l.accessibility
            : widget.section == 'connection'
            ? l.adbConnectionBlock
            : l.controlAndStartup,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: widget.section == 'launcher'
              ? [
                  _launcherStatus(l),
                  if (_status != null &&
                      _status != 'ready' &&
                      _status != 'success' &&
                      _status != 'homeUnchanged')
                    Text(_stateText(l)),
                  if (!_verified) AdbConnectionLink(
                    autofocus: true,
                    busy: _busy,
                    onReturn: _load,
                  ),
                  _action(
                    restoring ? l.adbRestoreDefault : l.adbAssignDefault,
                    adbAction,
                    false,
                    available: adbActionAvailable,
                    autofocus: adbActionReady,
                    key: const ValueKey('default-launcher-adb'),
                  ),
                  if (_status == 'homeUnchanged')
                    SettingsMessage(
                      text: l.adbHomeUnchanged,
                      kind: SettingsMessageKind.error,
                    ),
                  if (_verified && restoring && !restoreAvailable)
                    Text(l.adbNoAvailableLauncher),
                  FocusableSettingsTile(
                    autofocus: _verified && !adbActionReady,
                    title: Text(l.adbSystemDefault),
                    leading: const Icon(Icons.home),
                    onPressed: () =>
                        FLauncherChannel().openDefaultLauncherSettings(),
                  ),
                  if (_verified) AdbConnectionLink(busy: _busy, onReturn: _load),
                ]
              : widget.section == 'accessibility'
              ? [
                  _accessibilityStatus(l),
                  if (!_verified && _status != null) Text(_stateText(l)),
                  FocusableSettingsTile(
                    autofocus: true,
                    title: Text(l.adbAccessibilitySettings),
                    leading: const Icon(Icons.accessibility),
                    onPressed: _openAndroidAccessibility,
                  ),
                  _action(
                    _accessibility == true
                        ? l.adbDisableService
                        : l.adbEnableService,
                    _accessibility == true
                        ? 'disableAccessibility'
                        : 'accessibility',
                    false,
                  ),
                  AdbConnectionLink(onReturn: _load, busy: _busy),
                ]
              : widget.section == 'home'
              ? [
                  _accessibilityStatus(l),
                  AccessibilitySettingsLink(autofocus: true, onReturn: _load),
                  if (_overrideHome == null)
                    FocusableSettingsTile(
                      enabled: false,
                      title: Text(l.adbHomeOverride),
                      leading: const Icon(Icons.home),
                      trailing: const Text('—'),
                    )
                  else
                    RoundedSwitchListTile(
                      value: _overrideHome!,
                      enabled: _accessibility == true,
                      busy: _busy,
                      title: Text(l.adbHomeOverride),
                      onChanged: (value) async {
                        try {
                          final saved = await _channel.invokeMethod<bool>(
                            'homeOverride',
                            {'enabled': value},
                          );
                          if (!mounted) return;
                          setState(() {
                            if (saved == true) {
                              _overrideHome = value;
                            } else {
                              _status = 'unavailable';
                              _verified = false;
                              _snapshot = {};
                            }
                          });
                        } catch (_) {
                          if (mounted) {
                            setState(() {
                              _status = 'unavailable';
                              _verified = false;
                              _snapshot = {};
                            });
                          }
                        }
                      },
                    ),
                  if (settings != null)
                    RoundedSwitchListTile(
                      value: settings.startOnBoot,
                      enabled: _accessibility == true,
                      busy: _busy,
                      onChanged: settings.setStartOnBoot,
                      title: Text(l.startOnBoot),
                    ),
                  SettingsHelp(title: l.homeScreen, text: l.adbHomeOptional),
                ]
              : widget.section == 'connection'
              ? [
                  SettingsHelp(
                    title: l.adbTransport,
                    text: '${l.adbSetupIntro}\n\n${l.adbGeneralSessionHelp}',
                  ),
                  if (_compatibility['system'] is String)
                    Text(_compatibility['system'] as String),
                  Text('${l.adbTransport}: ${l.adbTcp}'),
                  FocusableSettingsTile(
                    autofocus: true,
                    title: Text(l.adbPort),
                    trailing: Text('$_port'),
                    valueIcon: Icons.edit_outlined,
                    onPressed: _busy ? null : _editPort,
                  ),
                  _sessionModeTile(_backgroundSession, l.adbPersistentBackgroundSession),
                  _sessionModeTile(_manualSession, l.adbPersistentManualSession),
                  FocusableSettingsTile(
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l.adbCheck),
                        Text(
                          _stateText(l),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                    leading: const Icon(Icons.link),
                    onPressed: _busy ? null : _check,
                  ),
                ]
              : [
                  _menuTile(
                    l.autoLaunchTitle,
                    Icons.power_settings_new,
                    null,
                    () => _openPage(AutoLaunchPage.routeName),
                    autofocus: true,
                    showStatus: false,
                  ),
                  _menuTile(
                    l.tvPowerTitle,
                    Icons.power_settings_new,
                    null,
                    () => _openPage(TvPowerPage.routeName),
                    showStatus: false,
                  ),
                  _menuTile(
                    l.adbConnectionBlock,
                    Icons.link,
                    _status == null ? null : _verified,
                    () => _openSection('connection'),
                  ),
                  _menuTile(
                    l.adbDefaultBlock,
                    Icons.home,
                    _isHome,
                    () => _openSection('launcher'),
                  ),
                  _menuTile(
                    l.adbHomeBlock,
                    Icons.settings_remote,
                    _accessibility == false || _overrideHome == false
                        ? false
                        : _accessibility == true && _overrideHome == true
                        ? true
                        : null,
                    () => _openSection('home'),
                    statusLabel: l.adbHomeOverride,
                  ),
                  _menuTile(
                    l.remoteButtonsTitle,
                    Icons.settings_remote,
                    _accessibility,
                    () async {
                      await RemoteButtonsPage.open(context);
                      if (mounted) await _load();
                    },
                    statusLabel: l.accessibilityPermission,
                  ),
                  _menuTile(l.recentAppsTitle, Icons.filter_none_outlined, null,
                    () => _openPage(RecentAppsPage.routeName), showStatus: false),
                  _menuTile(l.appPermissionsTitle, Icons.verified_user_outlined, null,
                    () => Navigator.of(context).push(SettingsRoute(
                      builder: (_) => const AppPermissionsPage())), showStatus: false),
                  _menuTile(
                    l.cleanerTitle,
                    Icons.app_blocking_outlined,
                    null,
                    () => Navigator.of(context).push(
                      SettingsRoute(builder: (_) => const TvCleanerPage()),
                    ),
                    showStatus: false,
                  ),
                ],
        ),
      ),
    );
  }
}
