import 'dart:async';
import 'dart:io';

import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/models/tv_input.dart';
import 'package:flauncher/models/app.dart';
import 'package:flauncher/providers/apps_service.dart';
import 'package:flauncher/providers/tv_inputs_service.dart';
import 'package:flauncher/remote_mapping_configuration.dart';
import 'package:flauncher/widgets/launcher_dialog.dart';
import 'package:flauncher/widgets/notice_placement.dart';
import 'package:flauncher/widgets/side_panel_dialog.dart';
import 'package:flauncher/widgets/settings/settings_menu_layout.dart';
import 'package:flauncher/widgets/settings/settings_panel_presentation.dart';
import 'package:flauncher/widgets/settings/focusable_settings_tile.dart';
import 'package:flauncher/widgets/rounded_switch_list_tile.dart';
import 'package:flauncher/widgets/settings/remote_action_picker.dart';
import 'package:flauncher/widgets/settings/remote_mappings_page.dart';
import 'package:flauncher/widgets/settings/remote_buttons_page.dart';
import 'package:flauncher/widgets/settings/remote_panel_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:mockito/mockito.dart';
import '../../mocks.mocks.dart';

class _TestTvInputs extends ChangeNotifier implements TvInputsService {
  _TestTvInputs(this.inputs);

  @override
  final List<TvInput> inputs;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  const channel = MethodChannel('cutelauncher/remote_mappings');
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  late RemoteMappingConfiguration config;
  late List<MethodCall> calls;
  bool failSave = false;
  bool connected = true;
  Set<String> tvActions = {};
  Future<int?> Function()? learn;
  setUp(() {
    config = const RemoteMappingConfiguration();
    calls = [];
    failSave = false;
    connected = true;
    tvActions = {};
    learn = null;
    binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      calls.add(call);
      if (call.method == 'editing' || call.method == 'cancelLearn') return null;
      if (call.method == 'learn') return learn == null ? 4137 : await learn!();
      if (call.method == 'setEnabled') {
        if (failSave) throw PlatformException(code: 'unavailable');
        config = config.copyWith(enabled: call.arguments as bool);
      }
      if (call.method == 'save') {
        if (failSave) throw PlatformException(code: 'unavailable');
        config = RemoteMappingConfiguration.fromMap(call.arguments as Map);
      }
      return {
        ...config.toMap(),
        'permission': true,
        'connected': connected,
        'tclScreenOff': true,
        'directHdmi': true,
        'tvActions': tvActions.toList(),
        'status': 'idle',
      };
    });
  });
  tearDown(
    () =>
        binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null),
  );
  Future<void> open(
    WidgetTester tester, {
    bool mainMenu = false,
    bool fromPanel = false,
    bool? settingsOnRight,
    AppsService? apps,
    List<TvInput> inputs = const [],
  }) async {
    tester.view.physicalSize = const Size(1280, 1440);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<TvInputsService>.value(value: _TestTvInputs(inputs)),
          if (apps != null) ChangeNotifierProvider<AppsService>.value(value: apps),
        ],
        child: MaterialApp(
          locale: const Locale('ru'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: settingsOnRight == null
              ? Scaffold(body: fromPanel ? const RemotePanelPage() : mainMenu ? const RemoteButtonsPage() : const RemoteMappingsPage())
              : SettingsMenuLayout(onRight: settingsOnRight, topInset: kToolbarHeight,
                  child: SettingsPanelPresentation(child: SidePanelDialog(
                    width: 380, isRightSide: settingsOnRight, topInset: kToolbarHeight,
                    child: Navigator(onGenerateRoute: (_) => MaterialPageRoute<void>(
                      builder: (_) => const RemoteMappingsPage(),
                    )),
                  ))),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> confirmChoice(WidgetTester tester) async {
    final picker = find.byType(RemoteActionPicker);
    final button = find.descendant(of: picker, matching: find.widgetWithText(LauncherDialogButton, 'Сохранить'));
    expect(button, findsOneWidget);
    await tester.tap(button);
    await tester.pumpAndSettle();
  }

  for (final onRight in [false, true]) {
    testWidgets('picker covers the hidden settings panel on TV, right=$onRight', (tester) async {
      config = const RemoteMappingConfiguration(bindings: [RemoteMapping(keyCode: 190)]);
      await open(tester, settingsOnRight: onRight);
      tester.view.physicalSize = const Size(960, 540);
      await tester.pumpAndSettle();
      await tester.tap(find.text('YouTube'));
      await tester.pumpAndSettle();
      final step = find.descendant(of: find.byKey(const ValueKey('remoteMappingAction')),
          matching: find.widgetWithText(FocusableSettingsTile, 'Действие'));
      await tester.scrollUntilVisible(step, 180, scrollable: find.byType(Scrollable).last);
      await tester.tap(step);
      await tester.pumpAndSettle();
      final surface = find.descendant(of: find.byType(RemoteActionPicker), matching: find.byType(NoticePanelRegion));
      expect(tester.getRect(surface), const Rect.fromLTRB(28, 16, 932, 524));
      final header = tester.getRect(find.widgetWithText(Row, 'Выбрать действие'));
      final footer = tester.getRect(find.widgetWithText(Row, 'Перемещение'));
      expect(footer.height, lessThanOrEqualTo(header.height + 8));
      for (final label in ['Удалить', 'Отмена']) {
        final button = tester.getRect(find.widgetWithText(TextButton, label));
        expect(footer.contains(button.inflate(6).topLeft), isTrue);
        expect(button.bottom + 6, lessThanOrEqualTo(footer.bottom));
      }
      expect(step, findsNothing);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(RemoteActionPicker), findsNothing);
      await tester.scrollUntilVisible(step, 180, scrollable: find.byType(Scrollable).last);
      expect(step, findsOneWidget);
    });
  }

  for (final compact in [false, true]) {
    testWidgets('failed read offers retry without editing or reset, compact=$compact', (tester) async {
      var reads = 0;
      binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
        expect(call.method, 'info');
        if (++reads == 1) throw PlatformException(code: 'unavailable');
        return const RemoteMappingConfiguration(enabled: true).toMap();
      });
      await open(tester, mainMenu: compact);
      final l = AppLocalizations.of(tester.element(find.byType(Scaffold).first))!;
      expect(find.text(l.settingsLoadFailed), findsOneWidget);
      expect(find.text(l.remoteMappingInvalid), findsNothing);
      expect(find.text(l.remoteMappingsAdd), findsNothing);
      expect(find.text(l.remoteMappingsReset), findsNothing);
      await tester.tap(find.text(l.backgroundStartupRetry));
      await tester.pumpAndSettle();
      expect(reads, 2);
      expect(find.text(l.settingsLoadFailed), findsNothing);
      if (compact) {
        final master = find.widgetWithText(RoundedSwitchListTile, l.remoteMappingsEnabled);
        expect(tester.widget<RoundedSwitchListTile>(master).value, isTrue);
      } else {
        expect(find.byType(Switch), findsNothing);
      }
      if (!compact) expect(find.text(l.remoteMappingsReset), findsOneWidget);
    });
  }

  testWidgets('panel shortcut captures and saves a new panel binding, then returns to panel settings', (tester) async {
    await open(tester, fromPanel: true);
    await tester.tap(find.text('Назначить кнопку открытия'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Захватить'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ОК'));
    await tester.pumpAndSettle();
    expect(find.text('Панель быстрых настроек'), findsOneWidget);
    expect(find.text('TCL Home (4137)'), findsOneWidget);
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(config.bindings.single.action, 'panel');
    expect(config.enabled, isFalse);
    expect(find.byType(RemotePanelPage), findsOneWidget);
    await tester.tap(find.text('Назначить кнопку открытия'));
    await tester.pumpAndSettle();
    expect(find.text('Захватить'), findsNothing);
    expect(find.text('TCL Home (4137)'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(RemotePanelPage), findsOneWidget);
  });

  testWidgets('full panel shortcut keeps existing assignments and offers the full list', (tester) async {
    config = RemoteMappingConfiguration(bindings: List.generate(64, (i) => RemoteMapping(keyCode: 200 + i)));
    await open(tester, fromPanel: true);
    await tester.tap(find.text('Назначить кнопку открытия'));
    await tester.pumpAndSettle();
    final l = AppLocalizations.of(tester.element(find.byType(RemoteMappingsPage)))!;
    expect(find.text(l.remoteMappingsLimit), findsOneWidget);
    expect(calls.any((call) => call.method == 'save'), isFalse);
  });

  const powerActions = {
    'sleep': 'Сон (с подтверждением)',
    'sleep_immediate': 'Сон (без подтверждения)',
    'shutdown': 'Выключить устройство (с подтверждением)',
    'reboot': 'Перезагрузить устройство (с подтверждением)',
    'reboot_immediate': 'Перезагрузить устройство (без подтверждения)',
  };
  testWidgets('open app, edit ten-second pause, press OK, cancel or delete only the tapped row', (tester) async {
    config = const RemoteMappingConfiguration(bindings: [
      RemoteMapping(keyCode: 190, name: 'Movie', action: 'home',
          following: [(action: 'dpad_center', target: '', delaySeconds: 5)]),
    ]);
    final apps = MockAppsService();
    when(apps.applications).thenReturn([App(name: 'Player', packageName: 'tv.example.player', version: '1', hidden: false)]);
    when(apps.getAppIcon('tv.example.player')).thenAnswer((_) async => Uint8List(0));
    await open(tester, apps: apps);
    final l = AppLocalizations.of(tester.element(find.byType(RemoteMappingsPage)))!;
    Future<void> tap(String label) async {
      final row = find.text(label).last;
      await tester.ensureVisible(row);
      await tester.tap(row);
      await tester.pumpAndSettle();
    }
    String pause(int seconds) => '2. ${l.mediaPause} · ${l.memorySeconds(seconds)}';
    await tap('Movie');
    await tap('1. ${l.homeButtonFix}');
    await tap(l.applications);
    await tap('Player');
    await confirmChoice(tester);
    expect(find.text('1. ${l.autoLaunchApp} · Player'), findsOneWidget);
    await tap('1. ${l.autoLaunchApp} · Player');
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    await confirmChoice(tester);
    expect(find.byType(RemoteActionPicker), findsNothing);
    expect(find.text('1. ${l.autoLaunchApp} · Player'), findsOneWidget);
    await tap(pause(5));
    expect(find.byType(RemoteActionPicker), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    await tap(l.cancel);
    await tap(pause(5));
    await tap(l.memorySeconds(10));
    await confirmChoice(tester);
    await tap('3. ${l.ok}');
    for (final direction in [l.remoteDpadUp, l.remoteDpadDown, l.remoteDpadLeft, l.remoteDpadRight]) {
      expect(find.text(direction), findsOneWidget);
    }
    await tap(l.ok);
    await confirmChoice(tester);
    await tap(l.save);
    expect(config.bindings.single.following, [
      (action: 'pause', target: '10', delaySeconds: 0),
      (action: 'dpad_center', target: '', delaySeconds: 0),
    ]);
    await tap('Movie');
    await tap(pause(10));
    await tap(l.delete);
    expect(find.text('2. ${l.ok}'), findsOneWidget);
    await tap(l.save);
    expect(config.bindings.single.following.single.action, 'dpad_center');
  });

  testWidgets('an existing custom pause keeps its value when reopened', (tester) async {
    config = const RemoteMappingConfiguration(bindings: [
      RemoteMapping(keyCode: 190, name: 'Old pause', action: 'pause', target: '17'),
    ]);
    await open(tester);
    final l = AppLocalizations.of(tester.element(find.byType(RemoteMappingsPage)))!;
    await tester.tap(find.text('Old pause'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l.remoteMappingAction).last);
    await tester.pumpAndSettle();
    expect(find.text(l.memorySeconds(17)), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    await confirmChoice(tester);
    await tester.tap(find.text(l.save));
    await tester.pumpAndSettle();
    expect(config.bindings.single.target, '17');
  });

  test('all ten commands and nine old delays survive opening and saving the editor', () {
    final old = RemoteMapping(keyCode: 190, following: List.generate(9,
      (i) => (action: 'back', target: '', delaySeconds: i + 1)));
    expect(old.editorSteps, hasLength(19));
    expect(RemoteMapping.storageSteps(old.editorSteps), old.steps);
    final edited = old.editorSteps.toList();
    edited[1] = (action: 'pause', target: '0.3', delaySeconds: 0);
    final packed = RemoteMapping.storageSteps(edited);
    final saved = RemoteMapping(keyCode: 190, following: packed.skip(1).toList());
    expect(RemoteMapping.fromMap(saved.toMap()).editorSteps, edited);
  });
  testWidgets('append a widget timer after TCL screen off and save the pause', (tester) async {
    config = const RemoteMappingConfiguration(enabled: true, bindings: [
      RemoteMapping(keyCode: 190, action: 'tcl_screen_off', name: 'Evening'),
    ]);
    await open(tester);
    final l = AppLocalizations.of(tester.element(find.byType(RemoteMappingsPage)))!;
    Future<void> tap(String label) async {
      final target = find.text(label).last;
      await tester.ensureVisible(target);
      await tester.tap(target);
      await tester.pumpAndSettle();
    }
    await tap('Evening');
    await tap(l.remoteAddAction);
    await tap(l.remoteMappingAutomationGroup);
    await tap(l.mediaPause);
    final picker = tester.widget<RemoteActionPicker>(find.byType(RemoteActionPicker));
    expect(picker.submenus['pause']!.map((c) => c.target), [
      '0.1', '0.3', '0.5', ...List.generate(15, (i) => '${i + 1}'),
      ...List.generate(11, (i) => '${20 + i * 10}'),
    ]);
    expect(find.text('0,3 с'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('0,3 с'), findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    await tap('0,3 с');
    await confirmChoice(tester);
    await tap(l.remoteAddAction);
    await tap(l.remoteMappingPowerTimerGroup);
    await tap(l.sleepTimer);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text(l.sleepTimerMinutes(30)), findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    await tap(l.sleepTimerMinutes(30));
    await confirmChoice(tester);
    await tap(l.save);
    expect(config.bindings.single.action, 'tcl_screen_off');
    expect(config.bindings.single.following, [
      (action: 'pause', target: '0.3', delaySeconds: 0),
      (action: 'sleep_timer', target: 'default_1800', delaySeconds: 0),
    ]);
    await tap('Evening');
    expect(find.text('3. ${l.sleepTimer} · ${l.sleepTimerMinutes(30)}'), findsOneWidget);
  });

  for (final action in {
    ...powerActions,
    'black_overlay': 'Чёрный экран',
    'all_apps': 'Все приложения',
    'screenshot': 'Сделать скриншот',
    'toggle_night_mode': 'Переключить ночной режим',
    'diagnostics_toggle': 'Расширенная диагностика (старт/стоп)',
    'launcher_update': 'Обновить лаунчер',
    'tcl_screen_off': 'Отключить экран TCL',
  }.entries) {
    for (final trigger in ['press', 'hold']) {
      testWidgets('select and reload ${action.key} on $trigger', (
        tester,
      ) async {
        config = RemoteMappingConfiguration(
          enabled: true,
          bindings: [
            RemoteMapping(
              keyCode: 4137,
              name: 'TCL shortcut',
              trigger: trigger,
            ),
          ],
        );
        await open(tester);
        await tester.tap(find.textContaining('TCL shortcut').first);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Действие').last);
        await tester.pumpAndSettle();
        await tester.tap(
          find.text(
            powerActions.containsKey(action.key)
                ? 'Питание и таймер'
                : {'all_apps', 'screenshot', 'toggle_night_mode',
                    'diagnostics_toggle', 'launcher_update'}.contains(action.key)
                ? 'Функции лаунчера'
                : 'Телевизор',
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Переключить Black Screen'), findsNothing);
        await tester.ensureVisible(find.text(action.value));
        await tester.tap(find.text(action.value));
        await tester.pumpAndSettle();
        await confirmChoice(tester);
        await tester.ensureVisible(find.text('Сохранить'));
        await tester.tap(find.text('Сохранить'));
        await tester.pumpAndSettle();
        expect(config.bindings.single.action, action.key);
        expect(config.bindings.single.target, isEmpty);
        expect(config.bindings.single.trigger, trigger);
        await tester.tap(find.textContaining('TCL shortcut').first);
        await tester.pumpAndSettle();
        expect(find.text(action.value), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets('D-pad chooses HDMI and reopening restores the saved row', (
    tester,
  ) async {
    config = const RemoteMappingConfiguration(
      bindings: [RemoteMapping(keyCode: 190)],
    );
    await open(
      tester,
      inputs: [
        TvInput(
          id: 'vendor.tv/.Input/HW1',
          label: 'HDMI 1',
          type: TvInputType.hdmi,
        ),
        TvInput(
          id: 'vendor.tv/.Input/HW2',
          label: 'HDMI 2',
          type: TvInputType.hdmi,
        ),
      ],
    );
    await tester.tap(find.text('YouTube'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Действие').last);
    await tester.pumpAndSettle();
    for (final key in [
      LogicalKeyboardKey.arrowLeft,
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.arrowRight,
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.select,
    ]) {
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
    }
    await confirmChoice(tester);
    expect(find.text('Выбрать действие'), findsNothing);
    expect(find.text('HDMI 2'), findsOneWidget);
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(config.bindings.single.action, 'hdmi');
    expect(config.bindings.single.target, 'vendor.tv/.Input/HW2');
    await tester.tap(find.text('YouTube'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Действие').last);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    await confirmChoice(tester);
    expect(find.text('Выбрать действие'), findsNothing);
    expect(find.text('HDMI 2'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('OK marks the choice; Cancel discards it and footer Save returns it', (tester) async {
    config = const RemoteMappingConfiguration(bindings: [RemoteMapping(keyCode: 190, action: 'home')]);
    await open(tester);
    final l = AppLocalizations.of(tester.element(find.byType(RemoteMappingsPage)))!;
    await tester.tap(find.text('YouTube'));
    await tester.pumpAndSettle();
    for (final cancel in [true, false]) {
      await tester.tap(find.text(l.remoteMappingAction).last);
      await tester.pumpAndSettle();
      final picker = find.byType(RemoteActionPicker);
      final back = find.descendant(of: picker, matching: find.widgetWithText(FocusableSettingsTile, l.remoteMappingBack));
      expect(tester.widget<FocusableSettingsTile>(back).selected,isFalse);
      await tester.tap(back);
      await tester.pumpAndSettle();
      expect(tester.widget<FocusableSettingsTile>(back).selected,isTrue);
      final save = tester.widget<LauncherDialogButton>(find.descendant(of: picker,
        matching: find.widgetWithText(LauncherDialogButton, l.save)));
      expect(save.focusNode!.hasFocus, isTrue);
      if (cancel) {
        await tester.tap(find.descendant(of: picker, matching: find.text(l.cancel)));
      } else {
        await tester.sendKeyEvent(LogicalKeyboardKey.select);
      }
      await tester.pumpAndSettle();
      expect(picker,findsNothing);
      expect(find.text(cancel ? l.homeButtonFix : l.remoteMappingBack),findsOneWidget);
      expect(calls.where((c)=>c.method=='save'),isEmpty);
    }
  });

  testWidgets('system grid follows D-pad directions and saves the chosen action', (tester) async {
    config = const RemoteMappingConfiguration(bindings: [
      RemoteMapping(keyCode: 190, action: 'wifi_settings'),
    ]);
    tvActions = {'wifi_settings', 'bluetooth_settings', 'display_settings'};
    await open(tester);
    await tester.tap(find.text('YouTube'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Действие').last);
    await tester.pumpAndSettle();
    Finder option(String label) => find.descendant(of: find.byType(RemoteActionPicker), matching: find.text(label));
    final wifi = tester.getCenter(option('Системные настройки сети'));
    final bluetooth = tester.getCenter(option('Настройки Bluetooth'));
    expect(bluetooth.dx, greaterThan(wifi.dx));
    expect(bluetooth.dy, closeTo(wifi.dy, 1));
    for (final key in [LogicalKeyboardKey.arrowRight, LogicalKeyboardKey.arrowDown, LogicalKeyboardKey.select]) {
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
    }
    await confirmChoice(tester);
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(config.bindings.single.action, 'display_settings');
  });

  const mediaKeycodes = <String, String>{
    'media_play_pause': 'Воспроизведение / пауза',
    'media_play': 'Воспроизвести',
    'media_pause': 'Пауза',
    'media_stop': 'Остановить',
    'media_next': 'Следующий трек',
    'media_previous': 'Предыдущий трек',
    'media_rewind': 'Перемотать назад',
    'media_fast_forward': 'Перемотать вперёд',
    'media_record': 'Запись',
  };
  final newKeycodes = <String, (String, bool)>{
    'settings': ('Настройки', true),
    'menu': ('Меню', true),
    'info': ('Информация', true),
    'page_up': ('Страница вверх', true),
    'page_down': ('Страница вниз', true),
    'copy': ('Копировать', true),
    'paste': ('Вставить', true),
    'channel_up': ('Канал +', true),
    'channel_down': ('Канал −', true),
    'last_channel': ('Предыдущий канал', true),
    for (final entry in mediaKeycodes.entries) ...{
      entry.key: (entry.value, false),
      '${entry.key}_adb': ('${entry.value} (ADB)', true),
    },
    'media_audio_track': ('Аудиодорожка', true),
    'captions': ('Субтитры', true),
    'prog_green': ('Зелёный', true),
    'prog_red': ('Красный', true),
    'prog_blue': ('Синий', true),
    'prog_yellow': ('Жёлтый', true),
  };
  const newSystemActions = <String, (String, bool)>{
    'sound_settings': ('Настройки звука', false),
    'manage_apps_settings': ('Управление приложениями', false),
    'storage_settings': ('Хранилище', false),
    'accessibility_settings': ('Специальные возможности', false),
    'captioning_settings': ('Настройки субтитров', false),
  };

  for (final entry in {...newKeycodes, ...newSystemActions}.entries) {
    final action = entry.key;
    final (label, requiresAdb) = entry.value;
    final isSystem = newSystemActions.containsKey(action);
    for (final sequence in [false, true]) {
      testWidgets('select and reload $action (sequence=$sequence)', (
        tester,
      ) async {
        config = const RemoteMappingConfiguration(
          bindings: [RemoteMapping(keyCode: 190)],
        );
        tvActions = isSystem ? {action} : {};
        await open(tester);
        final l = AppLocalizations.of(
          tester.element(find.byType(RemoteMappingsPage)),
        )!;
        final picker = find.byType(RemoteActionPicker);
        final option = find.descendant(
          of: picker,
          matching: find.widgetWithText(FocusableSettingsTile, label),
        );
        Future<void> tap(Finder finder) async {
          await tester.ensureVisible(finder);
          await tester.tap(finder);
          await tester.pumpAndSettle();
        }

        await tap(find.text('YouTube'));
        await tap(
          find.text(sequence ? l.remoteAddAction : l.remoteMappingAction).last,
        );
        await tap(
          find.descendant(
            of: picker,
            matching: find.text(
              isSystem ? l.system : l.remoteMappingNavigationGroup,
            ),
          ),
        );
        expect(
          find.descendant(of: option, matching: find.text('ADB')),
          requiresAdb && !action.endsWith('_adb')
              ? findsOneWidget
              : findsNothing,
        );
        await tap(option);
        expect(tester.widget<FocusableSettingsTile>(option).selected, isTrue);
        await confirmChoice(tester);
        final step = find.text(sequence ? '2. $label' : label);
        expect(step, findsOneWidget);
        expect(calls.where((call) => call.method == 'save'), isEmpty);
        await tap(find.text(l.save));
        final expectedStep = (action: action, target: '', delaySeconds: 0);
        expect(config.bindings.single.steps, [
          if (sequence) (action: 'home', target: '', delaySeconds: 0),
          expectedStep,
        ]);
        await tap(find.text('YouTube'));
        await tap(sequence ? step : find.text(l.remoteMappingAction).last);
        final restored = tester.widget<FocusableSettingsTile>(option);
        expect(restored.selected, isTrue);
        expect(restored.focusNode!.hasPrimaryFocus, isTrue);
        expect(option.hitTestable(), findsOneWidget);
      });
    }
  }

  testWidgets(
    'the long keycode grid follows the prototype order and scrolls to focus',
    (tester) async {
      config = const RemoteMappingConfiguration(
        bindings: [RemoteMapping(keyCode: 190)],
      );
      tvActions = {'mute'};
      await open(tester);
      tester.view.physicalSize = const Size(1280, 720);
      await tester.pumpAndSettle();
      await tester.tap(find.text('YouTube'));
      await tester.pumpAndSettle();
      final action = find.text('Действие').last;
      await tester.ensureVisible(action);
      await tester.tap(action);
      await tester.pumpAndSettle();
      final picker = find.byType(RemoteActionPicker);
      final group = tester
          .widget<RemoteActionPicker>(picker)
          .groups
          .singleWhere((group) => group.label == 'Кнопки пульта (keycode)');
      expect(group.choices.map((choice) => choice.action), [
        'home',
        'back',
        'dpad_up',
        'dpad_down',
        'dpad_left',
        'dpad_right',
        'dpad_center',
        ...newKeycodes.keys.take(10),
        'mute',
        ...newKeycodes.keys.skip(10),
      ]);
      final captions = find.descendant(
        of: picker,
        matching: find.widgetWithText(FocusableSettingsTile, 'Субтитры'),
      );
      expect(captions.hitTestable(), findsNothing);
      final captionsIndex = group.choices.indexWhere(
        (choice) => choice.action == 'captions',
      );
      for (var row = 0; row < captionsIndex ~/ 2; row++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
      }
      if (captionsIndex.isOdd) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await tester.pumpAndSettle();
      }
      expect(captions.hitTestable(), findsOneWidget);
      expect(
        tester
            .widget<FocusableSettingsTile>(captions)
            .focusNode!
            .hasPrimaryFocus,
        isTrue,
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(tester.widget<FocusableSettingsTile>(captions).selected, isTrue);
      final save = find.descendant(
        of: picker,
        matching: find.widgetWithText(LauncherDialogButton, 'Сохранить'),
      );
      expect(
        tester.widget<LauncherDialogButton>(save).focusNode!.hasFocus,
        isTrue,
      );
      await tester.tap(
        find.descendant(of: picker, matching: find.text('Отмена')),
      );
      await tester.pumpAndSettle();
      expect(picker, findsNothing);
      expect(find.text('Кнопка «Домой»'), findsOneWidget);
      expect(calls.where((call) => call.method == 'save'), isEmpty);
    },
  );

  testWidgets('system actions reflect available firmware handlers', (
    tester,
  ) async {
    config = const RemoteMappingConfiguration(
      bindings: [RemoteMapping(keyCode: 190)],
    );
    tvActions = {'wifi_settings'};
    await open(tester);
    await tester.tap(find.text('YouTube'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Действие').last);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Система'));
    await tester.tap(find.text('Система'));
    await tester.pumpAndSettle();
    expect(find.text('Настройки Bluetooth'), findsNothing);
    for (final (label, _) in newSystemActions.values) {
      expect(find.text(label), findsNothing);
    }
    await tester.tap(find.text('Системные настройки сети'));
    await tester.pumpAndSettle();
    await confirmChoice(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(config.bindings.single.action, 'wifi_settings');
  });

  testWidgets(
    'a saved system screen stays visible when its handler disappears',
    (tester) async {
      config = const RemoteMappingConfiguration(
        bindings: [RemoteMapping(keyCode: 190, action: 'captioning_settings')],
      );
      await open(tester);
      await tester.tap(find.text('YouTube'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Действие').last);
      await tester.pumpAndSettle();
      final picker = find.byType(RemoteActionPicker);
      final option = tester.widget<FocusableSettingsTile>(
        find.descendant(
          of: picker,
          matching: find.widgetWithText(
            FocusableSettingsTile,
            'Настройки субтитров',
          ),
        ),
      );
      expect(option.enabled, isFalse);
      expect(option.selected, isTrue);
      expect(
        find.descendant(of: picker, matching: find.text('Недоступно')),
        findsOneWidget,
      );
      await tester.tap(
        find.descendant(of: picker, matching: find.text('Отмена')),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Сохранить'));
      await tester.pumpAndSettle();
      expect(config.bindings.single.action, 'captioning_settings');
    },
  );

  testWidgets('picker widens sections and wraps whole words', (tester) async {
    tester.view.physicalSize = const Size(560, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    const section = 'VeryLongSectionNameWithoutAnySpaces Next';
    const action = 'VeryLongActionNameWithoutAnySpaces Next';
    const detail = 'ExtraLongRequirement Next';
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const RemoteActionPicker(
          action: 'action',
          target: '',
          ignore: (
            action: 'ignore',
            target: '',
            label: 'Ignore',
            detail: null,
            requiresAdb: false,
            enabled: true,
          ),
          groups: [
            (
              label: section,
              icon: Icons.navigation_outlined,
              compact: false,
              choices: [
                (
                  action: 'action',
                  target: '',
                  label: action,
                  detail: detail,
                  requiresAdb: false,
                  enabled: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();
    final columns = find.byType(Scrollbar);
    expect(columns, findsNWidgets(2));
    final sectionsWidth = tester.getSize(columns.first).width;
    final actionsWidth = tester.getSize(columns.last).width;
    expect(
      sectionsWidth / (sectionsWidth + actionsWidth),
      closeTo(.35, .025),
    );
    for (final label in [section, action, detail]) {
      final text = tester.renderObject<RenderParagraph>(find.text(label));
      final endOfWord = label.indexOf(' ');
      final boxes = text.getBoxesForSelection(
        TextSelection(baseOffset: 0, extentOffset: endOfWord),
      );
      expect(boxes.map((box) => box.top).toSet(), hasLength(1));
      final nextWord = text.getBoxesForSelection(
        TextSelection(baseOffset: endOfWord + 1, extentOffset: label.length),
      );
      expect(nextWord.first.top, greaterThan(boxes.first.top));
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('narrow picker retains the previous action on Back', (
    tester,
  ) async {
    config = const RemoteMappingConfiguration(
      bindings: [RemoteMapping(keyCode: 190, action: 'reboot')],
    );
    await open(tester);
    tester.view.physicalSize = const Size(400, 720);
    await tester.pumpAndSettle();
    await tester.tap(find.text('YouTube'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Действие').last);
    await tester.tap(find.text('Действие').last);
    await tester.pumpAndSettle();
    expect(find.text('ADB'), findsNWidgets(3));
    expect(find.text('Нужен ADB'), findsNothing);
    final dialog = find.byType(RemoteActionPicker);
    final scrollbars = find.descendant(
      of: dialog,
      matching: find.byType(Scrollbar),
    );
    expect(scrollbars, findsNWidgets(2));
    for (var index = 0; index < 2; index++) {
      final scrollbar = scrollbars.at(index);
      final viewport = find.descendant(
        of: scrollbar,
        matching: find.byType(SingleChildScrollView),
      );
      expect(
        tester.widget<Scrollbar>(scrollbar).scrollbarOrientation,
        ScrollbarOrientation.left,
      );
      expect(
        tester.getRect(viewport).left - tester.getRect(scrollbar).left,
        14,
      );
    }
    final cancel = find.widgetWithText(TextButton, 'Отмена');
    expect(tester.getSize(cancel).height, greaterThanOrEqualTo(48));
    expect(
      tester.getRect(find.widgetWithText(LauncherDialogButton, 'Отмена')).top -
          tester.getRect(scrollbars.last).bottom,
      greaterThanOrEqualTo(0),
    );
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Выбрать действие'), findsNothing);
    expect(find.text(powerActions['reboot']!), findsOneWidget);
    expect(calls.where((call) => call.method == 'save'), isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('ignore action remains selected and saves without a target', (
    tester,
  ) async {
    config = const RemoteMappingConfiguration(
      enabled: true,
      bindings: [
        RemoteMapping(keyCode: 4137, name: 'Netflix', action: 'ignore'),
      ],
    );
    await open(tester);
    await tester.tap(find.textContaining('Netflix').first);
    await tester.pumpAndSettle();
    expect(find.text('Игнорировать кнопку'), findsOneWidget);
    final add = find.widgetWithText(FocusableSettingsTile, 'Добавить действие');
    expect(tester.widget<FocusableSettingsTile>(add).enabled, isFalse);
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(config.bindings.single.action, 'ignore');
    expect(config.bindings.single.target, isEmpty);
    expect(tester.takeException(), isNull);
  });
  testWidgets('saving without actions explains how to add one and keeps the draft editable', (tester) async {
    config = const RemoteMappingConfiguration(bindings: [RemoteMapping(keyCode: 190, name: 'Evening', action: 'home')]);
    await open(tester);
    final l = AppLocalizations.of(tester.element(find.byType(RemoteMappingsPage)))!;
    Future<void> tap(String label) async {
      final item = find.text(label).last;
      await tester.ensureVisible(item);
      await tester.tap(item);
      await tester.pumpAndSettle();
    }
    await tap('Evening');
    await tap(l.remoteMappingAction);
    await tap(l.delete);
    await tap(l.save);
    expect(find.text('Список действий пуст. Нажмите «Добавить действие».'), findsOneWidget);
    expect(calls.where((call) => call.method == 'save'), isEmpty);
    expect(config.bindings.single.action, 'home');
    await tap(l.remoteAddAction);
    await tap(l.remoteMappingNavigationGroup);
    await tap(l.remoteMappingBack);
    await confirmChoice(tester);
    await tap(l.save);
    expect(config.bindings.single.action, 'back');
    expect(config.bindings.single.name, 'Evening');
  });

  testWidgets('ignore is offered for a single action and hidden when adding or editing a sequence', (tester) async {
    config = const RemoteMappingConfiguration(bindings: [RemoteMapping(keyCode: 190, name: 'Evening')]);
    await open(tester);
    final l = AppLocalizations.of(tester.element(find.byType(RemoteMappingsPage)))!;
    Future<void> tap(String label) async {
      final item = find.text(label).last;
      await tester.ensureVisible(item);
      await tester.tap(item);
      await tester.pumpAndSettle();
    }
    Finder ignore() => find.descendant(of: find.byType(RemoteActionPicker), matching: find.text(l.remoteMappingIgnore));
    await tap('Evening');
    await tap(l.remoteMappingAction);
    expect(ignore(), findsOneWidget);
    await tap(l.cancel);
    await tap(l.remoteAddAction);
    expect(ignore(), findsNothing);
    await tap(l.remoteMappingNavigationGroup);
    await tap(l.remoteMappingBack);
    await confirmChoice(tester);
    await tap('2. ${l.remoteMappingBack}');
    expect(ignore(), findsNothing);
    await tap(l.delete);
    await tap(l.remoteMappingAction);
    expect(ignore(), findsOneWidget);
    await tap(l.remoteMappingIgnore);
    await confirmChoice(tester);
    await tap(l.save);
    expect(config.bindings.single.action, 'ignore');
    expect(config.bindings.single.following, isEmpty);
  });
  testWidgets('Back preserves a dirty draft until discard is confirmed', (
    tester,
  ) async {
    config = const RemoteMappingConfiguration(
      enabled: true,
      bindings: [RemoteMapping(keyCode: 3, trigger: 'hold', action: 'recents')],
    );
    await open(tester);
    await tester.tap(find.text('Home — Удержание'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Имя'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Draft');
    await tester.tap(
      find.descendant(
        of: find.byType(LauncherDialogButton),
        matching: find.text('Сохранить'),
      ),
    );
    await tester.pumpAndSettle();
    await binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Отменить изменения?'), findsOneWidget);
    await tester.tap(find.text('Отмена'));
    await tester.pumpAndSettle();
    expect(find.text('Draft'), findsOneWidget);
    expect(config.bindings.single.name, isEmpty);
    await binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Закрыть'));
    await tester.pumpAndSettle();
    expect(find.text('Сохранить'), findsNothing);
    expect(config.bindings.single.name, isEmpty);
  });

  testWidgets(
    'Home hold exposes recent apps and preserves protected short press',
    (tester) async {
      config = const RemoteMappingConfiguration(
        enabled: true,
        bindings: [
          RemoteMapping(keyCode: 3, trigger: 'hold', action: 'recents'),
        ],
      );
      await open(tester);
      await tester.tap(find.text('Home — Удержание'));
      await tester.pumpAndSettle();
      expect(find.text('Панель открытых приложений'), findsOneWidget);
      await tester.tap(find.text('Сохранить'));
      await tester.pumpAndSettle();
      expect(config.bindings.single.keyCode, 3);
      expect(config.bindings.single.trigger, 'hold');
      expect(config.bindings.single.action, 'recents');
    },
  );
  for (final add in [true, false]) {
    testWidgets('only the mapping editor pauses assignments: add=$add', (
      tester,
    ) async {
      config = const RemoteMappingConfiguration(
        enabled: true,
        bindings: [RemoteMapping(keyCode: 4137, name: 'TCL shortcut')],
      );
      Iterable<dynamic> editingCalls() => calls
          .where((call) => call.method == 'editing')
          .map((call) => call.arguments);

      await open(tester);
      expect(editingCalls(), isEmpty);
      await tester.tap(find.text(add ? 'Добавить назначение' : 'TCL shortcut'));
      await tester.pumpAndSettle();
      expect(editingCalls(), [true]);

      binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await tester.pump();
      expect(editingCalls().last, false);
      binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(editingCalls().last, true);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Добавить назначение'), findsOneWidget);
      expect(editingCalls().last, false);
      calls.clear();
      binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(editingCalls(), isEmpty);
      expect(calls.where((call) => call.method == 'save'), isEmpty);
    });
  }
  testWidgets(
    'master switch waits for native save; failure does not claim enabled',
    (tester) async {
      await open(tester, mainMenu: true);
      config = config.replace(const RemoteMapping(keyCode: 190)).copyWith(volumeMode: 'repeat');
      failSave = true;
      await tester.tap(find.text('Включить переназначение'));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<RoundedSwitchListTile>(
              find.byType(RoundedSwitchListTile).first,
            )
            .value,
        isFalse,
      );
      expect(config.enabled, isFalse);
      failSave = false;
      await tester.tap(find.text('Включить переназначение'));
      await tester.pumpAndSettle();
      expect(config.enabled, isTrue);
      expect(config.bindings.single.keyCode, 190);
      expect(config.volumeMode, 'repeat');
      expect(calls.map((c) => c.method), ['info', 'setEnabled', 'setEnabled']);
    },
  );
  testWidgets('learning TCL Home saves its OEM code and default Home action', (
    tester,
  ) async {
    await open(tester);
    await tester.tap(find.text('Добавить назначение'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Назначить кнопку').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Захватить'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ОК'));
    await tester.pumpAndSettle();
    expect(find.text('TCL Home (4137)'), findsOneWidget);
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(config.bindings.single.keyCode, 4137);
    expect(config.bindings.single.action, 'home');
    expect(config.enabled, isFalse);
  });
  testWidgets('individual switch and deletion preserve other mappings', (
    tester,
  ) async {
    config = const RemoteMappingConfiguration(
      enabled: true,
      bindings: [
        RemoteMapping(keyCode: 190),
        RemoteMapping(keyCode: 4137, action: 'back'),
      ],
    );
    await open(tester);
    await tester.tap(find.text('YouTube'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Включить переназначение'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(
      config.bindings.firstWhere((item) => item.keyCode == 190).enabled,
      isFalse,
    );
    expect(config.enabled, isTrue);
    await tester.tap(find.text('YouTube'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Удалить'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Удалить'));
    await tester.pumpAndSettle();
    expect(config.bindings, hasLength(2));
    await tester.tap(find.widgetWithText(LauncherDialogButton, 'Удалить'));
    await tester.pumpAndSettle();
    expect(config.bindings.single.keyCode, 4137);
  });

  testWidgets(
    'hold can share a button and be deleted without removing short press',
    (tester) async {
      config = const RemoteMappingConfiguration(
        enabled: true,
        bindings: [RemoteMapping(keyCode: 4137)],
      );
      await open(tester);
      await tester.tap(find.text('Добавить назначение'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Тип нажатия'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Удержание'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Назначить кнопку').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Захватить'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('ОК'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Сохранить'));
      await tester.pumpAndSettle();
      expect(config.bindings.map((item) => item.slot).toSet(), {
        '4137:press',
        '4137:hold',
      });
      await tester.tap(find.text('TCL Home — Удержание'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Удалить'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Удалить'));
      await tester.pumpAndSettle();
      expect(
        find.text('Удалить назначение «TCL Home — Удержание»?'),
        findsOneWidget,
      );
      expect(config.bindings, hasLength(2));
      await tester.tap(find.widgetWithText(LauncherDialogButton, 'Удалить'));
      await tester.pumpAndSettle();
      expect(config.bindings.single.slot, '4137:press');
    },
  );
  testWidgets(
    'delete cancellation and Back preserve assignment and editor draft',
    (tester) async {
      config = const RemoteMappingConfiguration(
        enabled: true,
        bindings: [RemoteMapping(keyCode: 190, name: 'Видео')],
      );
      await open(tester);
      await tester.tap(find.text('Видео'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Имя'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Новое имя');
      await tester.tap(find.widgetWithText(LauncherDialogButton, 'Сохранить'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Удалить'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Удалить'));
      await tester.pumpAndSettle();
      expect(find.text('Удалить назначение «Видео»?'), findsOneWidget);
      expect(Focus.of(tester.element(find.text('Отмена'))).hasFocus, isTrue);
      expect(calls.where((call) => call.method == 'save'), isEmpty);
      await tester.tap(find.text('Отмена'));
      await tester.pumpAndSettle();
      expect(find.text('Новое имя'), findsOneWidget);
      expect(config.bindings.single.name, 'Видео');
      await tester.ensureVisible(find.text('Удалить'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Удалить'));
      await tester.pumpAndSettle();
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(LauncherAlertDialog), findsNothing);
      expect(find.text('Новое имя'), findsOneWidget);
      expect(calls.where((call) => call.method == 'save'), isEmpty);
      expect(config.enabled, isTrue);
      expect(config.bindings.single.keyCode, 190);
    },
  );

  testWidgets('failed confirmed deletion keeps editor and can be retried', (
    tester,
  ) async {
    config = const RemoteMappingConfiguration(
      enabled: true,
      bindings: [RemoteMapping(keyCode: 190)],
    );
    await open(tester);
    await tester.tap(find.text('YouTube'));
    await tester.pumpAndSettle();
    failSave = true;
    await tester.ensureVisible(find.text('Удалить'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Удалить'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(LauncherDialogButton, 'Удалить'));
    await tester.pumpAndSettle();
    expect(config.bindings.single.keyCode, 190);
    expect(find.text('Сохранить'), findsOneWidget);
    expect(calls.where((call) => call.method == 'save'), hasLength(1));
    failSave = false;
    await tester.ensureVisible(find.text('Удалить'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Удалить'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(LauncherDialogButton, 'Удалить'));
    await tester.pumpAndSettle();
    expect(config.bindings, isEmpty);
    expect(find.text('Добавить назначение'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('reset is explicit and cancel preserves saved rules', (
    tester,
  ) async {
    config = const RemoteMappingConfiguration(
      enabled: true,
      bindings: [RemoteMapping(keyCode: 190)],
    );
    await open(tester);
    await tester.tap(find.text('Сбросить назначения'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Отмена'));
    await tester.pumpAndSettle();
    expect(config.enabled, isTrue);
    expect(config.bindings, hasLength(1));
    await tester.tap(find.text('Сбросить назначения'));
    await tester.pumpAndSettle();
    await tester.tap(
      find.widgetWithText(LauncherDialogButton, 'Сбросить назначения'),
    );
    await tester.pumpAndSettle();
    expect(config.enabled, isFalse);
    expect(config.bindings, isEmpty);
  });
  testWidgets('conflict preserves editor values and can be corrected to hold', (
    tester,
  ) async {
    config = const RemoteMappingConfiguration(
      bindings: [RemoteMapping(keyCode: 4137)],
    );
    await open(tester);
    await tester.tap(find.text('Добавить назначение'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Назначить кнопку').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Захватить'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ОК'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(find.textContaining('уже назначена'), findsOneWidget);
    expect(find.text('TCL Home (4137)'), findsOneWidget);
    expect(calls.where((call) => call.method == 'save'), isEmpty);
    await tester.tap(find.text('Тип нажатия'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Удержание'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(config.bindings.map((item) => item.slot).toSet(), {
      '4137:press',
      '4137:hold',
    });
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets(
    'editing changes name key trigger and action; failed save keeps draft',
    (tester) async {
      config = const RemoteMappingConfiguration(
        enabled: true,
        bindings: [RemoteMapping(keyCode: 190), RemoteMapping(keyCode: 164)],
      );
      await open(tester);
      await tester.tap(find.text('YouTube'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Имя'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Моя кнопка');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      final saveName = find.widgetWithText(LauncherDialogButton, 'Сохранить');
      expect(
        tester.widget<LauncherDialogButton>(saveName).focusNode?.hasPrimaryFocus,
        isTrue,
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Назначить кнопку').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Захватить'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('ОК'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Тип нажатия'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Удержание'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Действие').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Назад'));
      await tester.pumpAndSettle();
      await confirmChoice(tester);
      await tester.pumpAndSettle();
      failSave = true;
      await tester.tap(find.text('Сохранить'));
      await tester.pumpAndSettle();
      expect(find.text('Моя кнопка'), findsOneWidget);
      expect(find.text('TCL Home (4137)'), findsOneWidget);
      expect(config.bindings.first.keyCode, 190);
      failSave = false;
      await tester.tap(find.text('Сохранить'));
      await tester.pumpAndSettle();
      final edited = config.bindings.firstWhere((item) => item.keyCode == 4137);
      expect(edited.name, 'Моя кнопка');
      expect(edited.trigger, 'hold');
      expect(edited.action, 'back');
      expect(config.bindings.map((item) => item.keyCode).toSet(), {164, 4137});
      await tester.pump(const Duration(seconds: 5));
    },
  );

  testWidgets(
    'missing button and empty application list cannot save an invalid assignment',
    (tester) async {
      await open(tester);
      await tester.tap(find.text('Добавить назначение'));
      await tester.pumpAndSettle();
      expect(find.text('Название кнопки'), findsOneWidget);
      await tester.tap(find.text('Сохранить'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Кнопка не назначена.'), findsOneWidget);
      expect(calls.where((c) => c.method == 'save'), isEmpty);
      await tester.tap(find.text('Назначить кнопку').first);
      await tester.pumpAndSettle();
      expect(calls.where((c) => c.method == 'learn'), isEmpty);
      await tester.tap(find.text('Захватить'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('ОК'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Действие').last);
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(tester.element(find.byType(RemoteActionPicker)))!;
      await tester.tap(find.text(l.applications));
      await tester.pumpAndSettle();
      expect(find.text(l.autoLaunchUnavailable), findsOneWidget);
      await tester.tap(find.widgetWithText(LauncherDialogButton, l.cancel));
      await tester.pumpAndSettle();
      expect(find.text(l.homeButtonFix), findsOneWidget);
      expect(calls.where((c) => c.method == 'save'), isEmpty);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    },
  );

  testWidgets('capture failures allow retry and Home requires hold', (
    tester,
  ) async {
    config = const RemoteMappingConfiguration(
      bindings: [RemoteMapping(keyCode: 190)],
    );
    await open(tester);
    await tester.tap(find.text('YouTube'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Назначить кнопку').first);
    await tester.pumpAndSettle();
    learn = () async => null;
    await tester.tap(find.text('Захватить'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Кнопка не захвачена.'), findsOneWidget);
    expect(find.text('Захваченная кнопка: YouTube (190)'), findsOneWidget);
    learn = () async => throw PlatformException(code: 'permission_denied');
    await tester.tap(find.text('Захватить'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Не удалось захватить кнопку.'), findsOneWidget);
    expect(find.text('Захваченная кнопка: YouTube (190)'), findsOneWidget);
    learn = () async => 3;
    await tester.tap(find.text('Захватить'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ОК'));
    await tester.pumpAndSettle();
    expect(find.text('Удержание'), findsOneWidget);
    await tester.tap(find.text('Тип нажатия'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Короткое нажатие'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(
      find.text('Для Home выберите тип нажатия «Удержание».'),
      findsOneWidget,
    );
    expect(config.bindings.single.keyCode, 190);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  for (final target in ['', 'http://example.org/invalid']) {
    testWidgets('webhook validation identifies empty or invalid URL: $target', (
      tester,
    ) async {
      config = RemoteMappingConfiguration(
        bindings: [
          RemoteMapping(keyCode: 190, action: 'webhook', target: target),
        ],
      );
      await open(tester);
      await tester.tap(find.text('YouTube'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Сохранить'));
      await tester.pumpAndSettle();
      expect(
        find.textContaining(
          target.isEmpty ? 'Введите Webhook URL' : 'Неверный Webhook URL.',
        ),
        findsOneWidget,
      );
      expect(calls.where((c) => c.method == 'save'), isEmpty);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    });
  }

  for (final action in ['webhook','adb_shell']) {
    testWidgets('$action up and down traverse the parameter column and common footer', (tester) async {
      final target = action == 'webhook' ? 'https://example.org/original' : 'echo demo';
      config = RemoteMappingConfiguration(bindings: [RemoteMapping(keyCode: 190, action: action, target: target)]);
      await open(tester);
      await tester.tap(find.text('YouTube'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Действие').last);
      await tester.pumpAndSettle();
      final picker = find.byType(RemoteActionPicker);
      tester.view.physicalSize = const Size(960, 540);
      await tester.pumpAndSettle();
      final field = tester.widget<TextField>(find.descendant(of: picker, matching: find.byType(TextField))).focusNode!;
      final l = AppLocalizations.of(tester.element(picker))!;
      FocusNode tile(String title) => tester.widget<FocusableSettingsTile>(
        find.descendant(of: picker, matching: find.widgetWithText(FocusableSettingsTile, title))).focusNode!;
      final importNode = tile(action == 'webhook' ? l.remoteMappingImport : l.remoteMappingAdbImport);
      final help = tile(action == 'webhook' ? l.importAction : l.settingsHelp);
      final save = tester.widget<LauncherDialogButton>(find.descendant(of: picker,
        matching: find.widgetWithText(LauncherDialogButton,l.save))).focusNode!;
      expect(field.hasFocus,isTrue);
      for (final (key, node) in [
        (LogicalKeyboardKey.arrowUp, field),
        (LogicalKeyboardKey.arrowDown, importNode),
        (LogicalKeyboardKey.arrowDown, help),
        (LogicalKeyboardKey.arrowDown, save),
        (LogicalKeyboardKey.arrowUp, help),
        (LogicalKeyboardKey.arrowUp, importNode),
        (LogicalKeyboardKey.arrowUp, field),
      ]) {
        await tester.sendKeyEvent(key);
        await tester.pumpAndSettle();
        expect(node.hasFocus, isTrue, reason: '$action: $key');
        expect(picker, findsOneWidget);
      }
    });
  }

  testWidgets('Webhook opens inline and Back discards invalid input and restores action focus', (tester) async {
    const savedUrl = 'https://example.org/original';
    config = const RemoteMappingConfiguration(bindings: [
      RemoteMapping(keyCode: 190, action: 'webhook', target: savedUrl),
    ]);
    await open(tester);
    await tester.tap(find.text('YouTube'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Действие').last);
    await tester.pumpAndSettle();
    final picker = find.byType(RemoteActionPicker);
    final field = find.descendant(of: picker, matching: find.byType(TextField));
    expect(tester.widget<TextField>(field).focusNode!.hasFocus, isTrue);
    expect(tester.widget<TextField>(field).readOnly, isTrue);
    tester.testTextInput.log.clear();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(field).readOnly, isFalse);
    expect(tester.testTextInput.log.where((c) => c.method == 'TextInput.show'),
        hasLength(1));
    await tester.enterText(field, 'invalid');
    await tester.tap(find.descendant(of: picker, matching: find.text('Сохранить')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Неверный Webhook URL.'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(picker, findsOneWidget);
    expect(field, findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(field).controller!.text, savedUrl);
    await tester.tap(find.descendant(of: picker, matching: find.text('Отмена')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(config.bindings.single.target, savedUrl);
  });

  testWidgets('capture repeats and cancel or Back preserve the editor button', (
    tester,
  ) async {
    config = const RemoteMappingConfiguration(
      bindings: [RemoteMapping(keyCode: 190)],
    );
    await open(tester);
    await tester.tap(find.text('YouTube'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Назначить кнопку').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Захватить'));
    await tester.pumpAndSettle();
    expect(find.text('Захваченная кнопка: TCL Home (4137)'), findsOneWidget);
    final ok = find.widgetWithText(TextButton, 'ОК');
    expect(tester.widget<TextButton>(ok).focusNode?.hasPrimaryFocus, isTrue);
    learn = () async => 164;
    await tester.tap(find.text('Захватить'));
    await tester.pumpAndSettle();
    expect(find.text('Захваченная кнопка: Mute (164)'), findsOneWidget);
    expect(tester.widget<TextButton>(ok).focusNode?.hasPrimaryFocus, isTrue);
    await tester.tap(find.text('Отмена'));
    await tester.pumpAndSettle();
    expect(find.text('YouTube (190)'), findsOneWidget);
    await tester.tap(find.text('Назначить кнопку').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Захватить'));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('YouTube (190)'), findsOneWidget);
    await tester.tap(find.text('Назначить кнопку').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Захватить'));
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.text('Mute (164)'), findsOneWidget);
    expect(config.bindings.single.keyCode, 190);
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(config.bindings.single.keyCode, 164);
  });

  testWidgets('closing active capture cancels and ignores a late response', (
    tester,
  ) async {
    final pending = Completer<int?>();
    learn = () => pending.future;
    await open(tester);
    await tester.tap(find.text('Добавить назначение'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Назначить кнопку').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Захватить'));
    await tester.pump();
    expect(
      tester
          .widget<LauncherDialogButton>(
            find.widgetWithText(LauncherDialogButton, 'ОК'),
          )
          .onPressed,
      isNull,
    );
    await tester.tap(find.text('Отмена'));
    await tester.pumpAndSettle();
    expect(calls.last.method, 'cancelLearn');
    pending.complete(4137);
    await tester.pumpAndSettle();
    expect(find.text('TCL Home (4137)'), findsNothing);
    expect(config.bindings, isEmpty);
  });

  testWidgets('service unavailable gives an actionable capture error', (
    tester,
  ) async {
    connected = false;
    await open(tester);
    await tester.tap(find.text('Добавить назначение'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Назначить кнопку'));
    await tester.pumpAndSettle();
    expect(find.textContaining('подключите службу'), findsOneWidget);
    expect(calls.where((c) => c.method == 'learn'), isEmpty);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets(
    'webhook import strips line breaks, masks URL and preserves draft on failure or cancel',
    (tester) async {
      const old = 'https://example.org/old';
      config = const RemoteMappingConfiguration(
        bindings: [RemoteMapping(keyCode: 190, action: 'webhook', target: old)],
      );
      const files = MethodChannel('me.efesser.flauncher/method');
      final directory = (await tester.runAsync(
        () => Directory.systemTemp.createTemp('webhook-test-'),
      ))!;
      addTearDown(
        () => tester.runAsync(() => directory.delete(recursive: true)),
      );
      String? selected;
      binding.defaultBinaryMessenger.setMockMethodCallHandler(files, (
        call,
      ) async {
        if (call.method == 'filePickerAvailable') return true;
        if (call.method == 'pickWebhookDocument') return selected;
        return null;
      });
      addTearDown(
        () => binding.defaultBinaryMessenger.setMockMethodCallHandler(
          files,
          null,
        ),
      );
      await open(tester);
      await tester.tap(find.text('YouTube'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Действие').last);
      await tester.pumpAndSettle();
      Future<void> import() async {
        expect(find.byType(RemoteActionPicker), findsOneWidget);
        expect(find.byType(LauncherAlertDialog), findsNothing);
        final importTile = find.widgetWithText(FocusableSettingsTile, 'Импортировать URL из файла');
        await tester.tap(importTile);
        await tester.pumpAndSettle();
        await tester.runAsync(() => tester.tap(find.text('Внешний проводник')));
        final timeout = Stopwatch()..start();
        await tester.pump();
        while (tester.widget<FocusableSettingsTile>(importTile).busy) {
          if (timeout.elapsed > const Duration(seconds: 5)) {
            fail('Webhook import did not finish');
          }
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 10)));
          await tester.pump();
        }
        await tester.pumpAndSettle();
      }

      await import(); // cancellation
      selected = '${directory.path}/missing.txt';
      await import();
      expect(find.textContaining('Не удалось прочитать файл.'), findsOneWidget);
      final oversized = File('${directory.path}/large.txt');
      await tester.runAsync(
        () => oversized.writeAsString('x' * (64 * 1024 + 1)),
      );
      selected = oversized.path;
      await import();
      expect(await tester.runAsync(() => oversized.exists()), isFalse);
      final invalid = File('${directory.path}/invalid.txt');
      await tester.runAsync(
        () => invalid.writeAsString('curl https://example.org/api'),
      );
      selected = invalid.path;
      await import();
      expect(await tester.runAsync(() => invalid.exists()), isFalse);
      expect(find.textContaining('В файле должен быть только'), findsOneWidget);
      await tester.tap(find.widgetWithText(LauncherDialogButton, 'Сохранить').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Сохранить'));
      await tester.pumpAndSettle();
      expect(config.bindings.single.target, old);
      await tester.tap(find.text('YouTube'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Действие').last);
      await tester.pumpAndSettle();
      final valid = File('${directory.path}/valid.txt');
      await tester.runAsync(
        () =>
            valid.writeAsString('https://example.org/\r\napi/webhook/secret\n'),
      );
      selected = valid.path;
      await import();
      expect(await tester.runAsync(() => valid.exists()), isFalse);
      final field = tester.widget<TextField>(find.byType(TextField));
      expect(field.obscureText, isTrue);
      expect(field.controller!.text, 'https://example.org/api/webhook/secret');
      await tester.tap(find.widgetWithText(LauncherDialogButton, 'Сохранить').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Сохранить'));
      await tester.pumpAndSettle();
      expect(
        config.bindings.single.target,
        'https://example.org/api/webhook/secret',
      );
      await tester.pump(const Duration(seconds: 5));
    },
  );

  testWidgets('TCL guide is a distinct action on supported devices', (
    tester,
  ) async {
    tvActions = {'live_tv', 'tcl_epg'};
    config = const RemoteMappingConfiguration(
      bindings: [RemoteMapping(keyCode: 190)],
    );
    await open(tester);
    await tester.tap(find.text('YouTube'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Действие').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Телевизор'));
    await tester.pumpAndSettle();
    expect(find.text('Открыть эфирное ТВ'), findsOneWidget);
    await tester.tap(find.text('Телепрограмма TCL'));
    await tester.pumpAndSettle();
    await confirmChoice(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(config.bindings.single.action, 'tcl_epg');
    expect(config.bindings.single.target, isEmpty);
  });

  testWidgets(
    'ADB command is entered or imported into the draft before saving',
    (tester) async {
      config = const RemoteMappingConfiguration(
        bindings: [RemoteMapping(keyCode: 190)],
      );
      await open(tester);
      await tester.tap(find.text('YouTube'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Действие').last);
      await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Автоматизация'));
    await tester.tap(find.text('Автоматизация'));
    await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Команда ADB'));
      await tester.tap(find.text('Команда ADB'));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();
      expect(find.descendant(of: find.byType(RemoteActionPicker), matching: find.byType(TextField)), findsOneWidget);
      expect(find.byType(LauncherAlertDialog), findsNothing);
      await tester.enterText(
        find.byType(TextField),
        'adb shell echo "hello world"',
      );
      expect(config.bindings.single.action, 'home');
      await tester.tap(find.widgetWithText(LauncherDialogButton, 'Сохранить').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Сохранить'));
      await tester.pumpAndSettle();
      expect(config.bindings.single.target, 'echo "hello world"');

      const files = MethodChannel('me.efesser.flauncher/method');
      final directory = (await tester.runAsync(
        () => Directory.systemTemp.createTemp('adb-import-'),
      ))!;
      addTearDown(
        () => tester.runAsync(() => directory.delete(recursive: true)),
      );
      final script = File('${directory.path}/command.sh');
      await tester.runAsync(
        () => script.writeAsString('\uFEFFadb shell true\r\necho "a b"\r\n'),
      );
      binding.defaultBinaryMessenger.setMockMethodCallHandler(files, (
        call,
      ) async {
        return switch (call.method) {
          'filePickerAvailable' => true,
          'pickAdbCommandDocument' => script.path,
          _ => null,
        };
      });
      addTearDown(
        () => binding.defaultBinaryMessenger.setMockMethodCallHandler(
          files,
          null,
        ),
      );
      await tester.tap(find.text('YouTube'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Действие').last);
      await tester.pumpAndSettle();
    final importTile = find.widgetWithText(
        FocusableSettingsTile,
        'Импортировать команду из файла',
      );
    await tester.tap(importTile);
      await tester.pumpAndSettle();
      await tester.runAsync(() => tester.tap(find.text('Внешний проводник')));
      final timeout = Stopwatch()..start();
      await tester.pump();
    while (tester.widget<FocusableSettingsTile>(importTile).busy) {
      if (timeout.elapsed > const Duration(seconds: 5)) {
          fail('ADB command import did not finish');
      }
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
        await tester.pump();
      }
      await tester.pumpAndSettle();
      expect(await tester.runAsync(() => script.exists()), isFalse);
      expect(config.bindings.single.target, 'echo "hello world"');
      await tester.tap(find.widgetWithText(LauncherDialogButton, 'Сохранить').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Сохранить'));
      await tester.pumpAndSettle();
      expect(config.bindings.single.action, 'adb_shell');
      expect(config.bindings.single.target, 'true\necho "a b"\n');
    },
  );

  test('text import accepts only a URL and removes line breaks', () {
    expect(
      remoteWebhookFromText('\uFEFFhttps://example.org/\r\napi/webhook/x\n'),
      'https://example.org/api/webhook/x',
    );
    for (final value in [
      '',
      'curl https://example.org/x',
      'POST https://example.org/x',
      'https://example.org/x extra',
      'http://example.org/x',
      'not a url',
      'https://example.org/x#fragment',
    ]) {
      expect(remoteWebhookFromText(value), isNull, reason: value);
    }
    expect(remoteWebhookFromText("https://example.org/${'a' * 4096}"), isNull);
  });

  test('UI rejects insecure public HTTP and accepts local HA webhook before leaving editor', () {
    expect(
      remoteWebhookValid('http://192.168.1.2:8123/api/webhook/secret'),
      isTrue,
    );
    expect(
      remoteWebhookValid('https://example.org/api/webhook/secret'),
      isTrue,
    );
    expect(remoteWebhookValid('http://example.org/secret'), isFalse);
    expect(
      remoteWebhookValid('https://user:password@example.org/secret'),
      isFalse,
    );
    expect(remoteWebhookValid('https://example.org/secret#fragment'), isFalse);
  });
}
