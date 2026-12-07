import 'dart:async';
import 'dart:io';
import 'dart:convert';

import 'package:flauncher/cloud_account.dart';
import 'package:flauncher/backup_sync.dart';
import 'package:flauncher/backup_sync_groups.dart';
import 'package:flauncher/native_sync.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flauncher/database.dart';
import 'package:flauncher/providers/automatic_backup_service.dart';
import 'package:flauncher/providers/backup_automation_service.dart';
import 'package:flauncher/providers/backup_service.dart';
import 'package:flauncher/providers/backup_storage.dart';
import 'package:flauncher/providers/cloud_backup_service.dart';
import 'package:flauncher/providers/drive_backup_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:transparent_image/transparent_image.dart';

class _Account implements CloudAccountRepository {
  @override
  Future<CloudAccountInfo> info() async => const CloudAccountInfo(
    configured: true,
    url: 'https://example.test/',
    user: 'test',
  );
  @override
  Future<CloudAuthorization> authorization() async =>
      CloudAuthorization(Uri.parse('https://example.test/'), 'Basic dummy');
  @override
  Future<void> save(String url, String user, String password) async {}
  @override
  Future<void> disconnect() async {}
}

class _Drive extends DriveBackupService {
  @override
  Future<void> refreshAccount() async {}
}

class _Storage extends BackupStorage {
  final Map<String, List<int>> files;
  bool failUpload = false;
  bool failDelete = false;
  Future<void> Function()? beforeDownload;
  Future<void> Function()? beforeUpload;
  _Storage(this.files, super.webdav, super.drive) : super(google: false);
  @override
  Future<List<RemoteBackupFile>> list() async => [
    for (final name in files.keys)
      if (BackupStorage.validName.hasMatch(name)) RemoteBackupFile(name, name),
  ];
  @override
  Future<void> upload(File file, String name) async {
    if (failUpload) throw const CloudBackupException('network');
    await beforeUpload?.call();
    files[name] = await file.readAsBytes();
  }

  @override
  Future<File> download(RemoteBackupFile file, Directory target) async {
    await beforeDownload?.call();
    return File('${target.path}/${file.name}').writeAsBytes(files[file.id]!);
  }

  @override
  Future<void> delete(RemoteBackupFile file) async {
    if (failDelete) throw const CloudBackupException('network');
    files.remove(file.id);
  }

  @override
  Future<List<RemoteBackupFile>> temporaryFiles() async => [
    for (final name in files.keys)
      if (BackupStorage.temporaryName(name)) RemoteBackupFile(name, name),
  ];
  @override
  Future<void> deleteTemporary(RemoteBackupFile file) => delete(file);
}

Future<String> _legacyHead(_TV tv, Map<String, List<int>> files) async {
  await tv.automation.configure(shared: false);
  expect(await tv.automation.run(manual: true), true);
  final prefix = 'cute-sync-${tv.automation.device}-';
  final own = files.keys.singleWhere((name) => name.startsWith(prefix));
  final shared = own.replaceFirst(prefix, 'cute-sync-shared-');
  files[shared] = files.remove(own)!;
  await tv.automation.configure(shared: true);
  return shared;
}

class _Native extends NativeSync {
  Map<String, String> values = {};
  Map<String, String>? undo;
  bool invalid = false;
  bool failCommit = false;
  bool failBegin = false;
  String contextId = 'account-one';
  @override
  Future<Map<String, String>> capture() async => Map.of(values);
  @override
  Future<String?> identity(String account, {String profile = 'default'}) async => contextId;
  @override
  Future<void> validate(Map<String, String> next) async {
    if (invalid) throw StateError('Invalid encrypted data');
  }

  @override
  Future<void> begin(Map<String, String> next) async {
    await validate(next);
    undo = Map.of(values);
    values = Map.of(next);
    if (failBegin) throw StateError('Native apply interrupted');
  }

  @override
  Future<void> rollback() async {
    if (undo != null) values = undo!;
    undo = null;
  }

  @override
  Future<void> commit() async {
    if (failCommit && undo != null) {
      failCommit = false;
      throw StateError('Journal unavailable');
    }
    undo = null;
  }
}

class _ObservedBackup extends BackupService {
  Future<void> Function()? undoWritten;
  _ObservedBackup(super.database, super.preferences);

  @override
  Future<void> writeBackupTo(File file, {
    SettingsService? settingsService,
    bool validateStructure = false,
  }) async {
    await super.writeBackupTo(file,
      settingsService: settingsService, validateStructure: validateStructure);
    if (file.path.endsWith('sync-rollback.json.partial')) {
      await undoWritten?.call();
    }
  }
}

class _TV {
  late SharedPreferences prefs;
  late FLauncherDatabase db;
  late SettingsService settings;
  late _ObservedBackup backup;
  late AutomaticBackupService local;
  late CloudBackupService webdav;
  late _Drive drive;
  late _Storage storage;
  late BackupAutomationService automation;
  late Directory root;
  DateTime clock = DateTime(2026, 10, 9, 12);
  int applies = 0;
  bool failApply = false;
  bool failAfterApply = false;
  final native = _Native();
  Future<void> start(
    Directory parent,
    Map<String, List<int>> files, {
    bool legacy = false,
    bool independent = false,
    Map? identity,
  }) async {
    root = await parent.createTemp('tv-');
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    db = FLauncherDatabase.inMemory();
    await db.insertCategory(CategoriesCompanion.insert(name: 'Apps', order: 0));
    settings = SettingsService(prefs);
    backup = _ObservedBackup(db, prefs);
    local = AutomaticBackupService(
      backup,
      settings,
      prefs,
      directory: () async => root,
      now: () => clock,
    );
    await local.initialized;
    if (legacy) await local.createNow();
    webdav = CloudBackupService(accounts: _Account());
    drive = _Drive();
    storage = _Storage(files, webdav.accounts, drive);
    automation = BackupAutomationService(
      prefs,
      backup,
      settings,
      local,
      webdav,
      drive,
      fixedMode: independent ? BackupMode.backup : null,
      createSynchronization: independent,
      sources: [settings],
      nativeSync: native,
      identityLoader: () async => identity,
      directory: () async => root,
      now: () => clock,
      storageFactory: (_) => storage,
      apply: (file) async {
        if (failApply) {
          failApply = false;
          throw StateError('Import failed');
        }
        await backup.replaceBackup(file, settings);
        if (failAfterApply) {
          failAfterApply = false;
          throw StateError('Apply interrupted after data was changed');
        }
        applies++;
      },
    );
    await automation.initialized;
    if(independent) await automation.synchronization!.initialized;
    await automation.configure(
      destination: BackupDestination.webdav,
      mode: independent ? BackupMode.backup : BackupMode.synchronization,
      shared: true,
    );
  }

  Future<void> close() async {
    automation.dispose();
    local.dispose();
    webdav.dispose();
    drive.dispose();
    settings.dispose();
    await db.close();
  }

  Future<void> restartAutomation() async {
    final fixedMode = automation.fixedMode;
    automation.dispose();
    automation = BackupAutomationService(
      prefs, backup, settings, local, webdav, drive,
      fixedMode: fixedMode,
      sources: [settings],
      nativeSync: native,
      identityLoader: () async => null,
      directory: () async => root,
      now: () => clock,
      storageFactory: (_) => storage,
      apply: (file) => backup.replaceBackup(file, settings),
    );
    await automation.initialized;
  }
}

void main() {
  // Integration cases below use two independent preference stores and one server.
  test('backup ownership uses exact device ID, not model or short ID', () {
    final own = 'a' * 32;
    final other = '${'a' * 31}b';
    RemoteBackupFile file(String id, {bool legacy = false}) => RemoteBackupFile(
      'cute-backup-shared-$id-100-${'b' * 16}${legacy ? '' : '-TCL_TV'}.json',
      'file',
    );
    expect(BackupAutomationService.copyBelongsToDevice(file(own), own), true);
    expect(
      BackupAutomationService.copyBelongsToDevice(file(other), own),
      false,
    );
    expect(
      BackupAutomationService.copyBelongsToDevice(file(own, legacy: true), own),
      true,
    );
    expect(
      BackupAutomationService.copyBelongsToDevice(
        file(other, legacy: true),
        own,
      ),
      isNull,
    );
    expect(
      BackupAutomationService.copyBelongsToDevice(
        const RemoteBackupFile('invalid', 'file'),
        own,
      ),
      isNull,
    );
  });
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory root;
  late Map<String, List<int>> files;
  late _TV a, b;
  setUp(() async {
    root = await Directory.systemTemp.createTemp('cute-backup-integration-');
    files = {};
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (_) async => root.path,
        );
    a = _TV();
    b = _TV();
    await a.start(root, files);
    await b.start(root, files);
  });
  tearDown(() async {
    await a.close();
    await b.close();
    await root.delete(recursive: true);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          null,
        );
  });

  test('independent schedules, histories and cancel preserve each feature', () async {
    final tv=_TV();await tv.start(root,files,independent:true);
    try {
      final backup=tv.automation,sync=backup.synchronization!;
      await backup.configure(shared:false,enabled:true);
      await sync.configure(destination:BackupDestination.webdav,shared:true);
      expect(backup.mode,BackupMode.backup);expect(sync.mode,BackupMode.synchronization);
      expect(backup.enabled,true);expect(sync.enabled,false);
      final snapshot=await sync.beginSetup();
      await sync.configure(destination:BackupDestination.googleDrive,syncMinutes:60);
      await sync.setSyncGroupEnabled(BackupSyncGroup.topPanel,false);
      expect(backup.destination,BackupDestination.webdav);
      expect(await sync.checkDue(),false);
      await sync.endSetup(snapshot,keep:false);
      expect(sync.destination,BackupDestination.webdav);expect(sync.syncMinutes,15);
      expect(sync.syncGroupEnabled(BackupSyncGroup.topPanel),true);
      backup.busy = true;
      expect(sync.busy, isTrue);
      expect(await sync.run(manual: true), isFalse);
      backup.busy = false;
      expect(sync.busy, isFalse);
      expect(await backup.run(manual:true),true);
      expect(await sync.resumeSynchronization((_,_)async=>BackupSyncResumeChoice.local),true);
      expect(backup.enabled,true);expect(sync.enabled,true);
      expect(files.keys.any((n)=>n.startsWith('cute-backup-${backup.device}-')),true);
      expect(files.keys.any((n)=>n.startsWith('cute-sync-shared-')),true);
      expect(await File('${tv.root.path}/backup_sync_state_backup.json').exists(),true);
      expect(await File('${tv.root.path}/backup_sync_state_synchronization.json').exists(),true);
      expect(backup.accounts, same(sync.accounts));
      final id=await backup.accounts!.create(false);
      // A profile id changes independently of authentication fixtures.
      await sync.preferences.setString('backup_transport_account_webdav',id);
      expect(backup.accountId(BackupDestination.webdav),'default');
      expect(sync.accountId(BackupDestination.webdav),id);
    }finally{await tv.close();}
  });

  test('complete top panel applies through real backup importer with tiles disabled', () async {
    final appearance = {
      'panelTextSize': 22,
      'panelFont': 'system',
      'panelCombinedInformation': true,
      'panelButtonsOrder': ['network', 'settings'],
      'panelInformationPlacements': {'weather': 'panel'},
      'panelTextColor': '#FFFFFFFF',
    };
    await a.prefs.setString('tile_appearance', jsonEncode(appearance));
    await a.automation.setSyncGroupEnabled(BackupSyncGroup.tiles, false);
    await b.automation.setSyncGroupEnabled(BackupSyncGroup.tiles, false);
    expect(await a.automation.run(manual: true), true);
    expect(await b.automation.run(manual: true), true);
    final restored = jsonDecode(b.prefs.getString('tile_appearance')!) as Map;
    expect(restored['panelTextSize'], 22);
    expect(restored['panelCombinedInformation'], true);
    expect(restored['panelButtonsOrder'], appearance['panelButtonsOrder']);
    expect(
      restored['panelInformationPlacements'],
      appearance['panelInformationPlacements'],
    );
  });
  test('native settings and encrypted records converge, including credential deletion', () async {
    a.native.values = {
      'native_config_vpn_widget': '{"showName":true}',
      'native_secret_weather_yandex': 'encrypted-test-A',
    };
    expect(await a.automation.run(manual: true), true);
    expect(await b.automation.run(manual: true), true);
    expect(b.native.values, a.native.values);
    b.clock = b.clock.add(const Duration(hours: 1));
    b.native.values['native_secret_weather_yandex'] = 'encrypted-null';
    expect(await b.automation.run(manual: true), true);
    expect(await a.automation.run(manual: true), true);
    expect(a.native.values['native_secret_weather_yandex'], 'encrypted-null');
    expect(a.prefs.containsKey('native_secret_weather_yandex'), false);
  });
  test('invalid secret aborts before publication; failed Flutter import rolls native values back', () async {
    a.native.values = {'native_secret_weather_yandex': 'encrypted-test-A'};
    expect(await a.automation.run(manual: true), true);
    final count = files.length;
    b.native.invalid = true;
    expect(await b.automation.run(manual: true), false);
    expect(files.length, count);
    expect(b.native.values, isEmpty);
    b.native.invalid = false;
    b.failApply = true;
    expect(await b.automation.run(manual: true), false);
    expect(b.native.values, isEmpty);
    expect(await File('${b.root.path}/sync-rollback.json').exists(), false);
    expect(await b.automation.run(manual: true), true);
    expect(b.native.values, a.native.values);
  });
  test('cancel before apply preserves the edit on the next operation', () async {
    a.native.values = {'native_config_vpn_widget': '{"showName":true}'};
    expect(await a.automation.run(manual: true), true);
    b.backup.undoWritten = () => b.settings.setAppLanguage('fr');
    expect(await b.automation.run(manual: true), false);
    expect(b.prefs.getString('app_language'), 'fr');
    expect(b.applies, 0);
    expect(b.native.values, isEmpty);
    b.backup.undoWritten = null;
    expect(await b.automation.run(manual: true, exportOnly: true), true);
    expect(b.prefs.getString('app_language'), 'fr');
  });
  test('background cancellation before apply never restores stale settings', () async {
    a.native.values = {'native_config_vpn_widget': '{"showName":true}'};
    expect(await a.automation.run(manual: true), true);
    b.backup.undoWritten = () async {
      b.automation.didChangeAppLifecycleState(AppLifecycleState.paused);
      await b.settings.setAppLanguage('fr');
    };
    expect(await b.automation.run(manual: true), false);
    b.backup.undoWritten = null;
    b.automation.didChangeAppLifecycleState(AppLifecycleState.resumed);
    expect(await b.automation.run(manual: true, exportOnly: true), true);
    expect(b.prefs.getString('app_language'), 'fr');
    expect(b.applies, 0);
  });
  test('failure after Flutter apply restores both stores and removes the journal', () async {
    await a.settings.setAppLanguage('de');
    a.native.values = {'native_config_vpn_widget': '{"showName":true}'};
    expect(await a.automation.run(manual: true), true);
    b.failAfterApply = true;
    expect(await b.automation.run(manual: true), false);
    expect(b.prefs.getString('app_language'), '');
    expect(b.native.values, isEmpty);
    expect(await File('${b.root.path}/sync-rollback.json').exists(), false);
    expect(await b.automation.run(manual: true), true);
    expect(b.prefs.getString('app_language'), 'de');
    expect(b.native.values, a.native.values);
  });
  test('native begin failure rolls native values back without Flutter import', () async {
    a.native.values = {'native_config_vpn_widget': '{"showName":true}'};
    expect(await a.automation.run(manual: true), true);
    b.native.failBegin = true;
    expect(await b.automation.run(manual: true), false);
    expect(b.native.values, isEmpty);
    expect(b.applies, 0);
    expect(await File('${b.root.path}/sync-rollback.json').exists(), false);
  });
  test('restart discards an unactivated partial journal without reverting edits', () async {
    final pending = File('${b.root.path}/sync-rollback.json.partial');
    await b.backup.writeBackupTo(pending, settingsService: b.settings);
    await b.settings.setAppLanguage('fr');
    await b.restartAutomation();
    expect(b.automation.failed, false);
    expect(b.prefs.getString('app_language'), 'fr');
    expect(await pending.exists(), false);
    expect(await b.automation.run(manual: true, exportOnly: true), true);
    expect(b.prefs.getString('app_language'), 'fr');
  });
  test(
    'cleanup failure does not turn a successful exchange into failure',
    () async {
      expect(await a.automation.run(manual: true), true);
      a.storage.failDelete = true;
      await a.settings.setAppLanguage('de');
      expect(await a.automation.run(manual: true), true);
      expect(a.automation.failed, false);
      expect(a.automation.cleanupFailed, true);
      a.storage.failDelete = false;
      await a.automation.cleanSynchronizationFiles();
      expect(files.length, 1);
      expect(a.automation.cleanupFailed, false);
    },
  );
  test(
    'a failed journal cleanup is recovered before the next exchange',
    () async {
      a.native.values = {'native_config_recent_apps': '{"mode":"system"}'};
      a.clock = a.clock.add(const Duration(hours: 1));
      expect(await a.automation.run(manual: true), true);
      b.native.failCommit = true;
      expect(await b.automation.run(manual: true), false);
      expect(
        await File('${b.root.path}/sync-rollback.json.committed').exists(),
        true,
      );
      expect(await b.automation.run(manual: true), true);
      expect(
        await File('${b.root.path}/sync-rollback.json.committed').exists(),
        false,
      );
      expect(b.native.undo, isNull);
      expect(b.native.values, a.native.values);
    },
  );

  test('changing storage identity starts a separate sync history', () async {
    expect(await a.automation.run(manual: true), true);
    final first = jsonDecode(
      await File('${a.root.path}/backup_sync_state.json').readAsString(),
    ) as Map;
    files.clear();
    a.native.contextId = 'account-two';
    expect(await a.automation.run(manual: true, exportOnly: true), true);
    final afterExport = jsonDecode(
      await File('${a.root.path}/backup_sync_state.json').readAsString(),
    ) as Map;
    expect(afterExport['context'], first['context']);
    expect(await a.automation.run(manual: true), true);
    final second = jsonDecode(
      await File('${a.root.path}/backup_sync_state.json').readAsString(),
    ) as Map;
    expect(first['context'], isNot(second['context']));
  });
  test('migration leaves existing files intact when a legacy snapshot is unreadable', () async {
    expect(await a.automation.run(manual: true), true);
    final name = await _legacyHead(b, files);
    files[name] = utf8.encode('invalid data');
    final originals = Map.of(files);
    expect(await a.automation.run(manual: true), false);
    expect(files, originals);
  });
  test('manual cleanup removes stale group partials and keeps recent and foreign files', () async {
    expect(await a.automation.run(manual: true), true);
    expect(await b.automation.run(manual: true), true);
    final own = files.keys.single;
    final foreign = own.replaceFirst('0' * 32, b.automation.device);
    String partial(String name, int stamp) {
      final parts = name.split('-');
      parts[4] = '$stamp';
      return '${parts.join('-')}.partial';
    }

    final oldStamp = a.clock
        .subtract(const Duration(days: 2))
        .millisecondsSinceEpoch;
    final old = partial(own, oldStamp),
        recent = '$own.partial',
        other = partial(foreign, oldStamp);
    for (final name in [old, recent, other]) {
      files[name] = [1];
    }
    await a.automation.cleanSynchronizationFiles();
    expect(files.containsKey(old), false);
    expect(files.containsKey(recent), true);
    expect(files.containsKey(other), true);
  });
  test(
    'old membership metadata is discarded and does not block shared sync',
    () async {
      expect(await a.automation.run(manual: true), true);
      final old = files.keys.single;
      final data = jsonDecode(utf8.decode(files[old]!)) as Map;
      final obsolete = 'sync_member_${b.automation.device}';
      data['participants'] = {
        a.automation.device: {
          'label': 'TCL',
          'stamp': a.clock.millisecondsSinceEpoch,
        },
      };
      data['backup']['settings'][obsolete] = true;
      data['revisions']['setting:$obsolete'] = {
        'device': a.automation.device,
        'time': a.clock.millisecondsSinceEpoch,
        'hash': backupFingerprint(true),
      };
      files[old] = utf8.encode(jsonEncode(data));
      await b.prefs.setBool(obsolete, true);
      await b.settings.setAppLanguage('de');
      expect(await b.automation.run(manual: true), true);
      final current = jsonDecode(utf8.decode(files.values.single)) as Map;
      expect(current.containsKey('participants'), false);
      expect(current['backup']['settings'].containsKey(obsolete), false);
      expect(current['revisions'].containsKey('setting:$obsolete'), false);
      expect(await a.automation.run(manual: true), true);
      expect(a.settings.appLanguage, 'de');
    },
  );
  test(
    'a TV can delete the exact shared file and keeps backup files intact',
    () async {
      expect(await a.automation.run(manual: true), true);
      final old = (await a.automation.synchronizationFiles()).single;
      expect(await a.automation.run(manual: true), true);
      expect(await a.automation.run(manual: true, exportOnly: true), true);
      final backup = (await a.automation.availableCopies()).single;
      final selected = (await b.automation.synchronizationFiles()).single;

      await expectLater(
        b.automation.deleteSynchronizationFile(old),
        throwsStateError,
      );
      await expectLater(
        b.automation.deleteSynchronizationFile(backup),
        throwsStateError,
      );
      expect(files.keys, unorderedEquals([selected.name, backup.name]));
      await b.automation.deleteSynchronizationFile(selected);
      expect(files.keys, [backup.name]);
    },
  );
  for (final choice in BackupSyncResumeChoice.values) {
    test('resume applies $choice once and other TVs converge', () async {
      await a.settings.setAppLanguage('en');
      expect(await a.automation.run(manual: true), true);
      expect(await b.automation.run(manual: true), true);
      a.clock = a.clock.add(const Duration(hours: 1));
      b.clock = b.clock.add(const Duration(hours: 2));
      await a.settings.setAppLanguage('ru');
      await a.settings.setShowCategoryTitles(false);
      await b.settings.setAppLanguage('de');
      await b.settings.setMemorySaverEnabled(true);
      expect(await b.automation.run(manual: true), true);

      expect(
        await a.automation.resumeSynchronization((previous, remote) async {
          expect(previous, isNotNull);
          expect(remote.isAfter(previous!), true);
          expect(a.automation.enabled, false);
          return choice;
        }),
        true,
      );
      expect(a.automation.enabled, true);
      expect(a.local.entries, isNotEmpty);

      final remoteLanguage =
          choice == BackupSyncResumeChoice.remote ||
          choice == BackupSyncResumeChoice.mergeRemote;
      for (final tv in [a, b]) {
        if (tv == b) expect(await b.automation.run(manual: true), true);
        expect(tv.settings.appLanguage, remoteLanguage ? 'de' : 'ru');
        expect(
          tv.settings.showCategoryTitles,
          choice == BackupSyncResumeChoice.remote,
        );
        expect(
          tv.settings.memorySaverEnabled,
          choice != BackupSyncResumeChoice.local,
        );
      }
    });
  }

  test('resume cancellation and unreadable storage leave sync off', () async {
    await b.settings.setAppLanguage('de');
    expect(await b.automation.run(manual: true), true);
    await a.settings.setAppLanguage('ru');
    final before = Map.of(files);
    var offered = 0;
    expect(
      await a.automation.resumeSynchronization((previous, remote) async {
        offered++;
        expect(previous, isNull);
        return null;
      }),
      false,
    );
    expect(offered, 1);
    expect(a.automation.failed, false);
    expect(a.automation.enabled, false);
    expect(a.local.entries, isEmpty);
    expect(a.settings.appLanguage, 'ru');
    expect(files, before);

    a.storage.beforeDownload = () async => throw StateError('offline');
    expect(
      await a.automation.resumeSynchronization((_, _) async {
        fail('Unavailable storage must not be treated as an empty folder');
      }),
      false,
    );
    expect(a.automation.enabled, false);
    expect(a.automation.failed, true);
    expect(files, before);
  });

  test('switching from active backup to sync waits for a choice', () async {
    await b.settings.setAppLanguage('de');
    expect(await b.automation.run(manual: true), true);
    await a.settings.setAppLanguage('ru');
    await a.automation.configure(mode: BackupMode.backup, enabled: true);
    expect(a.automation.enabled, true);
    final before = Map.of(files);

    await a.automation.configure(mode: BackupMode.synchronization);
    expect(a.automation.enabled, false);
    expect(await a.automation.checkDue(), false);
    expect(files, before);

    expect(
      await a.automation.resumeSynchronization((previous, remote) async {
        expect(previous, isNull);
        expect(a.settings.appLanguage, 'ru');
        expect(files, before);
        return BackupSyncResumeChoice.remote;
      }, enable: false),
      true,
    );
    expect(a.settings.appLanguage, 'de');
    expect(a.automation.enabled, false);
    expect(await a.automation.checkDue(), false);
  });

  test(
    'resume with empty storage and identical copies skips the prompt',
    () async {
      await a.settings.setAppLanguage('ru');
      Future<BackupSyncResumeChoice?> unexpected(
        DateTime? _,
        DateTime _,
      ) async => fail('No decision is required');
      expect(await a.automation.resumeSynchronization(unexpected), true);
      expect(files, hasLength(1));
      await a.automation.configure(enabled: false);
      expect(await a.automation.resumeSynchronization(unexpected), true);
      expect(a.automation.enabled, true);
      expect(a.applies, 0);
    },
  );

  test(
    'resume rejects a choice if another TV syncs while the dialog is open',
    () async {
      await b.settings.setAppLanguage('de');
      expect(await b.automation.run(manual: true), true);
      await a.settings.setAppLanguage('ru');
      expect(
        await a.automation.resumeSynchronization((_, _) async {
          await b.settings.setAppLanguage('en');
          expect(await b.automation.run(manual: true), true);
          return BackupSyncResumeChoice.remote;
        }),
        false,
      );
      expect(a.automation.enabled, false);
      expect(a.automation.failed, true);
      expect(a.settings.appLanguage, 'ru');
      expect(files, hasLength(1));
    },
  );

  test('resume does not apply downloaded settings when upload fails', () async {
    await b.settings.setAppLanguage('de');
    expect(await b.automation.run(manual: true), true);
    await a.settings.setAppLanguage('ru');
    a.storage.failUpload = true;
    expect(
      await a.automation.resumeSynchronization(
        (_, _) async => BackupSyncResumeChoice.remote,
      ),
      false,
    );
    expect(a.automation.enabled, false);
    expect(a.settings.appLanguage, 'ru');
    expect(a.applies, 0);
    expect(files, hasLength(1));
  });
  test('manual backup in sync mode is full, separate and cannot restore/delete sync heads', () async {
    await a.settings.setAppLanguage('ru');
    expect(await a.automation.run(manual: true), true);
    final stateBefore = await File('${a.root.path}/backup_sync_state.json')
        .readAsString();
    final lastSuccess = a.automation.lastSuccess;
    final checkedBefore = a.prefs.getInt(
      'backup_transport_checked_webdav_synchronization',
    );
    await b.settings.setAppLanguage('en');
    expect(await b.automation.run(manual: true), true);
    final syncName = files.keys.single;
    await a.automation.setSyncGroupEnabled(BackupSyncGroup.language, false);
    a.clock = a.clock.add(const Duration(hours: 1));
    expect(await a.automation.run(manual: true, exportOnly: true), true);
    expect(a.settings.appLanguage, 'ru');
    expect(a.automation.lastSuccess, lastSuccess);
    expect(
      a.prefs.getInt('backup_transport_checked_webdav_synchronization'),
      checkedBefore,
    );
    expect(
      await File('${a.root.path}/backup_sync_state.json').readAsString(),
      stateBefore,
    );
    final copies = await a.automation.availableCopies();
    expect(copies, hasLength(1));
    expect(copies.single.name.startsWith('cute-backup-'), true);
    final json = jsonDecode(utf8.decode(files[copies.single.name]!)) as Map;
    expect(json.containsKey('syncVersion'), false);
    expect(json['settings']['app_language'], 'ru');
    await expectLater(
      a.automation.importLatest(
        selected: RemoteBackupFile(syncName, syncName),
        backupOnly: true,
      ),
      throwsStateError,
    );
    await expectLater(
      a.automation.deleteCopy(RemoteBackupFile(syncName, syncName)),
      throwsStateError,
    );
    await a.settings.setAppLanguage('de');
    await a.automation.importLatest(selected: copies.single, backupOnly: true);
    expect(a.settings.appLanguage, 'ru');
    await a.automation.deleteCopy(copies.single);
    expect(await a.automation.availableCopies(), isEmpty);
    expect(files.containsKey(syncName), true);
  });

  test(
    'device identity survives fresh preferences and names include TV model',
    () async {
      final id = 'c' * 32;
      final first = _TV(), reinstalled = _TV();
      final started = <_TV>[];
      try {
        for (final tv in [first, reinstalled]) {
          await tv.start(
            root,
            files,
            identity: {'id': id, 'label': 'TCL_Smart_TV_Pro'},
          );
          started.add(tv);
          expect(tv.automation.device, id);
          expect(await tv.automation.run(manual: true, exportOnly: true), true);
          final copy = (await tv.automation.availableCopies()).first;
          expect(copy.name, contains('-TCL_Smart_TV_Pro.json'));
          expect(BackupStorage.validName.hasMatch(copy.name), true);
          expect(
            BackupAutomationService.copyDeviceLabel(copy),
            'TCL Smart TV Pro · cccccc',
          );
        }
        expect(first.automation.device, reinstalled.automation.device);
      } finally {
        for (final tv in started) {
          await tv.close();
        }
      }
    },
  );
  test(
    'old local points remain intact and appear in managed local storage',
    () async {
      final tv = _TV();
      await tv.start(root, {}, legacy: true);
      try {
        final original = tv.local.entries.single;
        await tv.automation.configure(
          destination: BackupDestination.local,
          mode: BackupMode.backup,
        );
        final copies = await tv.automation.availableCopies();
        expect(copies, hasLength(1));
        expect(await original.file.exists(), true);
        expect(
          BackupAutomationService.createdAt(copies.single),
          original.createdAt,
        );
        expect(tv.automation.lastSuccess, tv.local.lastSuccess);
        expect(tv.local.enabled, false);
      } finally {
        await tv.close();
      }
    },
  );
  for (final mode in BackupMode.values) {
    test(
      'missed $mode catches up after sleep and retries failed transmission',
      () async {
        await a.automation.configure(mode: mode, enabled: true);
        expect(await a.automation.checkDue(), true);
        final success = a.automation.lastSuccess;
        a.automation.didChangeAppLifecycleState(AppLifecycleState.paused);
        a.clock = a.clock.add(const Duration(days: 3));
        await a.settings.setAppLanguage('ru');
        expect(await a.automation.checkDue(), false);
        expect(a.automation.lastSuccess, success);
        a.storage.failUpload = true;
        final failure = Completer<void>();
        void failed() {
          if (!a.automation.busy &&
              a.automation.failed &&
              !failure.isCompleted) {
            failure.complete();
          }
        }

        a.automation.addListener(failed);
        a.automation.didChangeAppLifecycleState(AppLifecycleState.resumed);
        await failure.future.timeout(const Duration(seconds: 10));
        a.automation.removeListener(failed);
        expect(a.automation.lastSuccess, success);
        a.storage.failUpload = false;
        a.automation.didChangeAppLifecycleState(AppLifecycleState.paused);
        final completed = Completer<void>();
        void saved() {
          if (!a.automation.busy &&
              a.automation.lastSuccess == a.clock &&
              !completed.isCompleted) {
            completed.complete();
          }
        }

        a.automation.addListener(saved);
        a.automation.didChangeAppLifecycleState(AppLifecycleState.resumed);
        await completed.future.timeout(const Duration(seconds: 10));
        a.automation.removeListener(saved);
        final count = files.length;
        expect(await a.automation.checkDue(), false);
        expect(files.length, count);
        await a.automation.configure(enabled: false);
      },
    );
  }
  test(
    'selected local tree synchronizes two TVs and exposes one current copy',
    () async {
      const native = MethodChannel('me.efesser.flauncher/method');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(native, (call) async {
        if (call.method != 'backupFolderOperation') return null;
        final args = call.arguments as Map;
        final name = args['name'] as String?;
        switch (args['operation']) {
          case 'list':
            return [
              for (final name in files.keys) {'name': name, 'id': name},
            ];
          case 'upload':
            files[name!] = await File(args['path'] as String).readAsBytes();
            return true;
          case 'download':
            await File(args['path'] as String).writeAsBytes(files[name!]!);
            return true;
          case 'delete':
            files.remove(name);
            return true;
        }
        return null;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(native, null));
      for (final tv in [a, b]) {
        await tv.automation.setLocalFolder('content://test/tree/backups');
        await tv.automation.configure(
          destination: BackupDestination.local,
          shared: true,
        );
      }
      await a.settings.setAppLanguage('en');
      expect(await a.automation.run(manual: true), true);
      expect(await b.automation.run(manual: true), true);
      expect(b.settings.appLanguage, 'en');
      final copies = await b.automation.availableCopies();
      expect(copies, isEmpty); // Sync heads are never ordinary restore points.
      expect(files.length, 1);
      final sync = files.keys.first;
      await expectLater(
        b.automation.deleteCopy(RemoteBackupFile(sync, sync)),
        throwsStateError,
      );
      expect(files.length, 1);
    },
  );
  test(
    'local backups can be restored and deleted without touching cloud storage',
    () async {
      await a.automation.configure(
        destination: BackupDestination.local,
        mode: BackupMode.backup,
      );
      await a.settings.setAppLanguage('en');
      expect(await a.automation.run(manual: true), true);
      final copies = await a.automation.availableCopies();
      expect(copies, hasLength(1));
      expect(files, isEmpty);
      await a.settings.setAppLanguage('ru');
      await a.automation.importLatest(selected: copies.single);
      expect(a.settings.appLanguage, 'en');
      await a.automation.deleteCopy(copies.single);
      expect(await a.automation.availableCopies(), isEmpty);
    },
  );
  test('two TVs download, merge by modification time and converge without questions', () async {
    a.clock = DateTime(2026, 10, 9, 12);
    await a.settings.setAppLanguage('en');
    expect(await a.automation.run(manual: true), true);
    b.clock = DateTime(2026, 10, 9, 13);
    await b.settings.setAppLanguage('ru');
    await b.settings.setShowCategoryTitles(false);
    expect(await b.automation.run(manual: true), true);
    a.clock = DateTime(2026, 10, 9, 14);
    expect(await a.automation.run(manual: true), true);
    expect(a.settings.appLanguage, 'ru');
    expect(a.settings.showCategoryTitles, false);
    expect(await b.automation.run(manual: true), true);
    expect(b.settings.appLanguage, 'ru');
    expect(b.settings.showCategoryTitles, false);
    expect(a.local.entries, isNotEmpty);
    expect(a.applies, 1);
    expect(await a.automation.synchronizationFiles(), hasLength(1));
  });
  test('legacy shared snapshots survive a failed migration, then merge into one file', () async {
    await a.settings.setAppLanguage('en');
    final first = await _legacyHead(a, files);
    await b.settings.setShowCategoryTitles(false);
    final second = await _legacyHead(b, files);
    expect(await a.automation.run(manual: true, exportOnly: true), true);
    final backup = (await a.automation.availableCopies()).single;

    a.storage.failUpload = true;
    expect(await a.automation.run(manual: true), false);
    expect(files.keys, unorderedEquals([first, second, backup.name]));

    a.storage.failUpload = false;
    expect(await a.automation.run(manual: true), true);
    final group = (await a.automation.synchronizationFiles()).single;
    expect(BackupAutomationService.isSharedSyncFile(group), true);
    expect(files.keys, unorderedEquals([group.name, backup.name]));
    expect(await b.automation.run(manual: true), true);
    expect(b.settings.appLanguage, 'en');
    expect(a.settings.showCategoryTitles, false);
  });

  test(
    'parallel shared writes preserve both updates and converge to one file',
    () async {
      expect(await a.automation.run(manual: true), true);
      expect(await b.automation.run(manual: true), true);
      await a.settings.setAppLanguage('en');
      await b.settings.setShowCategoryTitles(false);
      final ready = Completer<void>();
      var pending = 0;
      Future<void> overlap() async {
        if (++pending == 2) ready.complete();
        await ready.future.timeout(const Duration(seconds: 5));
      }

      a.storage.beforeUpload = b.storage.beforeUpload = overlap;
      expect(
        await Future.wait([
          a.automation.run(manual: true),
          b.automation.run(manual: true),
        ]),
        [true, true],
      );
      a.storage.beforeUpload = b.storage.beforeUpload = null;

      expect(await a.automation.run(manual: true), true);
      final shared = (await a.automation.synchronizationFiles()).single;
      final data = jsonDecode(utf8.decode(files[shared.name]!)) as Map;
      expect(data['backup']['settings']['app_language'], 'en');
      expect(data['backup']['settings']['show_category_titles'], false);
      expect(a.settings.showCategoryTitles, false);
    },
  );
  test('later synchronization does not change timestamps of already applied server values', () async {
    await a.settings.setAppLanguage('en');
    expect(await a.automation.run(manual: true), true);
    expect(await b.automation.run(manual: true), true);
    b.clock = DateTime(2026, 10, 9, 16);
    await b.settings.setShowCategoryTitles(false);
    expect(await b.automation.run(manual: true), true);
    a.clock = DateTime(2026, 10, 9, 15);
    await a.settings.setAppLanguage('ru');
    expect(await a.automation.run(manual: true), true);
    expect(a.settings.appLanguage, 'ru');
    expect(a.settings.showCategoryTitles, false);
  });
  test(
    'failed upload preserves server copies and last successful status',
    () async {
      expect(await a.automation.run(manual: true, exportOnly: true), true);
      final names = files.keys.toSet(), success = a.automation.lastSuccess;
      a.storage.failUpload = true;
      a.clock = a.clock.add(const Duration(days: 1));
      expect(await a.automation.run(manual: true, exportOnly: true), false);
      expect(files.keys.toSet(), names);
      expect(a.automation.lastSuccess, success);
      expect(a.automation.failed, true);
    },
  );
  test('retention deletes only the current TV own snapshots', () async {
    await a.local.setKeepCount(1);
    await b.local.setKeepCount(1);
    expect(await b.automation.run(manual: true, exportOnly: true), true);
    expect(await a.automation.run(manual: true, exportOnly: true), true);
    a.clock = a.clock.add(const Duration(days: 1));
    expect(await a.automation.run(manual: true, exportOnly: true), true);
    expect(files.length, 2);
    expect(
      files.keys.where((n) => n.contains(b.automation.device)),
      hasLength(1),
    );
  });
  test('full import removes missing portable settings and preserves device credentials', () async {
    await a.settings.setAppLanguage('en');
    expect(await a.automation.run(manual: true, exportOnly: true), true);
    await b.prefs.setString('some_old_setting', 'delete');
    await b.prefs.setString('cloud_secret', 'keep');
    await b.automation.importLatest();
    expect(b.prefs.containsKey('some_old_setting'), false);
    expect(b.prefs.getString('cloud_secret'), 'keep');
    expect(b.settings.appLanguage, 'en');
    expect(b.local.entries, isNotEmpty);
  });
  test('import repairs damaged sync history across restart', () async {
    expect(await a.automation.run(manual: true, exportOnly: true), true);
    final state = File('${b.root.path}/backup_sync_state.json');
    await state.writeAsString('{broken');
    await b.restartAutomation();
    expect(b.automation.failed, true);
    await b.automation.importLatest(backupOnly: true);
    expect(b.automation.failed, false);
    await b.restartAutomation();
    expect(b.automation.failed, false);
    expect(await b.automation.run(manual: true), true);
  });
  test('import persists history separately for each fixed mode', () async {
    expect(await a.automation.run(manual: true, exportOnly: true), true);
    final tv = _TV();
    await tv.start(root, files, independent: true);
    try {
      final sync = tv.automation.synchronization!;
      await sync.configure(destination: BackupDestination.webdav, shared: true);
      await tv.automation.importLatest(backupOnly: true);
      await sync.importLatest(backupOnly: true);
      for (final mode in BackupMode.values) {
        final state = File('${tv.root.path}/backup_sync_state_${mode.name}.json');
        expect(await state.exists(), true);
        final saved = jsonDecode(await state.readAsString()) as Map;
        expect(saved['stateVersion'], 1);
        expect(saved['context'], isA<String>());
        expect(saved['fingerprint'], matches(RegExp(r'^[a-f0-9]{64}$')));
      }
    } finally {
      await tv.close();
    }
  });
  test('checkpoint write failure is not reported as successful recovery', () async {
    expect(await a.automation.run(manual: true, exportOnly: true), true);
    final state = File('${b.root.path}/backup_sync_state.json');
    await state.writeAsString('{broken');
    await b.restartAutomation();
    await Directory('${state.path}.partial').create();
    await expectLater(b.automation.importLatest(backupOnly: true), throwsA(isA<FileSystemException>()));
    expect(await state.readAsString(), '{broken');
    expect(await b.automation.run(manual: true), false);
    await Directory('${state.path}.partial').delete();
    await b.automation.importLatest(backupOnly: true);
    await b.restartAutomation();
    expect(b.automation.failed, false);
  });
  test('background does not start any transfer', () async {
    a.automation.didChangeAppLifecycleState(AppLifecycleState.paused);
    expect(await a.automation.run(manual: true), false);
    expect(files, isEmpty);
  });
  test('settings bursts are batched and unrelated notifications do not mark changes', () async {
    var updates = 0;
    a.automation.addListener(() => updates++);
    final before = a.prefs.getString('backup_transport_change_times');
    a.settings.notifyListeners();
    await Future<void>.delayed(const Duration(milliseconds: 180));
    expect(updates, 0);
    expect(a.prefs.getString('backup_transport_change_times'), before);
    await a.settings.setAppLanguage('en');
    await a.settings.setAppLanguage('de');
    await a.settings.setAppLanguage('ru');
    expect(updates, 0);
    await Future<void>.delayed(const Duration(milliseconds: 180));
    expect(updates, 1);
    // The change notification precedes the queued asynchronous preference write.
    final deadline = DateTime.now().add(const Duration(seconds: 3));
    while (a.prefs.getString('backup_transport_change_times') == null &&
        DateTime.now().isBefore(deadline)) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    expect(a.prefs.getString('backup_transport_change_times'), isNotNull);
    expect(
      jsonDecode(a.prefs.getString('backup_transport_change_times')!),
      contains('setting:app_language'),
    );
  });
  test('an edit during a fast download aborts sync before the batched fingerprint runs', () async {
    await a.settings.setAppLanguage('ru');
    expect(await a.automation.run(manual: true), true);
    final entered = Completer<void>(), release = Completer<void>();
    b.storage.beforeDownload = () async {
      if (!entered.isCompleted) entered.complete();
      await release.future;
    };
    final operation = b.automation.run(manual: true);
    await entered.future.timeout(const Duration(seconds: 3));
    await b.settings.setAppLanguage('de');
    release.complete();
    expect(await operation, false);
    expect(b.settings.appLanguage, 'de');
    expect(b.applies, 0);
  });
  test('full import removes absent wallpaper and keeps the previous image in a restore point', () async {
    expect(await a.automation.run(manual: true, exportOnly: true), true);
    final image = File('${root.path}/wallpaper');
    await image.writeAsBytes(kTransparentImage);
    await b.automation.importLatest();
    expect(await image.exists(), false);
    final point =
        jsonDecode(await b.local.entries.first.file.readAsString()) as Map;
    expect(
      (point['resources'] as Map)['wallpaper'],
      base64Encode(kTransparentImage),
    );
  });
  test('synchronizing the app catalog preserves local launch counts', () async {
    final app = AppsCompanion.insert(
      packageName: 'sample.app',
      name: 'Sample',
      version: '1',
    );
    await a.db.persistApps([app.copyWith(launchCount: const Value(2))]);
    await b.db.persistApps([app.copyWith(launchCount: const Value(7))]);
    expect(await a.automation.run(manual: true), isTrue);
    expect(await b.automation.run(manual: true), isTrue);

    a.clock = b.clock.add(const Duration(hours: 1));
    await a.db.updateApp(
      'sample.app',
      const AppsCompanion(customName: Value('Synced name')),
    );
    expect(await a.automation.run(manual: true), isTrue);
    expect(await b.automation.run(manual: true), isTrue);

    final synced = (await b.db.getApplications()).single;
    expect(synced.displayName, 'Synced name');
    expect(synced.launchCount, 7);
    expect((await a.db.getApplications()).single.launchCount, 2);
  });
  test('all blocks may be local while the policy still synchronizes and restores safely', () async {
    a.clock = a.clock.add(const Duration(hours: 1));
    for (final group in BackupSyncGroup.values) {
      await a.automation.setSyncGroupEnabled(group, false);
    }
    await b.settings.setAppLanguage('en');
    await b.prefs.setInt('custom_local_setting', 42);
    await b.db.customStatement(
      "UPDATE categories SET name = 'Local sections';",
    );
    final image = File('${root.path}/wallpaper');
    await image.writeAsBytes(kTransparentImage);
    expect(await a.automation.run(manual: true), true);
    final source = files.keys.single;
    final packet = jsonDecode(utf8.decode(files[source]!)) as Map;
    expect(
      (packet['backup'] as Map).keys,
      unorderedEquals(['version', 'settings']),
    );
    expect((packet['backup']['settings'] as Map).keys, [backupSyncGroupsKey]);
    expect(await b.automation.run(manual: true), true);
    expect(
      BackupSyncGroup.values.every(
        (group) => b.automation.syncGroupEnabled(group),
      ),
      true,
    );
    expect(await a.automation.run(manual: true), true);
    final shared = (await b.automation.synchronizationFiles()).single;
    await b.automation.importLatest(selected: shared);
    expect(b.prefs.getString('app_language'), 'en');
    expect(b.prefs.getInt('custom_local_setting'), 42);
    expect(
      (await b.db.select(b.db.categories).get()).any(
        (row) => row.name == 'Local sections',
      ),
      true,
    );
    expect(await image.readAsBytes(), kTransparentImage);
  });
  test(
    'persistent sync history stores metadata rather than an archive or images',
    () async {
      expect(await a.automation.run(manual: true), true);
      final state = jsonDecode(
        await File('${a.root.path}/backup_sync_state.json').readAsString(),
      ) as Map;
      expect(state['stateVersion'], 1);
      expect(state.containsKey('backup'), false);
      expect(state['revisions'], isNotEmpty);
    },
  );
  test('group choice stays local while disabled settings remain different on each TV', () async {
    expect(await a.automation.run(manual: true), true);
    expect(await b.automation.run(manual: true), true);
    a.clock = a.clock.add(const Duration(hours: 1));
    b.clock = b.clock.add(const Duration(hours: 2));
    await a.settings.setAccentColor('FFFFFF');
    await b.settings.setAccentColor('000000');
    await a.settings.setAppLanguage('ru');
    await b.settings.setAppLanguage('en');
    expect(await b.automation.run(manual: true), true);
    await a.automation.setSyncGroupEnabled(BackupSyncGroup.accent, false);
    await a.automation.setSyncGroupEnabled(BackupSyncGroup.language, false);
    expect(await a.automation.run(manual: true), true);
    final copy = files.keys.single;
    final packet = jsonDecode(utf8.decode(files[copy]!)) as Map;
    final values = packet['backup']['settings'] as Map;
    expect(values['accent_color'], '000000');
    expect(values['app_language'], 'en');
    expect(values[backupSyncGroupsKey], isEmpty);
    expect(await b.automation.run(manual: true), true);
    expect(b.automation.syncGroupEnabled(BackupSyncGroup.accent), true);
    expect(b.prefs.getString('accent_color'), '000000');
    expect(b.prefs.getString('app_language'), 'en');
    expect(await a.automation.run(manual: true), true);
    expect(a.prefs.getString('accent_color'), 'FFFFFF');
    expect(a.prefs.getString('app_language'), 'ru');
    final currentCopy = files.keys.single;
    final selected = RemoteBackupFile(currentCopy, currentCopy);
    await b.automation.importLatest(selected: selected);
    expect(b.prefs.getString('accent_color'), '000000');
    expect(b.prefs.getString('app_language'), 'en');
    expect(b.prefs.getStringList(backupSyncGroupsKey) ?? [], isEmpty);
    expect(await a.automation.run(manual: true, exportOnly: true), true);
    final complete = files.entries.firstWhere(
      (e) => e.key.startsWith('cute-backup-'),
    );
    final full = jsonDecode(utf8.decode(complete.value)) as Map;
    expect(full['settings']['accent_color'], 'FFFFFF');
    expect(full['settings']['app_language'], 'ru');
    expect(full.containsKey('resources'), true);
    b.clock = b.clock.add(const Duration(hours: 1));
    await a.automation.setSyncGroupEnabled(BackupSyncGroup.accent, true);
    expect(await b.automation.run(manual: true), true);
    expect(await a.automation.run(manual: true), true);
    expect(a.automation.syncGroupEnabled(BackupSyncGroup.accent), true);
    expect(
      a.prefs.getString('accent_color'),
      b.prefs.getString('accent_color'),
    );
    expect(a.prefs.getString('app_language'), 'ru');
  });
  test(
    'editing one child preserves the other legacy-disabled children',
    () async {
      await a.prefs.setStringList(backupSyncGroupsKey, [
        'appearance',
        'weather',
      ]);
      expect(a.automation.syncGroupEnabled(BackupSyncGroup.accent), false);
      expect(a.automation.syncGroupEnabled(BackupSyncGroup.background), false);
      expect(
        a.automation.syncGroupEnabled(BackupSyncGroup.weatherSource),
        false,
      );
      await a.automation.setSyncGroupEnabled(BackupSyncGroup.accent, true);
      expect(a.automation.syncGroupEnabled(BackupSyncGroup.accent), true);
      expect(a.automation.syncGroupEnabled(BackupSyncGroup.background), false);
      expect(
        a.automation.syncGroupEnabled(BackupSyncGroup.weatherDisplay),
        false,
      );
      expect(a.prefs.getStringList(backupSyncGroupsKey), [
        'background',
        'tiles',
        'animations',
        'menuLayout',
        'weatherSource',
        'weatherDisplay',
      ]);
    },
  );
}
