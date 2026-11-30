import 'package:flauncher/providers/appearance_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/widgets/rounded_switch_list_tile.dart';
import 'package:flauncher/widgets/settings/settings_style_page.dart';
import 'package:flauncher/widgets/settings/settings_page_layout.dart';
import 'package:flauncher/widgets/settings/focusable_settings_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('OK enables wrap from the settings style page', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final service = AppearanceService(prefs);
    final settings = SettingsService(prefs);
    addTearDown(service.dispose);
    addTearDown(settings.dispose);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: service),
          ChangeNotifierProvider.value(value: settings),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: SettingsStylePage()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final label = find.text('Wrap settings navigation');
    final toggle = find.ancestor(
      of: label,
      matching: find.byType(RoundedSwitchListTile),
    );
    expect(tester.widget<RoundedSwitchListTile>(toggle).value, isFalse);
    Focus.of(tester.element(label)).requestFocus();
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(tester.widget<RoundedSwitchListTile>(toggle).value, isTrue);
    expect(service.appearance.settingsWrapNavigation, isTrue);
  });

  for (final fixedEnds in [false, true]) {
    testWidgets('vertical wrap on a lazy page with fixed ends $fixedEnds', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final service = AppearanceService(prefs);
      addTearDown(service.dispose);
      Widget row(String label) =>
          FocusableSettingsTile(title: Text(label), onPressed: () {});
      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: service,
          child: MaterialApp(
            home: Scaffold(
              body: SettingsPageLayout(
                title: const Text('Settings'),
                header: fixedEnds ? row('Header') : null,
                footer: fixedEnds ? row('Footer') : null,
                child: ListView.builder(
                  itemCount: 80,
                  itemBuilder: (_, i) => row('Row $i'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final first = fixedEnds ? 'Header' : 'Row 0';
      final last = fixedEnds ? 'Footer' : 'Row 79';
      Future<void> press(LogicalKeyboardKey key, String label) async {
        await tester.sendKeyEvent(key);
        await tester.pumpAndSettle();
        expect(
          Focus.of(tester.element(find.text(label))).hasPrimaryFocus,
          isTrue,
          reason: 'Expected $label after ${key.keyLabel}',
        );
      }

      await press(LogicalKeyboardKey.arrowUp, first);
      await service.set('settingsWrapNavigation', true);
      await tester.pumpAndSettle();
      final restored = AppearanceService(prefs);
      addTearDown(restored.dispose);
      expect(restored.appearance.settingsWrapNavigation, isTrue);
      await press(LogicalKeyboardKey.arrowLeft, first);
      await press(LogicalKeyboardKey.arrowUp, last);
      await press(LogicalKeyboardKey.arrowDown, first);
      await press(LogicalKeyboardKey.arrowDown, fixedEnds ? 'Row 0' : 'Row 1');
      await press(LogicalKeyboardKey.arrowUp, first);
      await service.resetFields(['settingsWrapNavigation']);
      await press(LogicalKeyboardKey.arrowUp, first);
    });
  }

  testWidgets('wrap finds the last enabled row before a lazy text-only tail', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final service = AppearanceService(await SharedPreferences.getInstance());
    addTearDown(service.dispose);
    await service.set('settingsWrapNavigation', true);
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: service,
        child: MaterialApp(
          home: Scaffold(
            body: SettingsPageLayout(
              title: const Text('Settings'),
              child: ListView.builder(
                itemCount: 60,
                itemExtent: 100,
                itemBuilder: (_, i) => i < 20
                    ? FocusableSettingsTile(
                        title: Text('Row $i'),
                        onPressed: () {},
                      )
                    : Text('Description $i'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(
      Focus.of(tester.element(find.text('Row 19'))).hasPrimaryFocus,
      isTrue,
    );
  });

  testWidgets('offscreen focus returns to the nearest visible row upwards', (tester) async {
    final nodes = List.generate(15, (_) => FocusNode());
    addTearDown(() { for (final node in nodes) { node.dispose(); } });
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: SizedBox(
      height: 300,
      child: SettingsPageLayout(title: const Text('Page'), child: SingleChildScrollView(
        child: Column(children: [for (var i = 0; i < nodes.length; i++)
          FocusableSettingsTile(focusNode: nodes[i], title: Text('Row $i'), onPressed: () {}),
        ]),
      )),
    ))));
    await tester.pumpAndSettle();
    nodes.last.requestFocus();
    await tester.pumpAndSettle();
    final scroll = tester.state<ScrollableState>(find.byType(Scrollable));
    scroll.position.jumpTo(0);
    await tester.pump();
    final viewport = tester.getRect(find.byType(SingleChildScrollView));
    final nearest = nodes.lastWhere((node) => node.rect.overlaps(viewport));
    expect(nearest, isNot(nodes.first));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(nearest.hasPrimaryFocus, isTrue);
  });

  testWidgets('entry focuses first control despite later autofocus', (
    tester,
  ) async {
    final first = FocusNode();
    final last = FocusNode();
    addTearDown(first.dispose);
    addTearDown(last.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SettingsPageLayout(
            title: const Text('Menu'),
            child: ListView(
              children: [
                FocusableSettingsTile(
                  focusNode: first,
                  title: const Text('First'),
                  onPressed: () {},
                ),
                FocusableSettingsTile(
                  focusNode: last,
                  autofocus: true,
                  title: const Text('Last'),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(first.hasFocus, isTrue);
  });
  testWidgets('remote reads text before, between and after controls', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(350, 400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final first = FocusNode();
    final last = FocusNode();
    addTearDown(first.dispose);
    addTearDown(last.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SettingsPageLayout(
            title: const Text('Настройки'),
            child: ListView(
              children: [
                const SizedBox(height: 250, child: Text('Вводное пояснение')),
                FocusableSettingsTile(
                  focusNode: first,
                  autofocus: true,
                  title: const Text('Первая кнопка'),
                  onPressed: () {},
                ),
                const SizedBox(
                  height: 650,
                  child: Text('Пояснение между кнопками'),
                ),
                FocusableSettingsTile(
                  focusNode: last,
                  title: const Text('Последняя кнопка'),
                  onPressed: () {},
                ),
                const SizedBox(
                  height: 650,
                  child: Text('Заключительное пояснение'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Первая кнопка'));
    first.requestFocus();
    await tester.pumpAndSettle();
    final position = tester
        .state<ScrollableState>(find.byType(Scrollable))
        .position;
    final initial = position.pixels;
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(position.pixels, lessThan(initial));
    for (var i = 0; i < 30; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
    }
    expect(position.pixels, position.minScrollExtent);
    var reachedLast = false;
    for (var i = 0; i < 40; i++) {
      final before = position.pixels;
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(position.pixels - before, lessThanOrEqualTo(400));
      reachedLast |= last.hasFocus;
    }
    expect(reachedLast, isTrue);
    expect(position.pixels, position.maxScrollExtent);
    for (var i = 0; i < 40; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
    }
    expect(position.pixels, position.minScrollExtent);
    expect(first.hasFocus, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'direction reversal follows independently rebuilt settings rows',
    (tester) async {
      final rows = ValueNotifier(['First', 'Second', 'Third']);
      addTearDown(rows.dispose);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SettingsPageLayout(
              title: const Text('Settings'),
              child: ValueListenableBuilder(
                valueListenable: rows,
                builder: (_, values, _) => ListView(
                  children: [
                    for (final value in values)
                      FocusableSettingsTile(
                        key: ValueKey(value),
                        title: Text(value),
                        onPressed: () {},
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      FocusNode focus(String label) =>
          Focus.of(tester.element(find.text(label)));
      Future<void> press(LogicalKeyboardKey key) async {
        await tester.sendKeyEvent(key);
        await tester.pumpAndSettle();
      }

      expect(focus('First').hasPrimaryFocus, isTrue);
      await press(LogicalKeyboardKey.arrowDown);
      expect(focus('Second').hasPrimaryFocus, isTrue);

      rows.value = ['Third', 'Second', 'First'];
      await tester.pumpAndSettle();
      expect(focus('Second').hasPrimaryFocus, isTrue);
      await press(LogicalKeyboardKey.arrowUp);
      expect(focus('Third').hasPrimaryFocus, isTrue);
      await press(LogicalKeyboardKey.arrowDown);
      expect(focus('Second').hasPrimaryFocus, isTrue);

      rows.value = ['Third', 'Inserted', 'Second'];
      await tester.pumpAndSettle();
      expect(focus('Second').hasPrimaryFocus, isTrue);
      await press(LogicalKeyboardKey.arrowUp);
      expect(focus('Inserted').hasPrimaryFocus, isTrue);
    },
  );

  testWidgets('direction reversal preserves the path across unchanged columns', (
    tester,
  ) async {
    Widget tile(String label) => SizedBox(
      width: 120,
      child: FocusableSettingsTile(title: Text(label), onPressed: () {}),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SettingsPageLayout(
            title: const Text('Settings'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [tile('Left'), tile('Right')]),
                Row(children: [const SizedBox(width: 120), tile('Below')]),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    bool focused(String label) =>
        Focus.of(tester.element(find.text(label))).hasPrimaryFocus;

    expect(focused('Left'), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(focused('Below'), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(focused('Left'), isTrue);
  });

  for (final direction in TextDirection.values) {
    testWidgets('scrollbar has a separate left gutter in $direction', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Directionality(
              textDirection: direction,
              child: SettingsPageLayout(
                title: const Text('Настройки'),
                child: ListView(
                  children: [
                    for (var i = 0; i < 30; i++)
                      FocusableSettingsTile(
                        autofocus: i == 0,
                        title: Text('Настройка $i'),
                        onPressed: () {},
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final scrollbar = tester.widget<Scrollbar>(find.byType(Scrollbar));
      final outer = tester.getRect(find.byType(Scrollbar));
      final list = tester.getRect(find.byType(ListView));
      final tile = tester.getRect(find.byType(FocusableSettingsTile).first);
      expect(scrollbar.scrollbarOrientation, ScrollbarOrientation.left);
      expect(list.left - outer.left, 14);
      expect(tile.left, greaterThanOrEqualTo(list.left));
      expect(tile.left - outer.left, greaterThan(scrollbar.thickness!));
      expect(list.right, outer.right);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('remote scroll and focus survive a rebuild of the page header', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(350, 540);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    var activated = -1;
    final title = ValueNotifier('Настройки');
    addTearDown(title.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ValueListenableBuilder<String>(
            valueListenable: title,
            builder: (_, value, _) => SettingsPageLayout(
              title: Text(value),
              child: ListView(
                children: [
                  for (var i = 0; i < 20; i++)
                    FocusableSettingsTile(
                      key: ValueKey(i),
                      autofocus: i == 0,
                      title: Text('Длинная подпись телевизионной настройки $i'),
                      onPressed: () => activated = i,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    for (var i = 0; i < 15; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    final state = tester.state<ScrollableState>(find.byType(Scrollable));
    final offset = state.position.pixels;
    expect(offset, greaterThan(0));
    title.value = 'Обновлённый заголовок';
    await tester.pumpAndSettle();
    expect(state.position.pixels, offset);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(activated, 15);
    expect(
      tester.getRect(find.byKey(const ValueKey(15))).bottom,
      lessThanOrEqualTo(540),
    );
    expect(tester.widget<Scrollbar>(find.byType(Scrollbar)).interactive, false);
    expect(tester.takeException(), isNull);
  });

  testWidgets('long RTL header wraps with large text without clipping', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 340,
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: MediaQuery(
                data: const MediaQueryData(textScaler: TextScaler.linear(1.3)),
                child: SettingsPageLayout(
                  title: const Text(
                    'Настройки интерфейса и оформления главного экрана',
                  ),
                  child: ListView(children: const [Text('Содержимое')]),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      tester
          .getSize(
            find.text('Настройки интерфейса и оформления главного экрана'),
          )
          .height,
      greaterThan(30),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('lazy list entry precedes eagerly attached reset footer', (
    tester,
  ) async {
    final first = FocusNode(debugLabel: 'first');
    final reset = FocusNode(debugLabel: 'reset');
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SettingsPageLayout(
            title: const Text('Menu'),
            child: CustomScrollView(
              slivers: [
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => FocusableSettingsTile(
                      focusNode: first,
                      title: const Text('First'),
                      onPressed: () {},
                    ),
                    childCount: 1,
                  ),
                ),
                SliverToBoxAdapter(
                  child: FocusableSettingsTile(
                    focusNode: reset,
                    title: const Text('Reset'),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(first.hasFocus, isTrue);
    expect(reset.hasFocus, isFalse);
    await tester.pumpWidget(const SizedBox());
    first.dispose();
    reset.dispose();
  });
}
