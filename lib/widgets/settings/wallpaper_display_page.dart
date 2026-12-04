import 'reset_style_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../adaptive_landscape.dart';
import '../rounded_switch_list_tile.dart';
import '../../providers/settings_service.dart';
import 'settings_page_layout.dart';
import 'settings_help.dart';
import 'settings_value_stepper.dart';

class WallpaperDisplayPage extends StatelessWidget {
  const WallpaperDisplayPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final s = context.watch<SettingsService>();
    final modes = {
      'cover': l.wallpaperCover,
      'contain': l.wallpaperContain,
      if (!s.memorySaverEnabled) 'blurred': l.wallpaperBlurred,
    };
    return SettingsPageLayout(
      title: Text(
        l.wallpaperDisplay,
        style: Theme.of(context).textTheme.titleLarge,
      ),
      child: ListView(
        children: [
          if (s.backgroundSource != 'app') SettingsValueStepper(
            title: l.wallpaperPlacement,
            valueBelow: true,
            autofocus: true,
            options: modes.keys.toList(),
            value: s.memorySaverEnabled && s.wallpaperFit == 'blurred'
                ? 'contain'
                : s.wallpaperFit,
            label: (v) => modes[v]!,
            onChanged: (v) => s.setWallpaperFit(v as String),
          ),
          for (final item in [
            (
              'wallpaper_brightness',
              l.wallpaperBrightness,
              s.wallpaperBrightness,
              (s.wallpaperBrightnessMax * 10).round(),
            ),
            (
              'wallpaper_saturation',
              l.wallpaperSaturation,
              s.wallpaperSaturation,
              20,
            ),
            ('wallpaper_dimming', l.wallpaperDimming, s.wallpaperDimming, 20),
          ])
            SettingsValueStepper(
              title: item.$2,
              options: [for (var i = 0; i <= item.$4; i++) i / 10],
              value: item.$3,
              label: (v) => '${((v as num) * 100).round()}%',
              onChanged: (v) =>
                  s.setWallpaperAdjustment(item.$1, (v as num).toDouble()),
            ),
          SettingsHelp(title: l.wallpaperDimming, text: l.wallpaperDimmingHelp),
          if (supportsWallpaperPrecipitation(s.backgroundSource)) ...[
            RoundedSwitchListTile(
              title: Text(l.landscapeMotion),
              enabled: !s.memorySaverEnabled,
              value: !s.memorySaverEnabled && s.wallpaperPrecipitation,
              onChanged: s.setWallpaperPrecipitation,
            ),
            SettingsHelp(title: l.landscapeMotion, text: l.wallpaperPrecipitationHelp),
          ],
          ResetStyleTile(onReset: () => s.resetAppearanceSection('wallpaperDisplay')),
        ],
      ),
    );
  }
}
