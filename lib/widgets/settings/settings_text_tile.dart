import '../remote_text_input.dart';

import 'package:flauncher/widgets/launcher_dialog.dart';
import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import 'focusable_settings_tile.dart';
import 'discard_account_changes.dart';

class SettingsTextTile extends StatelessWidget {
  final String title, value;
  final ValueChanged<String> onChanged;
  final bool enabled, obscureText;
  final String? emptyLabel;
  final String? helperText;
  final int? maxLength;
  final int maxLines;
  final TextInputType? keyboardType;
  final FocusNode? focusNode;
  final bool busy;
  final bool guardChanges;
  const SettingsTextTile({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.enabled = true,
    this.busy = false,
    this.guardChanges = false,
    this.obscureText = false,
    this.maxLength,
    this.maxLines = 1,
    this.emptyLabel,
    this.helperText,
    this.keyboardType,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) => FocusableSettingsTile(
    focusNode: focusNode,
    title: Text(title),
    enabled: enabled,
    busy: busy,
    valueIcon: Icons.edit_outlined,
    trailing: Text(
      value.isEmpty
          ? emptyLabel ?? AppLocalizations.of(context)!.settingsValueNotSet
          : obscureText
          ? '••••••'
          : value,
      overflow: TextOverflow.ellipsis,
      maxLines: maxLines == 1 ? null : 1,
    ),
    onPressed: () async {
      final result = await showLauncherDialog<String>(
        context: context,
        builder: (_) => _SettingsTextEditor(tile: this),
      );
      if (result != null && context.mounted) onChanged(result);
    },
  );
}

class _SettingsTextEditor extends StatefulWidget {
  final SettingsTextTile tile;
  const _SettingsTextEditor({required this.tile});
  @override
  State<_SettingsTextEditor> createState() => _SettingsTextEditorState();
}

class _SettingsTextEditorState extends State<_SettingsTextEditor>
    with WidgetsBindingObserver {
  late final _editor = RemoteTextEditingController(text: widget.tile.value);
  final _saveFocus = FocusNode();
  bool _confirming = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (widget.tile.obscureText && state != AppLifecycleState.resumed) {
      _editor.clear();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _editor.dispose();
    _saveFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tile = widget.tile;
    final l = AppLocalizations.of(context)!;
    return PopScope<String>(
      canPop: !tile.guardChanges || _editor.text == tile.value,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop || _confirming) return;
        _confirming = true;
        try {
          if (await confirmDiscardAccountChanges(context) && context.mounted) {
            Navigator.pop(context);
          }
        } finally {
          _confirming = false;
        }
      },
      child: LauncherAlertDialog(
        title: Text(tile.title),
        content: RemoteTextInput(
          child: TextField(
            controller: _editor,
            autofocus: true,
            onChanged: tile.guardChanges ? (_) => setState(() {}) : null,
            onSubmitted: (_) => _saveFocus.requestFocus(),
            maxLength: tile.maxLength,
            maxLines: tile.maxLines,
            keyboardType: tile.keyboardType,
            obscureText: tile.obscureText,
            autocorrect: false,
            enableSuggestions: !tile.obscureText,
            decoration: InputDecoration(
              helperText: tile.helperText,
              helperMaxLines: 3,
            ),
          ),
        ),
        actions: [
          LauncherDialogButton(
            onPressed: () => Navigator.pop(context),
            isCancel: true,
            child: Text(l.cancel),
          ),
          LauncherDialogButton(
            focusNode: _saveFocus,
            primary: true,
            onPressed: () => Navigator.pop(context, _editor.text),
            child: Text(l.save),
          ),
        ],
      ),
    );
  }
}
