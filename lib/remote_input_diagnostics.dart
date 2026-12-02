import 'dart:collection';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'widgets/app_card_keys.dart';

/// Input trace for the private diagnostic build. Kept in memory until export.
abstract final class RemoteInputDiagnostics {
  static const enabled = bool.fromEnvironment('CUTE_REMOTE_INPUT_DIAGNOSTICS');
  static const _limit = 512;
  static final _events = Queue<Map<String, Object?>>();
  static bool _active = false;
  static int _dropped = 0;

  static void start() {
    clear();
    _active = true;
    FocusManager.instance.addEarlyKeyEventHandler(_key);
  }

  static void stop() {
    if (!_active) return;
    _active = false;
    FocusManager.instance.removeEarlyKeyEventHandler(_key);
  }

  static void clear() {
    stop();
    _events.clear();
    _dropped = 0;
  }

  static KeyEventResult _key(KeyEvent event) {
    final key = event.logicalKey;
    if (AppCardKeys.isArrowKey(key) ||
        AppCardKeys.validationKeys.contains(key)) {
      _add({
        'stage': 'flutterKey',
        'type': switch (event) {
          KeyDownEvent() => 'down',
          KeyUpEvent() => 'up',
          KeyRepeatEvent() => 'repeat',
          _ => 'other',
        },
        'logicalKey': key.keyId,
        'physicalKey': event.physicalKey.usbHidUsage,
        'eventUptimeMs': event.timeStamp.inMilliseconds,
        'synthesized': event.synthesized,
      });
    }
    return KeyEventResult.ignored;
  }

  static bool traces(String field) =>
      enabled &&
      _active &&
      const {'focusScale', 'labelSize', 'blurTiles'}.contains(field);

  static void setting(
    String stage,
    String field,
    Object? before,
    Object? after, {
    required bool section,
  }) {
    if (!traces(field)) return;
    _add({
      'stage': stage,
      'field': field,
      'scope': section ? 'section' : 'global',
      'before': before,
      'after': after,
    });
  }

  static void _add(Map<String, Object?> event) {
    if (_events.length == _limit) {
      _events.removeFirst();
      _dropped++;
    }
    _events.add({
      'observedAtMs': DateTime.now().millisecondsSinceEpoch,
      ...event,
    });
  }

  static Map<String, Object> snapshot() => {
    'events': _events.toList(),
    'dropped': _dropped,
  };
}
