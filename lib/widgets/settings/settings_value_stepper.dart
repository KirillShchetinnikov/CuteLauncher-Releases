import 'dart:async';

import 'settings_adjustment_semantics.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'focusable_settings_tile.dart';
import 'settings_choice_tile.dart';
import 'settings_arrow_draft.dart';
import 'settings_slider_tile.dart';
import 'settings_value_text.dart';

/// One remote focus target; horizontal keys change the value in place.
class SettingsValueStepper extends StatefulWidget {
  final String title;
  final Widget? leading;
  final List<dynamic> options;
  final dynamic value;
  final String Function(dynamic) label;
  final FutureOr<void> Function(dynamic) onChanged;
  final bool autofocus;
  final bool valueBelow;
  final bool enabled;
  final bool useSlider;
  final bool inlineChoices;
  final bool busy;
  final bool applyOnKeyUp;
  const SettingsValueStepper({
    super.key,
    required this.title,
    this.leading,
    required this.options,
    required this.value,
    required this.label,
    required this.onChanged,
    this.autofocus = false,
    this.valueBelow = false,
    this.enabled = true,
    this.busy = false,
    this.useSlider = true,
    this.inlineChoices = false,
    this.applyOnKeyUp = false,
  });

  @override
  State<SettingsValueStepper> createState() => _SettingsValueStepperState();
}

class _SettingsValueStepperState extends State<SettingsValueStepper> {
  final _arrow = SettingsArrowDraft();

  void _refresh() {
    if (mounted) setState(() {});
  }

  @override
  void didUpdateWidget(SettingsValueStepper oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.applyOnKeyUp ||
        !listEquals(oldWidget.options, widget.options)) {
      _arrow.reset();
    } else if (!widget.enabled || widget.busy) {
      _arrow.cancel();
    } else if (oldWidget.value != widget.value) {
      _arrow.valueChanged(widget.value, widget.options);
    }
  }

  @override
  Widget build(BuildContext context) {
    final SettingsValueStepper(
      :title,
      :leading,
      :options,
      :value,
      :label,
      :onChanged,
      :autofocus,
      :valueBelow,
      :enabled,
      :useSlider,
      :inlineChoices,
      :busy,
      :applyOnKeyUp,
    ) = widget;
    if (options.isEmpty) return const SizedBox.shrink();
    if (!inlineChoices &&
        !options.every((option) => option == null || option is num)) {
      return SettingsChoiceTile<dynamic>(
        leading: leading,
        title: title,
        value: value,
        options: options,
        label: label,
        onChanged: onChanged,
        enabled: enabled,
        busy: busy,
        autofocus: autofocus,
      );
    }
    if (useSlider &&
        options.length > 10 &&
        options.every((option) => option is num)) {
      return SettingsSliderTile(
        title: title,
        value: value as num,
        options: options.cast<num>(),
        label: label,
        onChanged: onChanged,
        enabled: enabled,
        busy: busy,
        autofocus: autofocus,
        applyOnKeyUp: applyOnKeyUp,
      );
    }
    var index = options.indexOf(value);
    if (index < 0 && value is num) {
      index = options.indexWhere((option) => option is num);
      for (var i = 1; i < options.length; i++) {
        if (options[i] is! num) continue;
        if (((options[i] as num) - value).abs() <
            ((options[index] as num) - value).abs()) {
          index = i;
        }
      }
    }
    index = index.clamp(0, options.length - 1);
    final draftIndex = _arrow.index;
    final shownIndex = draftIndex ?? index;
    final shownValue = draftIndex == null ? value : options[draftIndex];
    final canDecrease = enabled && !busy && shownIndex > 0;
    final canIncrease = enabled && !busy && shownIndex < options.length - 1;
    FutureOr<void> apply(int next) => onChanged(options[next]);
    void change(int direction) {
      if (!enabled || busy) return;
      final next = shownIndex + direction;
      if (next < 0 || next >= options.length) return;
      if (applyOnKeyUp) {
        _arrow.commit(next, refresh: _refresh, apply: apply);
      } else {
        apply(next);
      }
    }

    Widget arrow(bool enabled, IconData icon, int direction) => GestureDetector(
      onTap: enabled ? () => change(direction) : null,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: inlineChoices ? 4 : 8,
          vertical: 12,
        ),
        child: Icon(
          icon,
          size: 20,
          color: enabled
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).disabledColor,
        ),
      ),
    );
    return SettingsAdjustmentSemantics(
      enabled: enabled && !busy,
      label: title,
      value: label(shownValue),
      increasedValue: canIncrease ? label(options[shownIndex + 1]) : null,
      decreasedValue: canDecrease ? label(options[shownIndex - 1]) : null,
      onDecrease: canDecrease ? () => change(-1) : null,
      onIncrease: canIncrease ? () => change(1) : null,
      child: FocusableSettingsTile(
        onKeyEvent: (_, event) {
          if (applyOnKeyUp) {
            return _arrow.handle(
              event,
              currentIndex: index,
              optionCount: options.length,
              refresh: _refresh,
              apply: apply,
            );
          }
          if (enabled &&
              !busy &&
              (event is KeyDownEvent || event is KeyRepeatEvent)) {
            if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
              change(-1);
              return KeyEventResult.handled;
            }
            if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
              change(1);
              return KeyEventResult.handled;
            }
          }
          return KeyEventResult.ignored;
        },
        onFocusChange: applyOnKeyUp
            ? (focused) {
                if (!focused && _arrow.cancel()) _refresh();
              }
            : null,
        semanticContainer: false,
        leading: leading == null ? null : ExcludeSemantics(child: leading),
        autofocus: autofocus,
        enabled: enabled,
        busy: busy,
        title: ExcludeSemantics(
          child: valueBelow
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title),
                    Row(
                      children: [
                        arrow(canDecrease, Icons.chevron_left, -1),
                        Expanded(
                          child: SettingsValueText(
                            text: Text(label(shownValue)),
                            alignment: TextAlign.start,
                          ),
                        ),
                        arrow(canIncrease, Icons.chevron_right, 1),
                      ],
                    ),
                  ],
                )
              : Text(title),
        ),
        trailing: valueBelow
            ? null
            : ExcludeSemantics(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    arrow(canDecrease, Icons.chevron_left, -1),
                    Flexible(
                      child: SettingsValueText(
                        text: Text(label(shownValue)),
                        alignment: TextAlign.end,
                      ),
                    ),
                    arrow(canIncrease, Icons.chevron_right, 1),
                  ],
                ),
              ),
      ),
    );
  }
}
