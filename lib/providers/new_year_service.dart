import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum HolidayPart {
  animation,
  widgets,
  garland,
  toys,
  spruce,
  gifts,
  snow,
  tinsel,
  ribbon,
  beads,
  divider,
  corner,
  accents,
}

enum HolidayMode { calendar, always, off }

enum HolidayWidgetColor {
  red([Color(0xffa24743), Color(0xff782f34), Color(0xff572523)]),
  blue([Color(0xff436b9c), Color(0xff2e4a77), Color(0xff1e304f)]),
  green([Color(0xff2c7068), Color(0xff174640), Color(0xff143635)]);

  const HolidayWidgetColor(this.shades);
  final List<Color> shades;
}

enum HolidayTileStyle { tinsel, velvet, gift, frost, pendant }

enum GarlandPath { top, frames }

// The six collections follow the rows of the ornament atlas.
enum OrnamentSet {
  glass, crystal, forest, sweets, wood, sky, cycle;

  static final collections = values.where((v) => v != cycle).toList(growable: false);
}

class NewYearService extends ChangeNotifier with WidgetsBindingObserver {
  NewYearService(this._prefs, {
    DateTime Function()? clock,
    this.forceAlwaysOn = const bool.fromEnvironment('NEW_YEAR_ALWAYS_ON'),
  })
    : _clock = clock ?? DateTime.now {
    final raw = _prefs.getString(_key);
    if (raw != null) {
      try {
        final map = jsonDecode(raw);
        if (map is Map<String, dynamic>) _values.addAll(map);
      } on FormatException {
        /* Keep defaults for an unreadable saved value. */
      }
    }
    final savedStart = _values['cycleStart'];
    var changed = savedStart is! int;
    _values['cycleStart'] = savedStart is int ? savedStart : _clock().millisecondsSinceEpoch;
    final now = _clock().millisecondsSinceEpoch;
    for (final right in [false, true]) {
      if (_values['first$right'] is String) continue;
      // Previous releases alternated glass (0) and wood (1). Keep the
      // visible set and the time remaining until the next change on upgrade.
      final previous = _values['first$right'];
      final first = previous == 1 || (previous == null && right) ? 1 : 0;
      final start = _cycleStart(right);
      final steps = enabled(HolidayPart.animation) && now > start
          ? (now - start) ~/ interval.inMilliseconds
          : 0;
      _values['first$right'] = (first + steps).isEven
          ? OrnamentSet.glass.name
          : OrnamentSet.wood.name;
      _values['start$right'] = start + steps * interval.inMilliseconds;
      changed = true;
    }
    if (changed) unawaited(_persist());
    WidgetsBinding.instance.addObserver(this);
    _schedule();
  }
  static const lastCelebrationKey = 'new_year_last_celebration';
  static const countdown = Duration(seconds: 10);
  static const celebration = Duration(seconds: 6);
  DateTime? _demoMidnight;

  DateTime get localNow => _clock();
  bool celebrated(int year) => _prefs.getInt(lastCelebrationKey) == year;
  Future<void> markCelebrated(int year) async {
    await _prefs.setInt(lastCelebrationKey, year);
  }

  void previewMidnight() {
    if (!forceAlwaysOn) return;
    _demoMidnight = localNow.add(countdown);
    notifyListeners();
  }

  DateTime? takeMidnightPreview() {
    final target = _demoMidnight;
    _demoMidnight = null;
    return target;
  }

  static const _key = 'new_year_appearance_v1';
  static const interval = Duration(hours: 12);
  final SharedPreferences _prefs;
  final DateTime Function() _clock;
  final Map<String, dynamic> _values = {};
  final bool forceAlwaysOn;
  Timer? _timer;
  static bool season(DateTime date) =>
      date.month == DateTime.december ||
      (date.month == DateTime.january && date.day <= 10);
  bool get inSeason => season(_clock());
  bool get awaitingNewYear => _clock().month != DateTime.january;
  T _enum<T extends Enum>(String key, List<T> values, T fallback) =>
      values.where((e) => e.name == _values[key]).firstOrNull ?? fallback;
  HolidayMode get mode =>
      forceAlwaysOn ? HolidayMode.always : _enum('mode', HolidayMode.values, HolidayMode.calendar);
  HolidayWidgetColor get widgetColor =>
      _enum('widgetColor', HolidayWidgetColor.values, HolidayWidgetColor.green);
  HolidayWidgetColor get ribbonColor =>
      _enum('ribbonColor', HolidayWidgetColor.values, HolidayWidgetColor.green);
  HolidayTileStyle _tileStyle(String key, HolidayTileStyle fallback) => switch (_values[key]) {
    'satin' => HolidayTileStyle.velvet,
    'kraft' => HolidayTileStyle.gift,
    _ => _enum(key, HolidayTileStyle.values, fallback),
  };
  HolidayTileStyle get tileStyle => _tileStyle('tileStyle', HolidayTileStyle.gift);
  HolidayTileStyle get feedTileStyle => _tileStyle('feedTileStyle', HolidayTileStyle.frost);
  HolidayTileStyle? get activeTileStyle =>
      shows(HolidayPart.tinsel) ? tileStyle : null;
  GarlandPath get path => _enum('path', GarlandPath.values, GarlandPath.top);
  bool get active =>
      mode == HolidayMode.always || (mode == HolidayMode.calendar && inSeason);
  bool enabled(HolidayPart part) {
    final saved = _values[part.name];
    return saved is bool ? saved : part != HolidayPart.gifts;
  }

  bool shows(HolidayPart part) => active && enabled(part);
  OrnamentSet choice(bool right) => _enum(
    'set$right',
    OrnamentSet.values,
    OrnamentSet.cycle,
  );
  int _cycleStart(bool right) {
    final start = _values['start$right'];
    return start is int ? start : _values['cycleStart'] as int;
  }

  OrnamentSet displayedSet(bool right) {
    final selected = choice(right);
    if (selected != OrnamentSet.cycle) return selected;
    final sets = OrnamentSet.collections;
    final first = _enum('first$right', sets, right ? OrnamentSet.wood : OrnamentSet.glass);
    final elapsed = _clock().millisecondsSinceEpoch - _cycleStart(right);
    if (!enabled(HolidayPart.animation) || elapsed <= 0) return first;
    return sets[(first.index + elapsed ~/ interval.inMilliseconds) % sets.length];
  }

  Future<void> reset() {
    _values.clear();
    return _save({
      'cycleStart': _clock().millisecondsSinceEpoch,
      'firstfalse': OrnamentSet.glass.name,
      'firsttrue': OrnamentSet.wood.name,
    });
  }

  Future<void> setMode(HolidayMode value) => _save({'mode': value.name});
  Future<void> setWidgetColor(HolidayWidgetColor value) =>
      _save({'widgetColor': value.name});
  Future<void> setRibbonColor(HolidayWidgetColor value) =>
      _save({'ribbonColor': value.name});
  Future<void> setTileStyle(HolidayTileStyle value) =>
      _save({'tileStyle': value.name});
  Future<void> setFeedTileStyle(HolidayTileStyle value) =>
      _save({'feedTileStyle': value.name});
  Future<void> setPath(GarlandPath value) => _save({'path': value.name});
  Future<void> setChoice(bool right, OrnamentSet value) => _save({
    'set$right': value.name,
    'first$right': displayedSet(right).name,
    'start$right': _clock().millisecondsSinceEpoch,
  });
  Future<void> toggle(HolidayPart part, bool value) {
    final changes = <String, dynamic>{part.name: value};
    if (part == HolidayPart.animation && enabled(part) != value) {
      for (final right in [false, true]) {
        changes['first$right'] = displayedSet(right).name;
        changes['start$right'] = _clock().millisecondsSinceEpoch;
      }
    }
    return _save(changes);
  }

  Future<void> _persist() async {
    if (!await _prefs.setString(_key, jsonEncode(_values))) {
      throw StateError('Unable to save seasonal preferences');
    }
  }

  Future<void> _save(Map<String, dynamic> changes) {
    _values.addAll(changes);
    final write = _persist();
    _schedule();
    notifyListeners();
    return write;
  }

  void _schedule() {
    _timer?.cancel();
    final now = _clock();
    var next = DateTime(now.year, now.month, now.day + 1);
    for (final right in [false, true]) {
      if (!shows(HolidayPart.toys) ||
          !enabled(HolidayPart.animation) ||
          choice(right) != OrnamentSet.cycle) {
        continue;
      }
      final elapsed = now.millisecondsSinceEpoch - _cycleStart(right);
      final delay = interval.inMilliseconds - elapsed % interval.inMilliseconds;
      final boundary = now.add(Duration(milliseconds: delay));
      if (boundary.isBefore(next)) next = boundary;
    }
    _timer = Timer(next.difference(now), refreshClock);
  }

  void refreshClock() {
    _schedule();
    notifyListeners();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      refreshClock();
    } else {
      _timer?.cancel();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    super.dispose();
  }
}
