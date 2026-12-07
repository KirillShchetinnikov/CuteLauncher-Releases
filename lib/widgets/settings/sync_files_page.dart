import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/backup_automation_service.dart';
import '../../providers/backup_storage.dart';
import '../launcher_dialog.dart';
import '../action_notice.dart';
import 'focusable_settings_tile.dart';
import 'settings_page_layout.dart';
import 'settings_information.dart';

class SyncFilesPage extends StatefulWidget {
  const SyncFilesPage({super.key});
  @override
  State<SyncFilesPage> createState() => _SyncFilesPageState();
}

class _SyncFilesPageState extends State<SyncFilesPage> {
  List<RemoteBackupFile> _files = [];
  final _refreshFocus = FocusNode();
  bool _busy = false, _failed = false;
  bool _loaded = false;
  int _page = 0;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  @override
  void dispose() {
    _refreshFocus.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    if (!mounted || _busy) return;
    setState(() {
      _busy = true;
      _failed = false;
    });
    try {
      final service = context.read<BackupAutomationService>();
      final files = await service.synchronizationFiles();
      final visible = service.shared && files.isNotEmpty
          ? [
              files.firstWhere(
                BackupAutomationService.isSharedSyncFile,
                orElse: () => files.first,
              ),
            ]
          : files;
      if (mounted) {
        setState(() {
          _files = visible;
          _loaded = true;
          final count = visible.length;
          _page = _page.clamp(0, count == 0 ? 0 : (count - 1) ~/ 20);
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _failed = true;
          _files = [];
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _delete(RemoteBackupFile file, String label) async {
    final service = context.read<BackupAutomationService>();
    final l = AppLocalizations.of(context)!;
    final confirmed = await showLauncherDialog<bool>(
      context: context,
      builder: (dialog) => LauncherAlertDialog(
        title: Text(l.delete),
        content: Text('$label\n${l.syncDeleteConfirm}'),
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
    setState(() => _busy = true);
    try {
      await service.deleteSynchronizationFile(file);
    } catch (_) {
      if (mounted) {
        showActionNotice(context, l.syncDeleteFailed, error: true);
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
        await _load();
        if (mounted && _files.isEmpty) _refreshFocus.requestFocus();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final service = context.watch<BackupAutomationService>();
    final busy = _busy || service.busy;
    final material = MaterialLocalizations.of(context);
    Widget fileTile(RemoteBackupFile file) {
      final label = service.shared
          ? l.backupShared
          : BackupAutomationService.copyDeviceLabel(file);
      final canDelete =
          service.shared ||
          BackupAutomationService.copyBelongsToDevice(file, service.device) ==
              true;
      return FocusableSettingsTile(
        key: ValueKey(file.id),
        leading: const Icon(Icons.description_outlined),
        trailing: canDelete ? const Icon(Icons.delete_outline) : null,
        showActionChevron: false,
        title: Text(
          '$label\n${material.formatMediumDate(BackupAutomationService.createdAt(file))}',
        ),
        busy: busy,
        onPressed: busy || !canDelete ? null : () => _delete(file, label),
      );
    }

    return SettingsPageLayout(
      title: Text(l.syncFiles),
      child: ListView(
        children: [
          FocusableSettingsTile(
            autofocus: true,
            focusNode: _refreshFocus,
            leading: const Icon(Icons.refresh),
            showActionChevron: false,
            title: Text(l.backupSyncRefresh),
            busy: busy,
            onPressed: busy ? null : _load,
          ),
          FocusableSettingsTile(
            leading: const Icon(Icons.cleaning_services_outlined),
            showActionChevron: false,
            title: Text(l.syncCleanup),
            busy: busy,
            onPressed: busy
                ? null
                : () async {
                    setState(() => _busy = true);
                    try {
                      await service.cleanSynchronizationFiles();
                    } catch (_) {
                      if (context.mounted) {
                        showActionNotice(
                          context,
                          l.syncCleanupFailed,
                          error: true,
                        );
                      }
                    } finally {
                      if (mounted) {
                        setState(() => _busy = false);
                        await _load();
                      }
                    }
                  },
          ),
          if (_failed)
            SettingsMessage(
              text: l.syncFilesLoadFailed,
              kind: SettingsMessageKind.error,
            ),
          if (service.cleanupFailed)
            SettingsMessage(
              text: l.syncCleanupFailed,
              kind: SettingsMessageKind.warning,
            ),
          if (_loaded && !_busy && !_failed && _files.isEmpty)
            SettingsEmptyState(
              icon: Icons.folder_open_outlined,
              text: l.syncFilesEmpty,
            ),
          if (_busy) const LinearProgressIndicator(),
          for (final file in _files.skip(_page * 20).take(20)) fileTile(file),
          if (_page > 0)
            FocusableSettingsTile(
              title: Text(
                MaterialLocalizations.of(context).previousPageTooltip,
              ),
              onPressed: () => setState(() => _page--),
            ),
          if ((_page + 1) * 20 < _files.length)
            FocusableSettingsTile(
              title: Text(MaterialLocalizations.of(context).nextPageTooltip),
              onPressed: () => setState(() => _page++),
            ),
        ],
      ),
    );
  }
}
