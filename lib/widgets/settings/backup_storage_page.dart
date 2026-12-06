import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/backup_automation_service.dart';
import '../action_notice.dart';
import 'automatic_backup_page.dart';
import 'backup_feature_page.dart';
import 'cloud_backup_page.dart';
import 'drive_backup_page.dart';
import 'local_backup_page.dart';
import 'focusable_settings_tile.dart';
import 'settings_option_tile.dart';
import 'backup_account_editor.dart';
import '../../providers/backup_accounts.dart';
import 'settings_section.dart';
import 'settings_help.dart';
import 'settings_page_layout.dart';
import 'settings_route.dart';
import 'settings_panel_style.dart';

String backupDestinationLabel(AppLocalizations l, BackupDestination d) =>
    switch (d) {
      BackupDestination.webdav => 'WebDAV / Nextcloud',
      BackupDestination.googleDrive => l.backupGoogleDrive,
      BackupDestination.yandexDisk => l.backupYandexDisk,
      BackupDestination.smb => l.backupSmb,
      BackupDestination.local => l.backupLocal,
    };
String backupAccountLabel(AppLocalizations l, BackupAutomationService s) {
  return labelForAccount(l, s, s.accountId(s.destination));
}

String labelForAccount(
  AppLocalizations l,
  BackupAutomationService s,
  String id,
) {
  final a = s.accounts;
  if (a == null) return '${l.backupAccount} 1';
  final name = a.name(s.accountType, id);
  return name.isEmpty
      ? '${l.backupAccount} ${a.number(s.accountType, id)}'
      : name;
}

Future<T?> _page<T>(
  BuildContext context,
  BackupAutomationService s,
  Widget child,
) {
  final navigator = Navigator.of(context);
  final page = backupServiceScope(s, child);
  final fullscreen = navigator == Navigator.of(context, rootNavigator: true);
  return navigator.push(
    SettingsRoute<T>(
      builder: (_) => fullscreen
          ? SettingsPanelStyle(
              builder: (_) => Scaffold(
                body: SafeArea(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 960),
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: page,
                      ),
                    ),
                  ),
                ),
              ),
            )
          : page,
    ),
  );
}

class BackupStoragePage extends StatelessWidget {
  const BackupStoragePage({super.key});
  @override
  Widget build(BuildContext context) => SettingsPageLayout(
    title: Text(AppLocalizations.of(context)!.backupStorage),
    child: const ListViewStorage(),
  );
}

class ListViewStorage extends StatelessWidget {
  const ListViewStorage({super.key});
  @override
  Widget build(BuildContext context) =>
      ListView(children: const [BackupStorageControls()]);
}

class BackupStorageControls extends StatefulWidget {
  const BackupStorageControls({super.key});
  @override
  State<BackupStorageControls> createState() => _BackupStorageControlsState();
}

class _BackupStorageControlsState extends State<BackupStorageControls> {
  final _menuFocus = FocusNode();
  @override
  void dispose() {
    _menuFocus.dispose();
    super.dispose();
  }

  bool _busy = false;
  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
    } catch (_) {
      if (mounted) {
        showActionNotice(
          context,
          AppLocalizations.of(context)!.backupSyncGroupsFailed,
          error: true,
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _picker(BackupAutomationService s, {String? focus}) async {
    await _page<void>(context, s, _AccountPicker(focus: focus));
    if (mounted) _menuFocus.requestFocus();
  }

  Future<void> _connect(BackupAutomationService s) async {
    if (s.destination == BackupDestination.local) {
      await _page<void>(context, s, const LocalBackupPage());
      return;
    }
    if (s.accounts == null) {
      await _page<void>(
        context,
        s,
        s.destination == BackupDestination.webdav ||
                s.destination == BackupDestination.smb
            ? CloudBackupPage(smb: s.destination == BackupDestination.smb)
            : const DriveBackupPage(),
      );
      return;
    }
    final id = s.accountId(s.destination);
    final result = await _page<AccountEditResult>(
      context,
      s,
      BackupAccountEditor(
        id: id,
        fresh: false,
        title: backupDestinationLabel(
          AppLocalizations.of(context)!,
          s.destination,
        ),
      ),
    );
    if (mounted && result == AccountEditResult.saved) {
      await _picker(s, focus: id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final s = context.watch<BackupAutomationService>();
    final busy = _busy || s.busy;
    final selected =
        s.accounts == null ||
        s.configured ||
        s.accounts!.recorded(s.accountType, s.accountId(s.destination)) ||
        (s.accountId(s.destination) != 'default' &&
            s.accounts!
                .ids(
                  s.destination == BackupDestination.googleDrive,
                  smb: s.destination == BackupDestination.smb,
                  yandex: s.destination == BackupDestination.yandexDisk,
                )
                .contains(s.accountId(s.destination)));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FocusableSettingsTile(
          title: Text(l.backupStorage),
          trailing: Text(backupDestinationLabel(l, s.destination)),
          busy: busy,
          onPressed: () => _run(() async {
            final selected = await backupChoice(context, l.backupStorage, {
              for (final d in BackupDestination.values)
                d: backupDestinationLabel(l, d),
            }, s.destination);
            if (selected != null) await s.configure(destination: selected);
          }),
        ),
        if (s.destination != BackupDestination.local && s.accounts != null)
          FocusableSettingsTile(
            leading: const Icon(Icons.manage_accounts_outlined),
            focusNode: _menuFocus,
            title: Text(l.backupChooseAccount),
            trailing: Text(
              selected ? backupAccountLabel(l, s) : l.settingsValueNotSet,
            ),
            busy: busy,
            onPressed: () => _run(() => _picker(s)),
          ),
        if (s.destination == BackupDestination.local || selected)
          FocusableSettingsTile(
            title: Text(
              s.destination == BackupDestination.local
                  ? l.backupLocalSettings
                  : l.backupConnection,
            ),
            trailing: Text(
              s.configured ? l.backupConfigured : l.backupNotConfigured,
            ),
            busy: busy,
            onPressed: () => _run(() => _connect(s)),
          ),
        if (s.destination != BackupDestination.local && selected)
          SettingsHelp(title: l.backupAccount, text: l.backupAccountLocalHelp),
      ],
    );
  }
}

class _AccountPicker extends StatefulWidget {
  final String? focus;
  const _AccountPicker({this.focus});
  @override
  State<_AccountPicker> createState() => _AccountPickerState();
}

class _AccountPickerState extends State<_AccountPicker> {
  final nodes = <String, FocusNode>{};
  final confirmFocus = FocusNode();
  String? candidate;
  bool busy = false, legacyDefault = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final s = context.read<BackupAutomationService>(), a = s.accounts!;
      try {
        if (s.destination == BackupDestination.googleDrive ||
            s.destination == BackupDestination.yandexDisk) {
          final service = s.destination == BackupDestination.yandexDisk
              ? a.yandex('default')
              : a.drive('default');
          await service.refreshAccount();
          legacyDefault = service.configured;
        } else {
          final service = s.destination == BackupDestination.smb
              ? a.smb('default')
              : a.webdav('default');
          await service.refreshAccount();
          legacyDefault = service.account.configured;
        }
      } catch (_) {}
      if (mounted) {
        setState(() {});
        _focus(widget.focus);
      }
    });
  }

  void _focus(String? id) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && id != null) nodes[id]?.requestFocus();
    });
  }

  @override
  void dispose() {
    for (final n in nodes.values) {
      n.dispose();
    }
    confirmFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.watch<BackupAutomationService>(),
        l = AppLocalizations.of(context)!,
        a = s.accounts!;
    final google = s.destination == BackupDestination.googleDrive,
        yandex = s.destination == BackupDestination.yandexDisk,
        smb = s.destination == BackupDestination.smb;
    final ids = a
        .ids(google, yandex: yandex, smb: smb)
        .where(
          (id) =>
              id != 'default' ||
              legacyDefault ||
              a.recorded(s.accountType, id) ||
              s.accountId(s.destination) == id && s.configured,
        )
        .toList();
    return SettingsPageLayout(
      title: Text(l.backupChooseAccount),
      subtitle: Text(backupDestinationLabel(l, s.destination)),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final id in ids)
              SettingsOptionTile(
                key: ValueKey(id),
                focusNode: nodes.putIfAbsent(id, FocusNode.new),
                autofocus: id == (widget.focus ?? s.accountId(s.destination)),
                title: Text(labelForAccount(l, s, id)),
                selected: id == s.accountId(s.destination),
                enabled: !busy,
                onPressed: () {
                  setState(() => candidate = id);
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (mounted) confirmFocus.requestFocus();
                  });
                },
              ),
            SettingsSection(
              title: l.manage,
              children: [
                FocusableSettingsTile(
                  leading: const Icon(Icons.person_add_alt_1_outlined),
                  title: Text(l.backupCreateAccount),
                  autofocus: ids.isEmpty,
                  enabled: !busy && ids.length < 20,
                  onPressed: () async {
                    final id = BackupAccounts.newId();
                    final result = await _page<AccountEditResult>(
                      context,
                      s,
                      BackupAccountEditor(
                        id: id,
                        fresh: true,
                        title: backupDestinationLabel(l, s.destination),
                      ),
                    );
                    if (!mounted) return;
                    setState(() => candidate = null);
                    if (result == AccountEditResult.saved) _focus(id);
                  },
                ),
                if (ids.isNotEmpty)
                  FocusableSettingsTile(
                    leading: const Icon(Icons.check),
                    focusNode: confirmFocus,
                    title: Text(l.backupSelectThis),
                    enabled: !busy && ids.contains(candidate),
                    onPressed: () async {
                      setState(() => busy = true);
                      try {
                        await s.selectAccount(candidate!);
                        if (context.mounted) Navigator.pop(context);
                      } catch (_) {
                        if (context.mounted) {
                          showActionNotice(context, l.appError, error: true);
                        }
                      } finally {
                        if (mounted) setState(() => busy = false);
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
