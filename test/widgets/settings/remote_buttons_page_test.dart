import 'dart:async';

import 'package:flauncher/widgets/settings/accessibility_page.dart';

import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/widgets/settings/focusable_settings_tile.dart';
import 'package:flauncher/widgets/settings/remote_buttons_page.dart';
import 'package:flauncher/widgets/settings/settings_destinations.dart';
import 'package:flauncher/widgets/settings/settings_route.dart';
import 'package:flauncher/widgets/settings/settings_help.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/settings_help.dart';

void main() {
  const methods = MethodChannel('cutelauncher/remote_buttons');
  const mappings = MethodChannel('cutelauncher/remote_mappings');
  const events = MethodChannel('cutelauncher/remote_button_events');
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  late Map<String, dynamic> info;
  late List<String> calls;
  late List<String> streamCalls;

  setUp(() {
    info = {
      'permission': true,
      'connected': true,
      'active': false,
      'events': [],
    };
    calls = [];
    streamCalls = [];
    binding.defaultBinaryMessenger.setMockMethodCallHandler(methods, (
      call,
    ) async {
      calls.add(call.method);
      if (call.method == 'start') info = {...info, 'active': true};
      if (call.method == 'stop') info = {...info, 'active': false};
      return info;
    });
    binding.defaultBinaryMessenger.setMockMethodCallHandler(mappings, (call) async {
      calls.add(call.method);
      return {...info, 'enabled': false, 'bindings': []};
    });
    binding.defaultBinaryMessenger.setMockMethodCallHandler(events, (
      call,
    ) async {
      streamCalls.add(call.method);
      return null;
    });
  });
  tearDown(() {
    binding.defaultBinaryMessenger.setMockMethodCallHandler(methods, null);
    binding.defaultBinaryMessenger.setMockMethodCallHandler(events, null);
    binding.defaultBinaryMessenger.setMockMethodCallHandler(mappings, null);
  });

  Future<void> open(
    WidgetTester tester, {
    String section = 'diagnostics',
    String language = 'ru',
  }) async {
    tester.view.physicalSize = const Size(1280, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        locale: Locale(language),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: RemoteButtonsPage(section: section)),
      ),
    );
    await tester.pumpAndSettle();
  }

  FocusableSettingsTile capture(WidgetTester tester) =>
      tester.widget(find.byKey(const ValueKey('remote-buttons-capture')));

  testWidgets('assignments open with saved rows on the first frame', (tester) async {
    var reads = 0;
    final lateReply = Completer<Map<String, dynamic>>();
    final saved = {
      ...info, 'enabled': true, 'bindings': [
        {'keyCode': 190, 'name': 'Movie', 'action': 'home', 'target': '', 'enabled': true},
      ],
    };
    binding.defaultBinaryMessenger.setMockMethodCallHandler(mappings, (call) {
      if (call.method == 'save') return Future.value({...info, ...Map<String, dynamic>.from(call.arguments as Map)});
      reads++;
      return reads == 1 ? Future.value(saved) : lateReply.future;
    });
    addTearDown(() => binding.defaultBinaryMessenger.setMockMethodCallHandler(mappings, null));
    await open(tester, section: 'main');
    await tester.tap(find.widgetWithText(FocusableSettingsTile, 'Назначения кнопок'));
    await tester.pump();
    expect(find.byType(LinearProgressIndicator), findsNothing);
    expect(find.text('Movie'), findsOneWidget);
    expect(find.text('Включить переназначение'), findsNothing);
    expect(reads, 1);
    lateReply.complete(saved);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Сбросить назначения'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Сбросить назначения').last);
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    final master = find.widgetWithText(FocusableSettingsTile, 'Включить переназначение');
    expect(tester.widget<FocusableSettingsTile>(master).toggled, isFalse);
    await tester.tap(find.widgetWithText(FocusableSettingsTile, 'Назначения кнопок'));
    await tester.pumpAndSettle();
    expect(find.text('Movie'), findsNothing);
    expect(reads, 1);
  });

  testWidgets('separate ADB sessions can be toggled with OK while remapping is off', (tester) async {
    bool separate = false;
    binding.defaultBinaryMessenger.setMockMethodCallHandler(mappings, (call) async {
      calls.add(call.method);
      if (call.method == 'setSeparateAdbSession') separate = call.arguments as bool;
      return {...info, 'enabled': false, 'bindings': [], 'separateAdbSession': separate};
    });
    await open(tester, section: 'main');
    final tile = find.widgetWithText(FocusableSettingsTile, 'Отдельный сеанс для каждого вызова ADB');
    expect(tester.widget<FocusableSettingsTile>(tile).toggled, isFalse);
    for (var i = 0; i < 2; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    expect(Focus.of(tester.element(find.text('Отдельный сеанс для каждого вызова ADB'))).hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(tester.widget<FocusableSettingsTile>(tile).toggled, isTrue);
    expect(calls, ['info', 'setSeparateAdbSession']);
    await tester.pumpWidget(const SizedBox.shrink());
    await open(tester, section: 'main');
    expect(tester.widget<FocusableSettingsTile>(tile).toggled, isTrue);
  });

  for (final connected in [true, false]) {
    testWidgets('entry shows the final remapper order on the first frame: connected=$connected', (tester) async {
      final reply = Completer<Map<String, dynamic>>();
      binding.defaultBinaryMessenger.setMockMethodCallHandler(mappings, (call) {
        calls.add(call.method);
        return reply.future;
      });
      await tester.pumpWidget(MaterialApp(
        locale: const Locale('ru'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: LauncherFunctionsPage()),
        onGenerateRoute: (settings) => SettingsRoute(
          settings: settings, builder: (_) => Scaffold(body: RemoteButtonsPage.fromRoute(settings)),
        ),
      ));
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(tester.element(find.byType(LauncherFunctionsPage)))!;
      await tester.tap(find.text(l.remoteButtonsTitle));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 48));
      expect(find.byType(LauncherFunctionsPage), findsOneWidget);
      expect(find.byType(RemoteButtonsPage), findsNothing);
      await tester.tap(find.text(l.remoteButtonsTitle));
      expect(calls, ['info']);
      reply.complete({...info, 'enabled': true, 'bindings': [], 'connected': connected});
      await tester.pumpAndSettle();
      final assignments = find.widgetWithText(FocusableSettingsTile, l.remoteBindings);
      final access = find.widgetWithText(FocusableSettingsTile, l.accessibility);
      final master = find.widgetWithText(FocusableSettingsTile, l.remoteMappingsEnabled);
      expect(tester.getTopLeft(master).dy, lessThan(tester.getTopLeft(assignments).dy));
      expect(tester.getTopLeft(assignments).dy, lessThan(tester.getTopLeft(access).dy));
      expect(find.text(l.settingsGroupAccess), findsNothing);
      expect(Focus.of(tester.element(find.descendant(
        of: master, matching: find.byType(Text),
      ).first)).hasFocus, isTrue);
      expect(calls, ['info']);
    });
  }

  testWidgets('failed entry status can be retried without reopening the remapper', (tester) async {
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('ru'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(body: RemoteButtonsPage(initialInfo: {})),
    ));
    await tester.pumpAndSettle();
    final l = AppLocalizations.of(tester.element(find.byType(RemoteButtonsPage)))!;
    await tester.tap(find.text(l.backgroundStartupRetry));
    await tester.pumpAndSettle();
    expect(find.text(l.granted), findsOneWidget);
    expect(find.text(l.settingsLoadFailed), findsNothing);
    expect(calls, ['info']);
  });

  for (final language in ['ru', 'en', 'ar']) {
    testWidgets('button controls and report path stay visible: $language', (
      tester,
    ) async {
      const path = '/storage/emulated/0/remote-buttons-last.zip';
      info['reportPath'] = path;
      await open(tester, language: language);
      final l = AppLocalizations.of(
        tester.element(find.byType(RemoteButtonsPage)),
      )!;
      final hint = find.text(l.remoteButtonsControlsHint);
      expect(hint.hitTestable(), findsOneWidget);
      expect(find.ancestor(of: hint, matching: find.byType(Scrollable)), findsNothing);
      expect(find.text(path).hitTestable(), findsOneWidget);
      expect(
        tester.widget<Text>(find.text(path)).textDirection,
        TextDirection.ltr,
      );
      expect(find.textContaining(l.remoteButtonsHint), findsNothing);
      expect(
        find.ancestor(of: hint, matching: find.byType(SettingsHelp)),
        findsNothing,
      );
      expect(calls, ['info']);

      await toggleSettingsHelp(tester, l.remoteButtonsHint);
      expect(find.textContaining(l.remoteButtonsHint), findsOneWidget);
      await toggleSettingsHelp(tester, l.remoteButtonsHint);
      expect(find.textContaining(l.remoteButtonsHint), findsNothing);
      expect(hint, findsOneWidget);
      expect(find.text(path), findsOneWidget);
      expect(calls, ['info']);

      await tester.ensureVisible(
        find.byKey(const ValueKey('remote-buttons-capture')),
      );
      await tester.tap(find.byKey(const ValueKey('remote-buttons-capture')));
      await tester.pumpAndSettle();
      expect(calls.last, 'start');
      expect(hint, findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('remote-buttons-capture')));
      await tester.pumpAndSettle();
      expect(calls.last, 'stop');
      expect(hint, findsOneWidget);
      expect(find.text(path), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('remapper opens the common accessibility page and returns', (tester) async {
    info = {...info, 'permission': false, 'connected': false};
    await open(tester, section: 'main');
    final l = AppLocalizations.of(tester.element(find.byType(RemoteButtonsPage)))!;
    await tester.tap(find.text(l.accessibility));
    await tester.pumpAndSettle();
    expect(find.byType(AccessibilityPage), findsOneWidget);
    expect(find.text(l.adbAccessibilitySettings), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(AccessibilityPage), findsNothing);
    expect(calls, ['info', 'info']);
  });

  testWidgets('main menu keeps diagnostics last and hides access actions', (
    tester,
  ) async {
    const mappings = MethodChannel('cutelauncher/remote_mappings');
    binding.defaultBinaryMessenger.setMockMethodCallHandler(
      mappings,
      (_) async => {
        'enabled': false,
        'bindings': [],
        'permission': true,
        'connected': true,
      },
    );
    addTearDown(
      () => binding.defaultBinaryMessenger.setMockMethodCallHandler(
        mappings,
        null,
      ),
    );
    await open(tester, section: 'main');
    expect(find.text('Включить переназначение'), findsOneWidget);
    expect(find.text('Специальные возможности'), findsOneWidget);
    expect(find.text('Предоставлено'), findsOneWidget);
    expect(find.text('Обновить'), findsNothing);
    expect(find.text('Подробнее'), findsNothing);
    expect(find.byKey(const ValueKey('remote-buttons-capture')), findsNothing);
    expect(
      tester.getTopLeft(find.text('Проверка кнопок')).dy,
      greaterThan(tester.getTopLeft(find.widgetWithText(FocusableSettingsTile, 'Назначения кнопок')).dy),
    );
    await tester.tap(find.text('Проверка кнопок'));
    await tester.pumpAndSettle();
    expect(capture(tester).enabled, isTrue);
  });

  testWidgets(
    'entry only reads status; explicit start and stop; exit detaches the stream',
    (tester) async {
      await open(tester);
      expect(calls, ['info']);
      expect(capture(tester).enabled, isTrue);
      await tester.tap(find.byKey(const ValueKey('remote-buttons-capture')));
      await tester.pumpAndSettle();
      expect(calls, ['info', 'start']);
      expect(find.text('Завершить проверку'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('remote-buttons-capture')));
      await tester.pumpAndSettle();
      expect(calls.last, 'stop');
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
      expect(streamCalls, ['listen', 'cancel']);
    },
  );

  for (final field in ['permission', 'connected']) {
    testWidgets('cannot capture when $field is absent', (tester) async {
      info[field] = false;
      await open(tester);
      expect(capture(tester).enabled, isFalse);
      expect(calls, ['info']);
    });
  }

  testWidgets('unknown status cannot enable capture', (tester) async {
    final pending = Completer<Map<String, dynamic>>();
    binding.defaultBinaryMessenger.setMockMethodCallHandler(
      methods,
      (_) => pending.future,
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(body: RemoteButtonsPage(section: 'diagnostics')),
      ),
    );
    await tester.pump();
    expect(capture(tester).enabled, isFalse);
    pending.complete(info);
    await tester.pumpAndSettle();
    expect(capture(tester).enabled, isTrue);
  });

  testWidgets('native timeout updates the screen without polling', (
    tester,
  ) async {
    await open(tester);
    await tester.tap(find.byKey(const ValueKey('remote-buttons-capture')));
    await tester.pumpAndSettle();
    expect(find.text('Завершить проверку'), findsOneWidget);
    binding.channelBuffers.push(
      events.name,
      const StandardMethodCodec().encodeSuccessEnvelope({
        ...info,
        'active': false,
      }),
      (_) {},
    );
    await tester.pumpAndSettle();
    expect(find.text('Проверить кнопки (120 с)'), findsOneWidget);
    expect(calls, ['info', 'start']);
  });

  testWidgets(
    'return from OEM app reloads expired capture and down/repeat/up history',
    (tester) async {
      await open(tester);
      await tester.tap(find.byKey(const ValueKey('remote-buttons-capture')));
      await tester.pumpAndSettle();
      binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      info = {
        ...info,
        'active': false,
        'events': [
          for (final (id, action, repeat) in [(1, 0, 0), (2, 0, 1), (3, 1, 0)])
            {
              'id': id,
              'keyName': 'KEYCODE_PROG_RED',
              'keyCode': 183,
              'scanCode': 398,
              'deviceId': 7,
              'source': 257,
              'action': action,
              'repeat': repeat,
              'elapsedMs': id * 50,
              'cancelled': false,
            },
        ],
      };
      binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(find.text('Проверить кнопки (120 с)'), findsOneWidget);
      expect(find.textContaining('KEYCODE_PROG_RED'), findsNWidgets(3));
      expect(find.textContaining('repeat=1'), findsOneWidget);
      expect(find.textContaining('UP ·'), findsOneWidget);
      expect(calls.last, 'info');
    },
  );

  testWidgets('native permission failure remains retryable', (tester) async {
    await open(tester);
    binding.defaultBinaryMessenger.setMockMethodCallHandler(methods, (
      call,
    ) async {
      if (call.method == 'start') {
        throw PlatformException(code: 'permission_denied');
      }
      return {...info, 'permission': false, 'connected': false};
    });
    await tester.tap(find.byKey(const ValueKey('remote-buttons-capture')));
    await tester.pumpAndSettle();
    expect(find.text('Недоступно'), findsOneWidget);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(capture(tester).enabled, isFalse);
    expect(find.text('Недоступно'), findsNothing);
  });
}
