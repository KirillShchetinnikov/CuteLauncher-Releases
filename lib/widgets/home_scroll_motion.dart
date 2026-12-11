import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../providers/appearance_service.dart';
import '../tile_appearance.dart';
import 'scroll_motion.dart';

double? homeScrollTarget(ScrollPosition position) =>
    ScrollMotion.active(position)?.target;

/// The viewport pins the selected card while the strip catches up.
void revealHomeCard(
  BuildContext context,
  ScrollPosition position, {
  required double start,
  required double width,
  required double step,
  required bool animate,
}) {
  final offset = position.pixels;
  final endOffset = start + width - position.viewportDimension;
  final target = start < offset
      ? start
      : endOffset.clamp(offset, double.infinity);
  revealHomeOffset(context, position, target, animate: animate, step: step);
}

/// All home sections share the same motion on their enclosing viewport.
/// Repeated focus notifications must not restart an in-flight reveal.
void revealHomeOffset(
  BuildContext context,
  ScrollPosition position,
  double offset, {
  bool animate = true,
  double step = double.infinity,
}) {
  final target = offset.clamp(
    position.minScrollExtent,
    position.maxScrollExtent,
  );
  if (target == position.pixels && !position.isScrollingNotifier.value) return;
  final style =
      context.read<AppearanceService?>()?.appearance ?? const TileAppearance();
  final horizontal = position.axis == Axis.horizontal;
  final enabled = horizontal
      ? style.smoothRowScroll
      : style.smoothSectionScroll;
  if (!animate || !enabled || MediaQuery.disableAnimationsOf(context)) {
    position.jumpTo(target);
    return;
  }
  final pending = ScrollMotion.active(position);
  if (pending != null && (pending.target - target).abs() <= .5) {
    return;
  }
  // A reversal may ask to stay at the current offset while the old animation
  // is still heading elsewhere. Cancel that motion instead of ignoring it.
  if ((target - position.pixels).abs() <= .5) {
    if (position.isScrollingNotifier.value) position.jumpTo(target);
    return;
  }
  final speed = horizontal ? style.rowScrollSpeed : style.sectionScrollSpeed;
  ScrollMotion.animate(
    position,
    target,
    duration: Duration(microseconds: (200000 / speed).round()),
    step: step,
  );
}
