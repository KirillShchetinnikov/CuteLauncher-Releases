import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';

import '../home_layout.dart';
import 'home_scroll_motion.dart';

/// Keeps each mounted card keyed by package while its layout position changes.
/// Only cards near the viewport (and the selected card) are materialized.
class ReorderingTileViewport extends StatefulWidget {
  final HomeLayout layout;
  final List<String> packages;
  final ScrollController controller;
  final IndexedWidgetBuilder itemBuilder;
  final String? selected;
  final ValueListenable<String?>? selection;
  final String? requested;
  final bool animate;
  final bool keyByPosition;
  /// The provisional Home layout requests artwork inside the screen first.
  final bool prefetch;
  final double rowLookaheadScreens;
  final ScrollPhysics? physics;
  // Diagnostic A/B switch: materialize the entire configured Home, including
  // off-screen rows and horizontal cards. Ordinary builds keep the lazy policy.
  final bool materializeAll;

  const ReorderingTileViewport({
    super.key,
    required this.layout,
    required this.packages,
    required this.controller,
    required this.itemBuilder,
    this.selected,
    this.selection,
    this.requested,
    this.animate = true,
    this.keyByPosition = false,
    this.prefetch = true,
    this.rowLookaheadScreens = 1.0,
    this.physics,
    this.materializeAll = const bool.fromEnvironment('CUTE_HOME_MATERIALIZE_ALL'),
  });

  @override
  State<ReorderingTileViewport> createState() => _ReorderingTileViewportState();
}

class _ReorderingTileViewportState extends State<ReorderingTileViewport>
    with SingleTickerProviderStateMixin {
  ScrollPosition? _outer;
  bool _nearScreen = false, _visibilityScheduled = false;
  (int, int)? _screenRows;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final position = Scrollable.maybeOf(context)?.position;
    if (_outer != position) {
      _outer?.removeListener(_scheduleVisibility);
      _outer = position;
      _outer?.addListener(_scheduleVisibility);
    }
    _scheduleVisibility();
  }

  void _scheduleVisibility() {
    if (_visibilityScheduled) return;
    _visibilityScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _visibilityScheduled = false;
      if (!mounted) return;
      final box = context.findRenderObject();
      if (box is! RenderBox || !box.hasSize || !box.attached) return;
      final screen = Offset.zero & MediaQuery.sizeOf(context);
      // Prepare neighboring rows before a fast D-pad descent reaches them.
      // A 120 dp entry margin created whole feeds during the transition frame.
      // Keep visited rows for twice the entry distance on a short reversal.
      final lookahead = screen.height * widget.rowLookaheadScreens;
      final margin = widget.prefetch ? math.max(120.0, lookahead * (_nearScreen ? 2 : 1)) : 0.0;
      final visible = (box.localToGlobal(Offset.zero) & box.size)
          .overlaps(screen.inflate(margin));
      // An unlimited grid is as tall as its contents. Its own viewport cannot
      // tell which rows the outer Home scroll has actually brought on screen.
      final step = widget.layout.stepY;
      final screenRows = visible && widget.layout.mode == 'grid' && box.size.height > screen.height
          ? ((box.globalToLocal(screen.topLeft).dy / step).floor(),
              (box.globalToLocal(screen.bottomRight).dy / step).ceil())
          : null;
      if (visible != _nearScreen || screenRows != _screenRows) {
        setState(() {
          _nearScreen = visible;
          _screenRows = screenRows;
        });
      }
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }
  void _onPointerSignal(PointerSignalEvent event) {
    if (widget.layout.mode == 'grid' ||
        event is! PointerScrollEvent ||
        event.scrollDelta.dx != 0 ||
        event.scrollDelta.dy == 0 ||
        !widget.controller.hasClients) {
      return;
    }
    final position = widget.controller.position;
    if (!position.physics.shouldAcceptUserOffset(position)) return;
    final delta = event.scrollDelta.dy;
    final target = (position.pixels + delta).clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    );
    // Leave the wheel to the outer page at either end of a tape.
    if (target == position.pixels) return;
    GestureBinding.instance.pointerSignalResolver.register(event, (_) {
      if (mounted && widget.controller.hasClients) {
        widget.controller.position.pointerScroll(delta);
      }
    });
  }

  late final AnimationController _motion = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 280),
    value: 1,
  );
  Map<String, Offset> _origins = {};
  late Map<String, Offset> _targets;
  double get _progress => Curves.easeInOutCubic.transform(_motion.value);

  Map<String, Offset> _positions() {
    final layout = widget.layout;
    var index = 0;
    return {
      for (var row = 0; row < layout.rows; row++)
        for (var col = 0; col < layout.lengths[row]; col++)
          widget.packages[index++]: Offset(col * layout.stepX, row * layout.stepY),
    };
  }

  Offset _position(String package) {
    final target = _targets[package]!;
    if (!_motion.isAnimating) return target;
    return Offset.lerp(_origins[package] ?? target, target, _progress)!;
  }

  @override
  void initState() {
    super.initState();
    _targets = _positions();
  }

  @override
  void didUpdateWidget(ReorderingTileViewport oldWidget) {
    super.didUpdateWidget(oldWidget);
    _scheduleVisibility();
    final next = _positions();
    final sameGeometry =
        widget.layout.mode == oldWidget.layout.mode &&
        widget.layout.stepX == oldWidget.layout.stepX &&
        widget.layout.stepY == oldWidget.layout.stepY;
    if (widget.animate &&
        sameGeometry &&
        !listEquals(widget.packages, oldWidget.packages) &&
        setEquals(next.keys.toSet(), _targets.keys.toSet())) {
      // Restart from the currently painted positions if another launch arrives.
      _origins = {for (final package in next.keys) package: _position(package)};
      _targets = next;
      _motion.forward(from: 0);
    } else if (!widget.animate || !sameGeometry || !mapEquals(next, _targets)) {
      _origins = {};
      _targets = next;
      _motion.value = 1;
    }
  }

  @override
  void dispose() {
    _outer?.removeListener(_scheduleVisibility);
    _motion.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, bounds) {
      final l = widget.layout;
      final vertical = l.mode == 'grid';
      // Reuse mounted card widgets while only scroll/selection/positions change.
      // A new layout or parent configuration rebuilds this bounded cache.
      var cards = <String, Widget>{};
      return AnimatedBuilder(
        animation: Listenable.merge([_motion, widget.controller, widget.selection]),
        builder: (context, _) {
          final selected = widget.selection?.value ?? widget.selected;
          final scroll = widget.controller.hasClients
              ? widget.controller.offset
              : 0.0;
          var viewport = Rect.fromLTWH(
            vertical ? 0 : scroll,
            vertical ? scroll : 0,
            bounds.maxWidth,
            bounds.maxHeight,
          );
          final screenRows = _screenRows;
          if (vertical && screenRows != null) {
            viewport = viewport.intersect(Rect.fromLTRB(0, scroll + screenRows.$1 * l.stepY,
                bounds.maxWidth, scroll + screenRows.$2 * l.stepY));
          }
          if (widget.prefetch) viewport = viewport.inflate(math.max(l.stepX, l.stepY));
          final size = Size(l.width, l.height + l.labelHeight);
          // Pin the real focused tile while the strip slides under it. Keep
          // pointer scrolling and tile-reorder animations in normal layout.
          final destination = widget.requested ?? selected;
          final pinSelection = destination != null && widget.controller.hasClients &&
              homeScrollTarget(widget.controller.position) != null;
          final visible = <int>[
            for (var i = 0; i < widget.packages.length; i++)
              if (widget.materializeAll || widget.packages[i] == selected ||
                  widget.packages[i] == widget.requested ||
                  _nearScreen && viewport.overlaps(_position(widget.packages[i]) & size)) i,
          ];
          cards = {
            for (final i in visible)
              widget.packages[i]: cards[widget.packages[i]] ?? widget.itemBuilder(context, i),
          };
          final pinned = pinSelection ? widget.packages.indexOf(destination) : -1;
          if (pinned >= 0 && visible.remove(pinned)) visible.add(pinned);
          Offset positionFor(int index) {
            final origin = _position(widget.packages[index]);
            if (index != pinned) return origin;
            if (vertical) {
              final end = scroll + math.max(0.0, bounds.maxHeight - size.height);
              return Offset(origin.dx, origin.dy.clamp(scroll, end));
            }
            final end = scroll + math.max(0.0, bounds.maxWidth - size.width);
            return Offset(origin.dx.clamp(scroll, end), origin.dy);
          }
          Widget positioned(int index) {
            final package = widget.packages[index];
            final origin = positionFor(index);
            return PositionedDirectional(
              key: ValueKey(('tile-position', widget.keyByPosition ? index : package)),
              start: origin.dx,
              top: origin.dy,
              width: size.width,
              height: size.height,
              child: cards[package]!,
            );
          }
          return Listener(
            onPointerSignal: _onPointerSignal,
            child: SingleChildScrollView(
              controller: widget.controller,
              primary: false,
              scrollDirection: vertical ? Axis.vertical : Axis.horizontal,
              physics: widget.physics,
              child: SizedBox(
                width: vertical
                    ? bounds.maxWidth
                    : math.max(bounds.maxWidth, l.contentWidth - l.inset * 2),
                height: vertical
                    ? math.max(bounds.maxHeight, l.contentHeight - l.inset * 2)
                    : bounds.maxHeight,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [for (final i in visible) positioned(i)],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}
