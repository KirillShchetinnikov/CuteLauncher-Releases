import 'package:flutter/material.dart';

import '../file_selection.dart';

import 'package:provider/provider.dart';

import '../../bridge_result.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/backup_automation_service.dart';
import '../../providers/local_backup_storage.dart';
import '../action_notice.dart';
import '../launcher_dialog.dart';
import 'focusable_settings_tile.dart';
import 'settings_page_layout.dart';
import 'settings_choice_dialog.dart';
import 'settings_read_only_value.dart';
import 'settings_section.dart';
import 'backup_account_editor.dart';

class LocalBackupPage extends StatefulWidget {
  static const routeName = 'local_backup';
  const LocalBackupPage({super.key});
  @override
  State<LocalBackupPage> createState() => _LocalBackupPageState();
}

class _LocalBackupPageState extends State<LocalBackupPage> {
  String? draft;
  bool changed = false, confirming = false;
  @override
  void initState() {
    super.initState();
    BackupAccountEditor.confirmHomeExit = _allowExit;
  }

  @override
  void dispose() {
    if (BackupAccountEditor.confirmHomeExit == _allowExit) {
      BackupAccountEditor.confirmHomeExit = null;
    }
    super.dispose();
  }

  Future<bool> _allowExit() async {
    if (!changed) return true;
    if (confirming) return false;
    confirming = true;
    final l = AppLocalizations.of(context)!;
    try {
      return await showLauncherDialog<bool>(
            context: context,
            builder: (d) => LauncherAlertDialog(
              title: Text(l.discardChangesTitle),
              content: Text(l.discardChangesMessage),
              actions: [
                LauncherDialogButton(
                  autofocus: true,
                  onPressed: () => Navigator.pop(d, false),
                  child: Text(l.backupStay),
                ),
                LauncherDialogButton(
                  onPressed: () => Navigator.pop(d, true),
                  child: Text(l.backupDiscard),
                ),
              ],
            ),
          ) ??
          false;
    } finally {
      confirming = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final service = context.watch<BackupAutomationService>();
    final selected = changed ? draft : service.localFolder;
    void select(String? v) {
      setState(() {
        draft = v;
        changed = v != service.localFolder;
      });
    }

    return PopScope<Object?>(
      canPop: !changed,
      onPopInvokedWithResult: (didPop, _) async {
        if (!didPop && await _allowExit() && context.mounted) {
          Navigator.pop(context);
        }
      },
      child: SettingsPageLayout(
        title: Text(l.backupLocal),
        child: ListView(
          children: [
            if (selected != null &&
                selected != LocalBackupStorage.downloadsFolder)
              SettingsReadOnlyValue(
                label: l.fileBrowserCurrentFolder,
                value: Uri.decodeFull(selected),
                textDirection: TextDirection.ltr,
              ),
            FocusableSettingsTile(
              title: Text(l.backupFolderPath),
              trailing: Text(
                selected == null
                    ? l.backupPrivateFolder
                    : selected == LocalBackupStorage.downloadsFolder
                    ? l.backupDownloadsFolder
                    : Uri.decodeComponent(
                        Uri.parse(selected).pathSegments.last,
                      ),
              ),
              busy: service.busy,
              onPressed: () async {
                try {
                  final folder = await showLauncherDialog<String>(
                    context: context,
                    builder: (dialog) => SettingsChoiceDialog<String>(
                      title: Text(l.backupFolderPath),
                      value: selected == null
                          ? 'private'
                          : selected == LocalBackupStorage.downloadsFolder
                          ? 'downloads'
                          : 'external',
                      options: const ['private', 'downloads', 'external'],
                      optionBuilder: (value) => Text(switch (value) {
                        'private' => l.backupPrivateFolder,
                        'downloads' => l.backupDownloadsFolder,
                        _ => l.backupChooseFolder,
                      }),
                      onSelected: (value) => Navigator.pop(dialog, value),
                    ),
                  );
                  if (folder == null || !context.mounted) return;
                  if (folder == 'private') {
                    select(null);
                    return;
                  }
                  const channel = BridgeChannel('me.efesser.flauncher/method');
                  if (folder == 'downloads') {
                    await channel.invokeMethod<Object>(
                      'backupFolderOperation',
                      {
                        'operation': 'verify',
                        'uri': LocalBackupStorage.downloadsFolder,
                      },
                    );
                    if (context.mounted) {
                      select(LocalBackupStorage.downloadsFolder);
                    }
                    return;
                  }
                  if (!context.mounted) return;
                  final uri = await FileSelection.select<String>(
                    context,
                    'pickBackupFolder',
                    initialPath: selected,
                  );
                  if (uri != null && context.mounted) {
                    select(uri);
                  }
                } on BridgeException catch (error) {
                  if (context.mounted) {
                    showActionNotice(
                      context,
                      error.status == BridgeStatus.unsupported
                          ? l.backupFolderPickerUnavailable
                          : l.backupFolderFailed,
                      error: true,
                    );
                  }
                } catch (_) {
                  if (context.mounted) {
                    showActionNotice(
                      context,
                      l.backupFolderFailed,
                      error: true,
                    );
                  }
                }
              },
            ),
            SettingsSection(
              title: l.manage,
              children: [
                FocusableSettingsTile(
                  leading: const Icon(Icons.save_outlined),
                  title: Text(l.save),
                  enabled: changed,
                  busy: service.busy,
                  onPressed: () async {
                    try {
                      await service.setLocalFolder(draft);
                      if (mounted) setState(() => changed = false);
                    } catch (_) {
                      if (context.mounted) {
                        showActionNotice(
                          context,
                          l.backupFolderFailed,
                          error: true,
                        );
                      }
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
