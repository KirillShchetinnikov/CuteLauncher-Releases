import 'package:flauncher/widgets/home_scroll_motion.dart';
import 'package:flauncher/providers/appearance_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  for (final axis in Axis.values) {
    testWidgets('scroll speed and switch apply independently to $axis', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({});
      final appearance = AppearanceService(
        await SharedPreferences.getInstance(),
      );
      final scroll = ScrollController();
      addTearDown(appearance.dispose);
      addTearDown(scroll.dispose);
      late BuildContext context;
      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: appearance,
          child: MaterialApp(
            home: Builder(
              builder: (value) {
                context = value;
                return SingleChildScrollView(
                  controller: scroll,
                  scrollDirection: axis,
                  child: const SizedBox(width: 3000, height: 3000),
                );
              },
            ),
          ),
        ),
      );
      final horizontal = axis == Axis.horizontal;
      final toggle = horizontal ? 'smoothRowScroll' : 'smoothSectionScroll';
      await appearance.set(
        horizontal ? 'smoothSectionScroll' : 'smoothRowScroll',
        false,
      );
      for (final speed in [.5, 1, 1.5, 2]) {
        await appearance.set(
          horizontal ? 'rowScrollSpeed' : 'sectionScrollSpeed',
          speed,
        );
        scroll.jumpTo(0);
        revealHomeOffset(context, scroll.position, 400);
        await tester.pump();
        final half = Duration(microseconds: (100000 / speed).round());
        await tester.pump(half);
        expect(scroll.offset, closeTo(200, 1));
        await tester.pump(half + const Duration(milliseconds: 1));
        expect(scroll.offset, closeTo(400, .01));
      }
      await appearance.set(toggle, false);
      revealHomeOffset(context, scroll.position, 600);
      expect(scroll.offset, 600);
      expect(scroll.position.isScrollingNotifier.value, isFalse);
    });
  }
  for (final disabled in [false, true]) {
    testWidgets('home reveal respects reduced motion: $disabled', (
      tester,
    ) async {
      final scroll = ScrollController();
      addTearDown(scroll.dispose);
      late BuildContext context;
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(disableAnimations: disabled),
            child: Builder(
              builder: (value) {
                context = value;
                return SingleChildScrollView(
                  controller: scroll,
                  child: const SizedBox(height: 3000),
                );
              },
            ),
          ),
        ),
      );
      revealHomeOffset(context, scroll.position, 400);
      if (disabled) {
        expect(scroll.offset, 400);
        expect(scroll.position.isScrollingNotifier.value, isFalse);
        return;
      }
      await tester.pump();
      final samples = <double>[scroll.offset];
      for (var i = 0; i < 13; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        samples.add(scroll.offset);
        // Focus and materialization may request the same target every frame.
        revealHomeOffset(context, scroll.position, 400);
      }
      expect(samples[1], inExclusiveRange(0, 40));
      expect(samples.last, closeTo(400, .01));
      for (var i = 1; i < samples.length; i++) {
        expect(samples[i], greaterThanOrEqualTo(samples[i - 1]));
      }
      expect(scroll.position.isScrollingNotifier.value, isFalse);

      revealHomeOffset(context, scroll.position, 800);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 48));
      final turn = scroll.offset;
      revealHomeOffset(context, scroll.position, 100);
      expect(scroll.offset, turn, reason: 'Retargeting must not jump');
      await tester.pump();
      await tester.pumpAndSettle();
      expect(scroll.offset, closeTo(100, .01));

      revealHomeOffset(context, scroll.position, 800);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 48));
      final stop = scroll.offset;
      revealHomeOffset(context, scroll.position, stop);
      await tester.pumpAndSettle();
      expect(scroll.offset, stop, reason: 'An obsolete reveal must stop');
    });
  }
}
