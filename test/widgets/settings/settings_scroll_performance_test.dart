import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/widgets/settings/focusable_settings_tile.dart';
import 'package:flauncher/widgets/settings/settings_page_layout.dart';
import 'package:flauncher/widgets/settings/settings_panel_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('root menu reuses row paint while moving one step', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: SizedBox(width: 360, height: 540, child: SettingsPanelPage()),
      ),
    ));
    await tester.pumpAndSettle();
    final position = tester.state<ScrollableState>(find.byType(Scrollable)).position;
    for (var i = 0; i < 4; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    final start = position.pixels;
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.pump();
    final labels = find.descendant(
      of: find.byType(FocusableSettingsTile),
      matching: find.byType(RichText),
    ).evaluate().map((e) => e.renderObject).toSet();
    expect(labels, isNotEmpty);
    final previous = debugOnProfilePaint;
    var paints = 0;
    debugOnProfilePaint = (object) {
      previous?.call(object);
      if (labels.contains(object)) paints++;
    };
    try {
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(microseconds: 16667));
      }
    } finally {
      debugOnProfilePaint = previous;
    }
    expect(position.pixels, greaterThan(start));
    expect(paints, 0);
  });

  for (final hz in [50, 60, 120]) {
    testWidgets('single settings steps start and stop gently at $hz Hz', (tester) async {
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 360,
            height: 400,
            child: SettingsPageLayout(
              title: const Text('Settings'),
              child: ListView.builder(
                itemCount: 24,
                itemExtent: 60,
                itemBuilder: (_, i) => FocusableSettingsTile(title: Text('Row $i')),
              ),
            ),
          ),
        ),
      ));
      await tester.pumpAndSettle();
      final position = tester.state<ScrollableState>(find.byType(Scrollable)).position;
      for (var i = 0; i < 8; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
      }
      for (final down in [true, false]) {
        final key = down ? LogicalKeyboardKey.arrowDown : LogicalKeyboardKey.arrowUp;
        if (!down) {
          // Cross the stationary band before sampling a complete upward step.
          for (var i = 0; i < 2; i++) {
            await tester.sendKeyEvent(key);
            await tester.pumpAndSettle();
          }
        }
        final start = position.pixels;
        await tester.sendKeyEvent(key);
        await tester.pump();
        await tester.pump();
        expect(position.pixels, start);
        final frames = hz ~/ 10;
        final deltas = <double>[];
        var elapsed = 0;
        for (var i = 1; i <= frames; i++) {
          final next = (100000 * i / frames).round();
          final before = position.pixels;
          await tester.pump(Duration(microseconds: next - elapsed));
          elapsed = next;
          deltas.add((position.pixels - before) * (down ? 1 : -1));
        }
        expect(deltas.reduce((a, b) => a + b), closeTo(60, .01));
        expect(position.isScrollingNotifier.value, isFalse);
        final average = 60 / frames;
        expect(deltas.first, lessThan(average * .7), reason: '$deltas');
        expect(deltas.last, closeTo(deltas.first, .01));
        expect(deltas, everyElement(inExclusiveRange(0, average * 1.3)));
      }
    });
  }

  testWidgets('holding Down keeps every row actionable while scrolling', (
    tester,
  ) async {
    var activated = -1;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 360,
            height: 540,
            child: SettingsPageLayout(
              title: const Text('Settings'),
              child: ListView.builder(
                itemExtent: 60,
                itemCount: 40,
                itemBuilder: (_, index) => FocusableSettingsTile(
                  title: Text('Row $index'),
                  onPressed: () => activated = index,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final list = tester.getRect(find.byType(ListView));
    final position = tester.state<ScrollableState>(find.byType(Scrollable)).position;
    const down = LogicalKeyboardKey.arrowDown;
    await tester.sendKeyDownEvent(down);
    for (var index = 1; index <= 14; index++) {
      if (index > 1) await tester.sendKeyRepeatEvent(down);
      for (var frame = 0; frame < 3; frame++) {
        final before = position.pixels;
        await tester.pump(const Duration(microseconds: 16667));
        if (index > 6) expect(position.pixels, greaterThan(before));
      }
      final row = find.text('Row $index');
      expect(Focus.of(tester.element(row)).hasPrimaryFocus, isTrue);
      expect(list.contains(tester.getCenter(row)), isTrue);
    }
    await tester.sendKeyUpEvent(down);
    expect(position.isScrollingNotifier.value, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(activated, 14);
    await tester.pumpAndSettle();
    expect(position.pixels, closeTo(14 * 60 - (list.height - 60) * .6, .01));
    expect(Focus.of(tester.element(find.text('Row 14'))).hasPrimaryFocus, isTrue);
  });

  for (final reduced in [false, true]) {
    testWidgets('a clipped row has only one reveal, reduced motion=$reduced', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(disableAnimations: reduced),
            child: Scaffold(
              body: SizedBox(
                height: 300,
                child: SettingsPageLayout(
                  title: const Text('Settings'),
                  child: ListView(
                    children: const [
                      FocusableSettingsTile(title: Text('First')),
                      SizedBox(height: 180),
                      FocusableSettingsTile(title: Text('Second')),
                      SizedBox(height: 600),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final position = tester
          .state<ScrollableState>(find.byType(Scrollable))
          .position;
      final row = tester.getRect(find.text('Second'));
      final list = tester.getRect(find.byType(ListView));
      expect(row.bottom, greaterThan(list.bottom));
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      expect(
        Focus.of(tester.element(find.text('Second'))).hasPrimaryFocus,
        isTrue,
      );
      final firstFrame = position.pixels;
      await tester.pumpAndSettle();
      expect(position.pixels, greaterThan(0));
      expect(firstFrame, reduced ? position.pixels : 0);
    });
  }

  testWidgets(
    'one step takes 100 ms and repeats keep moving on the next frame',
    (tester) async {
      final nodes = List.generate(16, (_) => FocusNode());
      addTearDown(() {
        for (final node in nodes) {
          node.dispose();
        }
      });
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              height: 400,
              child: ListView(
                itemExtent: 60,
                children: [
                  for (final node in nodes)
                    FocusableSettingsTile(
                      focusNode: node,
                      title: const Text('Row'),
                    ),
                ],
              ),
            ),
          ),
        ),
      );
      final position = tester
          .state<ScrollableState>(find.byType(Scrollable))
          .position;
      Future<void> focus(int index) async {
        nodes[index].requestFocus();
        await tester.pump();
      }

      Future<double> step(int ms) async {
        await tester.pump(Duration(milliseconds: ms));
        return position.pixels;
      }

      await focus(6);
      await tester.pumpAndSettle();
      final start = position.pixels;
      await focus(7);
      await tester.pump();
      final half = await step(50);
      expect(half - start, inInclusiveRange(28, 40));
      expect(await step(40), lessThan(start + 60));
      expect(await step(10), closeTo(start + 60, .01));

      await focus(8);
      await tester.pump();
      final a = await step(30);
      final b = await step(10);
      await focus(9);
      final c = await step(10);
      expect(c - b, closeTo(b - a, 3));
      expect(await step(90), closeTo(start + 180, .01));
      await tester.pumpAndSettle();
      expect(position.pixels, closeTo(start + 180, .01));

      await focus(10);
      await tester.pump();
      final reversing = await step(40);
      await focus(9);
      await tester.pumpAndSettle();
      expect(position.pixels, closeTo(reversing, .01));
    },
  );

  testWidgets(
    'text steps animate, preserve repeat distance and reverse immediately',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SettingsPageLayout(
              title: const Text('Settings'),
              child: ListView(
                children: const [
                  FocusableSettingsTile(title: Text('Start')),
                  SizedBox(height: 1800),
                  FocusableSettingsTile(title: Text('End')),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final position = tester
          .state<ScrollableState>(find.byType(Scrollable))
          .position;
      final distance = position.viewportDimension * .35;
      await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 40));
      expect(position.pixels, inExclusiveRange(0, distance));
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowDown);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(position.pixels, closeTo(distance * 2, .01));
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 40));
      final before = position.pixels;
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pump(const Duration(milliseconds: 16));
      expect(position.pixels, lessThan(before));
      await tester.pumpAndSettle();
      expect(position.pixels, closeTo(before - distance, .01));
    },
  );

  testWidgets('focusing rows inside the central band does not restart scrolling', (
    tester,
  ) async {
    final controller = ScrollController();
    final nodes = List.generate(30, (_) => FocusNode());
    addTearDown(controller.dispose);
    addTearDown(() {
      for (final node in nodes) {
        node.dispose();
      }
    });
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            height: 400,
            child: ListView.builder(
              controller: controller,
              itemExtent: 60,
              itemCount: nodes.length,
              itemBuilder: (_, i) => FocusableSettingsTile(
                focusNode: nodes[i],
                title: Text('Row $i'),
                onPressed: () {},
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    controller.jumpTo(400);
    await tester.pumpAndSettle();
    nodes[9].requestFocus();
    await tester.pumpAndSettle();
    expect(nodes[9].hasFocus, isTrue);
    expect(controller.offset, 400);
    nodes[10].requestFocus();
    await tester.pumpAndSettle();
    expect(controller.offset, 400);
  });

  testWidgets('remote reaches both ends of a lazy settings list', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 350,
            height: 400,
            child: SettingsPageLayout(
              title: const Text('Menu'),
              child: ListView.builder(
                itemCount: 80,
                itemBuilder: (_, i) => FocusableSettingsTile(
                  title: Text('Row $i'),
                  onPressed: () {},
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    String? focusedRow() =>
        FocusManager.instance.primaryFocus?.context
                ?.findAncestorWidgetOfExactType<FocusableSettingsTile>()
                ?.title
            is Text
        ? (FocusManager.instance.primaryFocus!.context!
                      .findAncestorWidgetOfExactType<FocusableSettingsTile>()!
                      .title
                  as Text)
              .data
        : null;
    expect(focusedRow(), 'Row 0');
    for (var i = 0; i < 100; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    expect(focusedRow(), 'Row 79');
    for (var i = 0; i < 100; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
    }
    expect(focusedRow(), 'Row 0');
    expect(tester.takeException(), isNull);
  });
}
