import 'package:flauncher/widgets/new_year_decorations.dart';
import 'dart:math' as math;
import 'package:flutter/foundation.dart' show ValueListenable, listEquals;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderAbstractViewport;
import 'package:flutter/services.dart';
import 'reordering_tile_viewport.dart';
import 'package:provider/provider.dart';

import '../category_appearance.dart';
import '../section_icons.dart';
import 'section_heading_icon.dart';
import '../home_layout.dart';
import '../models/app.dart';
import '../models/category.dart';
import '../providers/apps_service.dart';
import '../providers/appearance_service.dart';
import '../providers/settings_service.dart';
import '../theme/launcher_style.dart';
import '../l10n/app_localizations.dart';
import '../section_names.dart';
import '../tile_appearance.dart';
import 'app_card.dart';
import 'category_container_common.dart';
import 'category_focus.dart';
import 'home_scroll_motion.dart';
import 'home_scroll_anchor.dart';
import 'tile_paint_layer.dart';
import 'tile_theme_outline.dart';

class HomeSectionOpacity extends StatelessWidget {
  const HomeSectionOpacity({
    super.key,
    required this.sectionId,
    required this.activeSectionId,
    required this.first,
    required this.inactiveOpacity,
    required this.child,
    this.forceOpaque = false,
  });

  final int sectionId;
  final ValueListenable<int?>? activeSectionId;
  final bool first;
  final double inactiveOpacity;
  final Widget child;
  final bool forceOpaque;

  @override
  Widget build(BuildContext context) {
    final active = activeSectionId;
    Widget fade(bool selected, Widget? child) => AnimatedOpacity(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero : const Duration(milliseconds: 100),
      curve: LauncherStyle.tileFocusCurve,
      opacity: forceOpaque || selected ? 1 : inactiveOpacity,
      child: child,
    );
    if (active == null) return fade(false, child);
    return ValueListenableBuilder<int?>(
      valueListenable: active,
      builder: (_, id, child) => fade(id == null ? first : id == sectionId, child),
      child: child,
    );
  }
}

/// A section owns one scroll axis; navigation is based on data, never paint bounds.
class HomeSection extends StatefulWidget {
  // Package names cannot contain a colon.
  static const emptyTileKey = ':empty-section';
  final Category category;
  final bool first;
  final ValueListenable<int?>? activeSectionId;
  final bool previewed;
  final bool loading;
  final HomeScrollController? startupScroll;
  const HomeSection({
    super.key,
    required this.category,
    this.first = false,
    this.activeSectionId,
    this.previewed = false,
    this.loading = false,
    this.startupScroll,
  });

  static ({HomeLayout layout, double horizontalInset, double focusScale})
  layoutFor(
    BuildContext context, {
    required double availableWidth,
    required TileAppearance style,
    required int count,
    Category? category,
    CategoryAppearance? categoryStyle,
    double labelHeight = 0,
  }) {
    final legacyRow = category == null || category.type == CategoryType.row;
    final mode = categoryStyle?.resolvedLayout(legacyRow) ??
        (legacyRow ? 'row' : 'grid');
    final columns = categoryStyle?.resolvedColumns(
          legacyRow: legacyRow,
          legacyColumns: category?.columnsCount ?? 0,
        ) ??
        (mode == 'grid' ? category?.columnsCount ?? 0 : 0);
    final launcherStyle = LauncherStyle.of(context);
    final theme = context.watch<SettingsService>().themes;
    return HomeLayout.withFocusReserve(
      availableWidth: availableWidth,
      glow: style.focusBorderStyle() == 'glow',
      layoutForWidth: (width) => HomeLayout(
        mode: mode,
        count: count,
        availableWidth: width,
        style: style,
        requestedRows: categoryStyle?.rows ?? 2,
        requestedColumns: columns,
        labelHeight: labelHeight,
      ),
      focusScale: (width) => launcherStyle.tileFocusScale(
        theme, style, width: width, focused: true,
      ),
    );
  }

  @override
  State<HomeSection> createState() => _HomeSectionState();
}

class _HomeSectionState extends State<HomeSection> {
  final _scroll = ScrollController();
  double _verticalTileInsets = 0;
  double _topGlowOutset = 0;
  final _emptyTile = FocusNode();
  final _bounds = GlobalKey();
  CategoryFocusController? _focus;
  HomeLayout? _layout;
  double _horizontalInset = 32;
  List<App> _apps = [];
  bool _active = false;
  final _activeChanges = ValueNotifier<bool>(false);
  CategorySort? _appliedSort;
  int _request = 0;
  String? _signature;
  String? _pendingPackage;
  int? _preferredColumn;
  bool _revealScheduled = false;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = CategoryFocus.maybeOf(context);
    if (next != _focus) {
      _disconnect();
      _focus = next;
      next?.register(HomeSection.emptyTileKey, _emptyTile);
      next?.materialize = _select;
      next?.navigate = _navigate;
      next?.enter = _enter;
      next?.reveal = _scheduleReveal;
      next?.selected.addListener(_changed);
    }
  }

  void _disconnect() {
    _focus?.unregister(HomeSection.emptyTileKey, _emptyTile);
    _focus?.selected.removeListener(_changed);
    _focus?.materialize = null;
    _focus?.navigate = null;
    _focus?.enter = null;
    _focus?.reveal = null;
  }

  @override
  void dispose() {
    ++_request;
    _disconnect();
    _emptyTile.dispose();
    _activeChanges.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _changed() {
    if (!mounted) return;
    _scheduleReveal();
  }

  void _scheduleReveal() {
    if (_revealScheduled || !mounted) return;
    _revealScheduled = true;
    // Selection, focus notification and lazy materialization can all request
    // the same reveal. Read the committed focus once, after this frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _revealScheduled = false;
      if (mounted) _reveal();
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  AxisDirection _logicalDirection(AxisDirection direction) {
    if (Directionality.of(context) != TextDirection.rtl) return direction;
    return switch (direction) {
      AxisDirection.left => AxisDirection.right,
      AxisDirection.right => AxisDirection.left,
      _ => direction,
    };
  }

  bool _navigate(String package, AxisDirection direction) {
    final layout = _layout;
    final index = _apps.indexWhere(
      (a) => a.packageName == (_pendingPackage ?? package),
    );
    if (layout == null || index < 0) return true;
    final (row, column) = layout.cell(index);
    final vertical =
        direction == AxisDirection.up || direction == AxisDirection.down;
    if (!vertical) _preferredColumn = null;
    if (vertical) _preferredColumn ??= column;
    final nextRow = row + (direction == AxisDirection.up ? -1 : 1);
    final target = vertical && nextRow >= 0 && nextRow < layout.rows
        ? layout.start(nextRow) +
              math.min<int>(_preferredColumn!, layout.lengths[nextRow] - 1)
        : layout.neighbor(index, _logicalDirection(direction));
    if (target != null) {
      _select(_apps[target].packageName, preserveColumn: vertical,
          byArrow: !vertical || layout.mode == 'grid');
    } else if (direction == AxisDirection.up ||
        direction == AxisDirection.down) {
      final box = _bounds.currentContext?.findRenderObject() as RenderBox?;
      final fromStart =
          _horizontalInset +
          layout.cell(index).$2 * layout.stepX +
          layout.width / 2 -
          (layout.mode != 'grid' && _scroll.hasClients ? _scroll.offset : 0);
      final x = (box?.localToGlobal(Offset.zero).dx ?? 0) +
          (Directionality.of(context) == TextDirection.rtl
              ? (box?.size.width ?? 0) - fromStart : fromStart);
      ++_request;
      _pendingPackage = null;
      _focus?.leave?.call(direction, x);
    }
    return true;
  }

  Future<bool> _enter(AxisDirection direction, double x) async {
    if (_apps.isEmpty) return _select(HomeSection.emptyTileKey);
    if (_layout == null) return false;
    _preferredColumn = null;
    final l = _layout!;
    final row = direction == AxisDirection.down ? 0 : l.rows - 1;
    final box = _bounds.currentContext?.findRenderObject() as RenderBox?;
    final fromLeft = x - (box?.localToGlobal(Offset.zero).dx ?? 0);
    final localX =
        (Directionality.of(context) == TextDirection.rtl
            ? (box?.size.width ?? 0) - fromLeft : fromLeft) -
        _horizontalInset +
        (l.mode != 'grid' && _scroll.hasClients ? _scroll.offset : 0);
    final col = ((localX - l.width / 2) / l.stepX).round().clamp(
      0,
      l.lengths[row] - 1,
    );
    return _select(_apps[l.start(row) + col].packageName);
  }

  Future<bool> _select(String package, {bool preserveColumn = false, bool byArrow = false}) async {
    if (!mounted || ModalRoute.isCurrentOf(context) == false) return false;
    if (!preserveColumn) _preferredColumn = null;
    if (_apps.isEmpty && package == HomeSection.emptyTileKey) {
      ++_request;
      return _focus?.focusMounted(package) ?? false;
    }

    final request = ++_request;
    final origin = FocusManager.instance.primaryFocus;
    final index = _apps.indexWhere((a) => a.packageName == package);
    final l = _layout;
    if (index < 0 || l == null) return false;
    _pendingPackage = package;
    final materializing = _focus?.hasMountedPackage(package) != true;
    if (materializing) setState(() {});
    final (r, c) = l.cell(index);
    if (_scroll.hasClients) {
      final grid = l.mode == 'grid';
      revealHomeCard(context, _scroll.position,
          start: grid ? r * l.stepY : c * l.stepX,
          width: grid ? l.height + l.labelHeight : l.width,
          step: grid ? l.stepY : l.stepX, animate: byArrow);
    }
    // Mounted destinations can receive focus in this event's microtask. Waiting
    // for layout here adds a blank frame before the post-frame scroll reveal.
    if (!materializing) {
      _pendingPackage = null;
      final result = _focus?.focusMounted(package) ?? false;
      if (result) _scheduleReveal();
      return result;
    }
    WidgetsBinding.instance.ensureVisualUpdate();
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted ||
        ModalRoute.of(context)?.isCurrent == false ||
        request != _request ||
        (FocusManager.instance.primaryFocus != origin &&
            // A lazy reorder can dispose the old card and move focus to a
            // sibling. That is not a new navigation request by the user.
            (origin?.context != null || _focus?.hasFocus != true) &&
            FocusManager.instance.primaryFocus is! FocusScopeNode)) {
      if (request == _request) {
        _pendingPackage = null;
        if (mounted && materializing) setState(() {});
      }
      return false;
    }
    _pendingPackage = null;
    if (materializing) setState(() {});
    final result = _focus?.focusMounted(package) ?? false;
    if (result) _scheduleReveal();
    return result;
  }

  void _reveal() {
    if (!mounted || !_active || ModalRoute.isCurrentOf(context) == false) return;
    final index = _apps.indexWhere((a) => a.packageName == _focus?.lastPackage);
    final offset = _entryOffset(index);
    if (offset != null) revealHomeOffset(context, Scrollable.of(context).position, offset);
  }

  double? _entryOffset(int index) {
    if (!mounted) return null;
    final outer = Scrollable.maybeOf(context);
    final box = context.findRenderObject();
    final bounds = _bounds.currentContext?.findRenderObject();
    if (outer == null || box is! RenderBox || bounds is! RenderBox || !bounds.hasSize) return null;
    final viewport = RenderAbstractViewport.maybeOf(box);
    if (viewport is! RenderBox) return null;
    final style =
        context.read<AppearanceService?>()?.appearance ??
        const TileAppearance();
    final pos = outer.position;
    final sectionTop =
        box.localToGlobal(Offset.zero, ancestor: viewport).dy + pos.pixels;
    var offset = style.anchored
        ? sectionTop - pos.viewportDimension * style.sectionPosition
        : pos.pixels;
    final l = _layout;
    if (_apps.isEmpty || (index >= 0 && l != null)) {
      var top = bounds.localToGlobal(Offset.zero, ancestor: viewport).dy +
          pos.pixels;
      final double height;
      if (index >= 0 && l != null) {
        // The selected row is pinned while the grid moves underneath it.
        // The outer viewport must not compensate for the same motion twice.
        final inner = l.mode == 'grid' && _scroll.hasClients
            ? homeScrollTarget(_scroll.position) ?? _scroll.offset : 0.0;
        top += l.cell(index).$1 * l.stepY - inner;
        top -= _topGlowOutset;
        height = l.height + l.labelHeight + _verticalTileInsets + _topGlowOutset;
      } else {
        height = bounds.size.height;
      }
      final bottom = top + height;
      if (top < offset) offset = top;
      if (bottom > offset + pos.viewportDimension) {
        offset = bottom - pos.viewportDimension;
      }
    }
    return offset;
  }

  void _move(App app, AxisDirection direction) {
    final index = _apps.indexOf(app);
    final target = _layout?.neighbor(index, _logicalDirection(direction));
    if (target == null) return;
    final service = context.read<AppsService>();
    service.setPendingReorderFocus(app.packageName, widget.category.id, target);
    service.reorderApplication(
      widget.category,
      widget.category.applications.indexOf(app),
      widget.category.applications.indexOf(_apps[target]),
    );
  }

  @override
  Widget build(BuildContext context) {
    widget.startupScroll?.startupOffset = () => _entryOffset(0);
    final service = context.watch<AppearanceService?>();
    final style =
        service?.tilesFor(widget.category.id) ?? const TileAppearance();
    final categoryStyle = service?.category(widget.category.id);
    final oldSelected = _focus?.lastPackage;
    final oldIndex = _apps.indexWhere((a) => a.packageName == oldSelected);
    // An explicit sort-mode change must bypass the focused section order lock.
    final sortChanged = _appliedSort != widget.category.sort;
    _appliedSort = widget.category.sort;
    // Usage sorts update after each successful launch, retaining focus by package.
    // AppsService already applies hidden only to automatic categories.
    final incoming = widget.category.applications.toList();
    if (_active &&
        !sortChanged &&
        widget.category.sort != CategorySort.manual &&
        widget.category.sort != CategorySort.mostUsed &&
        widget.category.sort != CategorySort.lastUsed &&
        _apps.isNotEmpty) {
      final byId = {for (final a in incoming) a.packageName: a};
      _apps = [
        for (final a in _apps)
          if (byId.containsKey(a.packageName)) byId.remove(a.packageName)!,
        ...byId.values,
      ];
    } else {
      _apps = incoming;
    }
    _focus?.configure(
      _apps.isEmpty
          ? const [HomeSection.emptyTileKey]
          : _apps.map((a) => a.packageName),
    );
    final padding =
        style.number('sectionPadding') ?? categoryStyle?.padding ?? 0;
    final showHeader = style.sectionTitles || style.labels == 'selected';
    Widget selectedLabel(String? package) => Text(
      _apps.where((a) => a.packageName == package).firstOrNull?.displayName ?? '',
      key: ValueKey(('selected-app-label', widget.category.id)),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: style.labelStyle,
    );
    Widget sectionHeader(double inset) =>
      Padding(
        padding: EdgeInsets.fromLTRB(inset, 8, inset, style.sectionTitles ? style.sectionTitleGap : 8),
        child: Row(
          children: [
            if (style.sectionTitles) Flexible(child:HolidayRibbon(child:Row(mainAxisSize:MainAxisSize.min,children:[
            if (style.sectionIcons) ...[
              SectionHeadingIcon(
                categoryStyle?.titleIcon ?? SectionIcon.forCategory(widget.category),
              ),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Text(
                localizedSectionName(
                  widget.category.name,
                  AppLocalizations.of(context)!,
                ),
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontSize: style.number('sectionTitleSize'),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            ]))),
            if (style.labels == 'selected') ...[
              if (style.sectionTitles)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text('·', style: style.labelStyle),
                ),
              Expanded(
                child: _focus == null ? selectedLabel(null) :
                    ValueListenableBuilder<String?>(
                      valueListenable: _focus!.selected,
                      builder: (_, package, _) => selectedLabel(package),
                    ),
              ),
            ],
          ],
        ),
      );

    return Focus(
      onFocusChange: (active) {
        if (!mounted || active == _active) return;
        _active = active;
        _activeChanges.value = active;
        // Only releasing a deferred automatic order requires a new layout.
        // Focus decoration itself must not rebuild every card in the section.
        if (!active && !listEquals(widget.category.applications, _apps)) {
          setState(() {});
        }
      },
      child: ValueListenableBuilder<bool>(
        valueListenable: _activeChanges,
        builder: (_, active, child) => HomeSectionOpacity(
          sectionId: widget.category.id,
          activeSectionId: widget.activeSectionId,
          first: widget.first,
          forceOpaque: widget.previewed || active,
          inactiveOpacity: style.number('inactiveOpacity') ?? 1,
          child: child!,
        ),
        child: Container(
          decoration: style.sectionDecoration(fallbackColor: categoryStyle?.background),
          padding: EdgeInsets.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_apps.isEmpty && showHeader) sectionHeader(16),
              if (_apps.isEmpty)
                Focus(
                  key: _bounds,
                  canRequestFocus: false,
                  onKeyEvent: (_, event) {
                    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
                      return KeyEventResult.ignored;
                    }
                    if (event.logicalKey == LogicalKeyboardKey.arrowLeft ||
                        event.logicalKey == LogicalKeyboardKey.arrowRight) {
                      return KeyEventResult.handled;
                    }
                    final direction = switch (event.logicalKey) {
                      LogicalKeyboardKey.arrowUp => AxisDirection.up,
                      LogicalKeyboardKey.arrowDown => AxisDirection.down,
                      _ => null,
                    };
                    final leave = _focus?.leave;
                    if (direction == null || leave == null) {
                      return KeyEventResult.ignored;
                    }
                    leave(direction, _emptyTile.rect.center.dx);
                    return KeyEventResult.handled;
                  },
                  child: categoryContainerEmptyState(
                    context,
                    focusNode: _emptyTile,
                    scrollOnFocus: false,
                    onFocusChange: (focused) {
                      if (focused) {
                        _focus?.record(HomeSection.emptyTileKey, _emptyTile);
                        _scheduleReveal();
                      }
                    },
                  ),
                ),
              if (_apps.isNotEmpty)
                LayoutBuilder(
                  builder: (context, constraints) {
                    final labelHeight =
                        style.labels == 'all' && style.labelPosition == 'below'
                        ? style.labelSize *
                                  MediaQuery.textScalerOf(context).scale(1) *
                                  1.4 +
                              8
                        : 0.0;
                    final result = HomeSection.layoutFor(
                      context,
                      availableWidth: constraints.maxWidth,
                      style: style,
                      count: _apps.length,
                      category: widget.category,
                      categoryStyle: categoryStyle,
                      labelHeight: labelHeight,
                    );
                    final l = result.layout;
                    final focusGrowth = l.height * (result.focusScale - 1);
                    final lift = style.focusEffect == 'lift' ? style.focusLift : 0.0;
                    final glow = style.focusBorderStyle() == 'glow';
                    final glowExtent = TileGlowPainter.extent * result.focusScale;
                    final topGrowth = labelHeight > 0 ? focusGrowth : focusGrowth / 2;
                    final bottomGrowth = labelHeight > 0 ? -labelHeight : focusGrowth / 2;
                    final topPaintReserve =
                        glow ? topGrowth + lift + glowExtent : 0.0;
                    var topInset = style.compactSectionInset(
                      l.inset,
                      focusReserve: topGrowth + lift + 2,
                      paintReserve: topPaintReserve,
                    );
                    const defaultTitleGap = TileAppearance.defaultSectionTitleGap;
                    if (style.sectionTitles &&
                        style.sectionTitleGap < defaultTitleGap) {
                      final compactTopInset = style.contentRowTopInset(
                        focusGrowth: focusGrowth,
                        lift: lift,
                      );
                      final compactness =
                          1 - style.sectionTitleGap / defaultTitleGap;
                      topInset -=
                          math.max(0.0, topInset - compactTopInset) * compactness;
                    }
                    final glowOutset = math.max(0.0, topPaintReserve - topInset);
                    final bottomInset = style.compactSectionInset(
                      l.inset,
                      focusReserve: bottomGrowth + 2,
                      paintReserve: glow ? bottomGrowth - lift + glowExtent : 0,
                    );
                    _verticalTileInsets = topInset + bottomInset;
                    _topGlowOutset = glowOutset;
                    _horizontalInset = result.horizontalInset;
                    _layout = l;
                    final signature =
                        '${l.mode}:${l.columns}:${l.rows}:${l.width}:${l.height}:${l.gapX}:${l.gapY}:${l.labelHeight}:${categoryStyle?.maxRows ?? 0}:${style.labels}:${service?.appearance.anchored}:${service?.appearance.sectionPosition}:$padding:${style.sectionTitles}:${style.sectionTitleSize}:${style.sectionTitleGap}:${_apps.map((a) => a.packageName).join(',')}';
                    if (_signature != signature) {
                      _signature = signature;
                      _preferredColumn = null;
                      if (_active) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          if (mounted && _apps.isNotEmpty) {
                            _select(
                              _apps.any((a) => a.packageName == oldSelected)
                                  ? oldSelected!
                                  : _apps[oldIndex.clamp(0, _apps.length - 1)]
                                        .packageName,
                            );
                          }
                        });
                      }
                    }
                    Widget card(int index) {
                      final a = _apps[index];
                      final (r, c) = l.cell(index);
                      return SizedBox(
                        width: l.width,
                        height: l.height + labelHeight,
                        child: AppCard(
                          key: ValueKey(a.packageName),
                          index: index,
                          category: widget.category,
                          application: a,
                          preview: widget.loading,
                          autofocus: false,
                          handleUpNavigationToSettings: widget.first && r == 0,
                          isFirstInRow: c == 0,
                          isLastInRow: c == l.lengths[r] - 1,
                          onMove: (d) => _move(a, d),
                          onMoveEnd: () => context
                              .read<AppsService>()
                              .saveApplicationOrderInCategory(widget.category),
                          onMoveCancel: () => context
                              .read<AppsService>()
                              .cancelReorderApplication(widget.category),
                        ),
                      );
                    }

                    final maxRows = categoryStyle?.maxRows ?? 0;
                    final height = l.windowHeight(maxRows) -
                        2 * l.inset + _verticalTileInsets;
                    final child = ReorderingTileViewport(
                      prefetch: !widget.loading,
                      layout: l,
                      packages: _apps.map((app) => app.packageName).toList(),
                      controller: _scroll,
                      selected: _focus?.lastPackage,
                      selection: _focus?.selected,
                      requested: _pendingPackage,
                      animate: style.animateReordering && !MediaQuery.disableAnimationsOf(context),
                      physics: l.mode == 'grid' && maxRows == 0
                          ? const NeverScrollableScrollPhysics() : const ClampingScrollPhysics(),
                      itemBuilder: (_, index) => card(index),
                    );
                    final tiles = SizedBox(
                      key: _bounds,
                      height: height,
                      child: ClipRect(
                        clipper: glowOutset > 0
                            ? _SectionTilesClipper(glowOutset)
                            : null,
                        child: TilePaintLayer(
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(
                              _horizontalInset,
                              topInset,
                              _horizontalInset,
                              bottomInset,
                            ),
                            child: child,
                          ),
                        ),
                      ),
                    );
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (showHeader)
                          sectionHeader(
                            style.sectionTitles && style.sectionTitleAligned
                                ? _horizontalInset
                                : 16,
                          ),
                        tiles,
                      ],
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTilesClipper extends CustomClipper<Rect> {
  const _SectionTilesClipper(this.glowOutset);

  final double glowOutset;

  // The focus halo can fade into the heading's space in a compact section.
  @override
  Rect getClip(Size size) => Rect.fromLTRB(0, -glowOutset, size.width, size.height);

  @override
  bool shouldReclip(_SectionTilesClipper oldClipper) =>
      glowOutset != oldClipper.glowOutset;
}
