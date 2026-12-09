import 'reset_style_tile.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../adaptive_landscape.dart';
import '../../native_wallpaper_video.dart';
import '../../providers/video_folder_service.dart';
import '../../providers/wallpaper_service.dart';
import '../action_notice.dart';
import '../rounded_switch_list_tile.dart';
import '../../providers/settings_service.dart';
import 'settings_page_layout.dart';
import 'settings_help.dart';
import 'settings_choice_tile.dart';
import 'settings_value_stepper.dart';

class WallpaperDisplayPage extends StatelessWidget {
  const WallpaperDisplayPage({super.key});

  Future<void> _selectEngine(BuildContext context, SettingsService settings,
      WallpaperVideoEngine engine) async {
    final previous = settings.wallpaperVideoEngine;
    if (engine == previous) return;
    final videoImport = context.read<WallpaperService?>()?.videoImport;
    if (videoImport == null) {
      await settings.setWallpaperVideoEngine(engine);
      return;
    }
    if (!videoImport.allowsPlayback) return;
    var restarting = false;
    try {
      await videoImport.begin();
      await settings.setWallpaperVideoEngine(engine);
      restarting = await NativeWallpaperVideoController.applyWindow();
    } catch (_) {
      if (settings.wallpaperVideoEngine != previous) {
        await settings.setWallpaperVideoEngine(previous);
      }
      if (context.mounted) {
        showActionNotice(context, AppLocalizations.of(context)!.renderCompatibilityFailed, error: true);
      }
    } finally {
      if (!restarting) videoImport.end();
    }
  }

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
          if (defaultTargetPlatform == TargetPlatform.android &&
              const {'picture', 'online', videoFolderSource, mediaFolderSource}
                  .contains(s.backgroundSource))
            SettingsChoiceTile<WallpaperVideoEngine>(
              title: l.wallpaperVideoPlayer,
              value: s.wallpaperVideoEngine,
              options: WallpaperVideoEngine.values,
              label: (engine) => engine.label,
              onChanged: (engine) => _selectEngine(context, s, engine),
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
