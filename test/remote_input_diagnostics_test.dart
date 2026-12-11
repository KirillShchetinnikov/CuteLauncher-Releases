import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flauncher/diagnostics_report.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/providers/appearance_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/remote_input_diagnostics.dart';
import 'package:flauncher/widgets/settings/appearance_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets(
    'extended recording correlates settings writes with D-pad events',
    (tester) async {
      const channel = MethodChannel('me.efesser.flauncher/method');
      PackageInfo.setMockInitialValues(
        appName: 'CuteLauncher',
        packageName: 'io.github.kirillshchetinnikov.cutelauncher',
        version: '1.9.0',
        buildNumber: '315',
        buildSignature: '',
      );
      final messenger = tester.binding.defaultBinaryMessenger;
      final calls = <MethodCall>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        return switch (call.method) {
          'startNativeShellDiagnostics' ||
          'stopNativeShellDiagnostics' ||
          'clearNativeShellDiagnostics' => true,
          'getTvCompatibilityDiagnostics' => {'identity': {}, 'checks': {}},
          'getRemoteInputDiagnostics' => {
            'events': [
              {'stage': 'accessibility', 'keyCode': 22, 'action': 1, 'repeat': 0,
               'eventUptimeMs': 500, 'receivedUptimeMs': 542, 'deliveryMs': 42,
               'handlerUs': 56, 'handled': false, 'filterEnabled': true, 'remapperEnabled': true},
            ],
            'dropped': 0,
          },
          'getRemoteInputAdbLog' => {'status': 'unavailable'},
          _ => null,
        };
      });
      addTearDown(() async {
        await discardDiagnosticsRecording();
        messenger.setMockMethodCallHandler(channel, null);
      });
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final appearance = AppearanceService(prefs);
      final settings = SettingsService(prefs);
      addTearDown(appearance.dispose);
      addTearDown(settings.dispose);
      await appearance.set('focusScale', .15);
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: appearance),
            ChangeNotifierProvider.value(value: settings),
          ],
          child: MaterialApp(
            locale: const Locale('ru'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(body: AppearancePage(section: 'focus')),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      await startDiagnosticsRecording();
      await tester.sendKeyEvent(LogicalKeyboardKey.keyX);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump(const Duration(milliseconds: 80));
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump(const Duration(milliseconds: 90));
      expect(appearance.appearance.focusScale, .15);
      expect(find.text('25%'), findsOneWidget);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(appearance.appearance.focusScale, .25);
      expect((await collectDiagnostics()).containsKey('remoteInput'), isFalse);

      final report = await collectDiagnostics(extended: true);
      if (RemoteInputDiagnostics.enabled) {
        final trace = report['remoteInput'] as Map;
        const paths = MethodChannel('plugins.flutter.io/path_provider');
        messenger.setMockMethodCallHandler(paths, (_) async => Directory.systemTemp.path);
        addTearDown(() => messenger.setMockMethodCallHandler(paths, null));
        final saved = await tester.runAsync(() => saveDiagnosticsReport(report,
            exporter: (file, {required name}) async {
          final zip = ZipDecoder().decodeBytes(await file.readAsBytes());
          expect(zip.files.single.name, 'report.json');
          final data = jsonDecode(utf8.decode(zip.files.single.content));
          final up = data['remoteInput']['android']['events'].single;
          expect(up['deliveryMs'], 42);
          expect(up['handlerUs'], 56);
          expect(up['filterEnabled'], true);
          expect(up['handled'], false);
          return 'saved';
        }));
        expect(saved, 'saved');
        final events = (trace['flutter'] as Map)['events'] as List;
        expect(
          events.where((e) => e['stage'] == 'flutterKey').map((e) => e['type']),
          ['down', 'repeat', 'up'],
        );
        final changes = events.where((e) => e['stage'] == 'settingSaved');
        expect(changes.map((e) => [e['field'], e['before'], e['after']]), [
          ['focusScale', .15, .25],
        ]);
        expect(trace['adbLogcat'], {'status': 'unavailable'});
        expect(
          calls
              .firstWhere(
                (call) => call.method == 'startNativeShellDiagnostics',
              )
              .arguments,
          isA<int>(),
        );
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        expect(
          RemoteInputDiagnostics.snapshot()['events'],
          hasLength(events.length),
        );
      } else {
        expect(report.containsKey('remoteInput'), isFalse);
        expect(
          calls.any((call) => call.method.startsWith('getRemoteInput')),
          isFalse,
        );
      }
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );
}
