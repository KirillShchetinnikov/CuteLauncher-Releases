import 'package:flutter/material.dart';

import '../../document_files.dart';
import '../../l10n/app_localizations.dart';
import '../../remote_mapping_configuration.dart';
import '../action_notice.dart';

import 'package:flutter/services.dart';

import 'focusable_settings_tile.dart';
import 'settings_help.dart';
import '../remote_text_input.dart';

const remoteTextActions = {'webhook', 'adb_shell'};

String? remoteActionTargetError(AppLocalizations l, RemoteActionStep step) {
  if (step.action == 'app' && step.target.isEmpty) {
    return l.remoteMappingAppRequired;
  }
  if (step.action == 'adb_shell' && !remoteAdbScriptValid(step.target)) {
    return l.remoteMappingAdbInvalid;
  }
  if (step.action == 'webhook') {
    if (step.target.isEmpty) return l.remoteMappingUrlRequired;
    if (!remoteWebhookValid(step.target)) return l.remoteMappingUrlInvalid;
  }
  return null;
}

class RemoteActionParameters extends StatefulWidget {
  const RemoteActionParameters({
    super.key,
    required this.action,
    required this.target,
    required this.fieldFocus,
    required this.saveFocus,
    required this.helpFocus,
    required this.onImporting,
    required this.onSave,
  });
  final String action, target;
  final FocusNode fieldFocus, saveFocus, helpFocus;
  final ValueChanged<bool> onImporting;
  final ValueChanged<String> onSave;
  @override
  State<RemoteActionParameters> createState() => _RemoteActionParametersState();
}

class _RemoteActionParametersState extends State<RemoteActionParameters>
    with WidgetsBindingObserver {
  String get _action => widget.action;
  late String _target = widget.target;
  bool _importing = false;
  final _importFocus = FocusNode();

  late final _editor = RemoteTextEditingController(text: widget.target);
  bool _editing = false;
  bool get _webhook => _action == 'webhook';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    widget.fieldFocus.addListener(_finishEditing);
  }

  void _startEditing({bool fromTap = false}) {
    if (_importing) return;
    // Focus and the readOnly -> editable transition already open the connection.
    if (_editing && widget.fieldFocus.hasFocus && !fromTap) {
      widget.fieldFocus.context
          ?.findAncestorStateOfType<EditableTextState>()
          ?.requestKeyboard();
    }
    if (!_editing) {
      setState(() {
        _editing = true;
      });
    }
    widget.fieldFocus.requestFocus();
  }

  void _finishEditing() {
    if (!_editing || widget.fieldFocus.hasFocus) return;
    setState(() {
      _target = _editor.text;
      _editing = false;
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_webhook && _editing && state != AppLifecycleState.resumed) {
      _editor.text = _target;
      setState(() => _editing = false);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.fieldFocus.removeListener(_finishEditing);
    _editor.dispose();
    _importFocus.dispose();
    super.dispose();
  }

  String _normalized(String value) =>
      _webhook ? value.trim() : normalizeRemoteAdbScript(value);

  KeyEventResult _vertical(KeyEvent event, FocusNode up, FocusNode down) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
      up.requestFocus();
    } else if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
      down.requestFocus();
    } else {
      return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  Future<void> _importText() async {
    final l = AppLocalizations.of(context)!;
    final adb = _action == 'adb_shell';
    setState(() => _importing = true);
    widget.onImporting(true);
    try {
      final source = adb
          ? await DocumentFiles.pickAdbCommandText(context)
          : await DocumentFiles.pickWebhookText(context: context);
      if (!mounted || source == null) return;
      final value = adb
          ? normalizeRemoteAdbScript(source)
          : remoteWebhookFromText(source);
      if (value == null || adb && !remoteAdbScriptValid(value)) {
        showActionNotice(
          context,
          adb ? l.remoteMappingAdbInvalid : l.remoteMappingImportInvalid,
          error: true,
        );
      } else {
        setState(() {
          _editor.text = _target = value;
          _editing = false;
        });
      }
    } catch (_) {
      if (mounted) {
        showActionNotice(context, l.remoteMappingImportFailed, error: true);
      }
    } finally {
      if (mounted) {
        setState(() => _importing = false);
        widget.onImporting(false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final label = _webhook ? 'Webhook URL' : l.remoteMappingAdbCommand;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Actions(
          actions: {
            PreviousFocusIntent: CallbackAction<PreviousFocusIntent>(
              onInvoke: (_) => null,
            ),
            NextFocusIntent: CallbackAction<NextFocusIntent>(
              onInvoke: (_) {
                _importFocus.requestFocus();
                return null;
              },
            ),
          },
          child: RemoteTextInput(
            onActivate: _startEditing,
            child: TextFormField(
              controller: _editor,
              focusNode: widget.fieldFocus,
              readOnly: !_editing || _importing,
              onTap: () => _startEditing(fromTap: true),
              obscureText: _webhook,
              autocorrect: false,
              enableSuggestions: false,
              maxLength: 4096,
              minLines: 1,
              maxLines: _webhook ? 1 : 4,
              keyboardType: _webhook
                  ? TextInputType.url
                  : TextInputType.multiline,
              decoration: InputDecoration(labelText: label, errorMaxLines: 4),
              validator: (value) => remoteActionTargetError(l, (
                action: _action,
                target: _normalized(value ?? ''),
                delaySeconds: 0,
              )),
              onSaved: (value) => widget.onSave(_normalized(value ?? '')),
              onFieldSubmitted: (_) => widget.saveFocus.requestFocus(),
            ),
          ),
        ),
        FocusableSettingsTile(
          focusNode: _importFocus,
          onKeyEvent: (_, event) =>
              _vertical(event, widget.fieldFocus, widget.helpFocus),
          title: Text(
            _webhook ? l.remoteMappingImport : l.remoteMappingAdbImport,
          ),
          leading: const Icon(Icons.file_open_outlined),
          busy: _importing,
          onPressed: _importText,
        ),
        SettingsHelp(
          focusNode: widget.helpFocus,
          onKeyEvent: (_, event) =>
              _vertical(event, _importFocus, widget.saveFocus),
          onReadEnd: widget.saveFocus.requestFocus,
          title: _webhook ? l.importAction : null,
          text: _webhook ? l.remoteMappingImportHint : l.remoteMappingAdbHelp,
        ),
      ],
    );
  }
}
