import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/widgets/settings/memory_settings_page.dart';
import 'package:flauncher/widgets/settings/settings_choice_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets(
    'memory saving locks RAM but keeps disk editable and preserves disabled caches',
    (tester) async {
      SharedPreferences.setMockInitialValues({
        'poster_cache_watch_next_disk': 128,
      });
      final settings = SettingsService(await SharedPreferences.getInstance());
      addTearDown(settings.dispose);
      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: settings,
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (_, child) => Material(child: child),
            routes: {
              MemorySettingsPage.routeName: (_) => const MemorySettingsPage(),
            },
            home: const Scaffold(body: MemorySettingsSection()),
          ),
        ),
      );
      Future<void> open(String label) async {
        final text = find.text(label);
        await tester.ensureVisible(text);
        await tester.pumpAndSettle();
        await tester.tap(text);
        await tester.pumpAndSettle();
      }

      await tester.pumpAndSettle();
      await open('Memory saving');
      expect(settings.memorySaverEnabled, isTrue);
      await open('Limits and caches');
      await open('Continue Watching');
      final choices = tester
          .widgetList<SettingsChoiceTile<int>>(
            find.byType(SettingsChoiceTile<int>),
          )
          .toList();
      expect(choices.map((tile) => tile.value), [1, 128]);
      expect(choices.map((tile) => tile.enabled), [false, true]);
      await open('Poster cache in RAM');
      expect(find.byType(Dialog), findsNothing);
      await open('Poster cache on disk');
      await open('Off');
      expect(settings.memoryLimit(MemoryLimit.watchDisk), 0);
      expect(find.byType(Dialog), findsNothing);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await open('Memory saving');
      await open('Limits and caches');
      await open('Continue Watching');
      expect(find.text('Off'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      final decoded = find.text('Decoded app and interface images');
      await tester.scrollUntilVisible(decoded, 150);
      await open('Decoded app and interface images');
      expect(find.byType(Dialog), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Decoded posters'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('How caches work'), 140);
      await open('How caches work');
      expect(find.textContaining('Disk copies survive'), findsOneWidget);
    },
  );
}
