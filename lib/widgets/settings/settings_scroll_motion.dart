import 'package:flutter/widgets.dart';

import '../../theme/launcher_style.dart';
import '../scroll_motion.dart';

void scrollSettingsTo(
  BuildContext context,
  ScrollPosition position,
  double target, {
  bool text = false,
}) {
  final duration = LauncherStyle.of(context).scrollDuration;
  if (MediaQuery.disableAnimationsOf(context) || duration == Duration.zero) {
    position.jumpTo(target);
    return;
  }
  ScrollMotion.animate(
    position,
    target,
    duration: duration,
    initialSlope: text ? 1 : 0,
    initialRamp: text ? 0 : .2,
    relative: text,
  );
}

void stopSettingsScroll(ScrollPosition position) {
  if (ScrollMotion.active(position) != null) position.jumpTo(position.pixels);
}

/// Count repeated steps from the destination, but reverse from the visible offset.
bool scrollSettingsText(
  BuildContext context,
  ScrollPosition position,
  double step,
) {
  final motion = ScrollMotion.active(position);
  final pending = motion != null && motion.relative;
  final current = position.pixels;
  final continuing = pending && (motion.target - current) * step > 0;
  final origin = continuing ? motion.target : current;
  final target = (origin + step).clamp(
    position.minScrollExtent,
    position.maxScrollExtent,
  );
  if (target == current) {
    if (pending) stopSettingsScroll(position);
    return false;
  }
  scrollSettingsTo(context, position, target, text: true);
  return true;
}
