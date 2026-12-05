import 'package:flauncher/widgets/new_year_decorations.dart';
import 'dart:math' as math;

import 'package:flauncher/theme/launcher_style.dart';
import 'package:flauncher/actions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/settings_service.dart';
import '../theme/interface_style.dart';
import 'notice_placement.dart';

class SidePanelDialog extends StatelessWidget {
  final Widget child;
  final double width;
  final bool? isRightSide;
  final double topInset;
  final Rect? anchor;
  final bool seasonalFrame;

  const SidePanelDialog({
    super.key,
    required this.child,
    this.width = 250,
    this.isRightSide,
    this.topInset = 0,
    this.anchor, this.seasonalFrame=false,
  });

  @override
  Widget build(BuildContext context) {
    final style = LauncherStyle.of(context);
    final safe = style.panelInsets(context);
    final skin = InterfaceSkin.of(context);
    final borderRadius = BorderRadius.circular(style.panelRadius);
    final onRight =
        isRightSide ??
        context.watch<SettingsService?>()?.settingsMenuOnRight ??
        false;

    final surface = Theme.of(context).colorScheme.surface;
    final decoration = skin.standard
        ? BoxDecoration(
            borderRadius: borderRadius,
            border: Border.all(
              color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .10),
              width: 1,
            ),
          )
        : skin.surface(
            surface,
            Theme.of(context).colorScheme.onSurface,
            cornerRadius: style.panelRadius,
            borderWidth: 1,
          );
    Widget decorate(Widget child) => seasonalFrame ? HolidayPanelFrame(child:child) : child;
    final panel = Align(
      heightFactor: anchor == null ? null : 1,
      alignment: onRight ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          anchor == null ? math.max(style.panelMargin, safe.left) : 0,
          anchor == null ? math.max(style.panelMargin, safe.top) + topInset : 0,
          anchor == null ? math.max(style.panelMargin, safe.right) : 0,
          anchor == null ? math.max(style.panelMargin, safe.bottom) : 0,
        ),
        child: NoticePanelRegion(
          child: Material(
            color: surface,
            elevation: skin.style == InterfaceStyle.outline ? 0 : 16,
            surfaceTintColor: Colors.transparent,
            shadowColor: Colors.black54,
            borderRadius: borderRadius,
            child: decorate(Container(
              width: width,
              decoration: decoration,
              padding: EdgeInsets.all(style.panelPadding),
              child: Actions(
                actions: {BackIntent: BackAction(context)},
                child: child,
              ),
            )),
          ),
        ),
      ),
    );
    if (anchor == null) return panel;
    return LayoutBuilder(
      builder: (context, constraints) {
        final margin = math.max(style.panelMargin, math.max(safe.left, safe.right));
        final bottom = math.max(style.panelMargin, safe.bottom);
        final panelWidth = math.min(
          width,
          math.max(0.0, constraints.maxWidth - margin * 2),
        );
        final top = math.min(
          math.max(anchor!.bottom, topInset) + 8,
          constraints.maxHeight - bottom,
        );
        final left = (anchor!.center.dx - panelWidth / 2)
            .clamp(
              margin,
              math.max(margin, constraints.maxWidth - panelWidth - margin),
            )
            .toDouble();
        return Stack(
          children: [
            Positioned(
              left: left,
              top: top,
              width: panelWidth,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: math.max(0, constraints.maxHeight - top - bottom),
                ),
                child: panel,
              ),
            ),
          ],
        );
      },
    );
  }
}
