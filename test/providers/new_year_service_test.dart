import 'package:flauncher/providers/new_year_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('local seasonal dates include both boundary days across years', () {
    for (final (date, active) in [
      (DateTime(2026, 12, 23, 23, 59), false),
      (DateTime(2026, 12, 24), true),
      (DateTime(2027, 1, 10, 23, 59), true),
      (DateTime(2027, 1, 11), false),
      (DateTime(2027, 7, 1), false),
    ]) {
      expect(NewYearService.season(date), active, reason: date.toString());
    }
  });
  test('reset restores decoration defaults and restarts the six-set rotation', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    var now = DateTime(2026, 7);
    NewYearService create() => NewYearService(prefs, clock: () => now);
    final service = create();
    await service.setMode(HolidayMode.always);
    await service.setFeedTileStyle(HolidayTileStyle.gift);
    await service.setTileStyle(HolidayTileStyle.frost);
    await service.setWidgetColor(HolidayWidgetColor.blue);
    await service.setRibbonColor(HolidayWidgetColor.red);
    await service.setPath(GarlandPath.frames);
    await service.setChoice(true, OrnamentSet.sweets);
    for (final part in HolidayPart.values) {
      await service.toggle(part, !service.enabled(part));
    }
    now = now.add(const Duration(days: 3));
    await service.reset();
    expect(service.active, isFalse);
    expect(service.displayedSet(false), OrnamentSet.glass);
    expect(service.displayedSet(true), OrnamentSet.wood);
    service.dispose();

    now = now.add(NewYearService.interval);
    final restored = create();
    addTearDown(restored.dispose);
    expect(restored.mode, HolidayMode.calendar);
    expect(restored.tileStyle, HolidayTileStyle.gift);
    expect(restored.feedTileStyle, HolidayTileStyle.frost);
    expect(restored.widgetColor, HolidayWidgetColor.green);
    expect(restored.ribbonColor, HolidayWidgetColor.green);
    expect(restored.path, GarlandPath.top);
    for (final part in HolidayPart.values) {
      expect(restored.enabled(part), part != HolidayPart.gifts);
    }
    expect(restored.choice(true), OrnamentSet.cycle);
    expect(restored.displayedSet(false), OrnamentSet.crystal);
    expect(restored.displayedSet(true), OrnamentSet.sky);
  });

  test('retired swags fall back to the top without changing other preferences', () async {
    SharedPreferences.setMockInitialValues({
      'new_year_appearance_v1': '{"path":"swags","garland":false}',
    });
    final prefs = await SharedPreferences.getInstance();
    final service = NewYearService(prefs);
    addTearDown(service.dispose);
    expect(GarlandPath.values, [GarlandPath.top, GarlandPath.frames]);
    expect(service.path, GarlandPath.top);
    expect(service.enabled(HolidayPart.garland), isFalse);
    await service.setPath(GarlandPath.frames);
    final restored = NewYearService(prefs);
    addTearDown(restored.dispose);
    expect(restored.path, GarlandPath.frames);
    expect(restored.enabled(HolidayPart.garland), isFalse);
  });

  test('the old two-set rotation keeps the current toys and its next boundary', () async {
    final start = DateTime(2026, 12, 24).millisecondsSinceEpoch;
    SharedPreferences.setMockInitialValues({
      'new_year_appearance_v1': '{"cycleStart":$start,"firstfalse":0,"settrue":"wood"}',
    });
    final prefs = await SharedPreferences.getInstance();
    var now = DateTime(2026, 12, 24, 23, 59);
    final first = NewYearService(prefs, clock: () => now);
    expect(first.displayedSet(false), OrnamentSet.wood);
    first.dispose();
    final restored = NewYearService(prefs, clock: () => now);
    addTearDown(restored.dispose);
    expect(restored.displayedSet(false), OrnamentSet.wood);
    for (final expected in [OrnamentSet.sky, OrnamentSet.glass, OrnamentSet.crystal,
      OrnamentSet.forest, OrnamentSet.sweets, OrnamentSet.wood]) {
      now = expected == OrnamentSet.sky
          ? now.add(const Duration(minutes: 1))
          : now.add(NewYearService.interval);
      expect(restored.displayedSet(false), expected);
      expect(restored.choice(true), OrnamentSet.wood);
      expect(restored.displayedSet(true), OrnamentSet.wood);
    }
  });

  test('app and feed wraps restore independently when tile decorations are enabled again', () async {
    SharedPreferences.setMockInitialValues({
      'new_year_appearance_v1': '{"mode":"always","tileStyle":"kraft","feedTileStyle":"satin"}',
    });
    final prefs = await SharedPreferences.getInstance();
    final service = NewYearService(prefs);
    expect(service.feedTileStyle, HolidayTileStyle.velvet);
    await service.setFeedTileStyle(HolidayTileStyle.frost);
    expect(service.tileStyle, HolidayTileStyle.gift);
    await service.toggle(HolidayPart.tinsel, false);
    service.dispose();
    final restored = NewYearService(prefs);
    addTearDown(restored.dispose);
    expect(restored.shows(HolidayPart.tinsel), isFalse);
    await restored.toggle(HolidayPart.tinsel, true);
    expect(restored.tileStyle, HolidayTileStyle.gift);
    expect(restored.feedTileStyle, HolidayTileStyle.frost);
    await restored.setTileStyle(HolidayTileStyle.tinsel);
    expect(restored.feedTileStyle, HolidayTileStyle.frost);
  });

  test('toolbar palette defaults to green and survives disabling decorations and reopening', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final service = NewYearService(prefs);
    expect(service.widgetColor, HolidayWidgetColor.green);
    for (final tone in HolidayWidgetColor.values) {
      await service.setWidgetColor(tone);
      expect(service.widgetColor, tone);
    }
    await service.toggle(HolidayPart.widgets, false);
    service.dispose();
    final restored = NewYearService(prefs);
    addTearDown(restored.dispose);
    expect(restored.enabled(HolidayPart.widgets), isFalse);
    await restored.toggle(HolidayPart.widgets, true);
    expect(restored.widgetColor, HolidayWidgetColor.green);
  });
  testWidgets('greeting switches at local midnight on the open page', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    var now = DateTime(2026, 12, 31, 23, 59, 59);
    final service = NewYearService(prefs, clock: () => now);
    final seen = <bool>[];
    service.addListener(() => seen.add(service.awaitingNewYear));
    expect(service.awaitingNewYear, isTrue);
    now = DateTime(2027, 1, 1);
    await tester.pump(const Duration(seconds: 1));
    expect(seen, [false]);
    service.dispose();
  });
  test(
    'independent sides, twelve-hour rotation, freeze and saved choices',
    () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      var now = DateTime(2026, 12, 3);
      final s = NewYearService(prefs, clock: () => now);
      expect(s.active, false);
      expect(s.inSeason, false);
      await s.setMode(HolidayMode.always);
      expect(s.shows(HolidayPart.gifts), isFalse);
      await s.toggle(HolidayPart.gifts, true);
      expect(s.choice(false), OrnamentSet.cycle);
      expect(s.choice(true), OrnamentSet.cycle);
      expect(s.displayedSet(false), OrnamentSet.glass);
      expect(s.displayedSet(true), OrnamentSet.wood);
      await s.toggle(HolidayPart.snow, false);
      now = now.add(const Duration(hours: 12));
      expect(s.displayedSet(false), OrnamentSet.crystal);
      expect(s.displayedSet(true), OrnamentSet.sky);
      final reopened = NewYearService(prefs, clock: () => now);
      expect(reopened.displayedSet(false), OrnamentSet.crystal);
      expect(reopened.displayedSet(true), OrnamentSet.sky);
      reopened.dispose();
      await s.setChoice(true, OrnamentSet.wood);
      await s.toggle(HolidayPart.animation, false);
      now = now.add(const Duration(hours: 13));
      expect(s.displayedSet(false), OrnamentSet.crystal);
      s.dispose();
      final restored = NewYearService(prefs, clock: () => now);
      addTearDown(restored.dispose);
      expect(restored.active, true);
      expect(restored.choice(true), OrnamentSet.wood);
      expect(restored.shows(HolidayPart.gifts), isTrue);
      expect(restored.shows(HolidayPart.snow), false);
      expect(restored.shows(HolidayPart.spruce), true);
      expect(restored.displayedSet(false), OrnamentSet.crystal);
      await restored.toggle(HolidayPart.animation, true);
      now = now.add(const Duration(hours: 12));
      expect(restored.displayedSet(false), OrnamentSet.forest);
      expect(restored.displayedSet(true), OrnamentSet.wood);
      await restored.setMode(HolidayMode.off);
      expect(restored.shows(HolidayPart.spruce), false);
    },
  );
}
