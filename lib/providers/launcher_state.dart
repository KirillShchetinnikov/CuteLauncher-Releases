/*
 * FLauncher
 * Copyright (C) 2021  Oscar Rojas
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

import 'package:flauncher/providers/settings_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../widgets/settings/back_button_actions.dart';
import 'apps_service.dart';
import 'screensaver_service.dart';
import 'service_lifecycle.dart';

class LauncherState extends ChangeNotifier with ServiceLifecycle
{
  bool _isDefaultLauncher;
  bool _launcherVisible;

  DateTime? _suppressBackUntil;
  Object? _sectionPreviewOwner;
  int? _sectionPreviewId;
  String? _previewFeedKey;

  bool  get isDefaultLauncher => _isDefaultLauncher;
  bool  get launcherVisible => _launcherVisible;
  int? get sectionPreviewId => _sectionPreviewId;
  String? get previewFeedKey => _previewFeedKey;

  LauncherState() : _isDefaultLauncher = false, _launcherVisible = true;

  /// Selects the Home section shown behind a settings panel.
  void setSectionPreview(Object owner, int? sectionId, {String? feedKey}) {
    if (isDisposed || (sectionId == null && _sectionPreviewOwner != owner)) {
      return;
    }
    _sectionPreviewOwner = sectionId == null ? null : owner;
    if (_sectionPreviewId == sectionId && _previewFeedKey == feedKey) return;
    _sectionPreviewId = sectionId;
    _previewFeedKey = feedKey;
    notifyListeners();
  }

  void toggleLauncherVisibility() {
    _launcherVisible = !_launcherVisible;
    notifyListeners();
  }

  void showLauncher() {
    if (!_launcherVisible) {
      _launcherVisible = true;
      notifyListeners();
    }
  }

  void suppressBackNavigation() {
    _suppressBackUntil = DateTime.now().add(const Duration(milliseconds: 500));
  }

  Future<void> refresh(AppsService appsService) async {
    final value = await appsService.isDefaultLauncher();
    if (isDisposed) return;
    _isDefaultLauncher = value;
    notifyListeners();
  }

  void handleBackNavigation(BuildContext context, {ValueChanged<bool>? onFirstSectionCard}) {
    if (_suppressBackUntil != null && DateTime.now().isBefore(_suppressBackUntil!)) {
      _suppressBackUntil = null;
      return;
    }
    AppsService appsService = context.read<AppsService>();
    LauncherState launcherState = context.read<LauncherState>();
    SettingsService settingsService = context.read<SettingsService>();

    if (kDebugMode || launcherState.isDefaultLauncher) {
      launcherState.refresh(appsService);
      String action = settingsService.backButtonAction;

      switch (action) {
        case BACK_BUTTON_ACTION_CLOCK:
          launcherState.toggleLauncherVisibility();
          break;
        case BACK_BUTTON_ACTION_SCREENSAVER:
          context.read<ScreensaverService?>()?.startAmbientMode();
          break;
        case BACK_BUTTON_ACTION_FIRST_FEED_CARD:
        case BACK_BUTTON_ACTION_SECTION_START_THEN_UP:
          if (launcherState.launcherVisible) {
            onFirstSectionCard?.call(action == BACK_BUTTON_ACTION_SECTION_START_THEN_UP);
          }
          break;
      }
    }
    else {
      SystemNavigator.pop();
    }
  }
}
