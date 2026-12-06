import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../actions.dart';
import 'settings_information.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/backup_automation_service.dart';
import '../../providers/cloud_backup_service.dart';
import '../../providers/drive_backup_service.dart';
import 'automatic_backup_page.dart';
import 'backup_management_block.dart';
import 'backup_setup_wizard.dart';
import 'backup_storage_page.dart';
import 'focusable_settings_tile.dart';
import 'settings_page_layout.dart';
import '../../backup_schedule.dart';
import 'settings_route.dart';
import 'sync_files_page.dart';

Widget backupServiceScope(BackupAutomationService service, Widget child) =>
    MultiProvider(
      providers: [
        ChangeNotifierProvider<BackupAutomationService>.value(value: service),
        ChangeNotifierProvider<CloudBackupService>.value(
          value: service.destination == BackupDestination.smb
              ? service.smb
              : service.webdav,
        ),
        ChangeNotifierProvider<DriveBackupService>.value(
          value: service.destination == BackupDestination.yandexDisk
              ? service.yandex
              : service.drive,
        ),
      ],
      child: Builder(
        builder: (context) =>
            Actions(actions: {BackIntent: BackAction(context)}, child: child),
      ),
    );

Future<void> openBackupFeature(BuildContext context, BackupMode mode) async {
  final service = context.read<BackupAutomationService>().forMode(mode);
  await service.initialized;
  if (!context.mounted) return;
  await Navigator.of(context).push(
    SettingsRoute(
      builder: (_) => backupServiceScope(service, const BackupFeaturePage()),
    ),
  );
}

class BackupFeaturePage extends StatelessWidget {
  const BackupFeaturePage({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final s = context.watch<BackupAutomationService>();
    final sync = s.mode == BackupMode.synchronization;
    final last = s.lastSuccess;
    final material = MaterialLocalizations.of(context);
    void open(Widget page) =>
        Navigator.of(context)
            .push(SettingsRoute(builder: (_) => backupServiceScope(s, page)));
    final ready = s.configured;
    final schedule = s.local.schedule;
    final frequency = {
      BackupFrequency.daily: l.backupDaily,
      BackupFrequency.hourly: l.backupHourly,
      BackupFrequency.weekly: l.backupWeekly,
    }[schedule.frequency]!;
    final title = !ready
        ? l.backupStorageMissing
        : s.busy
        ? (sync ? l.backupExchanging : l.backupCreating)
        : s.failed
        ? (sync ? l.backupSyncFailedTitle : l.backupCopyFailedTitle)
        : sync
        ? l.backupLastSync
        : l.backupLastCreated;
    final detail = !ready
        ? l.backupSetupHint
        : s.failed && !s.busy
        ? (sync ? l.backupSyncRefreshFailed : l.backupCreateFailed)
        : s.busy
        ? (sync ? l.backupExchangeHint : l.backupCreatingHint)
        : last == null
        ? (sync ? l.backupNotSynced : l.backupNever)
        : '${material.formatMediumDate(last)} · ${material.formatTimeOfDay(TimeOfDay.fromDateTime(last))}';
    return SettingsPageLayout(
      title: Text(sync ? l.backupSyncMode : l.backupCopiesTitle),
      child: ListView(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (s.busy)
                        const SizedBox.square(
                          dimension: 24,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      else
                        Icon(
                          !ready
                              ? Icons.storage_outlined
                              : s.failed
                              ? Icons.error_outline
                              : Icons.check_circle_outline,
                        ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Semantics(
                          liveRegion: true,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              Text(detail),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  FocusableSettingsTile(
                    autofocus: true,
                    busy: s.busy,
                    showActionChevron: false,
                    title: Text(
                      !ready
                          ? (sync ? l.backupSetupSync : l.backupSetupCopy)
                          : s.busy
                          ? (sync ? l.backupExchanging : l.backupCreating)
                          : s.failed
                          ? l.backgroundStartupRetry
                          : sync
                          ? l.backupSyncNow
                          : l.backupCreateNow,
                    ),
                    onPressed: () async {
                      if (!ready) {
                        await showBackupSetup(context, s);
                        return;
                      }
                      if (sync && !s.enabled) {
                        await confirmBackupSynchronization(
                          context,
                          s,
                          enable: false,
                        );
                      } else {
                        await s.run(manual: true);
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
          if (s.cleanupFailed)
            SettingsMessage(
              text: l.syncCleanupFailed,
              kind: SettingsMessageKind.warning,
            ),
          FocusableSettingsTile(
            leading: const Icon(Icons.tune),
            title: Text(sync ? l.backupSyncOptions : l.backupCopyOptions),
            trailing: Text(
              !ready
                  ? l.backupAfterSetup
                  : !s.enabled
                  ? l.manual
                  : sync
                  ? '${l.recentAppsAutomatic}\n${s.syncMinutes} ${l.backupMinutes}'
                  : '${l.recentAppsAutomatic}\n$frequency',
            ),
            busy: s.busy,
            onPressed: () => open(BackupOptionsPage(sync: sync)),
          ),
          FocusableSettingsTile(
            leading: const Icon(Icons.storage_outlined),
            title: Text(l.backupStorage),
            trailing: Text(backupDestinationLabel(l, s.destination)),
            busy: s.busy,
            onPressed: () => open(const BackupStoragePage()),
          ),
          FocusableSettingsTile(
            leading: const Icon(Icons.folder_open_outlined),
            title: Text(sync ? l.syncFiles : l.backupCopyList),
            enabled: s.configured,
            busy: s.busy,
            onPressed: () => open(
              sync ? const SyncFilesPage() : const BackupManagementPage(),
            ),
          ),
          FocusableSettingsTile(
            leading: const Icon(Icons.settings_suggest_outlined),
            title: Text(l.backupSetupWizard),
            busy: s.busy,
            onPressed: () => showBackupSetup(context, s),
          ),
        ],
      ),
    );
  }
}
