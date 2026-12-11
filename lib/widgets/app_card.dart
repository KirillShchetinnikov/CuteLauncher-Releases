import 'package:flauncher/providers/new_year_service.dart';
import 'package:flauncher/widgets/new_year_decorations.dart';
import 'tile_artwork.dart';
import '../key_sounds.dart';
import 'package:flauncher/widgets/launcher_dialog.dart';
import 'tile_paint_layer.dart';
import 'tile_focus_scroll.dart';
import 'package:flauncher/theme/launcher_style.dart';
/*
 * FLauncher
 * Copyright (C) 2021  Étienne Fesser
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */

import 'dart:async';
import '../app_focus_color.dart';
import '../content_image.dart';
import '../diagnostics_store.dart';
import '../diagnostics/startup_trace.dart';
import '../home_tile_diagnostics.dart';
import '../providers/appearance_service.dart';
import '../tile_appearance.dart';
import '../tile_image_geometry.dart';
import 'appearance_surface.dart';
import 'initial_app_images.dart';
import 'home_skeleton.dart';

import 'package:flauncher/actions.dart';
import 'package:flauncher/app_image_type.dart';
import 'package:flauncher/providers/apps_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/widgets/application_info_panel.dart';
import 'package:flauncher/widgets/focus_keyboard_listener.dart';
import 'package:flauncher/widgets/app_card_keys.dart';
import 'package:flauncher/providers/launcher_state.dart';
import 'package:flauncher/providers/notifications_service.dart';
import 'package:flutter/material.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../models/app.dart';
import '../models/category.dart';
import 'category_focus.dart';

class AppCard extends StatefulWidget
{
  final App application;
  final Category category;
  final bool autofocus;
  final bool preview;
  final void Function(AxisDirection) onMove;
  final VoidCallback onMoveEnd;
  final VoidCallback? onMoveCancel;
  final int index;
  final bool handleUpNavigationToSettings;
  final bool isFirstInRow;
  final bool isLastInRow;

  const AppCard({
    super.key,
    required this.application,
    required this.category,
    required this.autofocus,
    this.preview = false,
    required this.onMove,
    required this.onMoveEnd,
    this.onMoveCancel,
    this.index = 0,
    this.handleUpNavigationToSettings = false,
    this.isFirstInRow = false,
    this.isLastInRow = false,
  });

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> with TickerProviderStateMixin {
  CategoryFocusController? _categoryFocus;
  bool _moving = false;
  bool _clicked = false;
  bool _paintFocusTransition = false;
  late FocusNode _focusNode;

  late Future<(AppImageType, ImageProvider)?> _appImageLoadFuture;
  (AppImageType, ImageProvider)? _lastAppImage;
  VoidCallback? _imageReady;
  int _imageRequest = 0;
  bool _imageNeedsRetry = false;
  bool _hasImageFrame = false;
  double _bumpDirection = 0;
  late final AnimationController _bumpController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 200),
  );
  late final Animation<double> _bumpAnimation = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 0.0, end: 8.0).chain(CurveTween(curve: Curves.easeOut)), weight: 1),
    TweenSequenceItem(tween: Tween(begin: 8.0, end: 0.0).chain(CurveTween(curve: Curves.easeIn)), weight: 1),
  ]).animate(_bumpController);

  Color? _imageFocusColor;
  Uint8List? _focusColorBytes;
  int _colorRevision = -1;
  AppearanceService? _appearanceService;
  AppsService? _appsService;
  (int, int)? _imageRevision;
  (int, int, int, AppImageType, TileImageMode, TileImageMode, bool, double)? _tracedSelection;
  (int, int)? _tracedDecodeError;

  @override
  void initState() {
    super.initState();
    if (StartupTrace.enabled) StartupTrace.firstTileFrame();
    _focusNode = TileFocusNode(() => context);

    _appsService = Provider.of<AppsService>(context, listen: false);
    _appsService!.addListener(_onAppsServiceChanged);

    _appImageLoadFuture = _loadAppBannerOrIcon(_appsService!, HomeTileReload.mounted);

    // Check if we need to restore focus/reorder mode after a move
    WidgetsBinding.instance.addPostFrameCallback((_) {
       if (!mounted) return;
       final appsService = Provider.of<AppsService>(context, listen: false);
       if (appsService.pendingReorderFocusPackage == widget.application.packageName &&
           appsService.pendingReorderFocusCategoryId == widget.category.id) {
          appsService.clearPendingReorderFocusPackage();
          if (!_focusNode.hasFocus) {
            _focusNode.requestFocus();
          }
          
          if (!_moving) {
            setState(() {
              _moving = true;
            });
          }
       }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _appearanceService = context.read<AppearanceService?>();
    _appearanceService?.registerPreviewTile(this, () {
      final box = context.findRenderObject();
      if (box is! RenderBox || !box.attached || !box.hasSize) return null;
      return box.localToGlobal(Offset.zero) & box.size;
    }, categoryId: widget.category.id);
    final controller = CategoryFocus.maybeOf(context);
    if (controller != _categoryFocus) {
      _categoryFocus?.unregister(widget.application.packageName, _focusNode);
      _categoryFocus = controller;
      _categoryFocus?.register(widget.application.packageName, _focusNode);
    }
    _imageReady ??= context.getInheritedWidgetOfExactType<AppImagesReadiness>()?.register(context);
  }

  @override
  void didUpdateWidget(AppCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.application.packageName != widget.application.packageName) {
      _categoryFocus?.unregister(oldWidget.application.packageName, _focusNode);
      _categoryFocus?.register(widget.application.packageName, _focusNode);
      _lastAppImage = null;
      _hasImageFrame = false;
      _imageFocusColor = null;
      _appImageLoadFuture = _loadAppBannerOrIcon(_appsService!, HomeTileReload.reused);
    }
    
    // Check for pending focus on update as well
    WidgetsBinding.instance.addPostFrameCallback((_) {
       if (!mounted) return;
       final appsService = Provider.of<AppsService>(context, listen: false);
       if (appsService.pendingReorderFocusPackage == widget.application.packageName &&
           appsService.pendingReorderFocusCategoryId == widget.category.id) {
          appsService.clearPendingReorderFocusPackage();
          if (!_focusNode.hasFocus) {
            _focusNode.requestFocus();
          }
          
          if (!_moving) {
            setState(() {
              _moving = true;
            });
          }
       }
    });
  }

  @override
  void dispose() {
    _categoryFocus?.unregister(widget.application.packageName, _focusNode);
    _appearanceService?.unregisterPreviewTile(this);
    _imageReady?.call();
    if (_appsService != null) {
      _appsService!.removeListener(_onAppsServiceChanged);
    }
    _bumpController.dispose();
    _focusNode.dispose();

    super.dispose();
  }

  void _onAppsServiceChanged() {
    final revision = _appsService!.imageRevisionFor(widget.application.packageName);
    // Foreground resume can retry a read skipped in the background without
    // changing the image revision. Keep successful and pending reads intact.
    if (revision == _imageRevision && !_imageNeedsRetry) return;
    // Reload the app image when the AppsService notifies of changes
    // (e.g., after setting a custom banner)
    final reason = revision == _imageRevision ? HomeTileReload.retry : HomeTileReload.imageRevision;
    setState(() {
      _appImageLoadFuture = _loadAppBannerOrIcon(_appsService!, reason);
    });
  }

  @override
  Widget build(BuildContext context) {
    final appearance = context.watch<AppearanceService?>()?.tilesFor(widget.category.id) ?? const TileAppearance();
    final wrap = context.select<NewYearService?, HolidayTileStyle?>((s) => s?.activeTileStyle);
    final tinsel = wrap == HolidayTileStyle.tinsel;
    if (appearance.dynamicFocusColor || tinsel) _ensureFocusColor();
    final bool showAppNames = appearance.labels == 'all';
    final String themes = context.select<SettingsService, String>((s) => s.themes);
    final accentColorHex = context.select<SettingsService, String>((s) => s.accentColorHex);
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    final appSelectorTransitionAnimationEnabled = !reducedMotion &&
        (appearance.values['focusTransition'] as bool? ??
            context.select<SettingsService, bool>((s) => s.appSelectorTransitionAnimationEnabled));
    if (!appSelectorTransitionAnimationEnabled) _paintFocusTransition = false;

    final style = LauncherStyle.of(context);
    final borderRadius = style.tileCorners(themes, radius: appearance.number('radius'));

    return FocusKeyboardListener(
      onPressed: (key) => _onPressed(context, key),
      onLongPress: (key) => _onLongPress(context, key),
      builder: (context) {
        final bool shouldHighlight = _shouldHighlight(context);
        if (shouldHighlight && appSelectorTransitionAnimationEnabled) {
          _paintFocusTransition = appearance.focusScale > 0 ||
              (appearance.focusEffect == 'lift' && appearance.focusLift > 0);
        }

        // Keep the shrinking artwork above the viewport clip until its focus
        // animation ends; its layout cell does not include the enlarged edges.
        return RaisedTile(foreground: shouldHighlight, raised: shouldHighlight ||
            (appSelectorTransitionAnimationEnabled && _paintFocusTransition), child: AnimatedBuilder(
          animation: _bumpAnimation,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(_bumpAnimation.value * _bumpDirection, 0),
              child: child,
            );
          },
          child: AnimatedScale(
          scale: _clicked ? 0.9 : 1.0,
          duration: reducedMotion ? Duration.zero : style.pressDuration,
          curve: LauncherStyle.tileFocusCurve,
          child: AnimatedOpacity(
            opacity: _clicked ? 0.5 : 1.0,
            duration: reducedMotion ? Duration.zero : style.pressDuration,
            curve: LauncherStyle.tileFocusCurve,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: AspectRatio(
                    aspectRatio: appearance.aspectRatio,
                    child: RepaintBoundary(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return AnimatedContainer(
                            duration: appSelectorTransitionAnimationEnabled ? style.tileDuration : Duration.zero,
                            onEnd: () {
                              if (!shouldHighlight && _paintFocusTransition) {
                                setState(() => _paintFocusTransition = false);
                              }
                            },
                            curve: LauncherStyle.tileFocusCurve,
                            transformAlignment: showAppNames && appearance.labelPosition == 'below'
                                ? Alignment.bottomCenter : Alignment.center,
                            transform: _scaleTransform(context, themes, constraints.maxWidth),
                            child: AppearanceSurface(
                          appearance: appearance,
                          focused: shouldHighlight,
                          focusColor: appearance.dynamicFocusColor && _imageFocusColor != null
                              ? _imageFocusColor : Color(int.parse('FF$accentColorHex', radix: 16)),
                          borderRadius: borderRadius,
                          elevation: style.tileElevation(themes, shouldHighlight),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Selector<NotificationsService, int>(
                                selector: (_, service) => service.getNotificationCount(widget.application.packageName),
                                builder: (context, count, _) {
                                  if (count <= 0) return const SizedBox.shrink();
                                  return Positioned(
                                    top: 8,
                                    right: 8,
                                    child: IgnorePointer(
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: Colors.red,
                                          borderRadius: BorderRadius.circular(10),
                                          boxShadow: const [
                                            BoxShadow(
                                              color: Colors.black45,
                                              blurRadius: 4,
                                              offset: Offset(0, 2),
                                            ),
                                          ],
                                        ),
                                        constraints: const BoxConstraints(
                                          minWidth: 20,
                                          minHeight: 20,
                                        ),
                                        child: Center(
                                          child: Text(
                                            '$count',
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              height: 1.0,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                              Actions(
                                actions: <Type, Action<Intent>>{
                                  ActivateIntent: CallbackAction<ActivateIntent>(
                                    onInvoke: (_) => _onPressed(context, LogicalKeyboardKey.enter),
                                  ),
                                  ButtonActivateIntent: CallbackAction<ButtonActivateIntent>(
                                    onInvoke: (_) => _onPressed(context, LogicalKeyboardKey.enter),
                                  ),
                                },
                                child: InkWell(
                                  focusNode: _focusNode,
                                  autofocus: widget.autofocus,
                                  focusColor: Colors.transparent,
                                  enableFeedback: false,
                                  onTap: () {
                                    playKeySound(context);
                                    _onPressed(context, LogicalKeyboardKey.enter);
                                  },
                                  onLongPress: () => _onLongPress(context, LogicalKeyboardKey.enter),
                                  onFocusChange: (focused) {
                                    // Losing focus to Home must not undo its scroll reset.
                                    if (!focused) return;
                                    if (DiagnosticsStore.instance.isRecording) {
                                      DiagnosticsStore.instance.homeTiles.focus(widget.application.packageName, widget.category.id);
                                    }
                                    _appearanceService?.focusedAppImage.value = _lastAppImage?.$2;
                                    _categoryFocus?.record(widget.application.packageName, _focusNode);
                                    if (_categoryFocus?.reveal != null) { _categoryFocus!.reveal!(); return; }
                                    revealFocusedTile(this.context,
                                      alignment: context.read<AppearanceService?>()?.appearance.focusAlignment ?? 0.5,
                                      keepTop: widget.handleUpNavigationToSettings,
                                      horizontalStart: widget.isFirstInRow,
                                    );
                                  },
                                  child: wrap == null || tinsel ? _appImage() : HolidayGiftWrap(style: wrap, child: _appImage()),
                                ),
                              ),
                              if (tinsel) Positioned(top:0,left:1,right:1,height:16,
                                child:ClipRRect(borderRadius:borderRadius,child:HolidayTinsel(
                                  color:_imageFocusColor??Color(int.parse('FF$accentColorHex',radix:16))))),
                              if (_moving) ..._arrows(),
                              if (showAppNames && appearance.labelPosition == 'inside')
                                Positioned(left: 0, right: 0, bottom: 0,
                                  child: IgnorePointer(child: Container(color: appearance.labelBackground,
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    child: Text(widget.application.displayName, maxLines: 1, overflow: TextOverflow.ellipsis,
                                      style: appearance.labelStyle),
                                  ))),
                              IgnorePointer(
                                child: AnimatedOpacity(
                                  duration: appSelectorTransitionAnimationEnabled ? style.tileDuration : Duration.zero,
                                  curve: LauncherStyle.tileFocusCurve,
                                  opacity: shouldHighlight ? 0 : 0.10,
                                  child: Container(color: Colors.black),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            if (showAppNames && appearance.labelPosition == 'below')
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      widget.application.displayName,
                      style: style.tileLabelStyle(context, appearance, shouldHighlight),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
          ),
          ),
        ));
      },
    );
  }

  Future<(AppImageType, ImageProvider)?> _loadAppBannerOrIcon(
    AppsService service,
    HomeTileReload reason,
  ) async {
    final packageName = widget.application.packageName;
    final request = ++_imageRequest;
    _imageNeedsRetry = false;
    var attemptReason = reason;
    while (true) {
      final revision = _imageRevision = service.imageRevisionFor(packageName);
      if (DiagnosticsStore.instance.isRecording) {
        DiagnosticsStore.instance.homeTiles.request(
          packageName,
          section: widget.category.id,
          request: request,
          revision: revision,
          reason: attemptReason,
        );
      }
      attemptReason = HomeTileReload.retry;

      final banner = await service.getAppBanner(packageName);
      if (!mounted || request != _imageRequest) return null;
      // A queued read invalidated by a cache clear can return empty bytes.
      if (revision != service.imageRevisionFor(packageName)) continue;

      final type = banner.isEmpty ? AppImageType.Icon : AppImageType.Banner;
      final bytes = banner.isEmpty ? await service.getAppIcon(packageName) : banner;
      final image = bytes.isEmpty ? null : (type, await contentImage(bytes));
      if (!mounted || request != _imageRequest) return null;
      if (revision != service.imageRevisionFor(packageName)) continue;

      if (image == null) {
        _imageNeedsRetry = true;
        throw StateError('App image is unavailable');
      }
      _lastAppImage = image;
      _focusColorBytes = bytes;
      _imageFocusColor = null;
      _colorRevision = -1;
      if (_focusNode.hasFocus) _appearanceService?.focusedAppImage.value = image.$2;
      if (_appearanceService?.tilesFor(widget.category.id).dynamicFocusColor == true || context.read<NewYearService?>()?.activeTileStyle == HolidayTileStyle.tinsel) {
        _ensureFocusColor();
      }
      return image;
    }
  }

  void _ensureFocusColor() {
    final bytes = _focusColorBytes;
    final request = _imageRequest;
    if (bytes == null || _colorRevision == request) return;
    _colorRevision = request;
    unawaited(appFocusColor(bytes).then((color) {
      if (mounted && request == _imageRequest) setState(() => _imageFocusColor = color);
    }));
  }

  Widget _imageFrame(BuildContext context, Widget child, int? frame, bool synchronous) {
    if (frame != null || synchronous) {
      _hasImageFrame = true;
      _imageReady?.call();
    }
    // Image retains its previous frame during a gapless source change.
    return _hasImageFrame ? child : const HomeSkeletonBlock();
  }

  Widget _imageError(BuildContext context, Object error, StackTrace? stack) {
    if (DiagnosticsStore.instance.isRecording) {
      final trace = DiagnosticsStore.instance.homeTiles;
      final key = (trace.generation, _imageRequest);
      if (_tracedDecodeError != key) {
        _tracedDecodeError = key;
        trace.decodeError(widget.application.packageName, widget.category.id, _imageRequest);
      }
    }
    _imageReady?.call();
    return const SizedBox.shrink();
  }

  void _traceImageSelection(AppImageType type, TileAppearance appearance, bool retained) {
    final trace = DiagnosticsStore.instance.homeTiles;
    final section = widget.category.id;
    final bannerMode = appearance.bannerImageMode;
    final iconMode = appearance.iconImageMode;
    final aspectRatio = appearance.aspectRatio;
    final key = (trace.generation, section, _imageRequest, type, bannerMode, iconMode, retained, aspectRatio);
    if (key == _tracedSelection) return;
    _tracedSelection = key;
    trace.selection(widget.application.packageName,
      section: section, request: _imageRequest, type: type, bannerMode: bannerMode,
      iconMode: iconMode, retained: retained, aspectRatio: aspectRatio,
      sectionUsesGlobal: _appearanceService?.category(section).useGlobalTiles ?? true);
  }

  Widget _appImage()
  {
    final appearance = context.watch<AppearanceService?>()?.tilesFor(widget.category.id) ?? const TileAppearance();
    App app = widget.application;

    return LayoutBuilder(builder: (context, constraints) => FutureBuilder(
      key: ValueKey('image:${app.packageName}'),
      future: _appImageLoadFuture,
      builder: (context, snapshot) {
        final record = snapshot.data ?? _lastAppImage;
        if (record != null) {
          if (DiagnosticsStore.instance.isRecording) {
            _traceImageSelection(record.$1, appearance,
              snapshot.connectionState != ConnectionState.done || snapshot.data == null);
          }
          final isIcon = record.$1 == AppImageType.Icon;
          final style = LauncherStyle.of(context);
          final theme = context.read<SettingsService>().themes;
          return TileArtwork(
            key: ValueKey(('artwork', app.packageName)),
            image: record.$2,
            mode: isIcon ? appearance.iconImageMode : appearance.bannerImageMode,
            borderRadius: style.tileCorners(theme, radius: appearance.number('radius')),
            isIcon: isIcon,
            iconScale: appearance.iconScale,
            decodeScale: style.tileFocusScale(theme, appearance, width: constraints.maxWidth, focused: true),
            inlineLabel: isIcon && !appearance.active ? Text(app.displayName,
                style: Theme.of(context).textTheme.bodySmall,
                overflow: TextOverflow.ellipsis, maxLines: 3) : null,
            loadIcon: () async {
              final bytes = await _appsService!.getAppIcon(app.packageName);
              return bytes.isEmpty ? null : await contentImage(bytes);
            },
            frameBuilder: _imageFrame,
            errorBuilder: _imageError,
          );
        }
        else if (snapshot.hasError) {
          _imageReady?.call();
          return Padding(
            padding: const EdgeInsets.all(8),
            child: Center(
              child: Text(
                app.displayName,
                style: Theme.of(context).textTheme.bodySmall,
                overflow: TextOverflow.ellipsis,
                maxLines: 3,
              )
            ),
          );
        }
        else {
          return Semantics(label: AppLocalizations.of(context)!.loading,
            child: const HomeSkeletonBlock());
        }
      }
    ));
  }

  bool _shouldHighlight(BuildContext context)
  {
    // TV startup assigns focus before the remote sends its first key event.
    return context.read<AppearanceService?>()?.focusPreviewTile == this ||
      Focus.of(context).hasFocus;
  }

  Matrix4 _scaleTransform(BuildContext context, String theme, double maxWidth) {
    final appearance = context.read<AppearanceService?>()?.tilesFor(widget.category.id) ?? const TileAppearance();
    final scale = LauncherStyle.of(context).tileFocusScale(theme, appearance,
      width: maxWidth, focused: !_moving && _shouldHighlight(context));
    final transform = Matrix4.diagonal3Values(scale, scale, 1.0);
    if (!_moving && _shouldHighlight(context) && appearance.focusEffect == 'lift') {
      transform.setTranslationRaw(0, -appearance.focusLift, 0);
    }
    return transform;
  }

  List<Widget> _arrows() {
    final arrows = <Widget>[
      _arrow(Alignment.centerLeft, Icons.keyboard_arrow_left, () {
        widget.onMove(AxisDirection.left);
      }),
      _arrow(Alignment.centerRight, Icons.keyboard_arrow_right, () {
        widget.onMove(AxisDirection.right);
      }),
    ];
    
    // Only show Up/Down arrows for grid layouts
    if ((context.read<AppearanceService?>()?.category(widget.category.id).resolvedLayout(widget.category.type == CategoryType.row) ?? (widget.category.type == CategoryType.row ? 'row' : 'grid')) != 'row') {
      arrows.add(_arrow(Alignment.topCenter, Icons.keyboard_arrow_up, () {
        widget.onMove(AxisDirection.up);
      }));
      arrows.add(_arrow(Alignment.bottomCenter, Icons.keyboard_arrow_down, () {
        widget.onMove(AxisDirection.down);
      }));
    }

    return arrows;
  }

  Widget _arrow(Alignment alignment, IconData icon, VoidCallback onTap) =>
      ExcludeFocus(
        child: Align(
          alignment: alignment,
          child: Ink(
            decoration: ShapeDecoration(
              color: Theme.of(context).primaryColor.withValues(alpha: 0.8),
              shape: CircleBorder()
            ),
            child: SizedBox(
              height: 36,
              width: 36,
              child: IconButton(
                icon: Icon(icon, size: 24),
                onPressed: onTap,
                padding: EdgeInsets.all(0)
              )
            )
          )
        ),
      );

  DateTime? _lastMoveTime;

  KeyEventResult _onPressed(BuildContext context, LogicalKeyboardKey? key) {
    if (!_moving) {
      final direction = switch (key) {
        LogicalKeyboardKey.arrowLeft => AxisDirection.left,
        LogicalKeyboardKey.arrowRight => AxisDirection.right,
        LogicalKeyboardKey.arrowUp => AxisDirection.up,
        LogicalKeyboardKey.arrowDown => AxisDirection.down,
        _ => null,
      };
      if (direction != null && _categoryFocus?.navigate != null) {
        _categoryFocus!.navigate!(widget.application.packageName, direction);
        return KeyEventResult.handled;
      }
      if (key == LogicalKeyboardKey.arrowLeft && widget.isFirstInRow) {
        _bumpDirection = -1.0;
        if (!_bumpController.isAnimating && !MediaQuery.disableAnimationsOf(context)) {
          _bumpController.forward(from: 0.0);
        }
        return KeyEventResult.handled;
      } else if (key == LogicalKeyboardKey.arrowRight && widget.isLastInRow) {
        _bumpDirection = 1.0;
        if (!_bumpController.isAnimating && !MediaQuery.disableAnimationsOf(context)) {
          _bumpController.forward(from: 0.0);
        }
        return KeyEventResult.handled;
      }
    }

    if (_moving) {
      if (AppCardKeys.isArrowKey(key)) {
        final now = DateTime.now();
        if (_lastMoveTime != null && now.difference(_lastMoveTime!) < const Duration(milliseconds: 50)) {
          return KeyEventResult.handled;
        }
        _lastMoveTime = now;
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (_categoryFocus?.reveal != null) { _categoryFocus!.reveal!(); return; }
        revealFocusedTile(this.context,
          alignment: context.read<AppearanceService?>()?.appearance.focusAlignment ?? 0.5,
          keepTop: widget.handleUpNavigationToSettings,
          horizontalStart: widget.isFirstInRow);
      });
      if (key == LogicalKeyboardKey.arrowLeft) {
        widget.onMove(AxisDirection.left);
      } else if (key == LogicalKeyboardKey.arrowUp) {
        widget.onMove(AxisDirection.up);
      } else if (key == LogicalKeyboardKey.arrowRight) {
        widget.onMove(AxisDirection.right);
      } else if (key == LogicalKeyboardKey.arrowDown) {
        widget.onMove(AxisDirection.down);
      } else if (AppCardKeys.validationKeys.contains(key)) {
        setState(() => _moving = false);
        widget.onMoveEnd();
      } else if (AppCardKeys.cancelKeys.contains(key)) {
        setState(() => _moving = false);
        widget.onMoveCancel?.call();
        context.read<LauncherState>().suppressBackNavigation();
      } else {
        return KeyEventResult.ignored;
      }

      return KeyEventResult.handled;
    } else if (key == null || AppCardKeys.validationKeys.contains(key)) {
      if (!_clicked) {
        setState(() => _clicked = true);
        unawaited(context.read<AppsService>().launchApp(widget.application));
        Future.delayed(const Duration(milliseconds: 650), () {
          if (mounted) setState(() => _clicked = false);
        });
      }
      return KeyEventResult.handled;
    } else if (key == LogicalKeyboardKey.arrowUp && widget.handleUpNavigationToSettings) {
      Actions.invoke(context, const MoveFocusToSettingsIntent());
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  KeyEventResult _onLongPress(BuildContext context, LogicalKeyboardKey? key) {
    if (!_moving && (key == null || AppCardKeys.longPressableKeys.contains(key))) {
      _showPanel(context);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  Future<void> _showPanel(BuildContext context) async {
    if (widget.preview) {
      final apps = context.read<AppsService>();
      await apps.initialLoad;
      if (!mounted || !context.mounted || !apps.initialized) return;
      WidgetsBinding.instance.ensureVisualUpdate();
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted || !context.mounted || !_focusNode.hasFocus || widget.preview) return;
    }
    final controller = _categoryFocus?.root;
    final application = widget.application;
    final category = widget.category;
    final index = widget.index;
    try {
      _focusNode.requestFocus();
      final result = await showLauncherDialog<ApplicationInfoPanelResult>(
        context: context,
        builder: (context) => ApplicationInfoPanel(
          category: category,
          application: application,
        ),
      );
      if (result?.replacementPackage case final package?) {
        WidgetsBinding.instance.ensureVisualUpdate();
        await WidgetsBinding.instance.endOfFrame;
        await controller?.restoreAfterEdit(package, index);
        return;
      }
      if (!mounted) {
        await controller?.restoreAfterEdit(application.packageName, index);
        return;
      }
      _focusNode.requestFocus();
      if (result?.startReorder == true) {
        setState(() => _moving = true);
      }
    } catch (e, stackTrace) {
      debugPrint('Error showing panel: $e');
      debugPrint('Stack trace: $stackTrace');
    }
  }
}
