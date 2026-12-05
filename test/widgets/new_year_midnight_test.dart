import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/providers/new_year_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/widgets/new_year_midnight.dart';
import 'package:flauncher/widgets/settings/new_year_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<NewYearService> openHome(
    WidgetTester tester,
    DateTime Function() now, {
    bool preview = false,
    bool reduced = false,
    String mode = 'calendar',
  }) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    SharedPreferences.setMockInitialValues({
      'new_year_appearance_v1': '{"mode":"$mode"}',
    });
    final prefs = await SharedPreferences.getInstance();
    final holiday = NewYearService(prefs, clock: now, forceAlwaysOn: preview);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => holiday, lazy: false),
          ChangeNotifierProvider(create: (_) => SettingsService(prefs)),
        ],
        child: MaterialApp(
          locale: const Locale('ru'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Builder(
            builder: (context) => MediaQuery(
              data: MediaQuery.of(context).copyWith(disableAnimations: reduced),
              child: Scaffold(
                body: Stack(
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const Scaffold(body: NewYearPage()),
                        ),
                      ),
                      child: const Text('Settings'),
                    ),
                    const Positioned.fill(child: NewYearMidnight()),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    return holiday;
  }

  Finder getSparks() => find.descendant(
    of: find.byType(NewYearMidnight),
    matching: find.byWidgetPredicate(
      (w) => w is CustomPaint && w.painter != null,
    ),
  );

  testWidgets(
    'calendar countdown, one celebration, expiry and clock rollback',
    (tester) async {
      final start = tester.binding.clock.now();
      final cues = <String>[];
      const channel = MethodChannel('me.efesser.flauncher/method');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'newYearSound') {
          cues.add(call.arguments['cue'] as String);
        }
        return null;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      var base = DateTime(2026, 12, 31, 23, 59, 49);
      final holiday = await openHome(
        tester,
        () => base.add(tester.binding.clock.now().difference(start)),
      );
      expect(find.text('10'), findsNothing);
      for (var n = 10; n > 0; n--) {
        await tester.pump(const Duration(seconds: 1));
        expect(find.text('До Нового года осталось…'), findsOneWidget);
        final digit = tester.widget<Text>(find.text('$n'));
        expect(digit.style!.fontFamily, 'Medeo Serif');
        expect(digit.style!.decoration, TextDecoration.none);
        expect(getSparks(), n <= 2 ? findsOneWidget : findsNothing);
        holiday.refreshClock();
        await tester.pump();
        expect(cues, List.filled(11 - n, 'tick'));
      }
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('С Новым годом!'), findsOneWidget);
      expect(getSparks(), findsOneWidget);
      expect(holiday.celebrated(2027), isTrue);
      expect(find.text('До Нового года осталось…'), findsNothing);
      expect(cues, [...List.filled(10, 'tick'), 'finale']);
      await tester.pump(NewYearService.celebration);
      expect(find.text('С Новым годом!'), findsNothing);
      expect(cues.last, 'stop');
      base = base.subtract(const Duration(seconds: 14));
      holiday.refreshClock();
      await tester.pump();
      expect(find.text('7'), findsNothing);
      await tester.pump(const Duration(seconds: 10));
      expect(find.text('С Новым годом!'), findsNothing);
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets('clock change, missed midnight while asleep, and disabled mode', (
    tester,
  ) async {
    final start = tester.binding.clock.now();
    var base = DateTime(2026, 12, 31, 22, 59, 58);
    final holiday = await openHome(
      tester,
      () => base.add(tester.binding.clock.now().difference(start)),
    );
    base = base.add(const Duration(hours: 1));
    holiday.refreshClock();
    await tester.pump();
    expect(find.text('2'), findsOneWidget);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pump(const Duration(seconds: 3));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(find.text('С Новым годом!'), findsNothing);
    expect(holiday.celebrated(2027), isFalse);
    await holiday.setMode(HolidayMode.off);
    base = base.subtract(const Duration(seconds: 3));
    holiday.refreshClock();
    await tester.pump();
    expect(find.text('2'), findsNothing);
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('С Новым годом!'), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
    'covering Home cancels the real countdown; ordinary settings omit preview',
    (tester) async {
      final start = tester.binding.clock.now();
      final holiday = await openHome(
        tester,
        () => DateTime(
          2026,
          12,
          31,
          23,
          59,
          58,
        ).add(tester.binding.clock.now().difference(start)),
      );
      expect(find.text('2'), findsOneWidget);
      await tester.tap(find.text('Settings'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Сбросить настройки этого раздела'),
        350,
      );
      expect(find.text('Показать новогоднюю полночь'), findsNothing);
      await tester.pump(const Duration(seconds: 3));
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(holiday.celebrated(2027), isFalse);
      expect(find.text('С Новым годом!'), findsNothing);
      await tester.pumpWidget(const SizedBox());
    },
  );

  for (final reduced in [false, true]) {
    testWidgets(
      'test settings replay the midnight scene; reduced motion=$reduced',
      (tester) async {
        final start = tester.binding.clock.now();
        final holiday = await openHome(
          tester,
          () => DateTime(
            2026,
            7,
          ).add(tester.binding.clock.now().difference(start)),
          preview: true,
          reduced: reduced,
        );
        for (var attempt = 0; attempt < 2; attempt++) {
          await tester.tap(find.text('Settings'));
          await tester.pumpAndSettle();
          final button = find.text('Показать новогоднюю полночь');
          await tester.scrollUntilVisible(button, 350);
          await tester.ensureVisible(button);
          Focus.of(tester.element(button)).requestFocus();
          await tester.pump();
          await tester.sendKeyEvent(LogicalKeyboardKey.enter);
          await tester.pumpAndSettle();
          expect(find.byType(NewYearPage), findsNothing);
          expect(find.text('10'), findsOneWidget);
          await tester.pump(NewYearService.countdown);
          expect(find.text('С Новым годом!'), findsOneWidget);
          expect(getSparks(), reduced ? findsNothing : findsOneWidget);
          await tester.pump(NewYearService.celebration);
          expect(find.text('С Новым годом!'), findsNothing);
          expect(holiday.celebrated(2027), isFalse);
        }
        await tester.pumpWidget(const SizedBox());
      },
    );
  }
}
