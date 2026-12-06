import 'settings_help.dart';
import 'reset_style_tile.dart';
import '../remote_text_input.dart';

import 'package:flauncher/widgets/launcher_dialog.dart';

import 'settings_choice_tile.dart';

import 'package:flauncher/widgets/action_notice.dart';

import 'settings_page_layout.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/online_wallpaper_service.dart';
import '../../reddit_wallpaper.dart';
import '../../aerial_wallpaper.dart';
import '../../online_wallpaper_failure.dart';
import '../../wallhaven_wallpaper.dart';
import 'focusable_settings_tile.dart';

class OnlineWallpaperPage extends StatelessWidget {
  static const routeName = 'online_wallpaper_panel';
  const OnlineWallpaperPage({super.key, this.newYear = false});
  final bool newYear;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final service = newYear ? context.watch<NewYearWallpaperService>() : context.watch<OnlineWallpaperService>();
    final config = service.configuration;
    String sourceName(String id) => switch (id) {
      'aerial' => 'Aerial Views',
      'bing' => l.bingWallpaper,
      'wallhaven' => 'Wallhaven',
      'apod' => l.apodWallpaper,
      'reddit' => 'Reddit',
      _ => l.onlineWallpaperUrlSource,
    };
    String errorTextForFailure() {
      final failure = service.failure;
      if (failure == null) return l.onlineWallpaperError;
      final aerial = config.source == 'aerial';
      final stage = switch (failure.stage) {
        WallpaperStage.download when aerial => l.aerialDownload,
        WallpaperStage.validation when aerial => l.aerialValidation,
        _ => l.onlineWallpaperFailureStage(failure.stage.name),
      };
      return [
        aerial ? l.aerialUnavailable : l.onlineWallpaperError,
        '${sourceName(config.source)}: $stage.',
        if (failure.reason == WallpaperFailureReason.invalidVideo)
          l.backgroundVideoCodecError
        else if (failure.reason != WallpaperFailureReason.noVideo)
          l.onlineWallpaperFailureReason(failure.reason.name),
        if (failure.httpStatus != null) 'HTTP ${failure.httpStatus}',
      ].join('\n');
    }
    final errorText = errorTextForFailure();
    return SettingsPageLayout(
      title: Text(
        newYear ? l.newYearWallpaperSettings : l.onlineWallpaper,
        style: Theme.of(context).textTheme.titleLarge,
      ),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          if (!newYear) SettingsChoiceTile<String>(
            autofocus: true,
            title: l.settingsGroupSource,
            value: config.source,
            options: const ['bing', 'wallhaven', 'apod', 'url', 'aerial', if (redditWallpapersAvailable) 'reddit'],
            busy: service.loading && config.source != 'aerial',
            label: sourceName,
            onChanged: (v) => service.configure(config.copyWith(source: v)),
          ),
          if (config.source == 'url')
            FocusableSettingsTile(
              title: Text(l.onlineWallpaperAddress),
              trailing: Text(
                config.url.isEmpty ? l.settingsValueNotSet : config.url,
                overflow: TextOverflow.ellipsis,
              ),
              valueIcon: Icons.edit_outlined,
              busy: service.loading,
              onPressed: () => _source(context, service),
            ),
          if (config.source == 'aerial')
            SettingsChoiceTile<String>(
              title: l.aerialCollection,
              value: config.aerialCollection,
              options: ['all', ...aerialCollections.keys],
              label: (id) => id == 'all' ? l.aerialShuffle : aerialCollections[id]!.name,
              onChanged: (id) => service.configure(config.copyWith(aerialCollection: id)),
            ),
          if (!newYear && config.source == 'wallhaven')
            SettingsChoiceTile<String>(
              title: l.redditWallpaperTheme,
              value: config.wallhavenTheme,
              options: wallhavenWallpaperThemes.keys.toList(),
              busy: service.loading,
              label: (v) => switch (v) {
                'nature' => l.redditThemeNature,
                'space' => l.redditThemeSpace,
                'city' => l.redditThemeCity,
                'minimal' => l.redditThemeMinimal,
                _ => l.redditThemeAll,
              },
              onChanged: (v) => service.configure(config.copyWith(wallhavenTheme: v)),
            ),
          if (config.source == 'wallhaven' || config.source == 'aerial')
            SettingsChoiceTile<int>(
              autofocus: newYear,
              title: l.onlineWallpaperInterval,
              value: config.intervalHours,
              options: const [1, 6, 12, 24],
              busy: service.loading,
              label: (v) => '$v ${l.onlineWallpaperHours}',
              onChanged: (v) => service.configure(config.copyWith(intervalHours: v)),
            ),
          if (redditWallpapersAvailable && config.source == 'reddit') ...[
            SettingsChoiceTile<String>(
              title: l.redditWallpaperTheme,
              value: config.redditTheme,
              options: redditWallpaperThemes.keys.toList(),
              busy: service.loading,
              valueBelow: true,
              label: (v) => '${switch (v) {
                'nature' => l.redditThemeNature,
                'space' => l.redditThemeSpace,
                'city' => l.redditThemeCity,
                'minimal' => l.redditThemeMinimal,
                _ => l.redditThemeAll,
              }} · r/${redditWallpaperThemes[v]}',
              onChanged: (v) => service.configure(config.copyWith(redditTheme: v)),
            ),
            SettingsChoiceTile<String>(
              title: l.redditWallpaperResolution,
              value: config.redditResolution,
              options: redditWallpaperResolutions,
              busy: service.loading,
              valueBelow: true,
              label: (v) => switch (v) {
                'hd' => 'HD · 1280 × 720',
                '4k' => '4K · 3840 × 2160',
                _ => 'Full HD · 1920 × 1080',
              },
              onChanged: (v) => service.configure(config.copyWith(redditResolution: v)),
            ),
            SettingsChoiceTile<int>(
              title: l.onlineWallpaperInterval,
              value: config.intervalHours,
              options: const [1, 6, 12, 24],
              busy: service.loading,
              label: (v) => '$v ${l.onlineWallpaperHours}',
              onChanged: (v) => service.configure(config.copyWith(intervalHours: v)),
            ),
          ],
          FocusableSettingsTile(
            leading: const Icon(Icons.refresh),
            title: Text(l.wallpaperRefresh),
            enabled: config.enabled && (newYear || !service.frozen),
            busy: service.loading || service.changingFreeze,
            onPressed: () async {
              if (!config.validUrl) {
                showActionNotice(context, l.onlineWallpaperUrlError, error: true);
                return;
              }
              try {
                await service.refresh(force: true);
                if (!context.mounted || (!newYear && service.frozen) || service.changingFreeze) {
                  return;
                }
                showActionNotice(
                  context,
                  service.failed ? errorTextForFailure() : l.actionCompleted,
                  error: service.failed,
                );
              } catch (_) {
                if (context.mounted) {
                  showActionNotice(context, errorTextForFailure(), error: true);
                }
              }
            },
          ),
          FocusableSettingsTile(
            leading: Icon(service.frozen ? Icons.play_arrow : Icons.ac_unit),
            title: Text(service.frozen ? l.wallpaperUnfreeze : l.wallpaperFreeze),
            enabled: service.hasCurrentWallpaper,
            busy: service.changingFreeze,
            onPressed: () async {
              try {
                await service.setFrozen(!service.frozen);
              } catch (_) {
                if (context.mounted) {
                  showActionNotice(context, l.wallpaperFreezeFailed, error: true);
                }
              }
            },
          ),
          FocusableSettingsTile(
            leading: const Icon(Icons.download_outlined),
            title: Text(l.wallpaperDownload),
            enabled: service.hasCurrentWallpaper,
            busy: service.savingToDownloads,
            onPressed: () async {
              try {
                await service.saveToDownloads();
                if (context.mounted) {
                  showActionNotice(context, l.wallpaperDownloaded);
                }
              } catch (_) {
                if (context.mounted) {
                  showActionNotice(context, l.wallpaperDownloadFailed, error: true);
                }
              }
            },
          ),
          SizedBox(
            child: service.loading ||
                    service.changingFreeze ||
                    service.savingToDownloads
                ? const LinearProgressIndicator()
                : null,
          ),
          if (service.failed && (newYear || !service.frozen))
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(errorText),
            ),
          SettingsHelp(title: l.wallpaper, text: [
            if (['bing', 'wallhaven', 'apod', 'aerial'].contains(config.source) && service.copyright.isNotEmpty)
              service.copyright,
            if (config.source == 'wallhaven') l.wallhavenWallpaperHint,
            if (config.source == 'apod') l.apodWallpaperHint,
            config.source == 'aerial' ? l.aerialHint : config.source == 'reddit' ? l.redditWallpaperHint : l.onlineWallpaperHint,
          ].join('\n\n')),
          ResetStyleTile(onReset: () => service.configure(newYear
              ? config.copyWith(intervalHours: 24)
              : OnlineWallpaperConfiguration(enabled: config.enabled, source: 'bing'))),
        ],
      ),
    );
  }

  Future<void> _source(
    BuildContext context,
    OnlineWallpaperService service,
  ) async {
    final l = AppLocalizations.of(context)!;
    final controller = RemoteTextEditingController(text: service.configuration.url);
    String? error;
    try {
      final url = await showLauncherDialog<String>(
        context: context,
        builder: (dialogContext) => StatefulBuilder(
          builder: (context, setState) => LauncherAlertDialog(
            title: Text(l.onlineWallpaperSource),
            content: RemoteTextInput(
              child: TextField(
                autofocus: true,
                controller: controller,
                maxLength: 2048,
                keyboardType: TextInputType.url,
                decoration: InputDecoration(
                  labelText: l.onlineWallpaperAddress,
                  errorText: error,
                  errorMaxLines: 3,
                ),
              ),
            ),
            actions: [
              LauncherDialogButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(
                  MaterialLocalizations.of(context).cancelButtonLabel,
                ),
              ),
              LauncherDialogButton(
                primary: true,
                onPressed: () {
                  final value = controller.text.trim();
                  if (!OnlineWallpaperConfiguration(url: value).validUrl) {
                    setState(() => error = l.onlineWallpaperUrlError);
                    return;
                  }
                  Navigator.pop(dialogContext, value);
                },
                child: Text(MaterialLocalizations.of(context).okButtonLabel),
              ),
            ],
          ),
        ),
      );
      if (url != null) {
        await service.configure(
          OnlineWallpaperConfiguration(
            enabled: service.configuration.enabled,
            url: url,
            intervalHours: service.configuration.intervalHours,
            redditTheme: service.configuration.redditTheme,
            redditResolution: service.configuration.redditResolution,
            wallhavenTheme: service.configuration.wallhavenTheme,
            aerialCollection: service.configuration.aerialCollection,
          ),
        );
      }
    } finally {
      controller.dispose();
    }
  }
}
