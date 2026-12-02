import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Previews a single horizontal press until its matching release.
final class SettingsArrowDraft {
  ({PhysicalKeyboardKey key, int start, int direction, List<Duration> steps})?
  _press;
  int? _savingIndex;
  Future<void>? _pending;

  int? get index {
    final press = _press;
    if (press == null || press.steps.isEmpty) return _savingIndex;
    return press.start + press.direction * press.steps.length;
  }

  bool cancel() {
    final hadPreview = _press?.steps.isNotEmpty ?? false;
    _press = null;
    return hadPreview;
  }

  void reset() {
    cancel();
    _savingIndex = null;
  }

  void valueChanged(Object? value, List<Object?> options) {
    final press = _press;
    if (press != null &&
        _savingIndex == null &&
        options[press.start] != value) {
      cancel();
    }
  }

  void commit(
    int next, {
    required VoidCallback refresh,
    required FutureOr<void> Function(int) apply,
  }) {
    cancel();
    _savingIndex = next;
    refresh();

    final previous = _pending;
    Future<void> save() async {
      if (previous != null) await previous;
      await apply(next);
    }

    late final Future<void> pending;
    void finish({required bool saved}) {
      if (!identical(_pending, pending)) return;
      _pending = null;
      final savedIndex = _savingIndex;
      if (saved && savedIndex != null) {
        // A new key can arrive before the parent rebuilds with the saved value.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_pending != null || _savingIndex != savedIndex) return;
          _savingIndex = null;
          refresh();
        });
      } else {
        _savingIndex = null;
      }
      refresh();
    }

    pending = save().then<void>(
      (_) => finish(saved: true),
      onError: (Object error, StackTrace stack) {
        finish(saved: false);
        FlutterError.reportError(
          FlutterErrorDetails(
            exception: error,
            stack: stack,
            context: ErrorDescription('while saving a numeric setting'),
          ),
        );
      },
    );
    _pending = pending;
  }

  KeyEventResult handle(
    KeyEvent event, {
    required int currentIndex,
    required int optionCount,
    required VoidCallback refresh,
    required FutureOr<void> Function(int) apply,
  }) {
    final direction = switch (event.logicalKey) {
      LogicalKeyboardKey.arrowLeft => -1,
      LogicalKeyboardKey.arrowRight => 1,
      _ => 0,
    };
    if (direction == 0) return KeyEventResult.ignored;
    if (event is KeyDownEvent && !event.synthesized && _press == null) {
      _press = (
        key: event.physicalKey,
        start: _savingIndex ?? currentIndex,
        direction: direction,
        steps: [],
      );
    }
    final press = _press;
    if (press == null || press.key != event.physicalKey) {
      return KeyEventResult.handled;
    }
    if (event is KeyUpEvent) {
      // Android can dispatch repeat events before an UP whose timestamp is older.
      final steps = event.synthesized
          ? 0
          : press.steps.where((stamp) => stamp <= event.timeStamp).length;
      if (steps > 0) {
        commit(
          press.start + press.direction * steps,
          refresh: refresh,
          apply: apply,
        );
      } else if (cancel()) {
        refresh();
      }
    } else if (!event.synthesized &&
        (event is KeyDownEvent || event is KeyRepeatEvent)) {
      final next = (index ?? press.start) + press.direction;
      if (next >= 0 && next < optionCount) {
        press.steps.add(event.timeStamp);
        refresh();
      }
    }
    return KeyEventResult.handled;
  }
}
