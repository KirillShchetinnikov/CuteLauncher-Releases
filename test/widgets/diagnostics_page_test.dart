import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flauncher/diagnostics_report.dart';
import 'package:flauncher/diagnostics_store.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/widgets/remote_launcher_actions.dart';
import 'package:flauncher/widgets/settings/diagnostics_page.dart';
import 'package:flauncher/widgets/settings/focusable_settings_tile.dart';
import 'package:flauncher/widgets/settings/settings_menu_layout.dart';
import 'package:flauncher/widgets/launcher_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('one remote action starts and then saves the recording', (tester) async {
    final store = DiagnosticsStore.instance..clear();
    final directory = await tester.runAsync(
      () => Directory.systemTemp.createTemp('remote-diagnostics-toggle-'),
    );
    final messenger = tester.binding.defaultBinaryMessenger;
    const native = MethodChannel('me.efesser.flauncher/method');
    const paths = MethodChannel('plugins.flutter.io/path_provider');
    int saved = 0;
    messenger.setMockMethodCallHandler(paths, (_) async => directory!.path);
    messenger.setMockMethodCallHandler(native, (call) async {
      switch (call.method) {
        case 'startNativeShellDiagnostics':
        case 'stopNativeShellDiagnostics':
        case 'clearNativeShellDiagnostics':
          return true;
        case 'saveDiagnosticsDownloads':
          final args = call.arguments as Map;
          final archive = ZipDecoder().decodeBytes(
            File(args['path'] as String).readAsBytesSync(),
          );
          expect(archive.files.single.name, 'report.json');
          expect(jsonDecode(utf8.decode(archive.files.single.content))['reportMode'], 'extended');
          saved++;
          return 'Download/${args['name']}';
        default:
          return null;
      }
    });
    addTearDown(() async {
      store.clear();
      messenger.setMockMethodCallHandler(native, null);
      messenger.setMockMethodCallHandler(paths, null);
      await tester.runAsync(() => directory!.delete(recursive: true));
    });
    await tester.pumpWidget(const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: Text('Launcher')),
    ));
    final context = tester.element(find.text('Launcher'));
    Future<Map<String, String>?> press() => tester.runAsync(
      () => handleRemoteLauncherAction(
        'diagnostics_toggle',
        providerContext: context,
        noticeContext: () => context,
      ),
    );
    expect((await press())?['status'], 'success');
    expect(store.recording.value, DiagnosticRecordingState.recording);
    expect(saved, 0);
    expect((await press())?['status'], 'success');
    expect(store.recording.value, DiagnosticRecordingState.idle);
    expect(saved, 1);
  });

  test('stopping from the remote retains the recording until the ZIP is saved', () async {
    final store = DiagnosticsStore.instance..clear();
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const native = MethodChannel('me.efesser.flauncher/method');
    const paths = MethodChannel('plugins.flutter.io/path_provider');
    final directory = await Directory.systemTemp.createTemp('remote-diagnostics-');
    addTearDown(() async {
      store.clear();
      messenger.setMockMethodCallHandler(native, null);
      messenger.setMockMethodCallHandler(paths, null);
      await directory.delete(recursive: true);
    });
    final operations = <String>[];
    messenger.setMockMethodCallHandler(native, (call) async {
      operations.add(call.method);
      return true;
    });
    messenger.setMockMethodCallHandler(paths, (_) async => directory.path);
    await startDiagnosticsRecording();
    expect(store.recording.value, DiagnosticRecordingState.recording);
    final Map<String, Object> report = {'reportMode': 'extended', 'sessionEvents': 3};
    Future<Map<String, Object>> collect() async {
      store.finishRecording();
      return report;
    }

    await expectLater(
      finishAndSaveDiagnostics(collect, exporter: (file, {required name}) async => null),
      throwsStateError,
    );
    expect(store.recording.value, DiagnosticRecordingState.stopped);
    final path = await finishAndSaveDiagnostics(collect, exporter: (file, {required name}) async {
      expect(name, endsWith('.zip'));
      final archive = ZipDecoder().decodeBytes(await file.readAsBytes());
      expect(archive.files.single.name, 'report.json');
      expect(jsonDecode(utf8.decode(archive.files.single.content)), report);
      return 'Download/$name';
    });
    expect(path, startsWith('Download/cutelauncher_diagnostics_'));
    expect(store.recording.value, DiagnosticRecordingState.idle);
    expect(operations, containsAllInOrder([
      'startNativeShellDiagnostics', 'stopNativeShellDiagnostics', 'clearNativeShellDiagnostics',
    ]));
    expect(await finishAndSaveDiagnostics(collect), isNull);
  });

  Future<void> verifyRecordingStop(WidgetTester tester, {required bool manual}) async {
    final store = DiagnosticsStore.instance..clear();
    final messenger = tester.binding.defaultBinaryMessenger;
    const channel = MethodChannel('me.efesser.flauncher/method');
    final calls = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return true;
    });
    addTearDown(() {
      store.clear();
      messenger.setMockMethodCallHandler(channel, null);
    });
    Map<String, Object>? result;
    Widget page() => MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: DiagnosticsPage(collect: (extended) async {
          expect(extended, isTrue);
          return result = store.snapshot(extended: extended)..['reportMode'] = 'extended';
        }),
      ),
    );
    await tester.pumpWidget(page());
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text('Extended recording in progress'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    store.homeTiles.returnHome();
    if (manual) {
      await tester.pumpWidget(page());
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      final stop = find.text('Stop recording');
      expect(Focus.of(tester.element(stop)).hasFocus, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(stop, findsNothing);
      final create = find.text('Create extended report');
      expect(Focus.of(tester.element(create)).hasFocus, isTrue);
    } else {
      await tester.pump(DiagnosticsStore.recordingDuration);
      await tester.pumpWidget(page());
      await tester.pumpAndSettle();
    }
    store.homeTiles.returnHome();
    expect(find.text('Recording finished'), findsOneWidget);
    expect(result, isNull);
    expect(calls, ['startNativeShellDiagnostics', 'stopNativeShellDiagnostics']);
    await tester.tap(find.text('Create extended report'));
    await tester.pumpAndSettle();
    expect(find.text('Extended report ready'), findsOneWidget);
    expect((result!['recording'] as Map)['stopReason'], manual ? 'manual' : 'timeLimit');
    expect((result!['homeTileImages'] as Map)['events'], hasLength(1));
    expect(calls, [
      'startNativeShellDiagnostics',
      'stopNativeShellDiagnostics',
      'clearNativeShellDiagnostics',
    ]);
    expect(store.recording.value, DiagnosticRecordingState.idle);
  }

  testWidgets('clearing an active recording requires confirmation and Back preserves it', (tester) async {
    final store = DiagnosticsStore.instance..clear();
    final messenger = tester.binding.defaultBinaryMessenger;
    const channel = MethodChannel('me.efesser.flauncher/method');
    final calls = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return true;
    });
    addTearDown(() {
      store.clear();
      messenger.setMockMethodCallHandler(channel, null);
    });
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: DiagnosticsPage(collect: (_) async => {})),
    ));
    await tester.pumpAndSettle();
    final l = AppLocalizations.of(tester.element(find.byType(DiagnosticsPage)))!;
    await tester.tap(find.text(l.diagnosticsStartRecording));
    await tester.pumpAndSettle();
    final clear = find.text(l.diagnosticsClear);
    await tester.ensureVisible(clear);
    await tester.tap(clear);
    await tester.pumpAndSettle();
    expect(find.text(l.diagnosticsClearRecordingConfirm), findsOneWidget);
    expect(Focus.of(tester.element(find.text(l.cancel))).hasFocus, isTrue);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(store.isRecording, isTrue);
    expect(calls, isNot(contains('clearNativeShellDiagnostics')));
    await tester.tap(clear);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(LauncherDialogButton, l.diagnosticsClear));
    await tester.pumpAndSettle();
    expect(store.isRecording, isFalse);
    expect(calls, contains('clearNativeShellDiagnostics'));
  });

  testWidgets('extended recording survives closing the page and can be exported after timeout',
      (tester) => verifyRecordingStop(tester, manual: false));
  testWidgets('stop recording keeps the history for later and moves remote focus to report creation',
      (tester) => verifyRecordingStop(tester, manual: true));

  for (final locale in ['ru', 'en']) {
    for (final onRight in [false, true]) {
      testWidgets(
        'sharing disclosure fits a small TV with large text $locale right=$onRight',
        (tester) async {
          tester.view.physicalSize = const Size(960, 540);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);
          await tester.pumpWidget(
            MaterialApp(
              locale: Locale(locale),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              builder: (context, child) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: const TextScaler.linear(1.8)),
                child: child!,
              ),
              home: Scaffold(
                body: SettingsMenuLayout(
                  onRight: onRight,
                  child: DiagnosticsPage(
                    collect: (_) async => {'reportType': 'diagnostics'},
                  ),
                ),
              ),
            ),
          );
          final l = AppLocalizations.of(
            tester.element(find.byType(DiagnosticsPage)),
          )!;
          await tester.tap(find.text(l.diagnosticsCreate));
          await tester.pumpAndSettle();
          await tester.ensureVisible(find.text(l.diagnosticsExport));
          await tester.pumpAndSettle();
          await tester.tap(find.text(l.diagnosticsExport));
          await tester.pumpAndSettle();
          expect(find.text(l.diagnosticsSharingNotice), findsNothing);
          expect(tester.takeException(), isNull);
          final surface = find.descendant(
            of: find.byType(Dialog),
            matching: find.byWidgetPredicate(
              (w) => w is Material && w.type == MaterialType.card,
            ),
          );
          final bounds = tester.getRect(surface);
          expect(bounds.left, greaterThanOrEqualTo(onRight ? 16 : 428));
          expect(bounds.right, lessThanOrEqualTo(onRight ? 532 : 944));
          expect(bounds.top, greaterThanOrEqualTo(16));
          expect(bounds.bottom, lessThanOrEqualTo(524));
          for (final label in [
            l.diagnosticsCopyClipboard,
            l.diagnosticsSaveDisk,
          ]) {
            final row = tester.getRect(find.text(label));
            expect(row.left, greaterThanOrEqualTo(bounds.left));
            expect(row.right, lessThanOrEqualTo(bounds.right));
            expect(row.top, greaterThanOrEqualTo(bounds.top));
            expect(row.bottom, lessThanOrEqualTo(bounds.bottom));
          }
          expect(
            Focus.of(tester.element(find.text(l.diagnosticsCopyClipboard)))
                .hasFocus,
            isTrue,
          );
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
          await tester.pumpAndSettle();
          expect(
            Focus.of(tester.element(find.text(l.diagnosticsSaveDisk))).hasFocus,
            isTrue,
          );
          final help = find.descendant(
            of: find.byType(LauncherAlertDialog),
            matching: find.byIcon(Icons.info_outline_rounded),
          );
          await tester.ensureVisible(help);
          await tester.pumpAndSettle();
          await tester.tap(help);
          await tester.pumpAndSettle();
          expect(find.text(l.diagnosticsSharingNotice), findsOneWidget);
          expect(tester.takeException(), isNull);
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          await tester.pumpAndSettle();
          expect(find.text(l.diagnosticsSharingNotice), findsNothing);
        },
      );
    }
  }
  for (final outcome in ['saved', 'cancelled', 'failed']) {
    testWidgets(
      'unified report export uses file picker and cleans temporary file: $outcome',
      (tester) async {
        final directory = await tester.runAsync(
          () => Directory.systemTemp.createTemp('diagnostics-test-'),
        );
        final messenger = tester.binding.defaultBinaryMessenger;
        const documents = MethodChannel('me.efesser.flauncher/method');
        const paths = MethodChannel('plugins.flutter.io/path_provider');
        String? source;
        late Completer<void> pickerOpened;
        late Completer<void> pickerResult;
        addTearDown(() async {
          messenger.setMockMethodCallHandler(documents, null);
          messenger.setMockMethodCallHandler(paths, null);
          await tester.runAsync(() => directory!.delete(recursive: true));
        });
        messenger.setMockMethodCallHandler(paths, (_) async => directory!.path);
        messenger.setMockMethodCallHandler(documents, (call) async {
          if (call.method == 'filePickerAvailable') return true;
          expect(call.method, 'saveDiagnosticsDocument');
          source = call.arguments['path'] as String;
          expect(
            call.arguments['name'],
            startsWith('cutelauncher_diagnostics_'),
          );
          expect(call.arguments['name'], endsWith('.zip'));
          final archive = ZipDecoder().decodeBytes(File(source!).readAsBytesSync());
          expect(archive.files.single.name, 'report.json');
          expect(jsonDecode(utf8.decode(archive.files.single.content)), {
            'operationCounts': {'success': 2},
          });
          pickerOpened.complete();
          await pickerResult.future;
          if (outcome == 'failed') {
            throw PlatformException(code: 'document_failed');
          }
          return outcome == 'cancelled' ? null : outcome;
        });
        await tester.pumpWidget(
          MaterialApp(
            locale: const Locale('ru'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: DiagnosticsPage(
                collect: (_) async => {
                  'operationCounts': {'success': 2},
                },
              ),
            ),
          ),
        );
        await tester.tap(find.text('Создать отчёт'));
        await tester.pumpAndSettle();
        final exportTile = tester.widget<FocusableSettingsTile>(
          find.ancestor(
            of: find.text('Экспортировать отчёт'),
            matching: find.byType(FocusableSettingsTile),
          ),
        );
        var exportFinished = false;
        await tester.runAsync(() async {
          (exportTile.onPressed! as Future<void> Function())().then(
            (_) => exportFinished = true,
          );
        });
        await tester.pumpAndSettle();
        final saveTile = tester.widget<FocusableSettingsTile>(
          find.ancestor(
            of: find.text('Сохранить на диск'),
            matching: find.byType(FocusableSettingsTile),
          ),
        );
        pickerOpened = Completer<void>();
        pickerResult = Completer<void>();
        late Future<void> saving;
        await tester.runAsync(() async {
          saving = (saveTile.onPressed! as Future<void> Function())();
          await Future<void>.delayed(const Duration(milliseconds: 100));
        });
        await tester.pumpAndSettle();
        await tester.tap(find.text('Внешний проводник'));
        await tester.pumpAndSettle();
        for (
          var attempt = 0;
          attempt < 20 && !pickerOpened.isCompleted;
          attempt++
        ) {
          await tester.pump();
          await tester.runAsync(
            () async => Future<void>.delayed(const Duration(milliseconds: 10)),
          );
        }
        expect(pickerOpened.isCompleted, isTrue);
        expect(await tester.runAsync(() => File(source!).exists()), isTrue);
        var finished = false;
        saving.then((_) => finished = true);
        pickerResult.complete();
        for (var attempt = 0; attempt < 20 && !finished; attempt++) {
          await tester.pump();
          await tester.runAsync(
            () async => Future<void>.delayed(const Duration(milliseconds: 10)),
          );
        }
        await tester.pumpAndSettle();
        expect(finished, isTrue);
        expect(exportFinished, isTrue);
        expect(
          await tester.runAsync(() => File(source!).parent.exists()),
          isFalse,
        );
        await tester.pumpAndSettle();
        expect(find.text('Отчёты и запись'), findsOneWidget);
        expect(
          find.text('Отчёт сохранён'),
          outcome == 'saved' ? findsOneWidget : findsNothing,
        );
        expect(
          find.textContaining('Не удалось сохранить отчёт.'),
          outcome == 'failed' ? findsOneWidget : findsNothing,
        );
        expect(
          find.textContaining(
            'Выберите папку в открывшемся файловом менеджере',
          ),
          outcome == 'opened' ? findsOneWidget : findsNothing,
        );
      },
    );
  }
  testWidgets(
    'report copies only after explicit action and clear removes preview',
    (tester) async {
      const diagnostics = MethodChannel('me.efesser.flauncher/method');
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        diagnostics,
        (call) async =>
            call.method == 'clearNativeShellDiagnostics' ? true : null,
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          diagnostics,
          null,
        ),
      );
      var copied = false;
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') copied = true;
        return null;
      });
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('ru'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: DiagnosticsPage(
              collect: (_) async => {
                'operationCounts': {'success': 2},
              },
            ),
          ),
        ),
      );
      await tester.tap(find.text('Создать отчёт'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Отчёт готов'), findsOneWidget);
      expect(copied, false);
      await tester.tap(find.text('Экспортировать отчёт'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Копировать в буфер обмена'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Копировать в буфер обмена'));
      await tester.pumpAndSettle();
      expect(copied, true);
      await tester.ensureVisible(find.text('Очистить отчёт'));
      await tester.tap(find.text('Очистить отчёт'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Отчёт готов'), findsNothing);
      messenger.setMockMethodCallHandler(SystemChannels.platform, null);
    },
  );
}
