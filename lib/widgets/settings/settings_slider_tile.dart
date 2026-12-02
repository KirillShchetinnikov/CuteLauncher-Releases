import 'dart:async';

import 'settings_adjustment_semantics.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'focusable_settings_tile.dart';
import 'settings_arrow_draft.dart';

/// A single focus target. The thumb never enters the remote traversal order.
class SettingsSliderTile extends StatefulWidget {
  final String title;
  final List<num> options;
  final num value;
  final String Function(num) label;
  final FutureOr<void> Function(num) onChanged;
  final bool enabled, autofocus;
  final TextDirection? sliderTextDirection;
  final bool busy;
  final bool applyOnKeyUp;
  const SettingsSliderTile({
    super.key,
    required this.title,
    required this.options,
    required this.value,
    required this.label,
    required this.onChanged,
    this.enabled = true,
    this.busy = false,
    this.autofocus = false,
    this.sliderTextDirection,
    this.applyOnKeyUp = false,
  });

  @override
  State<SettingsSliderTile> createState() => _SettingsSliderTileState();
}

class _SettingsSliderTileState extends State<SettingsSliderTile> {
  double? _draft;
  final _arrow = SettingsArrowDraft();

  void _refresh() {
    if (mounted) setState(() {});
  }

  int get _index {
    var nearest = 0;
    for (var i = 1; i < widget.options.length; i++) {
      if ((widget.options[i] - widget.value).abs() <
          (widget.options[nearest] - widget.value).abs()) {
        nearest = i;
      }
    }
    return nearest;
  }

  @override
  void didUpdateWidget(SettingsSliderTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value ||
        oldWidget.enabled != widget.enabled) {
      _draft = null;
    }
    if (!widget.applyOnKeyUp ||
        !listEquals(oldWidget.options, widget.options)) {
      _arrow.reset();
    } else if (!widget.enabled || widget.busy) {
      _arrow.cancel();
    } else if (oldWidget.value != widget.value) {
      _arrow.valueChanged(widget.options[_index], widget.options);
    }
  }

  @override
  Widget build(BuildContext context) {
    final options = widget.options;
    final onChanged = widget.onChanged;
    FutureOr<void> apply(int next) => onChanged(options[next]);
    void commit(int next) {
      if (widget.applyOnKeyUp) {
        _arrow.commit(next, refresh: _refresh, apply: apply);
      } else {
        apply(next);
      }
    }

    void change(int direction) {
      if (!widget.enabled || widget.busy) return;
      final index = _arrow.index ?? _index;
      final next = (index + direction).clamp(0, options.length - 1);
      if (next != index) commit(next);
    }

    final currentIndex = _index;
    final draftIndex = _arrow.index;
    final shownIndex = draftIndex ?? currentIndex;
    final sliderPosition = _draft ?? shownIndex.toDouble();
    final displayed = _draft == null && draftIndex == null
        ? widget.value
        : widget.options[sliderPosition.round()];
    return SettingsAdjustmentSemantics(
      enabled: widget.enabled && !widget.busy,
      label: widget.title,
      value: widget.label(displayed),
      increasedValue:
          widget.enabled &&
              !widget.busy &&
              shownIndex < widget.options.length - 1
          ? widget.label(widget.options[shownIndex + 1])
          : null,
      decreasedValue: widget.enabled && !widget.busy && shownIndex > 0
          ? widget.label(widget.options[shownIndex - 1])
          : null,
      onIncrease:
          widget.enabled &&
              !widget.busy &&
              shownIndex < widget.options.length - 1
          ? () => change(1)
          : null,
      onDecrease: widget.enabled && !widget.busy && shownIndex > 0
          ? () => change(-1)
          : null,
      child: FocusableSettingsTile(
        semanticContainer: false,
        autofocus: widget.autofocus,
        enabled: widget.enabled,
        busy: widget.busy,
        onKeyEvent: (_, event) {
          if (widget.applyOnKeyUp) {
            if (_draft != null) return KeyEventResult.ignored;
            return _arrow.handle(
              event,
              currentIndex: currentIndex,
              optionCount: widget.options.length,
              refresh: _refresh,
              apply: apply,
            );
          }
          if (event is KeyDownEvent || event is KeyRepeatEvent) {
            if (event.logicalKey == LogicalKeyboardKey.arrowLeft ||
                event.logicalKey == LogicalKeyboardKey.arrowRight) {
              change(
                event.logicalKey == LogicalKeyboardKey.arrowRight ? 1 : -1,
              );
              return KeyEventResult.handled;
            }
          }
          return KeyEventResult.ignored;
        },
        onFocusChange: widget.applyOnKeyUp
            ? (focused) {
                if (!focused && _arrow.cancel()) _refresh();
              }
            : null,
        title: ExcludeSemantics(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LayoutBuilder(
                builder: (context, constraints) => Row(
                  children: [
                    Expanded(child: Text(widget.title)),
                    const SizedBox(width: 8),
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: constraints.maxWidth * 0.4,
                      ),
                      child: Text(
                        widget.label(displayed),
                        textAlign: TextAlign.end,
                      ),
                    ),
                  ],
                ),
              ),
              ExcludeFocus(
                child: ExcludeSemantics(
                  child: Directionality(
                    textDirection:
                        widget.sliderTextDirection ??
                        Directionality.of(context),
                    child: Slider(
                      value: sliderPosition
                          .clamp(0, widget.options.length - 1)
                          .toDouble(),
                      max: (widget.options.length - 1).toDouble(),
                      divisions: widget.options.length > 1
                          ? widget.options.length - 1
                          : null,
                      label: widget.label(displayed),
                      onChanged: widget.enabled && !widget.busy
                          ? (value) => setState(() {
                              _arrow.cancel();
                              _draft = value;
                            })
                          : null,
                      onChangeEnd: widget.enabled && !widget.busy
                          ? (value) {
                              setState(() => _draft = null);
                              commit(value.round());
                            }
                          : null,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
