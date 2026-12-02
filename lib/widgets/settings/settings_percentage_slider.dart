import 'dart:async';

import 'package:flutter/material.dart';

import 'settings_slider_tile.dart';

class SettingsPercentageSlider extends StatelessWidget {
  final String title;
  final double value;
  final FutureOr<void> Function(double) onChanged;
  final bool applyOnKeyUp;
  const SettingsPercentageSlider({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.applyOnKeyUp = false,
  });
  @override
  Widget build(BuildContext context) => SettingsSliderTile(
    title: title,
    value: value,
    options: [for (var i = 0; i <= 100; i++) i / 100],
    label: (value) => '${(value * 100).round()}%',
    onChanged: (value) => onChanged(value.toDouble()),
    applyOnKeyUp: applyOnKeyUp,
  );
}
