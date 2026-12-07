import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../cloud_account.dart';
import '../../document_files.dart';
import '../../drive_client_configuration.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/backup_automation_service.dart';
import '../../providers/cloud_backup_service.dart';
import '../../providers/drive_backup_service.dart';
import '../../providers/smb_backup_service.dart';
import '../action_notice.dart';
import '../launcher_dialog.dart';
import '../remote_text_input.dart';
import '../rounded_switch_list_tile.dart';
import 'cloud_error_message.dart';
import 'discard_account_changes.dart';
import 'focusable_settings_tile.dart';
import 'settings_information.dart';
import 'settings_page_layout.dart';
import 'settings_section.dart';
import 'settings_text_tile.dart';

enum AccountEditResult { saved, deleted }

class BackupAccountEditor extends StatefulWidget {
  const BackupAccountEditor({
    super.key,
    required this.id,
    required this.fresh,
    required this.title,
  });
  final String id, title;
  final bool fresh;
  static Future<bool> Function()? confirmHomeExit;
  @override
  State<BackupAccountEditor> createState() => _BackupAccountEditorState();
}

class _BackupAccountEditorState extends State<BackupAccountEditor>
    with WidgetsBindingObserver {
  static const channel = MethodChannel('cutelauncher/native_sync');
  late final BackupAutomationService s;
  late final String type;
  DriveBackupService? drive;
  CloudBackupService? cloud;
  final _credentialsFocus = FocusNode();
  Object? _connectionError;
  bool _checkingConnection = false;
  bool _connectionVerified = false;
  bool _retryAvailable = false;
  Map<String, String> initial = {}, values = {};
  String? newPassword;
  bool protected = false,
      loading = true,
      working = false,
      confirming = false,
      loadFailed = false,
      editingPassword = false;
  bool get oauth => drive != null;
  bool get busy => loading || working || s.busy || drive?.busy == true;
  bool get dirty =>
      widget.fresh ||
      newPassword != null ||
      drive?.hasPendingAccount == true ||
      values.entries.any((e) => e.value != (initial[e.key] ?? ''));
  Map<String, String> get slot => {'type': type, 'profile': widget.id};
  AppLocalizations get l => AppLocalizations.of(context)!;
  @override
  void initState() {
    super.initState();
    s = context.read<BackupAutomationService>();
    type = s.accountType;
    if (type == 'drive' || type == 'yandex') {
      drive = DriveBackupService(
        profile: widget.id,
        yandex: type == 'yandex',
        previewAuthorization: true,
      )..addListener(_refresh);
    } else {
      cloud = widget.fresh
          ? (type == 'smb'
                ? SmbBackupService(profile: widget.id)
                : CloudBackupService(
                    accounts: NativeCloudAccountRepository(profile: widget.id),
                  ))
          : (type == 'smb'
                ? s.accounts!.smb(widget.id)
                : s.accounts!.webdav(widget.id));
    }
    WidgetsBinding.instance.addObserver(this);
    BackupAccountEditor.confirmHomeExit = _allowExit;
    _load();
  }

  void _refresh() {
    if (!mounted) return;
    setState(() {
      final service = drive!;
      // Device authorization can finish after connect() returns its QR code.
      if (_checkingConnection && !working && !service.busy) {
        _checkingConnection = false;
        _connectionVerified = authorizedDraft;
        if (service.failed) {
          _connectionError = CloudBackupException(
            service.failureCode ?? 'unknown',
          );
        }
      }
    });
  }

  Future<void> _load() async {
    try {
      if (!widget.fresh) {
        if (oauth) {
          await drive!.refreshAccount();
        } else {
          await cloud!.refreshAccount();
        }
        final raw = await channel.invokeMethod<String>(
          'readAccountDraft',
          slot,
        );
        initial = {
          'name': s.accounts!.name(type, widget.id),
          'url': cloud?.account.url ?? '',
          'user': cloud?.account.user ?? '',
          if (cloud?.account.anonymous == true) 'anonymous': 'true',
          'client': drive?.clientId ?? '',
          'secret': drive?.clientSecret ?? '',
          ...Map<String, String>.from(jsonDecode(raw ?? '{}') as Map),
        };
        protected = await s.accountPasswordConfigured(widget.id);
      }
      values = Map.of(initial);
    } catch (_) {
      loadFailed = true;
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    if (BackupAccountEditor.confirmHomeExit == _allowExit) {
      BackupAccountEditor.confirmHomeExit = null;
    }
    WidgetsBinding.instance.removeObserver(this);
    _credentialsFocus.dispose();
    drive?.removeListener(_refresh);
    drive?.dispose();
    if (widget.fresh) cloud?.dispose();
    values.clear();
    initial.clear();
    newPassword = null;
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      newPassword = null;
      final savedSecret = initial['secret'] ?? '';
      if (values['secret'] != savedSecret) {
        values['secret'] = savedSecret;
        _resetConnectionResult();
      }
      cloud?.cancel();
    }
  }

  Future<bool> _confirm(
    String title,
    String message,
    String cancel,
    String accept,
  ) async =>
      await showLauncherDialog<bool>(
        context: context,
        builder: (dialog) => LauncherAlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            LauncherDialogButton(
              autofocus: true,
              onPressed: () => Navigator.pop(dialog, false),
              child: Text(cancel),
            ),
            LauncherDialogButton(
              onPressed: () => Navigator.pop(dialog, true),
              child: Text(accept),
            ),
          ],
        ),
      ) ??
      false;
  Future<bool> _allowExit() async {
    if (working || confirming) return false;
    if (!dirty &&
        !editingPassword &&
        ModalRoute.of(context)?.isCurrent == true) {
      return true;
    }
    confirming = true;
    try {
      return await confirmDiscardAccountChanges(context);
    } finally {
      confirming = false;
    }
  }

  String get url => values['url'] ?? '';
  String get user => values['user'] ?? '';
  String get client => values['client'] ?? '';
  String get secret => values['secret'] ?? '';
  bool get anonymous => type == 'smb' && values['anonymous'] == 'true';
  bool get credentialsChanged => [
    'url',
    'user',
    'anonymous',
    'client',
    'secret',
  ].any((k) => (values[k] ?? '') != (initial[k] ?? ''));
  bool get complete => oauth
      ? client.isNotEmpty && secret.isNotEmpty
      : url.isNotEmpty && (anonymous || user.isNotEmpty && secret.isNotEmpty);
  bool get connected => oauth ? drive!.configured : cloud!.account.configured;
  bool get authorizedDraft =>
      drive?.hasPendingAccount == true &&
      drive!.clientId == client &&
      drive!.clientSecret == secret;

  bool get _canCheck => complete || connected && !credentialsChanged;

  void _resetConnectionResult() {
    _connectionError = null;
    _connectionVerified = false;
    _retryAvailable = false;
  }

  void _configureConnection() {
    if (oauth && complete && _connectionError != null) {
      _check(reconnect: true);
      return;
    }
    setState(() => _retryAvailable = true);
    _credentialsFocus.requestFocus();
  }

  String _connectionErrorMessage(Object error) {
    final message = cloudErrorMessage(
      l,
      error,
      drive: oauth,
      yandex: type == 'yandex',
      smb: type == 'smb',
    );
    return message == null || message == l.cloudFailed
        ? l.backupConnectionCheckFailed
        : message;
  }

  Future<void> _run(
    Future<void> Function() task, {
    String? failureMessage,
  }) async {
    if (busy) return;
    setState(() => working = true);
    try {
      await task();
    } catch (e) {
      if (mounted) {
        showActionNotice(
          context,
          failureMessage ??
              cloudErrorMessage(
                l,
                e,
                drive: oauth,
                yandex: type == 'yandex',
                smb: type == 'smb',
              ) ??
              l.appError,
          error: true,
        );
      }
    } finally {
      if (mounted) setState(() => working = false);
    }
  }

  Future<void> _check({bool reconnect = false}) async {
    if (busy) return;
    setState(() {
      _resetConnectionResult();
      _checkingConnection = working = true;
    });
    try {
      if (oauth) {
        if (!reconnect &&
            connected &&
            drive!.clientId == client &&
            drive!.clientSecret == secret) {
          await drive!.authorization();
        } else {
          await drive!.connect(client, secret);
          // A QR code starts authorization. It is not a successful check yet.
          return;
        }
      } else if (credentialsChanged || !connected) {
        final service = cloud!;
        if (service is SmbBackupService) {
          await service.checkCredentials(
            url,
            user,
            secret,
            anonymous: anonymous,
          );
        } else {
          await service.checkCredentials(url, user, secret);
        }
      } else {
        await cloud!.checkAccount();
      }
      if (mounted) _connectionVerified = true;
    } catch (error) {
      if (mounted &&
          !(error is CloudBackupException && error.code == 'cancelled')) {
        _connectionError = error;
      }
    } finally {
      if (mounted) {
        setState(() {
          working = false;
          _checkingConnection = drive?.busy == true;
        });
      }
    }
  }

  Future<void> _save() async {
    final oldConnected = connected;
    final applied = oauth ? authorizedDraft : complete && credentialsChanged;
    if (applied) {
      if (oauth) {
        await drive!.savePendingAccount();
      } else {
        final service = cloud!;
        if (service is SmbBackupService) {
          await service.saveCredentials(
            url,
            user,
            secret,
            anonymous: anonymous,
          );
        } else {
          await service.saveCredentials(url, user, secret);
        }
      }
    } else if (credentialsChanged && oldConnected) {
      // Changed credentials must never keep using the previous session.
      if (oauth) {
        await drive!.disconnect();
      } else {
        await cloud!.disconnect();
      }
    }
    final partial = !(applied || oldConnected && !credentialsChanged);
    if (partial) {
      await channel.invokeMethod<void>('saveAccountDraft', {
        ...slot,
        'value': jsonEncode({
          if (oauth) 'client': client,
          if (!oauth) 'url': url,
          if (anonymous)
            'anonymous': 'true'
          else ...{
            if (!oauth) 'user': user,
            'secret': secret,
          },
        }),
      });
    } else {
      await channel.invokeMethod<void>('removeAccountDraft', slot);
    }
    if (newPassword != null) {
      await s.saveAccountPassword(widget.id, newPassword!);
    }
    await _refreshOwner();
    await s.accounts!.saveProfile(type, widget.id, values['name'] ?? '');
    if (mounted) Navigator.pop(context, AccountEditResult.saved);
  }

  Future<void> _refreshOwner() async {
    if (!oauth) return;
    final owner = type == 'yandex'
        ? s.accounts!.yandex(widget.id)
        : s.accounts!.drive(widget.id);
    await owner.refreshAccount();
  }

  Future<void> _delete() async {
    if (!await _confirm(
      l.backupDeleteAccount,
      l.cloudDisconnectConfirm,
      l.cancel,
      l.backupDeleteAccount,
    )) {
      return;
    }
    if (!widget.fresh) {
      if (oauth) {
        await drive!.disconnect();
        await _refreshOwner();
      } else {
        await cloud!.disconnect();
      }
      await s.forgetAccountPassword(widget.id);
      await channel.invokeMethod<void>('removeAccountDraft', slot);
      await s.accounts!.forget(type, widget.id);
    }
    if (mounted) Navigator.pop(context, AccountEditResult.deleted);
  }

  Future<void> _editPassword() async {
    if (newPassword?.isNotEmpty ?? protected) {
      final change = await showLauncherDialog<bool>(
        context: context,
        builder: (d) => LauncherAlertDialog(
          title: Text(l.backupPasswordTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FocusableSettingsTile(
                autofocus: true,
                title: Text(l.backupChangePassword),
                onPressed: () => Navigator.pop(d, true),
              ),
              FocusableSettingsTile(
                title: Text(l.backupRemovePassword),
                onPressed: () => Navigator.pop(d, false),
              ),
            ],
          ),
        ),
      );
      if (change == null || !mounted) return;
      if (!change) {
        if (await _confirm(
              l.backupRemovePassword,
              l.backupPasswordOptionalHelp,
              l.cancel,
              l.backupRemovePassword,
            ) &&
            mounted) {
          setState(() => newPassword = '');
        }
        return;
      }
    }
    if (!mounted) return;
    editingPassword = true;
    try {
      final result = await showLauncherDialog<String>(
        context: context,
        builder: (_) =>
            _PasswordDialog(existing: newPassword?.isNotEmpty ?? protected),
      );
      if (result != null && mounted) setState(() => newPassword = result);
    } finally {
      editingPassword = false;
    }
  }

  Widget field(
    String key,
    String label, {
    bool hidden = false,
    String? placeholder,
    String? helperText,
  }) => SettingsTextTile(
    title: label,
    guardChanges: true,
    value: values[key] ?? '',
    emptyLabel: placeholder,
    helperText: helperText,
    obscureText: hidden,
    focusNode: key == 'url' || key == 'client' ? _credentialsFocus : null,
    busy: busy,
    maxLength: key == 'url'
        ? 2048
        : hidden
        ? 4096
        : 256,
    onChanged: (v) => setState(() {
      final value = hidden ? v : v.trim();
      if (key != 'name' && values[key] != value) _resetConnectionResult();
      values[key] = value;
    }),
  );
  @override
  Widget build(BuildContext context) {
    final name = s.accounts!.number(type, widget.id);
    final configured = connected && !credentialsChanged && !authorizedDraft;
    final error = _connectionError;
    final configure = !_canCheck || error != null && !_retryAvailable;
    return PopScope<Object?>(
      canPop: !working && !dirty,
      onPopInvokedWithResult: (popped, _) async {
        if (!popped && await _allowExit() && context.mounted) {
          Navigator.pop(context);
        }
      },
      child: SettingsPageLayout(
        title: Text(widget.title),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (loading) const LinearProgressIndicator(),
              if (loadFailed) Text(l.cloudStorageError),
              SettingsSection(
                title: oauth
                    ? l.settingsGroupClient
                    : l.settingsGroupCredentials,
                children: [
                  field(
                    'name',
                    l.backupAccountName,
                    placeholder: '${l.backupAccount} $name',
                  ),
                  if (type == 'drive')
                    FocusableSettingsTile(
                      title: Text(l.backupDriveClientImport),
                      busy: busy,
                      onPressed: () => _run(() async {
                        final raw = await DocumentFiles.pickDriveClientText(
                          context: context,
                        );
                        if (raw == null || !mounted) return;
                        final parsed = DriveClientConfiguration.parse(raw);
                        setState(() {
                          _resetConnectionResult();
                          values['client'] = parsed.clientId;
                          values['secret'] = parsed.clientSecret;
                        });
                      }),
                    ),
                  if (oauth)
                    field('client', l.backupClientId)
                  else ...[
                    field(
                      'url',
                      type == 'smb' ? l.smbUrl : l.cloudUrl,
                      helperText: type == 'smb' ? l.smbUrlExample : null,
                    ),
                    if (type == 'smb')
                      FocusableSettingsTile(
                        leading: const Icon(Icons.file_open_outlined),
                        title: Text(l.smbAddressImport),
                        busy: busy,
                        onPressed: () => _run(() async {
                          final address = await DocumentFiles.pickSmbAddress(
                            context,
                          );
                          if (address != null && mounted) {
                            setState(() {
                              _resetConnectionResult();
                              values['url'] = address;
                            });
                          }
                        }, failureMessage: l.smbAddressImportError),
                      ),
                    if (type == 'smb')
                      RoundedSwitchListTile(
                        title: Text(l.smbAnonymousAccess),
                        value: anonymous,
                        busy: busy,
                        onChanged: (value) => setState(() {
                          _resetConnectionResult();
                          values['anonymous'] = value ? 'true' : '';
                        }),
                      ),
                    if (!anonymous) field('user', l.cloudUser),
                  ],
                  if (!anonymous)
                    field(
                      'secret',
                      oauth
                          ? l.backupClientSecret
                          : type == 'smb'
                          ? l.smbPassword
                          : l.cloudPassword,
                      hidden: true,
                    ),
                  FocusableSettingsTile(
                    leading: const Icon(Icons.lock_outline),
                    title: Text(l.backupPasswordTitle),
                    trailing: Text(
                      (newPassword?.isNotEmpty ?? protected)
                          ? l.backupPasswordSet
                          : l.backupPasswordUnset,
                    ),
                    busy: busy,
                    onPressed: _editPassword,
                  ),
                ],
              ),
              SettingsSection(
                title: l.networkConnection,
                children: [
                  if (!loading)
                    SettingsMessage(
                      text: _checkingConnection
                          ? l.backupCheckingConnection
                          : error != null
                          ? _connectionErrorMessage(error)
                          : configured
                          ? l.backupConfigured
                          : _connectionVerified
                          ? l.backupConnectionVerified
                          : l.backupNotConfigured,
                      kind: error == null
                          ? SettingsMessageKind.info
                          : SettingsMessageKind.error,
                      icon:
                          error == null &&
                              !_checkingConnection &&
                              (configured || _connectionVerified)
                          ? Icons.check_circle_outline
                          : null,
                    ),
                  if (drive?.code.isNotEmpty == true) ...[
                    SelectableText(drive!.code),
                    Text(drive!.verificationUrl),
                    QrImageView(
                      data: drive!.verificationUrl,
                      size: 140,
                      backgroundColor: Colors.white,
                    ),
                  ],
                  FocusableSettingsTile(
                    key: const ValueKey('backupConnectionAction'),
                    leading: Icon(
                      configure ? Icons.settings_outlined : Icons.link,
                    ),
                    title: Text(
                      configure ? l.backupConfigureConnection : l.cloudCheck,
                    ),
                    enabled: !loadFailed,
                    busy: busy,
                    onPressed: configure ? _configureConnection : _check,
                  ),
                  if (_checkingConnection) const LinearProgressIndicator(),
                ],
              ),
              SettingsSection(
                title: l.manage,
                children: [
                  FocusableSettingsTile(
                    leading: const Icon(Icons.save_outlined),
                    title: Text(l.save),
                    enabled: !loadFailed && dirty,
                    busy: busy,
                    onPressed: () => _run(() => s.editAccount(_save)),
                  ),
                  FocusableSettingsTile(
                    leading: const Icon(Icons.delete_outline),
                    title: Text(l.backupDeleteAccount),
                    busy: busy,
                    onPressed: () => _run(() => s.editAccount(_delete)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PasswordDialog extends StatefulWidget {
  final bool existing;
  const _PasswordDialog({required this.existing});
  @override
  State<_PasswordDialog> createState() => _PasswordDialogState();
}

class _PasswordDialogState extends State<_PasswordDialog>
    with WidgetsBindingObserver {
  final first = RemoteTextEditingController(),
      repeat = RemoteTextEditingController();
  final repeatFocus = FocusNode();
  bool mismatch = false, confirming = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused && mounted) {
      setState(() {
        first.clear();
        repeat.clear();
        mismatch = false;
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    first.dispose();
    repeat.dispose();
    repeatFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    void submit() {
      if (first.text.isEmpty) return;
      if (first.text != repeat.text) {
        setState(() => mismatch = true);
        repeatFocus.requestFocus();
        return;
      }
      Navigator.pop(context, first.text);
    }

    return PopScope<String>(
      canPop: first.text.isEmpty && repeat.text.isEmpty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop || confirming) return;
        confirming = true;
        try {
          if (await confirmDiscardAccountChanges(context) && context.mounted) {
            Navigator.pop(context);
          }
        } finally {
          confirming = false;
        }
      },
      child: LauncherAlertDialog(
        title: Text(
          widget.existing ? l.backupChangePassword : l.backupSetPassword,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RemoteTextInput(
              child: TextField(
                controller: first,
                autofocus: true,
                obscureText: true,
                enableSuggestions: false,
                autocorrect: false,
                maxLength: 1024,
                decoration: InputDecoration(labelText: l.backupPasswordTitle),
                onChanged: (v) => setState(() {
                  if (v.isEmpty) repeat.clear();
                  mismatch = false;
                }),
                onSubmitted: (_) => repeatFocus.requestFocus(),
              ),
            ),
            if (first.text.isNotEmpty)
              RemoteTextInput(
                child: TextField(
                  controller: repeat,
                  focusNode: repeatFocus,
                  obscureText: true,
                  enableSuggestions: false,
                  autocorrect: false,
                  maxLength: 1024,
                  decoration: InputDecoration(
                    labelText: l.backupPasswordRepeat,
                    errorText: mismatch ? l.backupPasswordMismatch : null,
                  ),
                  onChanged: (_) => setState(() => mismatch = false),
                  onSubmitted: (_) => submit(),
                ),
              ),
          ],
        ),
        actions: [
          LauncherDialogButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l.cancel),
          ),
          LauncherDialogButton(
            primary: true,
            onPressed: first.text.isNotEmpty && repeat.text.isNotEmpty
                ? submit
                : null,
            child: Text(l.save),
          ),
        ],
      ),
    );
  }
}
