import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../l10n/app_localizations.dart';
import '../../remote_mapping_configuration.dart';
import '../application_list_icon.dart';
import '../launcher_dialog.dart';
import '../side_panel_dialog.dart';
import 'focusable_settings_tile.dart';
import 'remote_action_parameters.dart';
import 'settings_panel_style.dart';
import 'settings_scroll_behavior.dart';
import 'settings_section.dart';
import 'settings_value_text.dart';

typedef RemoteActionChoice = ({
  String action,
  String target,
  String label,
  String? detail,
  bool requiresAdb,
  bool enabled,
});
typedef RemoteActionGroup = ({
  String label,
  IconData icon,
  bool compact,
  List<RemoteActionChoice> choices,
});

class RemoteActionPicker extends StatefulWidget {
  const RemoteActionPicker({
    super.key,
    required this.groups,
    required this.ignore,
    this.onDelete,
    required this.action,
    required this.target,
    this.submenus = const {},
    this.bindingLabel = '',
  });

  final List<RemoteActionGroup> groups;
  final Map<String, List<RemoteActionChoice>> submenus;
  final RemoteActionChoice? ignore;
  final VoidCallback? onDelete;
  final String action, target, bindingLabel;

  @override
  State<RemoteActionPicker> createState() => _RemoteActionPickerState();
}

class _RemoteActionPickerState extends State<RemoteActionPicker> {
  final _cancel = FocusNode();
  final _sectionScroll = ScrollController();
  final _actionScroll = ScrollController();
  late final _sections = List.generate(
    widget.groups.length,
    (_) => FocusNode(),
  );
  final _ignore = FocusNode();
  final _fieldFocus = FocusNode();
  final _saveFocus = FocusNode();
  final _helpFocus = FocusNode();
  final _form = GlobalKey<FormState>();
  bool _importing = false;
  late RemoteActionChoice? _pending = _initialChoice();

  RemoteActionChoice? _initialChoice() {
    for (final c in [
      ?widget.ignore,
      ...widget.submenus.values.expand((items) => items),
      ...widget.groups.expand((group) => group.choices),
    ]) {
      if (c.action != widget.action) continue;
      if (remoteTextActions.contains(c.action)) {
        return _withTarget(c, widget.target);
      }
      if (c.target == widget.target &&
          !(c.target.isEmpty && widget.submenus.containsKey(c.action))) {
        return c;
      }
    }
    return null;
  }

  RemoteActionChoice _withTarget(RemoteActionChoice c, String target) => (
    action: c.action,
    target: target,
    label: c.label,
    detail: c.detail,
    enabled: c.enabled,
    requiresAdb: c.requiresAdb,
  );

  void _choose(RemoteActionChoice choice) {
    setState(() {
      _pending = choice;
      if (choice.action == 'ignore') {
        _submenu = null;
        _importing = false;
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _saveFocus.requestFocus();
    });
  }

  bool get _canSave =>
      !_importing && (_editingParameters || _pending?.enabled == true);

  void _save() {
    if (!_canSave) return;
    if (_editingParameters) {
      final form = _form.currentState;
      if (form != null && form.validate()) form.save();
    } else {
      Navigator.pop(context, _pending);
    }
  }

  late final _nodes = <RemoteActionChoice, FocusNode>{
    for (final group in widget.groups)
      for (final choice in group.choices)
        if (choice.enabled) choice: FocusNode(),
    for (final choice in widget.submenus.values.expand((items) => items))
      if (choice.enabled) choice: FocusNode(),
  };
  late int _section = math.max(
    0,
    widget.groups.indexWhere((g) => g.choices.any(_selected)),
  );
  late String? _submenu =
      remoteTextActions.contains(widget.action) ||
          widget.submenus[widget.action]?.any(_selected) == true
      ? widget.action
      : null;

  RemoteActionGroup get _group => widget.groups[_section];
  List<RemoteActionChoice> get _choices =>
      widget.submenus[_submenu] ?? _group.choices;
  bool get _editingParameters => remoteTextActions.contains(_submenu);
  bool _hasSubmenu(String action) =>
      remoteTextActions.contains(action) || widget.submenus.containsKey(action);
  bool _selected(RemoteActionChoice choice) =>
      choice.action == _pending?.action &&
      (choice.target == _pending?.target ||
          _hasSubmenu(choice.action) && choice.target.isEmpty);
  FocusNode? get _preferred =>
      _nodes[_choices.where((c) => c.enabled && _selected(c)).firstOrNull] ??
      _nodes[_choices.where((c) => c.enabled).firstOrNull];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_editingParameters) {
        _fieldFocus.requestFocus();
        return;
      }
      final selected = _choices.where(_selected).firstOrNull;
      (widget.action == 'ignore' && widget.ignore != null
              ? _ignore
              : _nodes[selected] ?? _sections[_section])
          .requestFocus();
    });
  }

  @override
  void dispose() {
    for (final node in [
      ..._sections,
      ..._nodes.values,
      _ignore,
      _cancel,
      _fieldFocus,
      _saveFocus,
      _helpFocus,
    ]) {
      node.dispose();
    }
    _sectionScroll.dispose();
    _actionScroll.dispose();
    super.dispose();
  }

  void _showGroup(int index) {
    if (index != _section || _submenu != null) {
      setState(() {
        _section = index;
        _submenu = null;
        _importing = false;
      });
    }
  }

  void _showSubmenu(String? action) {
    final previous = _submenu;
    setState(() {
      _submenu = action;
      _importing = false;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final node = _editingParameters
          ? _fieldFocus
          : action != null
          ? _preferred
          : _nodes[_group.choices
                .where((c) => c.action == previous)
                .firstOrNull];
      (node ?? _sections[_section]).requestFocus();
    });
  }

  Widget _scrollColumn(ScrollController controller, Key key, Widget child) =>
      SettingsScrollbar(
        controller: controller,
        scrollbarOrientation: ScrollbarOrientation.left,
        thickness: 4,
        child: Padding(
          padding: const EdgeInsets.only(left: 14),
          child: SingleChildScrollView(
            key: key,
            controller: controller,
            primary: false,
            child: child,
          ),
        ),
      );

  bool _forward(LogicalKeyboardKey key) =>
      key ==
      (Directionality.of(context) == TextDirection.rtl
          ? LogicalKeyboardKey.arrowLeft
          : LogicalKeyboardKey.arrowRight);
  bool _backward(LogicalKeyboardKey key) =>
      key ==
      (Directionality.of(context) == TextDirection.rtl
          ? LogicalKeyboardKey.arrowRight
          : LogicalKeyboardKey.arrowLeft);

  KeyEventResult _sectionKey(KeyEvent event, int index) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    final nodes = [..._sections, if (widget.ignore != null) _ignore, _cancel];
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.arrowDown) {
      nodes[index + 1].requestFocus();
    } else if (key == LogicalKeyboardKey.arrowUp) {
      nodes[math.max(0, index - 1)].requestFocus();
    } else if (_forward(key) && index < _sections.length) {
      _preferred?.requestFocus();
    } else {
      return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  KeyEventResult _choiceKey(KeyEvent event, int index, int columns) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    final key = event.logicalKey;
    final col = index % columns;
    if (_forward(key)) {
      if (col + 1 < columns && index + 1 < _choices.length) {
        _nodes[_choices[index + 1]]?.requestFocus();
      }
    } else if (_backward(key)) {
      final previous = col > 0 ? _nodes[_choices[index - 1]] : null;
      if (previous != null) {
        previous.requestFocus();
      } else if (_submenu != null) {
        _showSubmenu(null);
      } else {
        _sections[_section].requestFocus();
      }
    } else if (key == LogicalKeyboardKey.arrowDown ||
        key == LogicalKeyboardKey.arrowUp) {
      final down = key == LogicalKeyboardKey.arrowDown;
      final step = down ? columns : -columns;
      for (
        int start = index - col + step;
        start >= 0 && start < _choices.length;
        start += step
      ) {
        final row = _choices.skip(start).take(columns).toList();
        final next =
            _nodes[row[math.min(col, row.length - 1)]] ??
            _nodes[row.where((c) => c.enabled).firstOrNull];
        if (next != null) {
          next.requestFocus();
          return KeyEventResult.handled;
        }
      }
      if (down) (_canSave ? _saveFocus : _cancel).requestFocus();
    } else {
      return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  Widget _sectionsList() => _scrollColumn(
    _sectionScroll,
    const PageStorageKey('remote-action-sections'),
    Column(
      children: [
        for (final (i, group) in widget.groups.indexed)
          FocusableSettingsTile(
            leading: Icon(group.icon),
            title: SettingsValueText(
              text: Text(group.label),
              alignment: TextAlign.start,
            ),
            dense: true,
            selected: i == _section,
            focusNode: _sections[i],
            showActionChevron: false,
            onFocusChange: (focused) {
              if (focused) _showGroup(i);
            },
            onKeyEvent: (_, e) => _sectionKey(e, i),
            onPressed: () {
              _showGroup(i);
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) _preferred?.requestFocus();
              });
            },
          ),
        if (widget.ignore case final ignore?) ...[
          const Divider(),
          FocusableSettingsTile(
            leading: const Icon(Icons.block),
            title: Text(ignore.label),
            dense: true,
            selected: _selected(ignore),
            trailing: _selected(ignore) ? const Icon(Icons.check) : null,
            focusNode: _ignore,
            showActionChevron: false,
            onKeyEvent: (_, e) => _sectionKey(e, _sections.length),
            onPressed: () => _choose(ignore),
          ),
        ],
      ],
    ),
  );

  Widget _option(int index, int columns) {
    final c = _choices[index];
    final baseMediaAction = remoteAdbMediaKeyBase(c.action);
    final opensSubmenu = _submenu == null && _hasSubmenu(c.action);
    return FocusableSettingsTile(
      key: ValueKey(c),
      focusNode: _nodes[c],
      enabled: c.enabled,
      dense: true,
      selected: _selected(c),
      showActionChevron: false,
      leading: c.action == 'app' && c.enabled
          ? ApplicationListIcon(packageName: c.target, size: 24)
          : Icon(_icons[baseMediaAction ?? c.action] ?? _group.icon),
      title: c.requiresAdb && c.action != 'adb_shell' && baseMediaAction == null
          ? Wrap(
              spacing: 8,
              runSpacing: 2,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SettingsValueText(
                  text: Text(c.label),
                  alignment: TextAlign.start,
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onSurface
                        .withValues(alpha: .09),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 1,
                    ),
                    child: Text(
                      'ADB',
                      semanticsLabel: AppLocalizations.of(context)!
                          .remoteMappingNeedsAdb,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ),
              ],
            )
          : SettingsValueText(text: Text(c.label), alignment: TextAlign.start),
      trailing: c.detail != null || _selected(c) || opensSubmenu
          ? Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (c.detail case final detail?)
                  SettingsValueText(
                    text: Text(detail),
                    alignment: TextAlign.end,
                  ),
                if (_selected(c))
                  const Icon(Icons.check)
                else if (opensSubmenu)
                  const Icon(Icons.chevron_right),
              ],
            )
          : null,
      onKeyEvent: (_, e) => _choiceKey(e, index, columns),
      onPressed: () {
        if (opensSubmenu) {
          _showSubmenu(c.action);
        } else {
          _choose(c);
        }
      },
    );
  }

  Widget _actionsList(AppLocalizations l) => LayoutBuilder(
    builder: (_, box) {
      if (_editingParameters) {
        final choice = _group.choices.firstWhere((c) => c.action == _submenu);
        return _scrollColumn(
          _actionScroll,
          ValueKey(choice.action),
          SettingsSection(
            children: [
              Form(
                key: _form,
                child: RemoteActionParameters(
                  key: ValueKey(choice.action),
                  action: choice.action,
                  target: choice.action == widget.action ? widget.target : '',
                  fieldFocus: _fieldFocus,
                  saveFocus: _saveFocus,
                  helpFocus: _helpFocus,
                  onImporting: (busy) => setState(() => _importing = busy),
                  onSave: (target) =>
                      Navigator.pop(context, _withTarget(choice, target)),
                ),
              ),
            ],
          ),
        );
      }
      final columns =
          (_group.compact || _submenu != null) &&
              box.maxWidth >= MediaQuery.textScalerOf(context).scale(380)
          ? 2
          : 1;
      return _scrollColumn(
        _actionScroll,
        ValueKey((_section, _submenu)),
        SettingsSection(
          children: [
            if (_choices.isEmpty) Text(l.autoLaunchUnavailable),
            for (int i = 0; i < _choices.length; i += columns)
              if (columns == 1)
                _option(i, columns)
              else
                Row(
                  children: [
                    Expanded(child: _option(i, columns)),
                    const SizedBox(width: 4),
                    Expanded(
                      child: i + 1 < _choices.length
                          ? _option(i + 1, columns)
                          : const SizedBox(),
                    ),
                  ],
                ),
          ],
        ),
      );
    },
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return PopScope<RemoteActionChoice>(
      canPop: _submenu == null,
      onPopInvokedWithResult: (popped, _) {
        if (!popped && _submenu != null) _showSubmenu(null);
      },
      child: Padding(
        padding: EdgeInsets.only(
          bottom: _editingParameters
              ? MediaQuery.viewInsetsOf(context).bottom
              : 0,
        ),
        child: SettingsPanelStyle(
          builder: (ctx) => SidePanelDialog(
            width: double.infinity,
            child: LayoutBuilder(
              builder: (_, box) {
                final narrow = box.maxWidth < 380;
                final footerButtonStyle = narrow
                    ? null
                    : const ButtonStyle(
                        minimumSize: WidgetStatePropertyAll(Size(0, 20)),
                        padding: WidgetStatePropertyAll(
                          EdgeInsets.symmetric(horizontal: 16),
                        ),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      );
                final sections = _sectionsList();
                final actions = _actionsList(l);
                return Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.settings_remote_outlined),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            l.remoteMappingChooseAction,
                            style: Theme.of(ctx).textTheme.titleLarge,
                          ),
                        ),
                        if (widget.bindingLabel.isNotEmpty)
                          ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth: box.maxWidth * .47,
                            ),
                            child: Text(
                              widget.bindingLabel,
                              textAlign: TextAlign.end,
                            ),
                          ),
                      ],
                    ),
                    const Divider(),
                    Expanded(
                      child: narrow
                          ? Column(
                              children: [
                                Expanded(child: sections),
                                const Divider(),
                                Expanded(child: actions),
                              ],
                            )
                          : Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: math.min(247, box.maxWidth * .34),
                                  child: sections,
                                ),
                                const VerticalDivider(width: 20),
                                Expanded(child: actions),
                              ],
                            ),
                    ),
                    const Divider(),
                    Focus(
                      canRequestFocus: false,
                      onKeyEvent: (_, e) {
                        if (e is KeyUpEvent ||
                            e.logicalKey != LogicalKeyboardKey.arrowUp) {
                          return KeyEventResult.ignored;
                        }
                        (_editingParameters
                                ? _helpFocus
                                : _preferred ?? _sections[_section])
                            .requestFocus();
                        return KeyEventResult.handled;
                      },
                      child: Row(
                        children: [
                          if (box.maxWidth > 600)
                            Expanded(
                              child: Wrap(
                                spacing: 12,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  const Icon(Icons.open_with, size: 18),
                                  Text(l.remotePickerNavigate),
                                  Text('${l.ok}  ${l.remotePickerSelect}'),
                                ],
                              ),
                            ),
                          if (box.maxWidth <= 600) const Spacer(),
                          for (final button in [
                            if (widget.onDelete != null)
                              LauncherDialogButton(
                                style: footerButtonStyle,
                                onPressed: widget.onDelete,
                                child: Text(l.delete),
                              ),
                            LauncherDialogButton(
                              style: footerButtonStyle,
                              isCancel: true,
                              focusNode: _cancel,
                              onPressed: () => Navigator.pop(context),
                              child: Text(l.cancel),
                            ),
                            LauncherDialogButton(
                              style: footerButtonStyle,
                              primary: true,
                              focusNode: _saveFocus,
                              onPressed: _canSave ? _save : null,
                              child: Text(l.save),
                            ),
                          ])
                            ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: box.maxWidth / 3,
                              ),
                              child: button,
                            ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  static const _icons = <String, IconData>{
    'home': Icons.home_outlined,
    'back': Icons.chevron_left,
    'dpad_up': Icons.keyboard_arrow_up,
    'dpad_down': Icons.keyboard_arrow_down,
    'dpad_left': Icons.chevron_left,
    'dpad_right': Icons.chevron_right,
    'dpad_center': Icons.check_circle_outline,
    'settings': Icons.settings_outlined,
    'menu': Icons.menu,
    'info': Icons.info_outline,
    'page_up': Icons.keyboard_double_arrow_up,
    'page_down': Icons.keyboard_double_arrow_down,
    'copy': Icons.content_copy,
    'paste': Icons.content_paste,
    'channel_up': Icons.keyboard_arrow_up,
    'channel_down': Icons.keyboard_arrow_down,
    'last_channel': Icons.restore,
    'mute': Icons.volume_up_outlined,
    'media_play_pause': Icons.play_circle_outline,
    'media_play': Icons.play_arrow,
    'media_pause': Icons.pause,
    'media_stop': Icons.stop,
    'media_next': Icons.skip_next,
    'media_previous': Icons.skip_previous,
    'media_rewind': Icons.fast_rewind,
    'media_fast_forward': Icons.fast_forward,
    'media_record': Icons.fiber_manual_record,
    'media_audio_track': Icons.music_note,
    'captions': Icons.closed_caption_outlined,
    'prog_green': Icons.fiber_manual_record,
    'prog_red': Icons.fiber_manual_record,
    'prog_blue': Icons.fiber_manual_record,
    'prog_yellow': Icons.fiber_manual_record,
    'app': Icons.android,
    'hdmi': Icons.settings_input_hdmi,
    'live_tv': Icons.tv,
    'tcl_epg': Icons.view_list_outlined,
    'black_overlay': Icons.visibility_off_outlined,
    'tcl_screen_off': Icons.tv_off_outlined,
    'wifi_settings': Icons.wifi,
    'bluetooth_settings': Icons.bluetooth,
    'display_settings': Icons.display_settings,
    'sound_settings': Icons.volume_up_outlined,
    'manage_apps_settings': Icons.apps_outlined,
    'storage_settings': Icons.storage,
    'accessibility_settings': Icons.accessibility_new,
    'captioning_settings': Icons.closed_caption_outlined,
    'sleep_timer': Icons.timer_outlined,
    'sleep': Icons.bedtime_outlined,
    'sleep_immediate': Icons.bedtime_outlined,
    'reboot': Icons.restart_alt,
    'reboot_immediate': Icons.restart_alt,
    'panel': Icons.tune,
    'recents': Icons.layers,
    'all_apps': Icons.apps,
    'screenshot': Icons.screenshot_monitor,
    'toggle_night_mode': Icons.nightlight_outlined,
    'diagnostics_toggle': Icons.fiber_manual_record_outlined,
    'launcher_update': Icons.system_update_alt,
    'pause': Icons.pause_circle_outline,
    'adb_shell': Icons.terminal,
    'webhook': Icons.webhook_outlined,
  };
}
