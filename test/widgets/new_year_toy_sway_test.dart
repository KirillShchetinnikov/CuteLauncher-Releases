import 'package:flauncher/providers/new_year_service.dart';
import 'package:flauncher/widgets/new_year_decorations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets(
    'hanging toys sway about their hooks and rest when animation is disabled',
    (tester) async {
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      SharedPreferences.setMockInitialValues({});
      final holiday = NewYearService(
        await SharedPreferences.getInstance(),
        clock: () => DateTime(2026, 12, 24),
      );
      for (final part in [
        HolidayPart.snow,
        HolidayPart.garland,
        HolidayPart.spruce,
      ]) {
        await holiday.toggle(part, false);
      }
      await tester.pumpWidget(
        ChangeNotifierProvider<NewYearService>(
          create: (_) => holiday,
          child: const MaterialApp(home: Scaffold(body: HolidayHomeLayer())),
        ),
      );
      final turns = find.byWidgetPredicate(
        (w) => w is Transform && w.alignment == Alignment.topCenter,
      );
      expect(turns, findsNWidgets(8));
      List<double> tilts() => tester
          .widgetList<Transform>(turns)
          .map((w) => w.transform.storage[1])
          .toList();
      final frames = tester
          .widgetList<ValueListenableBuilder<double>>(
            find.byType(ValueListenableBuilder<double>),
          )
          .map((builder) => builder.valueListenable)
          .toSet();
      expect(frames, hasLength(1));
      final frame = frames.single;
      await tester.pump();
      for (final micros in [16667, 16667, 8333, 20000]) {
        final before = frame.value;
        await tester.pump(Duration(microseconds: micros));
        expect(frame.value - before, closeTo(micros / 1e6, .000001));
      }
      await tester.pump(const Duration(seconds: 1));
      final firstTilt = tilts().first;
      await tester.pump(const Duration(milliseconds: 2500));
      expect(tilts().first, closeTo(-firstTilt, .00001));
      expect(tilts().any((v) => v.abs() > .001), isTrue);
      expect(tilts().every((v) => v.abs() <= .039), isTrue);
      expect(
        tester.widgetList<Transform>(turns).elementAt(4).origin!.dx,
        isNegative,
      );
      await holiday.toggle(HolidayPart.animation, false);
      await tester.pump();
      expect(tilts(), everyElement(0.0));
      for (final set in OrnamentSet.collections) {
        await holiday.setChoice(false, set);
        await tester.pump();
        final toys = tester.widgetList<HolidayToy>(find.byType(HolidayToy)).toList();
        expect(toys.take(4).map((t) => t.set), everyElement(set));
        expect(toys.take(4).map((t) => t.slot), [0, 1, 2, 3]);
        expect(toys.skip(4).map((t) => t.set), everyElement(OrnamentSet.wood));
      }
      await holiday.toggle(HolidayPart.toys, false);
      await tester.pump();
      expect(turns, findsNothing);
      await tester.pumpWidget(const SizedBox());
    },
  );
}
