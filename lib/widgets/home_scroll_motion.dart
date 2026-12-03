import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../providers/appearance_service.dart';
import '../tile_appearance.dart';

final _targets = Expando<({double offset, Future<void> motion})>(
  'home scroll target',
);

bool isRevealingHomeCard(ScrollPosition position) =>
    _targets[position] != null && position.isScrollingNotifier.value;

/// Bound the distance still to animate when key repeats outpace the strip.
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
  revealHomeOffset(
    context,
    position,
    target,
    animate: animate,
    maxAnimatedDistance: step,
  );
}

/// All home sections share the same motion on their enclosing viewport.
/// Repeated focus notifications must not restart an in-flight reveal.
void revealHomeOffset(
  BuildContext context,
  ScrollPosition position,
  double offset, {
  bool animate = true,
  double maxAnimatedDistance = double.infinity,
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
    _targets[position] = null;
    position.jumpTo(target);
    return;
  }
  final pending = _targets[position];
  if (position.isScrollingNotifier.value &&
      pending != null &&
      (pending.offset - target).abs() <= .5) {
    return;
  }
  // A reversal may ask to stay at the current offset while the old animation
  // is still heading elsewhere. Cancel that motion instead of ignoring it.
  if ((target - position.pixels).abs() <= .5) {
    _targets[position] = null;
    if (position.isScrollingNotifier.value) position.jumpTo(target);
    return;
  }
  final distance = target - position.pixels;
  if (distance.abs() > maxAnimatedDistance) {
    position.jumpTo(target - distance.sign * maxAnimatedDistance);
  }
  final speed = horizontal ? style.rowScrollSpeed : style.sectionScrollSpeed;
  final motion = position.animateTo(
    target,
    duration: Duration(microseconds: (200000 / speed).round()),
    curve: Curves.easeInOut,
  );
  _targets[position] = (offset: target, motion: motion);
  motion.whenComplete(() {
    if (_targets[position]?.motion == motion) _targets[position] = null;
  });
}
