import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flauncher/widgets/launcher_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flauncher/actions.dart';
import 'package:flauncher/widgets/settings/backup_feature_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:flauncher/backup_data_protection.dart';
import 'package:flauncher/backup_schedule.dart';
import 'package:flauncher/backup_sync_groups.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/providers/automatic_backup_service.dart';
import 'package:flauncher/providers/backup_accounts.dart';
import 'package:flauncher/providers/backup_automation_service.dart';
import 'package:flauncher/widgets/settings/backup_setup_wizard.dart';
import 'package:flauncher/widgets/settings/backup_sync_groups_page.dart';
import 'package:flauncher/widgets/settings/settings_checkbox_tile.dart';
import 'package:flauncher/providers/cloud_backup_service.dart';
import 'package:flauncher/providers/smb_backup_service.dart';
import 'package:flauncher/providers/drive_backup_service.dart';
import 'package:flauncher/widgets/settings/local_backup_page.dart';
import 'package:flauncher/widgets/settings/backup_storage_page.dart';
import 'package:flauncher/widgets/settings/backup_account_editor.dart';
import 'package:flauncher/widgets/settings/focusable_settings_tile.dart';
import 'package:flauncher/widgets/settings/settings_section.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _OAuthHeaders extends Fake implements HttpHeaders {
  @override
  ContentType? contentType;
}

class _OAuthResponse extends Fake implements HttpClientResponse {
  _OAuthResponse(this.statusCode, this.body);

  @override
  final int statusCode;
  final Map<String, Object> body;

  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int>)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) => Stream.value(utf8.encode(jsonEncode(body))).listen(
    onData,
    onError: onError,
    onDone: onDone,
    cancelOnError: cancelOnError,
  );
}

class _OAuthRequest extends Fake implements HttpClientRequest {
  _OAuthRequest(this.response);

  final HttpClientResponse response;
  @override
  bool followRedirects = true;
  @override
  final HttpHeaders headers = _OAuthHeaders();
  @override
  void write(Object? object) {}
  @override
  Future<HttpClientResponse> close() async => response;
}

class _OAuthClient extends Fake implements HttpClient {
  final paths = <String>[];
  static const verificationUrl = 'https://www.google.com/device';

  @override
  Duration? connectionTimeout;

  @override
  Future<HttpClientRequest> postUrl(Uri uri) async {
    paths.add(uri.path);
    return _OAuthRequest(switch (uri.path) {
      '/token' => _OAuthResponse(503, {'error': 'temporarily_unavailable'}),
      '/device/code' => _OAuthResponse(200, {
        'device_code': 'test-device-code',
        'user_code': 'NEW-CODE',
        'verification_url': verificationUrl,
        'expires_in': 900,
      }),
      _ => throw StateError('Unexpected OAuth request path ${uri.path}'),
    });
  }

  @override
  void close({bool force = false}) {}
}

class _Cloud extends CloudBackupService {
  @override
  Future<void> refreshAccount() async {}
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Drive extends DriveBackupService {
  @override
  Future<void> refreshAccount() async {}
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Smb extends SmbBackupService {
  @override
  Future<void> refreshAccount() async {}
}

class _Protection extends BackupDataProtection {
  _Protection() : super('synchronization');
  @override
  Future<bool> configured() async => false;
  @override
  Future<void> setPassword(String password) async {}
}

class _Local extends ChangeNotifier implements AutomaticBackupService {
  @override
  BackupSchedule schedule = const BackupSchedule();
  @override
  int keepCount = 5;
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Setup extends ChangeNotifier implements BackupAutomationService {
  @override
  bool get cleanupFailed => false;
  @override
  bool get failed => false;
  @override
  DateTime? get lastSuccess => null;
  @override
  final webdav = _Cloud();
  @override
  final local = _Local();
  @override
  final drive = _Drive();
  @override
  final smb = _Smb();
  @override
  DriveBackupService get yandex => drive;
  @override
  String accountId(BackupDestination type) => selectedAccount;
  String selectedAccount='default';
  @override Future<void> selectAccount(String id)async{selectedAccount=id;notifyListeners();}
  @override Future<bool> accountPasswordConfigured(String id)async=>false;
  @override
  String? get localFolder => null;
  @override
  void dispose() {
    webdav.dispose();
    smb.dispose();
    drive.dispose();
    super.dispose();
  }

  @override
  BackupMode mode = BackupMode.synchronization;
  @override
  bool busy = false, configured = true, shared = true, enabled = false;
  @override
  BackupDestination destination = BackupDestination.local;
  @override
  int syncMinutes = 15;
  @override
  final protection = _Protection();
  @override
  BackupAccounts? accounts;
  @override
  String get accountType => switch (destination) {
    BackupDestination.smb => 'smb',
    BackupDestination.googleDrive => 'drive',
    _ => 'webdav',
  };
  @override
  Future<void> editAccount(Future<void> Function() action) => action();
  final disabled = <BackupSyncGroup>{};
  int runs = 0;
  bool completed = false;
  @override
  Future<void> applySetupPasswords() async {}
  final remote = DateTime(2026, 11, 12);
  @override
  bool syncGroupEnabled(BackupSyncGroup g) => !disabled.contains(g);
  @override
  Future<void> setSyncGroups(Set<BackupSyncGroup> values) async {
    disabled
      ..clear()
      ..addAll(values);
    notifyListeners();
  }

  @override
  Future<void> setSyncGroupEnabled(BackupSyncGroup g, bool value) async {
    value ? disabled.remove(g) : disabled.add(g);
    notifyListeners();
  }

  @override
  Future<DateTime?> inspectSynchronization() async => remote;
  @override
  Future<void> configure({
    BackupDestination? destination,
    BackupMode? mode,
    bool? shared,
    bool? enabled,
    int? syncMinutes,
  }) async {
    if (enabled != null) this.enabled = enabled;
    notifyListeners();
  }

  @override
  Future<bool> resumeSynchronization(
    ChooseBackupSyncResume choose, {
    bool enable = true,
  }) async {
    final choice = await choose(null, remote);
    if (choice == null) return false;
    runs++;
    enabled = true;
    return true;
  }

  @override
  Future<void> completeSetup() async {
    completed = true;
  }

  @override
  Future<bool> run({bool manual = false, bool exportOnly = false}) async {
    runs++;
    return true;
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

void main() {
  testWidgets(
    'Google Drive requests and displays a new QR after a check error',
    (tester) async {
      tester.view.physicalSize = const Size(520, 460);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      SharedPreferences.setMockInitialValues({});
      final service = _Setup()..destination = BackupDestination.googleDrive;
      final accounts = BackupAccounts(
        await SharedPreferences.getInstance(),
        service.webdav,
        service.drive,
      );
      service.accounts = accounts;
      addTearDown(accounts.dispose);
      addTearDown(service.dispose);
      final messenger = tester.binding.defaultBinaryMessenger;
      const accountChannel = MethodChannel('cutelauncher/drive_account');
      const syncChannel = MethodChannel('cutelauncher/native_sync');
      final accountMethods = <String>[];
      messenger.setMockMethodCallHandler(accountChannel, (call) async {
        accountMethods.add(call.method);
        expect(call.method, 'read');
        return {
          'clientId': 'test-client',
          'payload': jsonEncode({
            'clientSecret': 'test-secret',
            'refreshToken': 'test-refresh-token',
            'scope': DriveBackupService.scope,
          }),
        };
      });
      messenger.setMockMethodCallHandler(syncChannel, (call) async {
        expect(call.method, 'readAccountDraft');
        return '{}';
      });
      addTearDown(
        () => messenger.setMockMethodCallHandler(accountChannel, null),
      );
      addTearDown(() => messenger.setMockMethodCallHandler(syncChannel, null));
      final client = _OAuthClient();

      await HttpOverrides.runZoned(() async {
        await tester.pumpWidget(
          MaterialApp(
            locale: const Locale('ru'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: backupServiceScope(
                service,
                const BackupAccountEditor(
                  id: 'default',
                  fresh: false,
                  title: 'Google Drive',
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final l = AppLocalizations.of(
          tester.element(find.byType(BackupAccountEditor)),
        )!;
        final check = find.text(l.cloudCheck);
        await tester.ensureVisible(check);
        await tester.tap(check);
        await tester.pumpAndSettle();
        expect(find.text(l.backupConnectionCheckFailed), findsOneWidget);
        expect(find.byType(QrImageView), findsNothing);
        expect(client.paths, ['/token']);

        expect(find.text(l.backupConfigureConnection), findsOneWidget);
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 400));
        final qr = find.byType(QrImageView).hitTestable();
        expect(qr, findsOneWidget);
        expect(find.text(_OAuthClient.verificationUrl), findsOneWidget);
        expect(find.text('NEW-CODE'), findsOneWidget);
        expect(client.paths, ['/token', '/device/code']);
        expect(accountMethods, ['read']);

        await tester.pumpWidget(const SizedBox());
      }, createHttpClient: (_) => client);
    },
  );

  testWidgets('SMB sync account imports the address into the editable draft', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final service = _Setup()..destination = BackupDestination.smb;
    final accounts = BackupAccounts(
      await SharedPreferences.getInstance(),
      service.webdav,
      service.drive,
    );
    service.accounts = accounts;
    addTearDown(accounts.dispose);
    addTearDown(service.dispose);
    const channel = MethodChannel('me.efesser.flauncher/method');
    final messenger = tester.binding.defaultBinaryMessenger;
    const address = 'smb://nas/Public 2disk/TV/Копии';
    const updatedAddress = 'smb://nas/Public 2disk/TV/Updated';
    String? selected = address;
    var invalid = false;
    messenger.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'filePickerAvailable':
          expect(call.arguments, {'operation': 'pickSmbAddressDocument'});
          return true;
        case 'pickSmbAddressDocument':
          if (invalid) throw PlatformException(code: 'document_failed');
          return selected;
        case 'requestFileStorage':
          return true;
        case 'browseLocalFiles':
          expect(call.arguments['kind'], 'text');
          return {
            'path': '/storage/main',
            'uri': 'file:///storage/main',
            'parent': '',
            'folders': [],
            'files': [
              {'name': 'smb-address.txt', 'path': '/storage/main/smb-address.txt'},
            ],
          };
        case 'localDocumentOperation':
          expect(call.arguments['operation'], 'pickSmbAddressDocument');
          return updatedAddress;
        default:
          throw MissingPluginException();
      }
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ru'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: backupServiceScope(
            service,
            const BackupAccountEditor(id: 'test', fresh: true, title: 'SMB'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final l = AppLocalizations.of(
      tester.element(find.byType(BackupAccountEditor)),
    )!;
    Finder section(String title) => find.byWidgetPredicate(
      (widget) => widget is SettingsSection && widget.title == title,
    );
    final parameters = section(l.settingsGroupCredentials);
    final connection = section(l.networkConnection);
    final password = find.text(l.backupPasswordTitle);
    expect(
      tester.widget<SettingsSection>(parameters).children.last,
      tester.widget(
        find
            .ancestor(
              of: password,
              matching: find.byType(FocusableSettingsTile),
            )
            .first,
      ),
    );
    expect(
      find.descendant(
        of: connection,
        matching: find.text(l.backupConfigureConnection),
      ),
      findsOneWidget,
    );
    Future<void> importAddress({bool builtIn = false}) async {
      final button = find.text(l.smbAddressImport);
      await tester.ensureVisible(button);
      await tester.tap(button);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      await tester.tap(
        find.text(builtIn ? l.filePickerBuiltIn : l.filePickerSystem),
      );
      if (builtIn) {
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 400));
        await tester.tap(find.text('smb-address.txt'));
      }
      await tester.pumpAndSettle();
    }

    await importAddress();
    expect(find.text(address), findsOneWidget);
    await importAddress(builtIn: true);
    expect(find.text(updatedAddress), findsOneWidget);
    selected = null;
    await importAddress();
    expect(find.text(updatedAddress), findsOneWidget);
    invalid = true;
    await importAddress();
    expect(find.text(l.smbAddressImportError), findsOneWidget);
    expect(find.text(updatedAddress), findsOneWidget);

    await tester.tap(find.text(l.smbUrl));
    await tester.pumpAndSettle();
    final field = find.byType(TextField);
    expect(tester.widget<TextField>(field).controller!.text, updatedAddress);
    final example = find.text(l.smbUrlExample);
    expect(example, findsOneWidget);
    expect(
      tester.getTopLeft(example).dy,
      greaterThan(tester.getTopLeft(field).dy),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    final anonymous = find.text('Анонимный доступ');
    await tester.ensureVisible(anonymous);
    await tester.tap(anonymous);
    await tester.pumpAndSettle();
    expect(find.text(l.cloudUser), findsNothing);
    expect(find.text(l.smbPassword), findsNothing);
    const smbChannel = MethodChannel('cutelauncher/smb_backup');
    final methods = <String>[];
    var networkAvailable = false;
    messenger.setMockMethodCallHandler(smbChannel, (call) async {
      methods.add(call.method);
      expect(call.method, 'verify');
      expect(call.arguments['url'], updatedAddress);
      expect(call.arguments['anonymous'], isTrue);
      expect(call.arguments, isNot(contains('user')));
      expect(call.arguments, isNot(contains('password')));
      if (!networkAvailable) throw PlatformException(code: 'network');
      return true;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(smbChannel, null));
    final check = find.text(l.cloudCheck);
    await tester.scrollUntilVisible(check, 120);
    await tester.tap(check);
    await tester.pumpAndSettle();
    final recovery = find.text(l.backupConfigureConnection);
    expect(check, findsNothing);
    expect(find.descendant(of: connection, matching: recovery), findsOneWidget);
    expect(find.text(l.cloudNetworkError), findsOneWidget);
    final focused = FocusManager.instance.primaryFocus?.context;
    expect(
      find.ancestor(
        of: recovery,
        matching: find.byElementPredicate((element) => element == focused),
      ),
      findsOneWidget,
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(recovery, findsNothing);
    final addressFocus = FocusManager.instance.primaryFocus?.context;
    expect(
      find.ancestor(
        of: find.text(l.smbUrl),
        matching: find.byElementPredicate((element) => element == addressFocus),
      ),
      findsOneWidget,
    );

    networkAvailable = true;
    await tester.ensureVisible(check);
    await tester.tap(check);
    await tester.pumpAndSettle();
    expect(methods, ['verify', 'verify']);
    expect(find.text(l.backupConnectionVerified), findsOneWidget);
    expect(find.text(l.cloudNetworkError), findsNothing);
    expect(
      find.descendant(
        of: connection,
        matching: find.byIcon(Icons.check_circle_outline),
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
    'empty network account list, discarded draft and Save return to the saved row',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 1080);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      SharedPreferences.setMockInitialValues({});
      final service = _Setup()
        ..destination = BackupDestination.webdav
        ..configured = false;
      final accounts = BackupAccounts(
        await SharedPreferences.getInstance(),
        service.webdav,
        service.drive,
      );
      service.accounts = accounts;
      addTearDown(service.dispose);
      addTearDown(accounts.dispose);
      const channel = MethodChannel('cutelauncher/native_sync');
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (call) async => null);
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      const webdav=MethodChannel('cutelauncher/cloud_account');
      messenger.setMockMethodCallHandler(webdav,(call)async=>{'configured':false});
      addTearDown(()=>messenger.setMockMethodCallHandler(webdav,null));
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: backupServiceScope(service, const BackupStoragePage()),
          ),
        ),
      );
      Future<void> tap(String text) async {
        final row = find.text(text).last;
        await tester.ensureVisible(row);
        await tester.tap(row);
        await tester.pumpAndSettle();
      }

      await tester.pumpAndSettle();
      final l = AppLocalizations.of(
        tester.element(find.byType(BackupStoragePage)),
      )!;
      expect(find.text(l.backupPasswordTitle), findsNothing);
      await tap(l.backupChooseAccount);
      expect(find.text(l.backupSelectThis), findsNothing);
      await tap(l.backupCreateAccount);
      expect(find.text(l.backupPasswordTitle), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await tap(l.backupStay);
      expect(find.byType(BackupAccountEditor), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await tap(l.backupDiscard);
      expect(find.text(l.backupSelectThis), findsNothing);
      await tap(l.backupCreateAccount);
      await tap(l.backupAccountName);
      await tester.enterText(find.byType(TextField), 'Living room');
      await tap(l.save);
      await tap(l.save);
      expect(find.byType(BackupAccountEditor), findsNothing);
      expect(
        Focus.of(tester.element(find.text('Living room'))).hasFocus,
        isTrue,
      );
      expect(service.accountId(service.destination), 'default');
      await tap('Living room');await tap(l.backupSelectThis);
      expect(find.byType(BackupStoragePage),findsOneWidget);
      await tap(l.backupConnection);await tap(l.backupAccountName);
      await tester.enterText(find.byType(TextField),'TV room');await tap(l.save);await tap(l.save);
      expect(find.byType(BackupAccountEditor),findsNothing);
      expect(Focus.of(tester.element(find.text('TV room'))).hasFocus,isTrue);
      expect(
        accounts
            .ids(false)
            .where((id) => accounts.recorded('webdav', id))
            .length,
        1,
      );
      await tester.pumpWidget(const SizedBox());
    },
  );
  void checkStyles(WidgetTester tester) {
    for (final element in find.byType(Text).evaluate()) {
      final style = DefaultTextStyle.of(element).style;
      expect(style.decoration, isNot(TextDecoration.underline));
      expect(style.fontSize ?? 14, lessThan(40));
    }
    final next = find.descendant(
      of: find.byKey(const ValueKey('backupSetupNext')),
      matching: find.byType(TextButton),
    );
    if (next.evaluate().isNotEmpty) {
      final button = tester.widget<TextButton>(next);
      final colors = Theme.of(tester.element(next)).colorScheme;
      expect(button.style!.backgroundColor!.resolve({}), colors.primary);
      expect(button.style!.foregroundColor!.resolve({}), colors.onPrimary);
      expect(
        button.style!.backgroundColor!.resolve({WidgetState.focused}),
        colors.primary,
      );
      expect(
        button.style!.backgroundColor!.resolve({WidgetState.disabled}),
        isNot(colors.primary),
      );
    }
  }

  testWidgets('missing connection focuses the setup card', (tester) async {
    final service = _Setup()..configured = false;
    addTearDown(service.dispose);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: backupServiceScope(service, const BackupFeaturePage()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final l = AppLocalizations.of(
      tester.element(find.byType(BackupFeaturePage)),
    )!;
    expect(
      Focus.of(tester.element(find.text(l.backupSetupSync))).hasFocus,
      isTrue,
    );
    expect(find.text(l.backupStorageMissing), findsOneWidget);
    expect(service.runs, 0);
  });

  for (final mode in BackupMode.values) {
    testWidgets('$mode grouped settings restore remote focus after subpages', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1280, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final service = _Setup()..mode = mode;
      final local = _Local();
      addTearDown(service.dispose);
      addTearDown(local.dispose);
      await tester.pumpWidget(
        ChangeNotifierProvider<AutomaticBackupService>.value(
          value: local,
          child: MaterialApp(
            builder: (_, child) => Scaffold(body: child),
            shortcuts: {
              ...WidgetsApp.defaultShortcuts,
              const SingleActivator(LogicalKeyboardKey.escape):
                  const BackIntent(),
            },
            locale: const Locale('ru'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: backupServiceScope(service, const BackupFeaturePage()),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(Card), findsWidgets);
      final l = AppLocalizations.of(
        tester.element(find.byType(BackupFeaturePage)),
      )!;
      final sync = mode == BackupMode.synchronization;
      final primary = find.text(sync ? l.backupSyncNow : l.backupCreateNow);
      expect(Focus.of(tester.element(primary)).hasFocus, isTrue);
      expect(
        find.text(sync ? l.backupNotSynced : l.backupNever),
        findsOneWidget,
      );
      if (sync) {
        expect(find.text(l.syncFiles), findsOneWidget);
        await tester.tap(primary);
        await tester.pumpAndSettle();
        expect(find.text(l.backupSyncResume), findsOneWidget);
        await tester.tap(find.text(l.cancel));
        await tester.pumpAndSettle();
        expect(service.runs, 0);
        expect(service.enabled, isFalse);
      }
      for (final label in [
        l.backupStorage,

        mode == BackupMode.backup ? l.backupCopyOptions : l.backupSyncOptions,
      ]) {
        final row = find.text(label).last;
        await tester.ensureVisible(row);
        await tester.tap(row);
        await tester.pumpAndSettle();
        expect(find.byType(BackupFeaturePage), findsNothing);
        if (label == l.backupSyncOptions) {
          expect(find.text(l.syncFiles), findsNothing);
        }
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();
        expect(find.byType(BackupFeaturePage), findsOneWidget);
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pumpAndSettle();
        expect(find.byType(BackupFeaturePage), findsNothing);
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    });
    for (final destination in BackupDestination.values) {
      testWidgets('$mode opens styled $destination connection from wizard', (
        tester,
      ) async {
        final service = _Setup()
          ..mode = mode
          ..destination = destination;
        final local = _Local();
        var escapedBack = 0;
        addTearDown(service.dispose);
        addTearDown(local.dispose);
        await tester.pumpWidget(
          MultiProvider(
            providers: [
              ChangeNotifierProvider<BackupAutomationService>.value(
                value: service,
              ),
              ChangeNotifierProvider<AutomaticBackupService>.value(
                value: local,
              ),
            ],
            child: MaterialApp(
              builder: (context, child) => Shortcuts(
                shortcuts: const {
                  SingleActivator(LogicalKeyboardKey.escape): BackIntent(),
                },
                child: Actions(
                  actions: {
                    BackIntent: CallbackAction<BackIntent>(
                      onInvoke: (_) {
                        escapedBack++;
                        return null;
                      },
                    ),
                  },
                  child: child!,
                ),
              ),
              theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(
                  seedColor: Colors.orange,
                  primary: Colors.orange,
                ),
              ),
              locale: const Locale('ru'),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: const BackupSetupWizard(),
            ),
          ),
        );
        await tester.pumpAndSettle();
        checkStyles(tester);
        final l = AppLocalizations.of(
          tester.element(find.byType(BackupSetupWizard)),
        )!;
        final connection = find
            .text(
              destination == BackupDestination.local
                  ? l.backupLocalSettings
                  : l.backupConnection,
            )
            .last;
        await tester.ensureVisible(connection);
        await tester.tap(connection);
        await tester.pumpAndSettle();
        expect(find.byType(BackupSetupWizard), findsNothing);
        expect(find.byType(Scaffold), findsOneWidget);
        checkStyles(tester);
        expect(tester.takeException(), isNull);
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();
        expect(escapedBack, 0);
        expect(find.byType(BackupSetupWizard), findsOneWidget);
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pumpAndSettle();
        expect(find.byType(BackupSetupWizard), findsNothing);
      });
    }
  }
  for (final locale in ['ru', 'ar']) {
    testWidgets(
      'backup wizard stays inactive until final action on narrow screen $locale',
      (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final service = _Setup()..mode = BackupMode.backup;
        final local = _Local();
        addTearDown(service.dispose);
        addTearDown(local.dispose);
        await tester.pumpWidget(
          MultiProvider(
            providers: [
              ChangeNotifierProvider<BackupAutomationService>.value(
                value: service,
              ),
              ChangeNotifierProvider<AutomaticBackupService>.value(
                value: local,
              ),
            ],
            child: MaterialApp(
              locale: Locale(locale),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: const BackupSetupWizard(),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final l = AppLocalizations.of(
          tester.element(find.byType(BackupSetupWizard)),
        )!;
        await tester.tap(find.text(l.backupLocalSettings).last);
        await tester.pumpAndSettle();
        expect(find.byType(LocalBackupPage), findsOneWidget);
        final textContext = tester.element(find.text(l.backupFolderPath));
        expect(
          DefaultTextStyle.of(textContext).style.decoration,
          isNot(TextDecoration.underline),
        );
        expect(DefaultTextStyle.of(textContext).style.fontSize, lessThan(30));
        expect(
          find.ancestor(
            of: find.byType(LocalBackupPage),
            matching: find.byType(Scaffold),
          ),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        for (var step = 0; step < 2; step++) {
          checkStyles(tester);
          await tester.tap(find.byKey(const ValueKey('backupSetupNext')));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
          expect(service.runs, 0);
          expect(service.enabled, isFalse);
        }
        await tester.tap(find.byKey(const ValueKey('backupSetupNext')));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(service.runs, 1);
        expect(service.completed, isTrue);
        expect(service.enabled, isTrue);
      },
    );
  }
  testWidgets(
    'wizard alone collapses groups; explicit final choice starts exchange',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final service = _Setup(), local = _Local();
      addTearDown(service.dispose);
      addTearDown(local.dispose);
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<BackupAutomationService>.value(
              value: service,
            ),
            ChangeNotifierProvider<AutomaticBackupService>.value(value: local),
          ],
          child: MaterialApp(
            locale: const Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const BackupSetupWizard(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      Future<void> tap(String label) async {
        checkStyles(tester);
        if (find.text(label).evaluate().isEmpty) {
          await tester.scrollUntilVisible(find.text(label), -300);
        }
        await tester.ensureVisible(find.text(label).last);
        await tester.tap(find.text(label).last);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }

      await tap('Next');
      expect(find.text('Synchronize everything'), findsOneWidget);
      expect(
        find.byKey(const ValueKey(BackupSyncGroup.topPanel)),
        findsNothing,
      );
      await tap('Synchronize everything');
      await tester.ensureVisible(
        find.byKey(const ValueKey(BackupSyncGroup.topPanel)),
      );
      await tester.tap(find.byKey(const ValueKey(BackupSyncGroup.topPanel)));
      await tester.pumpAndSettle();
      expect(service.disabled, contains(BackupSyncGroup.topPanel));
      final homeSwitch = find.byKey(const ValueKey('syncSection-home'));
      await tester.ensureVisible(homeSwitch);
      await tester.tap(homeSwitch);
      await tester.pumpAndSettle();
      expect(
        service.disabled,
        containsAll(backupSyncSections[BackupSyncSection.home]!),
      );
      expect(service.syncGroupEnabled(BackupSyncGroup.background), isTrue);
      await tester.tap(homeSwitch);
      await tester.pumpAndSettle();
      expect(
        backupSyncSections[BackupSyncSection.home]!.every(
          service.syncGroupEnabled,
        ),
        isTrue,
      );
      await tester.ensureVisible(
        find.byKey(const ValueKey(BackupSyncGroup.topPanel)),
      );
      await tester.tap(find.byKey(const ValueKey(BackupSyncGroup.topPanel)));
      await tester.pumpAndSettle();
      await tap('Synchronize everything');
      expect(service.disabled, isEmpty);
      expect(
        find.byKey(const ValueKey(BackupSyncGroup.topPanel)),
        findsNothing,
      );
      await tap('Synchronize everything');
      expect(service.disabled, contains(BackupSyncGroup.topPanel));
      await tap('Synchronize everything');
      await tap('Next');
      expect(service.runs, 0);
      expect(
        tester
            .widget<LauncherDialogButton>(
              find.byKey(const ValueKey('backupSetupNext')),
            )
            .onPressed,
        isNull,
      );
      final l = AppLocalizations.of(
        tester.element(find.byType(BackupSetupWizard)),
      )!;
      await tap(l.backupSyncUseRemote);
      await tap('Next');
      expect(service.runs, 0);
      expect(
        find.text('Summary'),
        findsNothing,
      ); // Summary is part of the step subtitle.
      expect(find.byType(SettingsCheckboxTile), findsNothing);
      await tap(l.backupSetupStart);
      expect(service.runs, 1);
      expect(service.enabled, isTrue);
      // Ordinary settings remain an expanded group editor, without the master checkbox.
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<BackupAutomationService>.value(
              value: service,
            ),
          ],
          child: MaterialApp(
            locale: const Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(body: BackupSyncGroupsPage()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Synchronize everything'), findsNothing);
      expect(
        find.byKey(const ValueKey(BackupSyncGroup.topPanel)),
        findsOneWidget,
      );
    },
  );
}
