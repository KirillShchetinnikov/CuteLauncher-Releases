import 'settings_section.dart';

import 'settings_help.dart';
import '../action_notice.dart';

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show listEquals;
import '../../providers/settings_service.dart';
import '../../sleep_timer_configuration.dart';
import '../sleep_timer_label.dart';
import 'package:provider/provider.dart';

import '../../bridge_result.dart';
import '../../l10n/app_localizations.dart';
import '../../models/tv_input.dart';
import '../../providers/apps_service.dart';
import '../../providers/tv_inputs_service.dart';
import '../../remote_mapping_configuration.dart';
import 'remote_action_parameters.dart';
import '../launcher_dialog.dart';
import '../rounded_switch_list_tile.dart';
import 'access_settings_links.dart';
import 'focusable_settings_tile.dart';
import 'settings_information.dart';
import 'remote_action_picker.dart';
import 'settings_choice_tile.dart';
import 'settings_page_layout.dart';
import 'settings_panel_presentation.dart';
import 'settings_route.dart';
import 'settings_text_tile.dart';

const _bridge = BridgeChannel('cutelauncher/remote_mappings');

String remoteKeyLabel(AppLocalizations l, int code) => switch (code) {
  3 => 'Home',
  164 => 'Mute',
  288 => l.remoteMappingProfile,
  83 => l.settings,
  4001 => l.remoteMappingChannels,
  178 => l.inputs,
  167 => '${l.remoteMappingChannels} −',
  166 => '${l.remoteMappingChannels} +',
  4514 => l.remoteMappingQuickSettings,
  4056 => '123',
  165 => 'Info',
  4062 => 'Netflix',
  4099 => 'Prime Video',
  4140 => 'TCL Guard',
  4159 => 'Web',
  190 => 'YouTube',
  4020 => 'TCL Channel',
  4137 => 'TCL Home',
  _ => '${l.remoteMappingKey} $code',
};

String _actionLabel(AppLocalizations l, String value) => switch (value) {
  'pause' => l.mediaPause,
  'dpad_up' => l.remoteDpadUp,
  'dpad_down' => l.remoteDpadDown,
  'dpad_left' => l.remoteDpadLeft,
  'dpad_right' => l.remoteDpadRight,
  'dpad_center' => l.ok,
  'ignore' => l.remoteMappingIgnore,
  'app' => l.autoLaunchApp,
  'home' => l.homeButtonFix,
  'back' => l.remoteMappingBack,
  'settings' => l.settings,
  'menu' => l.remoteMappingMenu,
  'info' => l.panelInformationGroup,
  'page_up' => l.remoteMappingPageUp,
  'page_down' => l.remoteMappingPageDown,
  'copy' => l.remoteMappingCopy,
  'paste' => l.remoteMappingPaste,
  'channel_up' => l.remoteMappingChannelUp,
  'channel_down' => l.remoteMappingChannelDown,
  'last_channel' => l.remoteMappingLastChannel,
  'media_play_pause' => l.remoteMappingMediaPlayPause,
  'media_play' => l.remoteMappingMediaPlay,
  'media_pause' => l.mediaPause,
  'media_stop' => l.remoteMappingMediaStop,
  'media_next' => l.mediaNext,
  'media_previous' => l.remoteMappingMediaPrevious,
  'media_rewind' => l.remoteMappingMediaRewind,
  'media_fast_forward' => l.remoteMappingMediaFastForward,
  'media_record' => l.remoteMappingMediaRecord,
  'media_audio_track' => l.remoteMappingMediaAudioTrack,
  'captions' => l.remoteMappingCaptions,
  'prog_green' => l.colorGreen,
  'prog_red' => l.colorRed,
  'prog_blue' => l.colorBlue,
  'prog_yellow' => l.colorYellow,
  'webhook' => 'Webhook (POST)',
  'panel' => l.remotePanel,
  'recents' => l.remoteMappingRecents,
  'all_apps' => l.allApplications,
  'sleep_timer' => l.sleepTimer,
  'sleep' => l.remotePowerWithConfirmation(l.quickActionsSleep),
  'sleep_immediate' => l.remotePowerWithoutConfirmation(l.quickActionsSleep),
  'shutdown' => l.remotePowerWithConfirmation(l.tvPowerOff),
  'reboot' => l.remotePowerWithConfirmation(l.tvPowerReboot),
  'reboot_immediate' => l.remotePowerWithoutConfirmation(l.tvPowerReboot),
  'black_overlay' => l.remoteMappingBlackOverlay,
  'screenshot' => l.remoteMappingScreenshot,
  'toggle_night_mode' => l.remoteMappingToggleNightMode,
  'diagnostics_toggle' => l.remoteMappingToggleDiagnostics,
  'launcher_update' => l.remoteMappingUpdateLauncher,
  'tcl_screen_off' => l.remoteMappingTclScreenOff,
  'hdmi' => l.autoLaunchHdmi,
  'live_tv' => l.remoteMappingLiveTv,
  'tcl_epg' => l.remoteMappingTclEpg,
  'adb_shell' => l.remoteMappingAdbCommand,
  'display_settings' => l.remoteMappingDisplaySettings,
  'wifi_settings' => l.networkSystemSettings,
  'bluetooth_settings' => l.remoteMappingBluetoothSettings,
  'sound_settings' => l.remoteMappingSoundSettings,
  'manage_apps_settings' => l.remoteMappingManageAppsSettings,
  'storage_settings' => l.remoteMappingStorageSettings,
  'accessibility_settings' => l.accessibility,
  'captioning_settings' => l.remoteMappingCaptioningSettings,
  'mute' => l.remoteMappingMute,
  _ => switch (remoteAdbMediaKeyBase(value)) {
    final String base => '${_actionLabel(l, base)} (ADB)',
    null => value,
  },
};

String _hdmiLabel(AppLocalizations l, List<TvInput> inputs, String id) =>
    inputs.where((input) => input.matchesId(id)).firstOrNull?.label ??
    l.inputsUnavailableStatus;

String _stepLabel(BuildContext context, AppLocalizations l, RemoteActionStep step) {
  if (step.action == 'pause') return '${l.mediaPause} · ${l.memorySeconds(num.parse(step.target))}';
  if (step.action == 'app' && step.target.isNotEmpty) {
    final app = context.watch<AppsService?>()?.applications.where((a) => a.packageName == step.target).firstOrNull;
    return '${l.autoLaunchApp} · ${app?.name ?? step.target}';
  }
  if (step.action == 'hdmi') return _hdmiLabel(l, context.watch<TvInputsService?>()?.inputs ?? [], step.target);
  if (step.action == 'sleep_timer') {
    final presets = context.watch<SettingsService?>()?.sleepTimerConfiguration.presets ?? SleepTimerConfiguration.defaults;
    final preset = presets.where((p) => p.id == step.target).firstOrNull;
    return '${l.sleepTimer} · ${preset == null ? l.autoLaunchUnavailable : sleepTimerPresetLabel(l, preset.seconds)}';
  }
  return _actionLabel(l, step.action);
}

String _bindingLabel(AppLocalizations l, RemoteMapping item) =>
    '${item.name.isEmpty ? remoteKeyLabel(l, item.keyCode) : item.name}${item.trigger == 'hold' ? ' — ${l.remoteMappingHold}' : ''}';

class RemoteMappingsPage extends StatefulWidget {
  final bool panelShortcut;
  final Map<String, dynamic>? initialInfo;
  final ValueChanged<Map<String, dynamic>>? onChanged;
  const RemoteMappingsPage({super.key, this.panelShortcut = false, this.initialInfo, this.onChanged});

  static Future<Map<String, dynamic>> request(String method, [Object? arguments]) async {
    final result = await _bridge.invokeMapMethod<String, dynamic>(method, arguments)
        .timeout(const Duration(seconds: 10));
    if (result == null) throw const FormatException('Missing mappings');
    return result;
  }
  @override
  State<RemoteMappingsPage> createState() => _RemoteMappingsPageState();
}

class _RemoteMappingsPageState extends State<RemoteMappingsPage>
    with WidgetsBindingObserver {
  RemoteMappingConfiguration _config = const RemoteMappingConfiguration();
  bool _busy = false, _failed = false, _loaded = false;
  bool _connected = false;
  bool _tclScreenOff = false;
  bool _directHdmi = false;
  Set<String> _tvActions = {};
  String _status = 'idle';
  RemoteMapping? _panelBinding;
  late Map<String, dynamic> _snapshot;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final initial = widget.initialInfo;
    if (initial == null) {
      _load();
    } else {
      _accept(initial);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && !_busy) _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _accept(Map<String, dynamic> result, {bool reselectPanel = false}) {
    final config = RemoteMappingConfiguration.fromMap(result);
    if (widget.panelShortcut && (!_loaded || reselectPanel)) {
      final matches = config.bindings.where((item) => item.action == 'panel');
      _panelBinding = matches.where((item) => item.enabled).firstOrNull ?? matches.firstOrNull;
    }
    _config = config;
    _loaded = true;
    _failed = false;
    _connected =
        result['permission'] == true && result['connected'] == true;
    _tclScreenOff = result['tclScreenOff'] == true;
    _directHdmi = result['directHdmi'] == true;
    _tvActions =
        (result['tvActions'] as List?)?.whereType<String>().toSet() ?? {};
    _status = result['status'] as String? ?? 'idle';
    _snapshot = result;
  }

  void _acceptChild(Map<String, dynamic> result) {
    if (!mounted) return;
    setState(() => _accept(result, reselectPanel: true));
    widget.onChanged?.call(result);
  }

  Future<bool> _load([RemoteMappingConfiguration? save]) async {
    if (_busy || (save != null && !_loaded)) return false;
    setState(() => _busy = true);
    try {
      final result = await RemoteMappingsPage.request(save == null ? 'info' : 'save', save?.toMap());
      if (mounted) {
        setState(() => _accept(result));
        widget.onChanged?.call(result);
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _failed = true;
          if (save == null && !widget.panelShortcut) _loaded = false;
        });
      }
      return false;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    return true;
  }

  Future<void> _reset() async {
    final l = AppLocalizations.of(context)!;
    final confirmed = await showLauncherDialog<bool>(
      context: context,
      builder: (dialog) => LauncherAlertDialog(
        title: Text(l.remoteMappingsReset),
        content: Text(l.remoteMappingsResetConfirm),
        actions: [
          LauncherDialogButton(
            autofocus: true,
            isCancel: true,
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(l.cancel),
          ),
          LauncherDialogButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(l.remoteMappingsReset),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      await _load(const RemoteMappingConfiguration());
    }
  }

  Widget _editor(RemoteMapping? mapping, {Widget? master}) => _MappingEditor(
    mapping: mapping,
    panelShortcut: widget.panelShortcut,
    master: master,
    used: _config.bindings
        .where((item) => item.slot != mapping?.slot)
        .map((item) => item.slot)
        .toSet(),
    connected: _connected,
    tclScreenOff: _tclScreenOff,
    directHdmi: _directHdmi,
    tvActions: _tvActions,
    onSave: (value) => _load(
      (mapping == null
              ? _config
              : _config.remove(mapping.keyCode, mapping.trigger))
          .replace(value),
    ),
    onDelete: mapping == null
        ? null
        : () => _load(_config.remove(mapping.keyCode, mapping.trigger)),
  );

  Future<void> _edit(RemoteMapping? mapping) => Navigator.of(context).push<void>(
    SettingsRoute(builder: (_) => _editor(mapping)),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    if (!_loaded) {
      final feedback = _failed
          ? SettingsLoadRetry(busy: _busy, onRetry: () => _load())
          : const LinearProgressIndicator();
      return SettingsPageLayout(
        title: Text(l.remoteBindings),
        child: ListView(children: [feedback]),
      );
    }
    if (widget.panelShortcut) {
      if (_panelBinding == null && _config.bindings.length >= 64) {
        return SettingsPageLayout(
          title: Text(l.remotePanelAssignButton),
          child: ListView(children: [
            SettingsMessage(text: l.remoteMappingsLimit, kind: SettingsMessageKind.warning),
            FocusableSettingsTile(
              title: Text(l.remoteBindings),
              onPressed: () async {
                await Navigator.of(context).push(SettingsRoute(builder: (_) => RemoteMappingsPage(
                  initialInfo: _snapshot, onChanged: _acceptChild,
                )));
              },
            ),
          ]),
        );
      }
      return _editor(_panelBinding, master: _config.enabled ? null : RoundedSwitchListTile(
        value: _config.enabled,
        busy: _busy,
        title: Text(l.remoteMappingsEnabled),
        onChanged: (value) => _load(_config.copyWith(enabled: value)),
      ));
    }
    return SettingsPageLayout(
      title: Text(l.remoteBindings),
      child: ListView(
        children: [
          SettingsSection(title: l.remoteBindings, children: [
          FocusableSettingsTile(
            title: Text(l.remoteMappingsAdd),
            leading: const Icon(Icons.add),
            enabled: _config.bindings.length < 64,
            busy: _busy,
            onPressed: () => _edit(null),
          ),
          for (final item in _config.bindings)
            FocusableSettingsTile(
              title: Text(_bindingLabel(l, item)),
              trailing: Text(
                '${_stepLabel(context, l, item.steps.first)}${item.following.isEmpty ? '' : ' +${item.following.length}'} · ${item.enabled ? l.enabled : l.disabled}',
              ),
              busy: _busy,
              onPressed: () => _edit(item),
            ),
          if (_status != 'idle' && _status != 'success')
            Text(_status == 'busy' ? l.loading : l.autoLaunchUnavailable),
          if (_failed) Text(l.remoteMappingInvalid),
          ]),
          SettingsSection(children: [
          FocusableSettingsTile(
            title: Text(l.remoteMappingsReset),
            leading: const Icon(Icons.restart_alt),
            busy: _busy,
            onPressed: _reset,
          ),
          ]),
        ],
      ),
    );
  }
}

class _MappingEditor extends StatefulWidget {
  final RemoteMapping? mapping;
  final bool panelShortcut;
  final Widget? master;
  final Set<String> used;
  final bool connected;
  final bool tclScreenOff;
  final bool directHdmi;
  final Set<String> tvActions;
  final Future<bool> Function(RemoteMapping) onSave;
  final Future<bool> Function()? onDelete;
  const _MappingEditor({
    this.mapping,
    required this.panelShortcut,
    this.master,
    required this.used,
    required this.connected,
    required this.tclScreenOff,
    required this.directHdmi,
    required this.tvActions,
    required this.onSave,
    this.onDelete,
  });
  @override
  State<_MappingEditor> createState() => _MappingEditorState();
}

class _MappingEditorState extends State<_MappingEditor>
    with WidgetsBindingObserver {
  late int _key = widget.mapping?.keyCode ?? 0;
  String get _initialAction => widget.mapping?.action ?? (widget.panelShortcut ? 'panel' : 'home');
  late final List<RemoteActionStep> _initialSteps = widget.mapping?.editorSteps ??
      [(action: _initialAction, target: '', delaySeconds: 0)];
  late final _steps = [..._initialSteps];
  bool get _canAddAction => _steps.length < RemoteMapping.maxSteps &&
      (_steps.isEmpty || _steps.first.action != 'ignore');
  late bool _connected = widget.connected;
  final _assignFocus = FocusNode();
  bool _initialCapture = false;
  late String _trigger = widget.mapping?.trigger ?? 'press';
  late String _name = widget.mapping?.name ?? '';
  late bool _enabled = widget.mapping?.enabled ?? true;
  bool _saving = false;
  bool _allowExit = false;
  bool _confirmingExit = false;
  bool get _dirty =>
      _key != (widget.mapping?.keyCode ?? 0) ||
      !listEquals(_steps, _initialSteps) ||
      _trigger != (widget.mapping?.trigger ?? 'press') ||
      _name != (widget.mapping?.name ?? '') ||
      _enabled != (widget.mapping?.enabled ?? true);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _setEditing(true);
    _initialCapture = widget.panelShortcut && widget.mapping == null;
    _offerCapture();
  }

  void _offerCapture() {
    if (!_initialCapture || !_connected) return;
    _initialCapture = false;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && ModalRoute.of(context)?.isCurrent == true) _assign();
    });
  }

  Future<void> _refreshAccess() async {
    try {
      final result = await _bridge.invokeMapMethod<String, dynamic>('info');
      if (!mounted) return;
      setState(() => _connected = result?['permission'] == true && result?['connected'] == true);
      _offerCapture();
    } catch (_) {
      if (mounted) showActionNotice(context, AppLocalizations.of(context)!.remoteMappingServiceRequired, error: true);
    }
  }

  void _setEditing(bool editing) {
    unawaited(
      _bridge.invokeMethod<void>('editing', editing).catchError((Object _) {}),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _setEditing(state == AppLifecycleState.resumed);
  }

  Future<void> _requestExit() async {
    if (_saving || _confirmingExit) return;
    _confirmingExit = true;
    final l = AppLocalizations.of(context)!;
    final discard = await showLauncherDialog<bool>(
      context: context,
      builder: (dialog) => LauncherAlertDialog(
        title: Text(l.discardChangesTitle),
        content: Text(l.discardChangesMessage),
        actions: [
          LauncherDialogButton(
            autofocus: true,
            isCancel: true,
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(l.cancel),
          ),
          LauncherDialogButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(l.close),
          ),
        ],
      ),
    );
    _confirmingExit = false;
    if (discard != true || !mounted) return;
    setState(() => _allowExit = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) Navigator.maybePop(context);
    });
  }

  Future<void> _delete() async {
    final l = AppLocalizations.of(context)!;
    final confirmed = await showLauncherDialog<bool>(
      context: context,
      builder: (dialog) => LauncherAlertDialog(
        title: Text(l.delete),
        content: Text(
          l.remoteMappingDeleteConfirm(_bindingLabel(l, widget.mapping!)),
        ),
        actions: [
          LauncherDialogButton(
            autofocus: true,
            isCancel: true,
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(l.cancel),
          ),
          LauncherDialogButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(l.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _saving = true);
    final deleted = await widget.onDelete!();
    if (!mounted) return;
    setState(() => _saving = false);
    if (deleted) {
      Navigator.pop(context);
    } else {
      showActionNotice(context, l.remoteMappingDeleteFailed, error: true);
    }
  }

  @override
  void dispose() {
    _assignFocus.dispose();
    WidgetsBinding.instance.removeObserver(this);
    _setEditing(false);
    super.dispose();
  }

  Future<void> _assign() async {
    final l = AppLocalizations.of(context)!;
    if (!_connected) {
      showActionNotice(context, l.remoteMappingServiceRequired, error: true);
      return;
    }
    final code = await showLauncherDialog<int>(
      context: context,
      builder: (_) => _ButtonCaptureDialog(initialKey: _key),
    );
    if (mounted && code != null) {
      setState(() {
        _key = code;
        if (code == 3) _trigger = 'hold';
      });
    }
  }

  String? _validationError(AppLocalizations l) {
    if (_key == 0) return l.remoteMappingKeyRequired;
    if (_key == 3 && _trigger != 'hold') return l.remoteMappingHomeHoldRequired;
    if (widget.used.contains('$_key:$_trigger')) return l.remoteMappingConflict;
    if (_steps.isEmpty) return l.remoteMappingActionsRequired(l.remoteAddAction);
    if (RemoteMapping.storageSteps(_steps).length > RemoteMapping.maxSteps) return l.remoteMappingInvalid;
    for (final step in _steps) {
      final error = remoteActionTargetError(l, step);
      if (error != null) return error;
    }
    return null;
  }

  Future<void> _editStep(int index) async {
    final add = index == _steps.length;
    if (add && !_canAddAction) return;
    final old = add ? null : _steps[index];
    final choice = await SettingsPanelPresentation.runHidden(context,
      () => _pickAction(old?.action ?? '', old?.target ?? '', add: add,
        onDelete: add ? null : () => setState(() => _steps.removeAt(index))),
    );
    if (!mounted || choice == null) return;
    final step = (action: choice.action, target: choice.target, delaySeconds: 0);
    setState(() {
      if (add) {
        _steps.add(step);
      } else {
        _steps[index] = step;
      }
    });
  }

  Future<RemoteActionChoice?> _pickAction(String selectedAction, String selectedTarget, {required bool add, VoidCallback? onDelete}) {
    final presets = context.read<SettingsService?>()?.sleepTimerConfiguration.presets ?? SleepTimerConfiguration.defaults;
    final l = AppLocalizations.of(context)!;
    final inputs = context.read<TvInputsService?>()?.inputs ?? [];
    RemoteActionChoice choice(
      String action, {
      String target = '',
      String? label,
      String? detail,
      bool requiresAdb = false,
      bool enabled = true,
    }) => (
      action: action,
      target: target,
      label: label ?? _actionLabel(l, action),
      detail: detail,
      requiresAdb: requiresAdb,
      enabled: enabled,
    );
    bool visible(String action) =>
        widget.tvActions.contains(action) || selectedAction == action;
    RemoteActionChoice systemChoice(String action) => choice(
      action,
      enabled: widget.tvActions.contains(action),
      detail: widget.tvActions.contains(action) ? null : l.networkUnavailable,
    );
    final hdmi = [
      if (widget.directHdmi)
        for (final input in inputs)
          if (input.type == TvInputType.hdmi && input.id.isNotEmpty)
            choice(
              'hdmi',
              target: input.matchesId(selectedTarget) && selectedAction == 'hdmi'
                  ? selectedTarget
                  : input.id,
              label: input.label,
            ),
    ];
    final inputChoices = [
      ...hdmi,
      if (selectedAction == 'hdmi' && !hdmi.any((item) => item.target == selectedTarget))
        choice(
          'hdmi',
          target: selectedTarget,
          enabled: false,
          detail: l.inputsUnavailableStatus,
        ),
      if (visible('live_tv')) systemChoice('live_tv'),
      if (visible('tcl_epg'))
        choice(
          'tcl_epg',
          enabled: widget.tvActions.contains('tcl_epg'),
          requiresAdb: widget.tvActions.contains('tcl_epg'),
          detail: widget.tvActions.contains('tcl_epg') ? null : l.networkUnavailable,
        ),
    ];
    final systemChoices = [
      for (final action in [
        'wifi_settings',
        'bluetooth_settings',
        'display_settings',
        'sound_settings',
        'manage_apps_settings',
        'storage_settings',
        'accessibility_settings',
        'captioning_settings',
      ])
        if (visible(action)) systemChoice(action),
    ];
    final apps = context.read<AppsService?>()?.applications.where((app) => app.isLaunchable).toList() ?? [];
    apps.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    final intervals = [
      for (final preset in presets)
        if (preset.visible || selectedAction == 'sleep_timer' && preset.id == selectedTarget)
          choice('sleep_timer', target: preset.id, label: sleepTimerPresetLabel(l, preset.seconds)),
      if (selectedAction == 'sleep_timer' && selectedTarget.isNotEmpty && !presets.any((p) => p.id == selectedTarget))
        choice('sleep_timer', target: selectedTarget, label: l.autoLaunchUnavailable, enabled: false),
    ];
    return showLauncherDialog<RemoteActionChoice>(
      context: context,
      styleDialog: false,
      coverSettings: true,
      barrierColor: Colors.black54,
      builder: (dialog) => RemoteActionPicker(
        bindingLabel: [
          if (_key != 0) remoteKeyLabel(l, _key),
          _trigger == 'hold' ? l.remoteMappingHold : l.remoteMappingPress,
        ].join(' · '),
        onDelete: onDelete == null ? null : () { Navigator.pop(dialog); onDelete(); },
        action: add ? '' : selectedAction,
        target: selectedTarget,
        submenus: {
          if (intervals.isNotEmpty) 'sleep_timer': intervals,
          'pause': [
            for (final seconds in remotePausePresets)
              choice('pause', target: seconds.toString(), label: l.memorySeconds(seconds)),
            if (selectedAction == 'pause' && !remotePausePresets.contains(num.parse(selectedTarget)))
              choice('pause', target: selectedTarget, label: l.memorySeconds(num.parse(selectedTarget))),
          ],
        },
        ignore: (add ? _steps.isEmpty : _steps.length == 1) ? choice('ignore') : null,
        groups: [
          (
            label: l.applications, icon: Icons.apps, compact: true,
            choices: [
              for (final app in apps) choice('app', target: app.packageName, label: app.name),
              if (selectedAction == 'app' && selectedTarget.isNotEmpty && !apps.any((app) => app.packageName == selectedTarget))
                choice('app', target: selectedTarget, label: selectedTarget, detail: l.autoLaunchUnavailable, enabled: false),
            ],
          ),
          (
            label: l.remoteMappingNavigationGroup,
            icon: Icons.settings_remote_outlined, compact: true,
            choices: [
              for (final action in ['home', 'back', 'dpad_up', 'dpad_down', 'dpad_left', 'dpad_right', 'dpad_center'])
                choice(action),
              for (final action in [
                'settings',
                'menu',
                'info',
                'page_up',
                'page_down',
                'copy',
                'paste',
                'channel_up',
                'channel_down',
                'last_channel',
              ])
                choice(action, requiresAdb: true),
              if (visible('mute')) systemChoice('mute'),
              for (final action in remoteMediaKeyActions) ...[
                choice(action),
                choice('${action}_adb', requiresAdb: true),
              ],
              choice('media_audio_track', requiresAdb: true),
              choice('captions', requiresAdb: true),
              choice('prog_green', requiresAdb: true),
              choice('prog_red', requiresAdb: true),
              choice('prog_blue', requiresAdb: true),
              choice('prog_yellow', requiresAdb: true),
            ],
          ),
          (
            label: l.inputIconTv, icon: Icons.tv, compact: false,
            choices: [
              ...inputChoices,
              choice('black_overlay'),
              if (widget.tclScreenOff || selectedAction == 'tcl_screen_off')
                choice(
                  'tcl_screen_off',
                  enabled: widget.tclScreenOff,
                  detail: widget.tclScreenOff ? null : l.networkUnavailable,
                ),
            ],
          ),
          if (systemChoices.isNotEmpty)
            (label: l.system, icon: Icons.settings_outlined, compact: true, choices: systemChoices),
          (
            label: l.remoteMappingPowerTimerGroup, icon: Icons.power_settings_new, compact: false,
            choices: [
              if (intervals.isNotEmpty) choice('sleep_timer'),
              choice('sleep'),
              choice('sleep_immediate'),
              choice('shutdown', requiresAdb: true),
              choice('reboot', requiresAdb: true),
              choice('reboot_immediate', requiresAdb: true),
            ],
          ),
          (label: l.launcherFunctions, icon: Icons.home_outlined, compact: false, choices: [
            choice('all_apps'), choice('recents'), choice('panel'),
            choice('screenshot', requiresAdb: true), choice('toggle_night_mode'),
            choice('diagnostics_toggle'),
            choice('launcher_update'),
          ]),
          (
            label: l.remoteMappingAutomationGroup,
            icon: Icons.webhook_outlined, compact: false,
            choices: [
              choice('pause'),
              choice('webhook'),
              choice('adb_shell', requiresAdb: true),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return PopScope(
      canPop: _allowExit || !_dirty && !_saving,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _requestExit();
      },
      child: Material(
        type: MaterialType.transparency,
        child: SettingsPageLayout(
          title: Text(l.remoteBindings),
          initialFocus: widget.panelShortcut && _connected ? _assignFocus : null,
          child: ListView(
            children: [
              SettingsSection(
                key: const ValueKey('remoteMappingKey'),
                title: l.remoteMappingKey,
                children: [
                  SettingsTextTile(
                    title: l.name,
                    value: _name,
                    emptyLabel: l.remoteMappingNamePlaceholder,
                    busy: _saving,
                    maxLength: 80,
                    onChanged: (value) => setState(() => _name = value.trim()),
                  ),
                  FocusableSettingsTile(
                    title: Text(l.remoteMappingAssign),
                    focusNode: _assignFocus,
                    trailing: Text(
                      _key == 0
                          ? l.settingsValueNotSet
                          : '${remoteKeyLabel(l, _key)} ($_key)',
                    ),
                    busy: _saving,
                    onPressed: _assign,
                  ),
                  if (!_connected)
                    AccessibilitySettingsLink(onReturn: _refreshAccess),
                  if (widget.mapping != null)
                    RoundedSwitchListTile(
                      title: Text(l.remoteMappingsEnabled),
                      value: _enabled,
                      busy: _saving,
                      onChanged: (value) => setState(() => _enabled = value),
                    ),
                  SettingsChoiceTile<String>(
                    title: l.remoteMappingTrigger,
                    value: _trigger,
                    options: const ['press', 'hold'],
                    busy: _saving,
                    label: (value) => value == 'hold'
                        ? l.remoteMappingHold
                        : l.remoteMappingPress,
                    onChanged: (value) => setState(() {
                      _trigger = value;
                    }),
                  ),
                  if (_trigger == 'hold')
                    SettingsHelp(
                      title:
                          '${l.remoteMappingTrigger}: ${l.remoteMappingHold}',
                      text: _key == 3
                          ? l.recentAppsHomeHint
                          : l.remoteMappingHoldHint,
                    ),
                ],
              ),
              SettingsSection(
                key: const ValueKey('remoteMappingAction'),
                title: l.remoteMappingAction,
                children: [
                  for (final (index, step) in _steps.indexed)
                    FocusableSettingsTile(
                      title: Text(_steps.length == 1 ? l.remoteMappingAction : '${index + 1}. ${_stepLabel(context, l, step)}'),
                      trailing: _steps.length == 1 ? Text(_stepLabel(context, l, step)) : null,
                      wideValue: _steps.length == 1,
                      busy: _saving,
                      onPressed: () => _editStep(index),
                    ),
                  FocusableSettingsTile(
                    title: Text(l.remoteAddAction),
                    leading: const Icon(Icons.add),
                    trailing: Text('${_steps.length}/${RemoteMapping.maxSteps}'),
                    enabled: _canAddAction,
                    busy: _saving,
                    onPressed: () => _editStep(_steps.length),
                  ),
                  if (_steps.any((s) => const {'sleep', 'sleep_immediate', 'shutdown', 'reboot', 'reboot_immediate'}.contains(s.action)))
                    SettingsHelp(text: l.tvPowerHelp),
                  if (_steps.any((s) => s.action == 'black_overlay'))
                    SettingsHelp(text: l.remoteMappingBlackOverlayHelp),
                  if (_steps.any((s) => s.action == 'tcl_screen_off'))
                    SettingsHelp(text: l.remoteMappingTclScreenOffHelp),
                  if (_steps.any((s) => s.action.startsWith('dpad_') || const {
                    'adb_shell', 'screenshot', 'sleep', 'sleep_immediate', 'shutdown',
                    'reboot', 'reboot_immediate', 'tcl_screen_off', 'recents',
                  }.contains(s.action)))
                    AdbConnectionLink(busy: _saving),
                ],
              ),
              if (widget.master != null)
                SettingsSection(title: l.remoteButtonsTitle, children: [widget.master!]),
              FocusableSettingsTile(
                title: Text(l.save),
                leading: const Icon(Icons.save_outlined),
                busy: _saving,
                onPressed: () async {
                  final error = _validationError(l);
                  if (error != null) {
                    showActionNotice(context, error, error: true);
                    return;
                  }
                  setState(() => _saving = true);
                  final steps = RemoteMapping.storageSteps(_steps);
                  final saved = await widget.onSave(
                    RemoteMapping(
                      name: _name,
                      keyCode: _key,
                      action: steps.first.action,
                      target: steps.first.target,
                      following: steps.skip(1).toList(),
                      trigger: _trigger,
                      enabled: _enabled,
                    ),
                  );
                  if (!context.mounted) return;
                  setState(() => _saving = false);
                  if (saved) {
                    Navigator.pop(context);
                  } else {
                    showActionNotice(
                      context,
                      l.remoteMappingSaveFailed,
                      error: true,
                    );
                  }
                },
              ),
              if (widget.onDelete != null)
                SettingsSection(title: l.deletionGroup, children: [
                FocusableSettingsTile(
                  title: Text(l.delete),
                  leading: const Icon(Icons.delete_outline),
                  busy: _saving,
                  onPressed: _delete,
                ),
                ]),
            ],
          ),
        ),
      ),
    );
  }
}


class _ButtonCaptureDialog extends StatefulWidget {
  final int initialKey;
  const _ButtonCaptureDialog({required this.initialKey});
  @override
  State<_ButtonCaptureDialog> createState() => _ButtonCaptureDialogState();
}

class _ButtonCaptureDialogState extends State<_ButtonCaptureDialog>
    with WidgetsBindingObserver {
  final _okFocus = FocusNode();
  late int _captured = widget.initialKey;
  bool _learning = false;
  String? _error;
  int _request = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  void _cancel() {
    _request++;
    _bridge.invokeMethod<void>('cancelLearn').catchError((Object _) {});
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) {
      _cancel();
      if (mounted) setState(() => _learning = false);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _cancel();
    _okFocus.dispose();
    super.dispose();
  }

  Future<void> _capture() async {
    final l = AppLocalizations.of(context)!;
    final request = ++_request;
    setState(() {
      _learning = true;
      _error = null;
    });
    int? code;
    try {
      code = await _bridge
          .invokeMethod<int>('learn')
          .timeout(const Duration(seconds: 32));
      if (!mounted || request != _request) return;
      setState(() {
        if (code != null) {
          _captured = code;
        } else {
          _error = l.remoteMappingCaptureTimeout;
        }
      });
    } catch (_) {
      if (mounted && request == _request) {
        setState(() => _error = l.remoteMappingCaptureFailed);
      }
    } finally {
      if (mounted && request == _request) {
        await _bridge
            .invokeMethod<void>('cancelLearn')
            .catchError((Object _) {});
        if (mounted && request == _request) {
          setState(() => _learning = false);
          if (code != null && code != 0) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted &&
                  request == _request &&
                  ModalRoute.isCurrentOf(context) == true) {
                _okFocus.requestFocus();
              }
            });
          }
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return LauncherAlertDialog(
      title: Text(l.remoteMappingAssign),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.remoteMappingCaptured(
              _captured == 0
                  ? l.settingsValueNotSet
                  : '${remoteKeyLabel(l, _captured)} ($_captured)',
            ),
          ),
          Text(
            _learning ? l.remoteMappingLearnHint : l.remoteMappingCaptureHint,
          ),
          if (_error != null) Text(_error!),
        ],
      ),
      actions: [
        LauncherDialogButton(
          autofocus: true,
          onPressed: _learning ? null : _capture,
          child: Text(l.remoteMappingCapture),
        ),
        LauncherDialogButton(
          isCancel: true,
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel),
        ),
        LauncherDialogButton(
          focusNode: _okFocus,
          primary: true,
          onPressed: _captured == 0 || _learning
              ? null
              : () => Navigator.pop(context, _captured),
          child: Text(l.ok),
        ),
      ],
    );
  }
}
