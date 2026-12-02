import 'dart:async';
import 'dart:ui' as ui;

import 'package:flauncher/widgets/settings/settings_value_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final optionCount in [5, 15]) {
    testWidgets(
      'a held arrow shows the draft and applies one value ($optionCount options)',
      (tester) async {
        final applied = await _pumpAdjustment(tester, optionCount: optionCount);

        await _arrow(tester, ui.KeyEventType.down, 0);
        await tester.pump();
        expect(find.text('2 units'), findsOneWidget);
        expect(applied, isEmpty);

        await _arrow(tester, ui.KeyEventType.repeat, 500);
        await tester.pump();
        expect(find.text('3 units'), findsOneWidget);
        expect(applied, isEmpty);

        await _arrow(tester, ui.KeyEventType.up, 600);
        await tester.pumpAndSettle();
        expect(find.text('3 units'), findsOneWidget);
        expect(applied, [3]);
      },
    );

    testWidgets(
      'a late release excludes bogus repeats ($optionCount options)',
      (tester) async {
        final applied = await _pumpAdjustment(tester, optionCount: optionCount);

        await _arrow(tester, ui.KeyEventType.down, 0);
        await tester.pump();
        await _arrow(tester, ui.KeyEventType.repeat, 500);
        await _arrow(tester, ui.KeyEventType.repeat, 551);
        expect(applied, isEmpty);
        await _arrow(tester, ui.KeyEventType.up, 149);
        await tester.pumpAndSettle();

        expect(find.text('2 units'), findsOneWidget);
        expect(applied, [2]);
      },
    );

    testWidgets(
      'the released value stays visible during a slow save ($optionCount options)',
      (tester) async {
        final save = Completer<void>();
        final applied = await _pumpAdjustment(
          tester,
          optionCount: optionCount,
          beforeSave: (_) => save.future,
        );

        await _arrow(tester, ui.KeyEventType.down, 0);
        await tester.pump();
        expect(find.text('2 units'), findsOneWidget);
        expect(applied, isEmpty);

        await _arrow(tester, ui.KeyEventType.up, 149);
        await tester.pump();
        expect(applied, [2]);
        expect(find.text('2 units'), findsOneWidget);
        expect(find.text('1 units'), findsNothing);

        await tester.sendKeyEvent(
          LogicalKeyboardKey.arrowDown,
          platform: 'android',
        );
        await tester.pumpAndSettle();
        expect(find.text('2 units'), findsOneWidget);

        save.complete();
        await tester.pumpAndSettle();
        expect(find.text('2 units'), findsOneWidget);
        expect(applied, [2]);
      },
    );
  }

  testWidgets('losing focus discards the unfinished arrow adjustment', (
    tester,
  ) async {
    final applied = await _pumpAdjustment(tester, optionCount: 5);
    await _arrow(tester, ui.KeyEventType.down, 0);
    await tester.pump();
    expect(find.text('2 units'), findsOneWidget);

    await tester.sendKeyEvent(
      LogicalKeyboardKey.arrowDown,
      platform: 'android',
    );
    await tester.pumpAndSettle();
    await _arrow(tester, ui.KeyEventType.up, 170);
    await tester.pumpAndSettle();

    expect(find.text('1 units'), findsOneWidget);
    expect(applied, isEmpty);
  });

  testWidgets(
    'quick separate presses keep the newest value and save in order',
    (tester) async {
      final first = Completer<void>();
      final second = Completer<void>();
      final applied = await _pumpAdjustment(
        tester,
        optionCount: 5,
        beforeSave: (value) => value == 2 ? first.future : second.future,
      );

      await _arrow(tester, ui.KeyEventType.down, 0);
      await _arrow(tester, ui.KeyEventType.up, 149);
      await _arrow(tester, ui.KeyEventType.down, 165);
      await tester.pump();
      expect(find.text('3 units'), findsOneWidget);
      await _arrow(tester, ui.KeyEventType.up, 305);
      await tester.pump();
      expect(applied, [2]);
      expect(find.text('3 units'), findsOneWidget);

      first.complete();
      await tester.pumpAndSettle();
      expect(applied, [2, 3]);
      expect(find.text('3 units'), findsOneWidget);

      second.complete();
      await tester.pumpAndSettle();
      expect(find.text('3 units'), findsOneWidget);
    },
  );

  testWidgets('a failed save restores the current number and allows retry', (
    tester,
  ) async {
    final first = Completer<void>();
    var requests = 0;
    final applied = await _pumpAdjustment(
      tester,
      optionCount: 5,
      beforeSave: (_) async {
        requests++;
        if (requests == 1) await first.future;
      },
    );
    await _arrow(tester, ui.KeyEventType.down, 0);
    await _arrow(tester, ui.KeyEventType.up, 149);
    await tester.pump();
    expect(find.text('2 units'), findsOneWidget);

    final failure = StateError('Unable to save adjustment');
    first.completeError(failure);
    await tester.pumpAndSettle();
    expect(tester.takeException(), same(failure));
    expect(find.text('1 units'), findsOneWidget);

    await _arrow(tester, ui.KeyEventType.down, 200);
    await _arrow(tester, ui.KeyEventType.up, 349);
    await tester.pumpAndSettle();
    expect(find.text('2 units'), findsOneWidget);
    expect(applied, [2, 2]);
  });

  testWidgets(
    'a new press after save completion uses the value before the next frame',
    (tester) async {
      final first = Completer<void>();
      final applied = await _pumpAdjustment(
        tester,
        optionCount: 5,
        beforeSave: (value) => value == 2 ? first.future : Future.value(),
      );
      await _arrow(tester, ui.KeyEventType.down, 0);
      await _arrow(tester, ui.KeyEventType.up, 149);
      await tester.pump();

      first.complete();
      await tester.idle();
      await _arrow(tester, ui.KeyEventType.down, 200);
      await tester.pump();
      expect(find.text('3 units'), findsOneWidget);

      await _arrow(tester, ui.KeyEventType.up, 349);
      await tester.pumpAndSettle();
      expect(applied, [2, 3]);
    },
  );
}

Future<List<int>> _pumpAdjustment(
  WidgetTester tester, {
  required int optionCount,
  Future<void> Function(int)? beforeSave,
}) async {
  var current = 1;
  final applied = <int>[];
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            StatefulBuilder(
              builder: (_, setState) => SettingsValueStepper(
                title: 'Adjustment',
                autofocus: true,
                applyOnKeyUp: true,
                value: current,
                options: List<int>.generate(optionCount, (index) => index),
                label: (value) => '$value units',
                onChanged: (value) async {
                  applied.add(value as int);
                  if (beforeSave != null) await beforeSave(value);
                  setState(() => current = value);
                },
              ),
            ),
            TextButton(onPressed: () {}, child: const Text('Next row')),
          ],
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return applied;
}

Future<void> _arrow(
  WidgetTester tester,
  ui.KeyEventType type,
  int timestampMs,
) async {
  const physical = PhysicalKeyboardKey.arrowRight;
  const logical = LogicalKeyboardKey.arrowRight;
  tester.binding.platformDispatcher.onKeyData!(
    ui.KeyData(
      type: type,
      physical: physical.usbHidUsage,
      logical: logical.keyId,
      timeStamp: Duration(milliseconds: timestampMs),
      synthesized: false,
      character: null,
    ),
  );
  await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
    SystemChannels.keyEvent.name,
    SystemChannels.keyEvent.codec.encodeMessage(
      KeyEventSimulator.getKeyData(
        logical,
        platform: 'android',
        physicalKey: physical,
        isDown: type != ui.KeyEventType.up,
      ),
    ),
    null,
  );
}
