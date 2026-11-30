import 'package:flutter/material.dart';

import '../../bridge_result.dart';
import '../../l10n/app_localizations.dart';
import '../action_notice.dart';
import '../file_selection.dart';
import 'focusable_settings_tile.dart';
import 'local_file_browser.dart';
import 'settings_choice_tile.dart';
import 'settings_help.dart';
import 'settings_information.dart';
import 'settings_page_layout.dart';
import 'settings_read_only_value.dart';
import 'settings_section.dart';

class ScreenshotSettingsPage extends StatefulWidget {
  const ScreenshotSettingsPage({super.key});

  @override
  State<ScreenshotSettingsPage> createState() => _ScreenshotSettingsPageState();
}

class _ScreenshotSettingsPageState extends State<ScreenshotSettingsPage> {
  static const _channel = BridgeChannel('cutelauncher/remote_mappings');
  static const _delays = [0, 1, 2, 3, 5, 10, 15, 30];
  String? _folder;
  int _delay = 0;
  bool _loading = true;
  bool _saving = false;
  bool _takingScreenshot = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (!_loading) setState(() => _loading = true);
    try {
      _apply(await _channel.invokeMapMethod<String, Object>('screenshotInfo'));
    } catch (_) {
      // The retry row is shown when settings could not be loaded.
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _apply(Map<String, Object>? settings) {
    final folder = settings?['folder'];
    final delay = settings?['delay'];
    if (folder is! String || delay is! int || !_delays.contains(delay)) {
      throw StateError('Screenshot settings unavailable');
    }
    if (mounted) {
      setState(() {
        _folder = folder;
        _delay = delay;
      });
    }
  }

  Future<void> _save({String? folder, int? delay}) async {
    if (_saving || _folder == null) return;
    setState(() => _saving = true);
    final l = AppLocalizations.of(context)!;
    try {
      _apply(
        await _channel.invokeMapMethod<String, Object>(
          'saveScreenshotSettings',
          {'folder': folder ?? _folder, 'delay': delay ?? _delay},
        ),
      );
    } catch (error) {
      if (mounted) {
        showActionNotice(
          context,
          error is BridgeException && error.code == 'invalid_argument'
              ? l.slideshowFolderUnavailable
              : l.screenshotSettingsSaveFailed,
          error: true,
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _takeScreenshot() async {
    if (_saving || _takingScreenshot) return;
    setState(() => _takingScreenshot = true);
    final result = await _channel.invokeResult<void>('takeScreenshot');
    if (!mounted) return;
    setState(() => _takingScreenshot = false);
    if (!result.isSuccess && result.code != 'busy') {
      showActionNotice(
        context,
        AppLocalizations.of(context)!.screenshotCaptureFailed,
        error: true,
      );
    }
  }

  Future<void> _chooseFolder(String folder, {required bool manual}) async {
    try {
      final selected = manual
          ? await enterWallpaperFolderPath(context, folder)
          : await FileSelection.select<String>(
              context,
              'pickScreenshotFolder',
              initialPath: folder,
            );
      if (selected == null || !mounted) return;
      await _save(
        folder: manual
            ? selected
            : Uri.parse(selected).toFilePath(windows: false),
      );
    } catch (_) {
      if (mounted) {
        showActionNotice(
          context,
          AppLocalizations.of(context)!.slideshowFolderUnavailable,
          error: true,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final folder = _folder;
    return SettingsPageLayout(
      title: Text(l.remoteMappingScreenshot),
      child: ListView(
        children: [
          if (folder == null)
            if (_loading)
              const LinearProgressIndicator()
            else
              SettingsLoadRetry(busy: false, onRetry: _load)
          else ...[
            FocusableSettingsTile(
              autofocus: true,
              leading: const Icon(Icons.screenshot_monitor_outlined),
              title: Text(l.remoteMappingScreenshot),
              busy: _saving || _takingScreenshot,
              onPressed: _takeScreenshot,
            ),
            SettingsSection(
              children: [
                SettingsReadOnlyValue(
                  label: l.screenshotSaveFolder,
                  value: folder,
                  textDirection: TextDirection.ltr,
                ),
                FocusableSettingsTile(
                  leading: const Icon(Icons.folder_open),
                  title: Text(l.slideshowBrowseFolders),
                  busy: _saving,
                  onPressed: () => _chooseFolder(folder, manual: false),
                ),
                FocusableSettingsTile(
                  leading: const Icon(Icons.edit_outlined),
                  title: Text(l.slideshowEnterFolderPath),
                  busy: _saving,
                  onPressed: () => _chooseFolder(folder, manual: true),
                ),
                SettingsChoiceTile<int>(
                  leading: const Icon(Icons.timer_outlined),
                  title: l.screenshotDelay,
                  options: _delays,
                  value: _delay,
                  label: l.memorySeconds,
                  busy: _saving,
                  onChanged: (delay) => _save(delay: delay),
                ),
              ],
            ),
            SettingsHelp(
              title: l.remoteMappingScreenshot,
              text: l.screenshotSettingsHelp,
            ),
          ],
        ],
      ),
    );
  }
}
