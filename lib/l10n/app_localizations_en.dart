// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get aerialCollection => 'Collection';

  @override
  String get aerialShuffle => 'Shuffle all collections';

  @override
  String get aerialHint =>
      'Videos play silently on a loop. The current clip stays available offline. Each download is limited to 256 MiB.';

  @override
  String get aerialUnavailable => 'Could not load a new video.';

  @override
  String get aerialDownload => 'Video download';

  @override
  String get aerialValidation => 'Playback check';

  @override
  String get weatherWindDirection => 'Wind direction';

  @override
  String get weatherPrecipitationProbability => 'Precipitation probability';

  @override
  String get smoothRowScroll => 'Smooth row scrolling';

  @override
  String get rowScrollSpeed => 'Row scrolling speed';

  @override
  String get smoothSectionScroll => 'Smooth scrolling between sections';

  @override
  String get sectionScrollSpeed => 'Section scrolling speed';

  @override
  String get replaceAppLayoutPending =>
      'The app is installed. Its section positions will be restored the next time the app list refreshes.';

  @override
  String get replaceApp => 'Replace from APK';

  @override
  String get replaceInSection => 'Replace in section';

  @override
  String replaceAppConfirm(String oldApp, String newApp) {
    return 'ADB will remove $oldApp and its data, then install $newApp. The new app will take its place in your sections.';
  }

  @override
  String get replaceAppInvalid =>
      'Choose a valid standalone APK compatible with this TV.';

  @override
  String get replaceAppInstalled =>
      'The selected app is already installed. Choose another APK.';

  @override
  String get replaceAppPartial =>
      'The old app was removed. Installation could not be confirmed. Check the installed apps and install the selected APK if needed.';

  @override
  String remoteMappingActionsRequired(String addAction) {
    return 'The action list is empty. Select “$addAction”.';
  }

  @override
  String get remoteDpadUp => 'Up';

  @override
  String get remoteDpadDown => 'Down';

  @override
  String get remoteDpadLeft => 'Left';

  @override
  String get remoteDpadRight => 'Right';

  @override
  String get remoteAddAction => 'Add action';

  @override
  String get remoteRemoveAction => 'Remove selected action';

  @override
  String get remoteActionDelay => 'Pause before action (seconds)';

  @override
  String get screenshotSaveFolder => 'Save folder';

  @override
  String get screenshotDelay => 'Capture delay';

  @override
  String get screenshotSettingsSaveFailed =>
      'Could not save screenshot settings.';

  @override
  String get screenshotCaptureFailed =>
      'Could not save the screenshot. Check local ADB and the save folder.';

  @override
  String get screenshotSettingsHelp =>
      'Capture the screen here or assign the action to a remote button. Both use local ADB.';

  @override
  String get appIconPack => 'App icon pack';

  @override
  String get appIconPackHint =>
      'Install an ADW, Apex or Nova icon pack on the TV, then reopen this list.';

  @override
  String get videoFolderSource => 'Videos from folder';

  @override
  String get videoFolderPlayback => 'Playback';

  @override
  String get videoFolderNext => 'Next video';

  @override
  String get videoFolderError =>
      'No playable videos. Check the folder, file access and video formats.';

  @override
  String get videoFolderHelp =>
      'Videos play silently in a loop. Date order starts with the most recently modified file. Subfolders are excluded. Formats: MP4/M4V, WebM and MKV. The size limit is 256 MiB when known, and the resolution limit is 3840×2160.';

  @override
  String get scrollContentLabels => 'Scroll long labels in content rows';

  @override
  String get contentLabelScrollMode => 'Label scrolling mode';

  @override
  String get contentLabelScrollRestart => 'Restart';

  @override
  String get contentLabelScrollLoop => 'Loop';

  @override
  String get contentAppTileStyle => 'Appearance source';

  @override
  String get contentTileOwnAppearance => 'Custom appearance';

  @override
  String get contentTileCommonAppearance => 'Shared appearance';

  @override
  String get contentUseSourceLabels =>
      'Use labels from the selected appearance';

  @override
  String get contentLabelSelected => 'Selected card only';

  @override
  String get contentLabelAll => 'All cards';

  @override
  String get weatherTextResetFormat => 'Reset format';

  @override
  String get settingsReportFile => 'Report file';

  @override
  String get homeVisibleRowsLabel => 'Fully visible rows';

  @override
  String get watchNextEmpty => 'No Continue Watching cards yet';

  @override
  String get inputsUnavailableStatus => 'No inputs available';

  @override
  String get remoteButtonsNoEvents => 'No events yet';

  @override
  String get informationBackgroundVerticalOffset => 'Vertical offset';

  @override
  String get informationResetPositionSize =>
      'Reset all settings on this screen';

  @override
  String get weatherIconsGeometric => 'Geometric';

  @override
  String get weatherIconsCircled => 'Circled';

  @override
  String get informationCommonAppearance => 'Shared settings';

  @override
  String get informationTimeFormat => 'Time format';

  @override
  String get informationDateFormat => 'Date format';

  @override
  String get informationInheritPanelTypography =>
      'Inherit top panel appearance';

  @override
  String get informationResetTypography => 'Reset settings';

  @override
  String get alignSectionTitles => 'Align section titles with tiles';

  @override
  String get homeAppName => 'App name on Home';

  @override
  String get restoreSystemAppName => 'Restore system name';

  @override
  String get settingsScrollbar => 'Scrollbar';

  @override
  String get settingsScrollbarHidden => 'Hide completely';

  @override
  String get settingsScrollbarOnScroll => 'Show while scrolling';

  @override
  String get settingsScrollbarAlways => 'Always show';

  @override
  String get volumeKeysTitle => 'Hold volume buttons';

  @override
  String get volumeKeysMode => 'Workaround mode';

  @override
  String get volumeKeysAuto => 'Auto: while the panel is visible';

  @override
  String get volumeKeysTimed => 'Timed pause';

  @override
  String get volumeKeysRepeat => 'Custom repeat';

  @override
  String get volumeKeysDuration => 'Pause duration';

  @override
  String get volumeKeysHelp =>
      'On some Android TV and Google TV devices, accessibility key interception disrupts native volume repeat. This can affect every app while the service is enabled.\n\n“Auto: while the panel is visible” is the recommended default when enabling the remapper. Showing the indicator releases key filtering. After the selected pause, the window is checked: the pause extends while it is visible, up to one minute. If the window is unavailable, a timer is used.\n\n“Timed pause” restores filtering after the selected 3, 5, 10, 15 or 30 seconds following the last recognized panel appearance. Try it if Auto is unreliable; increase the duration if the pause is too short.\n\n“Custom repeat” adjusts volume until you release the button. It requires firmware to deliver both volume press and release events to the service. It cannot help if the events are unavailable; double steps may also occur. Use another mode if it behaves incorrectly.\n\nButton assignments and Home interception are temporarily unavailable during a pause. The first hold may change one step: release and hold again while the indicator is visible. “Disabled” restores native volume handling and preserves assignments. Your selected mode survives turning the remapper off and on.';

  @override
  String get fileStorageSettingsUnavailable =>
      'This firmware does not provide an all-files access screen. Use the external file browser or install a compatible file manager.';

  @override
  String get tileImageMode => 'Tile image';

  @override
  String get tileBannerImageMode => 'Apps with a banner';

  @override
  String get tileIconImageMode => 'Apps without a banner';

  @override
  String get tileImageContain => 'Fit whole image';

  @override
  String get tileImageCover => 'Fill with cropping';

  @override
  String get tileImageEdgeColor => 'Fit with edge color';

  @override
  String get tileImageIcon => 'Icon with edge color';

  @override
  String get tileImageModeHelp =>
      'Choose modes separately for apps with and without banners. A mode applies when the tile shape crops the image or leaves empty margins. Fit the whole image, enlarge with cropping while preserving proportions, or fill the free area with the nearest edge color. Replacing the banner with an icon and its edge colors is available only for apps with a banner. The icon size setting is preserved.';

  @override
  String get wallhavenWallpaperHint =>
      'Random Wallhaven wallpapers matching your theme: SFW, 16:9, Full HD or higher. No account or API key needed. Updates run while the launcher is open; previous wallpapers are kept on failure.';

  @override
  String get renderCompatibilityTitle => 'Compatible graphics output';

  @override
  String get renderCompatibilityAutomatic =>
      'Enabled automatically for this device';

  @override
  String get renderCompatibilityApply => 'Apply and restart launcher';

  @override
  String get renderCompatibilityFailed => 'Could not read or apply the setting';

  @override
  String get renderCompatibilityHelp =>
      'Try this mode if the interface flickers with night dimming. It is enabled automatically on verified models. On other devices, the choice is saved only on this device and applies after restarting the launcher. It may increase graphics load.';

  @override
  String get diagnosticsHubTitle => 'Diagnostics';

  @override
  String get tvCompatibilityTitle => 'Device compatibility check';

  @override
  String get tvCompatibilityRun => 'Run check';

  @override
  String get tvCompatibilityResults => 'Compatibility check results';

  @override
  String get compatibilityReportDate => 'Check date';

  @override
  String get compatibilityLauncherVersion => 'CuteLauncher version';

  @override
  String get diagnosticsExport => 'Export report';

  @override
  String get diagnosticsCopyClipboard => 'Copy to clipboard';

  @override
  String get diagnosticsSaveDisk => 'Save to disk';

  @override
  String get tvCompatibilityHelp =>
      'Reads device, firmware, permission and system capability metadata. No settings, packages or HOME are changed; ADB is not connected, and no apps or system screens are launched. Results describe availability reported by Android, not physical remote, HDMI or end-to-end operation. Export includes the model and full firmware identity for the device catalog, without serial number, IP, Wi-Fi networks, accounts or installed app lists. Nothing is sent automatically. The latest report stays in memory until you leave Diagnostics; running a new check replaces it.';

  @override
  String get compatibilityAndroidTv => 'Android TV support';

  @override
  String get compatibilityAndroidVersion => 'Android version';

  @override
  String get compatibilityHomeRegistered => 'CuteLauncher registered as HOME';

  @override
  String get compatibilityDefaultHome => 'CuteLauncher selected as home screen';

  @override
  String get compatibilityHomeSelection => 'HOME selection priority';

  @override
  String get compatibilityOverlay => 'Display over other apps';

  @override
  String get compatibilityNotifications => 'CuteLauncher notifications';

  @override
  String get compatibilityNotificationListener => 'Notification access';

  @override
  String get compatibilityAccessibility => 'Accessibility service';

  @override
  String get compatibilityWriteSettings => 'Write system settings';

  @override
  String get compatibilityUsageStats => 'Usage statistics access';

  @override
  String get compatibilityWatchNext => 'Watch Next access';

  @override
  String get compatibilityTvInputs => 'System TV input list';

  @override
  String get compatibilityDocumentExport => 'JSON export handler';

  @override
  String get compatibilityScreensaverSelection =>
      'System screensaver selection';

  @override
  String get compatibilityAvailable => 'Available according to Android';

  @override
  String get compatibilityNotGranted => 'Permission not granted';

  @override
  String get compatibilityNotConfigured => 'Not configured or list empty';

  @override
  String get compatibilityRestricted => 'System restriction detected';

  @override
  String get compatibilityUnsupported => 'Support not detected';

  @override
  String get compatibilityUnknown => 'Could not determine';

  @override
  String get appArtworkBackground => 'Selected app colours';

  @override
  String get appArtworkBackgroundHelp =>
      'The focused app\'s banner or icon becomes a soft colour background. The selected gradient appears before an image is ready or if it cannot be read. Changes pause while the launcher is in the background. Your other wallpapers are kept.';

  @override
  String get adbWifiOwnedTitle => 'Wi-Fi belongs to the setup wizard';

  @override
  String get adbWifiOwned =>
      'No changes made: a saved Wi-Fi network was created by the Google setup wizard. Disabling it may delete the network and disconnect the device.\n\n1. Make sure you know the Wi-Fi password.\n2. Open Android network settings, select that network and choose Forget network.\n3. Reconnect through the regular Android network settings.\n4. Return to CuteLauncher, check ADB and try disabling the built-in launcher again.\n\nIf this message returns, keep the built-in launcher enabled: the firmware may assign the network to the setup wizard again.';

  @override
  String get adbWifiUnknown =>
      'Not changed: the owners of saved Wi-Fi networks could not be verified. Disabling the setup wizard is blocked to protect your connection. Check ADB and try again; some firmware does not provide this information.';

  @override
  String get backgroundSource => 'Background source';

  @override
  String get noAvailableCategories =>
      'There are no sections available to add this app to.';

  @override
  String get redditWallpaperTheme => 'Wallpaper theme';

  @override
  String get redditThemeAll => 'Mixed';

  @override
  String get redditThemeNature => 'Nature';

  @override
  String get redditThemeSpace => 'Space';

  @override
  String get redditThemeCity => 'Cities';

  @override
  String get redditThemeMinimal => 'Minimalism';

  @override
  String get redditWallpaperResolution => 'Minimum resolution';

  @override
  String get redditWallpaperHint =>
      'Each successful refresh downloads a different landscape image from the selected Reddit community. Resolution is the minimum original size; images are not upscaled. Refresh runs while the launcher is open and resumes when you return. Adult content, videos and galleries are skipped. If Reddit blocks access or no matching image is found, the previous wallpaper remains.';

  @override
  String get dialogCommandDetails => 'Show ADB commands';

  @override
  String get dialogAssign => 'Assign';

  @override
  String get dialogApply => 'Apply';

  @override
  String get settingsValueNotSet => 'Not set';

  @override
  String get settingsMenuPosition => 'Settings menu position';

  @override
  String get settingsMenuLeft => 'Left';

  @override
  String get settingsMenuRight => 'Right';

  @override
  String get actionCompleted => 'Action completed';

  @override
  String get showRepositoryQrCode => 'Repository QR code';

  @override
  String get discussionQrCode => '4PDA discussion QR code';

  @override
  String get resetSections => 'Reset section settings';

  @override
  String get resetSectionsConfirmation =>
      'Restore default sections? Custom sections, spacers and Favorites contents will be removed.';

  @override
  String get cardFocusMode => 'Focus on return Home';

  @override
  String get cardFocusRemember => 'Keep selected card';

  @override
  String get cardFocusFirst => 'First card';

  @override
  String get cardFocusSettings => 'Settings button';

  @override
  String get aboutFlauncher => 'About CuteLauncher';

  @override
  String get addCategory => 'Add category';

  @override
  String get addSection => 'Add section';

  @override
  String get alphabetical => 'Alphabetical';

  @override
  String get appCardHighlightAnimation => 'Highlight outline pulse';

  @override
  String get appInfo => 'Application info';

  @override
  String get appKeyClick => 'Key sounds';

  @override
  String get applications => 'Applications';

  @override
  String get autoHideAppBar => 'Automatically hide status bar';

  @override
  String get backButtonAction => 'Back button action';

  @override
  String get category => 'Category';

  @override
  String get categories => 'Categories';

  @override
  String get columnCount => 'Column count';

  @override
  String get date => 'Date';

  @override
  String get dateAndTimeFormat => 'Date and time format';

  @override
  String get delete => 'Delete';

  @override
  String get dialogOptionBackButtonActionFirstFeedCard =>
      'First card in current section';

  @override
  String get dialogOptionBackButtonActionSectionStartThenUp =>
      'First card, then up one section at a time';

  @override
  String get dialogOptionBackButtonActionDoNothing => 'Do nothing';

  @override
  String get dialogOptionBackButtonActionShowScreensaver => 'Show screensaver';

  @override
  String get dialogOptionBackButtonActionShowClock => 'Show clock';

  @override
  String get dialogTextNoFileExplorer =>
      'Please install a file explorer in order to pick a picture.';

  @override
  String get dialogTitleBackButtonAction => 'Choose the back button action';

  @override
  String disambiguateCategoryTitle(String title) {
    return '$title (Category)';
  }

  @override
  String formattedDate(String dateString) {
    return 'Formatted date: $dateString';
  }

  @override
  String formattedTime(String timeString) {
    return 'Formatted time: $timeString';
  }

  @override
  String get gradient => 'Gradient';

  @override
  String get favoriteApps => 'Favorite Apps';

  @override
  String get grid => 'Grid';

  @override
  String get height => 'Height';

  @override
  String get hide => 'Hide';

  @override
  String get hiddenApplications => 'Hidden Apps';

  @override
  String get launcherSections => 'Sections';

  @override
  String get layout => 'Layout';

  @override
  String get loading => 'Loading';

  @override
  String get manual => 'Manual';

  @override
  String get modifySection => 'Modify section';

  @override
  String get mustNotBeEmpty => 'Must not be empty';

  @override
  String get name => 'Name';

  @override
  String get newSection => 'New section';

  @override
  String get noDateFormatSpecified => 'No date format specified';

  @override
  String get noTimeFormatSpecified => 'No time format specified';

  @override
  String get nonTvApplications => 'Non-TV Apps';

  @override
  String get open => 'Open';

  @override
  String get orSelectFormatSpecifiers => 'Or select format specifiers';

  @override
  String get openImage => 'Choose file';

  @override
  String get picture => 'Local image or video';

  @override
  String removeFrom(String name) {
    return 'Remove from $name';
  }

  @override
  String get renameCategory => 'Rename category';

  @override
  String get reorder => 'Reorder';

  @override
  String get row => 'Row';

  @override
  String get rowHeight => 'Row height';

  @override
  String get save => 'Save';

  @override
  String get spacer => 'Spacer';

  @override
  String get spacerMaxHeightRequirement =>
      'Must be greater than 0 and less than or equal to 500';

  @override
  String get statusBar => 'Status bar';

  @override
  String get settings => 'Settings';

  @override
  String get show => 'Show';

  @override
  String get showCategoryTitles => 'Show category titles';

  @override
  String get themes => 'Themes';

  @override
  String get hideHighlightOutlineOnHomescreen =>
      'Hide highlight outline on homescreen';

  @override
  String get appSelectorTransitionAnimation => 'Smooth highlight transitions';

  @override
  String get sort => 'Sort';

  @override
  String get systemSettings => 'Android settings';

  @override
  String textAboutDialog(String repoUrl) {
    return 'CuteLauncher is an Android TV launcher based on LTvLauncher by LeanBitLab and FLauncher by Étienne Fesser.\n\nCuteLauncher by Kirill Shchetinnikov. GNU GPLv3.\nRepository: $repoUrl.';
  }

  @override
  String get textEmptyCategory =>
      'This section is empty. Press OK to manage sections.';

  @override
  String get time => 'Time';

  @override
  String get titleStatusBarSettingsPage =>
      'Choose what to display in the status bar';

  @override
  String get tvApplications => 'TV Apps';

  @override
  String get type => 'Type';

  @override
  String get typeInTheDateFormat => 'Type in the date format';

  @override
  String get typeInTheHourFormat => 'Type in the hour format';

  @override
  String get uninstall => 'Uninstall';

  @override
  String get wallpaper => 'Wallpaper';

  @override
  String get withEllipsisAddTo => 'Add to...';

  @override
  String get timeBasedWallpaper => 'Day/Night image';

  @override
  String get pickDayWallpaper => 'Choose day image';

  @override
  String get pickNightWallpaper => 'Choose night image';

  @override
  String get accessibility => 'Accessibility';

  @override
  String get defaultLauncherIsDefault => 'CuteLauncher is the default launcher';

  @override
  String get defaultLauncherNotDefault =>
      'CuteLauncher is not the default launcher';

  @override
  String get setAsDefaultLauncher => 'Set as default launcher';

  @override
  String get defaultLauncherDescription =>
      'When set as the default launcher, the Home button will always return to CuteLauncher. The device will also boot directly into CuteLauncher.';

  @override
  String get inputs => 'Inputs';

  @override
  String get inputsUnavailableHint =>
      'This device provides no available inputs. The switch is disabled and the icon is hidden. On a TV box, this option does not control the connected TV’s HDMI inputs.';

  @override
  String get inputSources => 'Input Sources';

  @override
  String get backupAndRestore => 'Backup & Restore';

  @override
  String get exportBackup => 'Export to file';

  @override
  String get importBackup => 'Import from file';

  @override
  String exportSuccess(String path) {
    return 'Backup exported successfully to $path';
  }

  @override
  String get importSuccess => 'Backup imported successfully';

  @override
  String get importConfirm =>
      'Restore this backup? Its layout will replace the current layout. Settings missing from the backup or containing invalid values may revert to their defaults.';

  @override
  String get importError =>
      'Could not restore settings from the backup. Check the file and try again.';

  @override
  String exportError(String error) {
    return 'Failed to export backup: $error';
  }

  @override
  String get shareBackup => 'Share Backup';

  @override
  String get shareBackupDescription =>
      'Share backup with other devices on local network';

  @override
  String get stopSharing => 'Stop Sharing';

  @override
  String get localNetworkSharingActive => 'Local network sharing is active!';

  @override
  String get localNetworkSharingInstructions =>
      'Connect another device to the same Wi-Fi network and open the following URL in a web browser:';

  @override
  String get localNetworkSharingDetails =>
      'Here you can download your device’s settings and layout or upload a backup file back to this device.';

  @override
  String failedToStartServer(String error) {
    return 'Failed to start sharing server: $error';
  }

  @override
  String get notificationBell => 'Notification icon';

  @override
  String get autoHideNotificationBell =>
      'Hide icon when there are no notifications';

  @override
  String get continueWatching => 'Continue Watching';

  @override
  String get showContinueWatchingOnHome => 'Show Continue Watching on Home';

  @override
  String get permissionDeniedContinueWatching =>
      'Permission required to show Continue Watching';

  @override
  String get interface => 'Interface';

  @override
  String get system => 'System';

  @override
  String get accentColor => 'Accent Color';

  @override
  String get miscellaneous => 'Miscellaneous';

  @override
  String get brightnessScheduler => 'Brightness Scheduler';

  @override
  String get screensaverSettings => 'Choose screensaver in Android TV';

  @override
  String get screensaverClockStyle => 'Screensaver Clock Style';

  @override
  String get dataUsagePeriod => 'Traffic counting period';

  @override
  String get notificationAccess => 'Notification Access';

  @override
  String get granted => 'Granted';

  @override
  String get permissionRequired => 'Permission Required';

  @override
  String get systemWidePopupAlert => 'System-wide Popup Alert';

  @override
  String get overlayPermissionRequired => 'Overlay Permission Required';

  @override
  String get enabled => 'Enabled';

  @override
  String get disabled => 'Disabled';

  @override
  String get showAppNamesBelowIcons => 'Show app labels';

  @override
  String get dataUsage => 'Data Usage';

  @override
  String get networkIndicator => 'Network Indicator';

  @override
  String get homeButtonFix => 'Home button';

  @override
  String get startOnBoot => 'Start when the device turns on';

  @override
  String get appLanguage => 'Language';

  @override
  String get systemDefault => 'System Default';

  @override
  String get english => 'English';

  @override
  String get spanish => 'Spanish';

  @override
  String get ukrainian => 'Ukrainian';

  @override
  String get chinese => 'Chinese';

  @override
  String get french => 'French';

  @override
  String get german => 'German';

  @override
  String get japanese => 'Japanese';

  @override
  String get portuguese => 'Portuguese';

  @override
  String get russian => 'Russian';

  @override
  String get italian => 'Italian';

  @override
  String get hindi => 'Hindi';

  @override
  String get korean => 'Korean';

  @override
  String get arabic => 'Arabic';

  @override
  String get turkish => 'Turkish';

  @override
  String get hidePersistentNotifications => 'Hide Persistent Notifications';

  @override
  String get hidePersistentNotificationsDesc =>
      'Hide ongoing background service and system notifications';

  @override
  String get blockedNotificationApps => 'Block notifications from apps';

  @override
  String get blockAppNotifications => 'Block Notifications';

  @override
  String get unblockAppNotifications => 'Unblock Notifications';

  @override
  String get noBlockedApps => 'No blocked apps';

  @override
  String get persistentNotification => 'Persistent';

  @override
  String get unblockAll => 'Unblock All';

  @override
  String get weather => 'Weather';

  @override
  String get showWeatherWarnings => 'Show Weather & Rain Warnings';

  @override
  String get temperatureUnit => 'Temperature Unit';

  @override
  String get celsius => 'Celsius (°C)';

  @override
  String get fahrenheit => 'Fahrenheit (°F)';

  @override
  String get breezyWeatherSetupHint =>
      'Install Breezy Weather and enable \'Local data sharing\' / \'Gadgetbridge\' in its settings to see weather and rain warnings.';

  @override
  String get displayAndScreensaver => 'Night mode and brightness';

  @override
  String get notifications => 'Notifications';

  @override
  String get continueWatchingDescription =>
      'Show recently watched movies and TV shows from supported apps on your home screen';

  @override
  String get continueWatchingPermissionDesc =>
      'Special permission is required to read watch history from TV apps. You can grant it using the button below or via ADB:';

  @override
  String get requestPermission => 'Request Permission';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get openApp => 'Open';

  @override
  String get notificationOptions => 'Notification Options';

  @override
  String get noBlockedAppsDesc =>
      'All applications are currently allowed to show notifications';

  @override
  String get notificationsAllowed => 'Notifications Allowed';

  @override
  String get notificationsBlocked => 'Notifications Blocked';

  @override
  String get dpadDismissHint => '◄ — dismiss · OK — options · ► — block app';

  @override
  String get watchNextDeleteError =>
      'Could not remove the item from Continue Watching. Try again.';

  @override
  String get hideLauncherTile => 'Hide CuteLauncher in the app grid';

  @override
  String get hideAndroidSettingsTile => 'Hide Android settings in app tiles';

  @override
  String get animateTileReordering => 'Animate tile reordering';

  @override
  String get imageInputRejected =>
      'This image is damaged or too large (maximum 8 MiB and 48 megapixels). Choose another image.';

  @override
  String get memoryAdvanced => 'Advanced diagnostics';

  @override
  String get memoryLauncherTitle => 'CuteLauncher memory';

  @override
  String get memoryUsage => 'Memory usage';

  @override
  String memoryChange(String delta) {
    return '$delta since the previous measurement';
  }

  @override
  String get memoryCacheFiles => 'Image files in memory';

  @override
  String memoryCacheEntries(int count) {
    return 'Items: $count';
  }

  @override
  String memoryCacheResult(String before, String after) {
    return 'Image caches: $before → $after';
  }

  @override
  String get memoryStale =>
      'Could not update memory. The previous measurement is shown.';

  @override
  String get memoryTechnical => 'Technical details';

  @override
  String get memoryObserve => 'Memory observation';

  @override
  String get memoryObserveStart => 'Observe for 1 minute';

  @override
  String get memoryObserveStop => 'Stop observation';

  @override
  String get memoryObserveRunning => 'Recording · up to 1 minute';

  @override
  String get memoryObserveFinished => 'Recording stopped';

  @override
  String get memoryObserveEmpty => 'No measurements recorded';

  @override
  String memorySeconds(num seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return '$secondsString s';
  }

  @override
  String get memoryReadingHelp => 'Understanding the measurements';

  @override
  String get memorySaverHelp => 'What memory saving changes';

  @override
  String get memorySaveFailed =>
      'Could not save memory saving mode. Try again.';

  @override
  String get memoryTitle => 'Memory';

  @override
  String get memoryRefresh => 'Measure memory';

  @override
  String get memoryMeasuring => 'Measuring…';

  @override
  String get memoryClear => 'Clear image caches';

  @override
  String get memorySaver => 'Memory saving';

  @override
  String get memorySaverDescription =>
      'Memory saving mode:\n\n• Reduces image caches and the poster preload window.\n• Disables tile, panel and wallpaper background blur, and outline pulsing.\n• Limits shadows on unfocused tiles.\n• Clears caches when the app goes into the background.\n• After 6 seconds in the background, the Home screen is unloaded from memory. Tiles reload when you return.\n\nThese effects are unavailable in settings while memory saving is enabled. Their saved values return when the mode is disabled. Images may reload more often.';

  @override
  String get memoryPss => 'Process share (PSS)';

  @override
  String get memoryRss => 'Resident process memory (RSS)';

  @override
  String get memoryEncodedCache => 'Cached image files';

  @override
  String get memoryDecodedCache => 'Cached decoded images';

  @override
  String get memoryUnavailable => 'Unavailable';

  @override
  String get memoryUnit => 'MiB';

  @override
  String get memoryMeasuredAt => 'Measured at';

  @override
  String get memoryExplanation =>
      'PSS and RSS overlap: do not add them together. Cache sizes are part of app memory and do not describe all memory held by active images. Clearing caches keeps your settings and files; images load again when needed. Android may return memory later. RSS here comes from the kernel and PSS from Android; they may account for graphics memory differently.';

  @override
  String get memoryRecommendations =>
      'For less memory, enable saving, show fewer Continue watching cards and use smaller wallpapers or a gradient.';

  @override
  String get memoryMeasurementFailed =>
      'Process measurement is unavailable. Cache information is still shown.';

  @override
  String get addToCategory => 'Add to Category';

  @override
  String get addToFavorites => 'Add to Fav';

  @override
  String get removeFromFavorites => 'Remove from Fav';

  @override
  String get setCustomBanner => 'Set Custom Banner';

  @override
  String get clearCustomBanner => 'Clear Custom Banner';

  @override
  String get bannerSetFailed =>
      'Could not set the banner. Check access to the image and select the file again.';

  @override
  String get bannerClearFailed =>
      'Could not remove the custom banner. Try again.';

  @override
  String get grantUsagePermission => 'Grant Usage Permission';

  @override
  String get removeFromContinueWatching => 'Remove from Continue Watching';

  @override
  String hideAllFromApp(String appName) {
    return 'Hide all from $appName';
  }

  @override
  String get playResume => 'Play / Resume';

  @override
  String openNamedApp(String appName) {
    return 'Open $appName';
  }

  @override
  String get selectedAccent => 'Selected Accent';

  @override
  String get homeButtonFixHint =>
      'If you are using Google TV, enable \"Home Button Fix\" under Accessibility settings to make the Home button open this launcher.';

  @override
  String get accessibilityPermission => 'Accessibility Permission';

  @override
  String get shareFailed => 'Share Failed';

  @override
  String shareBackupError(String error) {
    return 'Failed to share backup: $error';
  }

  @override
  String get exportComplete => 'Export Success';

  @override
  String get exportFailed =>
      'Could not save the backup. Check folder access and available storage.';

  @override
  String backupLoadError(String error) {
    return 'Error loading backups: $error';
  }

  @override
  String get noBackupFiles => 'No backup files found.';

  @override
  String get importComplete => 'Import Success';

  @override
  String get importFailed => 'Import Failed';

  @override
  String get importAction => 'Import';

  @override
  String get continueWatchingApps => 'Continue Watching Apps';

  @override
  String get blockedContinueWatching => 'Blocked from Continue Watching';

  @override
  String get allAppsCanContinueWatching =>
      'All supported apps can show items in Continue Watching.';

  @override
  String get unblockApp => 'Unblock';

  @override
  String get unblockAllApps => 'Unblock All Apps';

  @override
  String get appsWithContinueWatching => 'Apps with Continue Watching';

  @override
  String get watchNextAppsHint =>
      'Apps currently providing Watch Next items on your home screen';

  @override
  String get noWatchNextApps =>
      'No apps are currently providing Continue Watching items.\nWhen supported apps (such as SmartTube or streaming services) add items, they will appear here.';

  @override
  String get allInstalledApps => 'All Installed Apps';

  @override
  String get blockWatchNextHint =>
      'Toggle off to block any app from adding items to Continue Watching';

  @override
  String get cardSize => 'Card Size';

  @override
  String get maximumItems => 'Maximum Items';

  @override
  String get playbackProgressBar => 'Playback Progress Bar';

  @override
  String get playbackPercentage => 'Playback Percentage';

  @override
  String get episodeVideoDetails => 'Episode & Video Details';

  @override
  String get restoreHiddenPrograms => 'Restore Hidden Programs';

  @override
  String get allHiddenProgramsRestored => 'All hidden programs restored';

  @override
  String get watchNextAccessAdb => 'Watch Next Access (ADB Required)';

  @override
  String get supportLtvLauncher => 'Support LTvLauncher';

  @override
  String get scanToDonate => 'Scan with your phone camera to donate:';

  @override
  String get openInBrowser => 'Open in Browser';

  @override
  String get close => 'Close';

  @override
  String get launcherAuthor => 'CuteLauncher by Kirill Shchetinnikov';

  @override
  String get launcherCredits =>
      'Android TV launcher based on LTvLauncher by LeanBitLab and FLauncher by Étienne Fesser. Licensed under GNU GPLv3.';

  @override
  String get projectCredits => 'Project & Credits';

  @override
  String get launcherRepository => 'CuteLauncher Repository';

  @override
  String get originalProject => 'Original project: LTvLauncher';

  @override
  String get noInputsDetected => 'No inputs detected';

  @override
  String get reorderSectionsHint =>
      '▲ / ▼ — select a section · OK — open · ◄ / ► — start moving';

  @override
  String get customName => 'Custom Name';

  @override
  String get mostUsed => 'Launch frequency';

  @override
  String get lastUsed => 'Last Used';

  @override
  String get clearAll => 'Clear All';

  @override
  String get allCaughtUp => 'All caught up!';

  @override
  String get notificationAccessAdb => 'Notification Access (ADB Required)';

  @override
  String get openAppInfo => 'Open App Info';

  @override
  String get overlayPermission => 'Overlay Permission';

  @override
  String get clockMinimal => 'Minimal';

  @override
  String get clockMinimalDescription => 'Thin, elegant font (Default)';

  @override
  String get clockBold => 'Bold';

  @override
  String get clockBoldDescription => 'Thick, highly visible font';

  @override
  String get clockRetro => 'Retro';

  @override
  String get clockRetroDescription => 'Monospaced, retro terminal style';

  @override
  String get clockElegant => 'Elegant';

  @override
  String get clockElegantDescription => 'Classic serif typeface';

  @override
  String get clockNeon => 'Neon';

  @override
  String get clockNeonDescription => 'Ultra-thin, glowing style';

  @override
  String get clockPixel => 'Pixel';

  @override
  String get clockPixelDescription => 'Bold monospaced, arcade feel';

  @override
  String get clockDigital => 'Digital';

  @override
  String get clockDigitalDescription => 'Clean monospaced display';

  @override
  String get themeDefault => 'Default';

  @override
  String get themePremium => 'Premium';

  @override
  String get themeClassic => 'Classic';

  @override
  String get themeCapsule => 'Capsule';

  @override
  String get cancel => 'Cancel';

  @override
  String get actionCancelled => 'Action cancelled';

  @override
  String get ok => 'OK';

  @override
  String get accessibilityGuide =>
      'Open the device settings manually, then Accessibility → CuteLauncher Home Button Fix, and enable the service. The location and name of this menu depend on your device manufacturer.';

  @override
  String get notificationPermissionGuide =>
      'The notification access settings could not be opened on this device. Allowing outgoing notifications in App Info does not grant access to notifications from other apps.\n\nConnect your device via ADB and run:';

  @override
  String get overlayPermissionGuide =>
      'The overlay permission settings could not be opened automatically.\n\nTo enable popups over other apps, connect your device via ADB and run:';

  @override
  String get watchNextPermissionGuide =>
      'To read Continue Watching cards from other apps, Android TV requires READ_WRITE_WATCH_NEXT_PROGRAMS.\n\nConnect your device via ADB and run:';

  @override
  String get watchNextAccess => 'Continue Watching access';

  @override
  String itemsCount(int count) {
    return '$count items';
  }

  @override
  String displayUpToItems(int count) {
    return 'Display up to $count recent items';
  }

  @override
  String get unlimitedItems => 'Unlimited';

  @override
  String get allAvailableItems => 'Display all available items';

  @override
  String get defaultOption => 'Default';

  @override
  String get manage => 'Manage';

  @override
  String blockedCount(int count) {
    return '$count blocked';
  }

  @override
  String hiddenCount(int count) {
    return '$count hidden';
  }

  @override
  String blockedWatchNextCount(int count) {
    return 'Blocked from Continue Watching ($count)';
  }

  @override
  String get sizeExtraSmall => 'Extra Small';

  @override
  String get sizeVerySmall => 'Very Small';

  @override
  String get sizeSmall => 'Small';

  @override
  String get sizeCompact => 'Compact';

  @override
  String get sizeMediumSmall => 'Medium Small';

  @override
  String get sizeMedium => 'Medium';

  @override
  String get sizeStandardDefault => 'Standard (Default)';

  @override
  String get sizeMediumLarge => 'Medium Large';

  @override
  String get sizeLarge => 'Large';

  @override
  String get sizeVeryLarge => 'Very Large';

  @override
  String get sizeExtraLarge => 'Extra Large';

  @override
  String get sizeHuge => 'Huge';

  @override
  String get tvApps => 'TV Apps';

  @override
  String get nonTvApps => 'Non-TV Apps';

  @override
  String get moviesShows => 'Movies & Shows';

  @override
  String get music => 'Music';

  @override
  String get games => 'Games';

  @override
  String get entertainment => 'Entertainment';

  @override
  String get liveTv => 'Live TV';

  @override
  String get sports => 'Sports';

  @override
  String get news => 'News';

  @override
  String get tools => 'Tools';

  @override
  String get favorites => 'Favorites';

  @override
  String get customSectionName => 'Custom...';

  @override
  String get selectSectionName => 'Select a name';

  @override
  String get weeklyUsage => 'Weekly: ';

  @override
  String get monthlyUsage => 'Monthly: ';

  @override
  String get dailyUsage => 'Daily: ';

  @override
  String get appError => 'Something went wrong';

  @override
  String get weatherRain => 'Rain';

  @override
  String get weatherSnow => 'Snow';

  @override
  String get weatherStorm => 'Storm';

  @override
  String get weatherToday => 'today';

  @override
  String get weatherTomorrow => 'tomorrow';

  @override
  String weatherOnDay(String day) {
    return 'on $day';
  }

  @override
  String weatherWarning(String probability, String condition, String day) {
    return '$probability$condition $day';
  }

  @override
  String get backupShareTitle => 'CuteLauncher Backup';

  @override
  String get noApplicationsFound => 'No applications found';

  @override
  String get invalidDateFormat => 'Invalid format';

  @override
  String get selectDateFormats => 'Select formats below';

  @override
  String activeItemsCount(int count) {
    return '$count active item(s)';
  }

  @override
  String get colorPurple => 'Purple';

  @override
  String get colorTeal => 'Teal';

  @override
  String get colorBlue => 'Blue';

  @override
  String get colorOrange => 'Orange';

  @override
  String get colorPink => 'Pink';

  @override
  String get colorGreen => 'Green';

  @override
  String get colorWhite => 'White';

  @override
  String get colorYellow => 'Yellow';

  @override
  String get colorRed => 'Red';

  @override
  String get colorCyan => 'Cyan';

  @override
  String get colorIndigo => 'Indigo';

  @override
  String get colorLime => 'Lime';

  @override
  String get colorAmber => 'Amber';

  @override
  String get colorRose => 'Rose';

  @override
  String get colorIceBlue => 'Ice Blue';

  @override
  String get memoryFeatures => 'Memory by feature (caches)';

  @override
  String get memoryAppIcons => 'App icons (RAM)';

  @override
  String get memoryAppBanners => 'App banners (RAM)';

  @override
  String get memoryWatchNextPosters => 'Continue Watching posters';

  @override
  String get memoryOtherCaches => 'Other encoded image caches';

  @override
  String get memoryFeaturesExplanation =>
      'These are retained image bytes, already included in the encoded cache total. Zero means no retained bytes in that cache, not that the feature uses no memory. Wallpapers and displayed images share the decoded cache above; active images may be outside it. Weather, notifications, Dart objects and the engine cannot be split by feature here. Shared interface graphics are reported above by Android and already included in PSS. Their memory is part of the process total. Do not add these overlapping values.';

  @override
  String get memoryGraphics => 'Interface graphics (included in PSS)';

  @override
  String get categoryVisible => 'Show category';

  @override
  String get hiddenCategories => 'Hidden categories';

  @override
  String get visibleCategories => 'Visible categories';

  @override
  String get backupSavedToSelectedLocation =>
      'Backup saved to the selected location';

  @override
  String get tileHorizontalGap => 'Horizontal spacing';

  @override
  String get tileVerticalGap => 'Vertical spacing';

  @override
  String get tileShadow => 'Shadow';

  @override
  String get tileCornerRadius => 'Corner rounding';

  @override
  String get tileIconScale => 'Icon size';

  @override
  String get tileBackgroundColor => 'Tile background';

  @override
  String get tileLabelSize => 'Label size';

  @override
  String get resetAppearance => 'Reset appearance';

  @override
  String get tileAppearance => 'Tile appearance';

  @override
  String get tileLabelColor => 'Label color';

  @override
  String get tilePreviewName => 'Sample application';

  @override
  String get tileProportions => 'Tile proportions';

  @override
  String get tileLarge => 'Large';

  @override
  String get tileLabelBelow => 'Below the tile';

  @override
  String get tileLabelInside => 'Inside the tile';

  @override
  String get tileFocusScale => 'Enlarge';

  @override
  String get tileMedium => 'Medium';

  @override
  String get tileFocusBorder => 'No movement';

  @override
  String get tileSize => 'Tile size';

  @override
  String get tileCompact => 'Compact';

  @override
  String get tileLabelPosition => 'Label position';

  @override
  String get tileFocusEffect => 'Focus effect';

  @override
  String get tileFocusStrength => 'Highlight intensity';

  @override
  String get panelIndependent => 'Custom settings';

  @override
  String get panelAppearance => 'Top panel style';

  @override
  String get panelBackground => 'Panel background';

  @override
  String get blurPerformanceHint =>
      'Blur may reduce smoothness. It is disabled while memory saving is on.';

  @override
  String get tileBlur => 'Blur behind tiles';

  @override
  String get panelBlur => 'Blur behind top panel';

  @override
  String get panelShared => 'Like panels';

  @override
  String get weatherMinutes => 'min';

  @override
  String get weatherOpenMeteoCredit =>
      'Weather: Open-Meteo (open-meteo.com), CC BY 4.0. Free API for non-commercial use.';

  @override
  String get weatherRateLimit => 'Request limit reached. Try later.';

  @override
  String get weatherYandexCredit =>
      'Weather: Yandex Weather (yandex.ru/pogoda). Access depends on your API plan.';

  @override
  String get yandexWeather => 'Yandex Weather (REST)';

  @override
  String get weatherAuthorizationError =>
      'The weather provider rejected the request. Check the API key and access to the selected service.';

  @override
  String get weatherYandexHint =>
      'Requires a key with REST forecast access. A key for another Yandex plan may not work.';

  @override
  String get weatherSource => 'Weather source';

  @override
  String get weatherInterval => 'Update interval';

  @override
  String get weatherLongitude => 'Longitude (-180 to 180)';

  @override
  String get weatherKeyRequired => 'Add a Yandex API key.';

  @override
  String get weatherLocationName => 'City name (optional)';

  @override
  String get weatherLocation => 'Location';

  @override
  String get weatherApiKey => 'Yandex API key';

  @override
  String get weatherInvalidResponse =>
      'The weather source returned invalid data.';

  @override
  String get weatherUnavailable =>
      'Weather is unavailable. Previously received data is retained if available. Retries are limited to once every 5 minutes.';

  @override
  String get weatherStale => 'Previous weather';

  @override
  String get weatherLatitude => 'Latitude (-90 to 90)';

  @override
  String get weatherCoordinatesError =>
      'Choose a city, enter coordinates, or detect the location automatically.';

  @override
  String get weatherRefresh => 'Refresh weather';

  @override
  String get weatherKeyPrivate =>
      'Stored only on this device, excluded from backups. Empty input removes the key.';

  @override
  String get weatherUpdated => 'Updated';

  @override
  String get onlineWallpaperError =>
      'Unable to load this image. Previous wallpaper is retained. Select “Refresh wallpaper” to retry the download.';

  @override
  String get onlineWallpaperHint =>
      'The last image is kept offline (up to 8 MiB).';

  @override
  String get onlineWallpaperHours => 'h';

  @override
  String get onlineWallpaperInterval => 'Download interval';

  @override
  String get onlineWallpaper => 'Online wallpaper';

  @override
  String get onlineWallpaperUrlError =>
      'Enter a direct HTTPS image URL without login details.';

  @override
  String get onlineWallpaperEnabled => 'Use online wallpaper';

  @override
  String get onlineWallpaperSource => 'Image source';

  @override
  String get bingWallpaper => 'Bing image of the day';

  @override
  String get onlineWallpaperUrlSource => 'Direct HTTPS URL';

  @override
  String get updatePlayOnly =>
      'This installation receives updates through Google Play.';

  @override
  String get updateCheck => 'Check now';

  @override
  String get updateInstalled => 'Installed';

  @override
  String get updateDownloadInstall => 'Download and install';

  @override
  String get updateNoRelease => 'No newer compatible release is available.';

  @override
  String get updateIncompatible =>
      'The APK does not match this application, certificate or a newer version. Installation was blocked.';

  @override
  String get updateError =>
      'Unable to check, download or open the installer. Try again later.';

  @override
  String get updateAvailable => 'Update available';

  @override
  String get appUpdates => 'Application updates';

  @override
  String get updatePermission =>
      'Allow installation from this application in Android settings, return here and press Install again.';

  @override
  String get updateInstall => 'Install downloaded update';

  @override
  String get updateHint =>
      'Source: GitHub / KirillShchetinnikov/CuteLauncher-Releases. Automatic checks run while the launcher is open. Download starts when you choose it; Android asks you to confirm installation. Your data is kept.';

  @override
  String get updateAutomatic => 'Check automatically once a day';

  @override
  String get allApplications => 'All applications';

  @override
  String get adbAccessibility => 'Enable Home Button Fix';

  @override
  String get adbAuthorization =>
      'Approve ADB authorization on the device, then try again.';

  @override
  String get adbChangeConfirm =>
      'Apply this system setting through ADB? The previous Home app is saved before changing it; other accessibility services are preserved.';

  @override
  String get adbCheck => 'Check connection';

  @override
  String get adbDenied => 'The system did not allow or confirm this change.';

  @override
  String get adbDisable => 'Disable the previous launcher';

  @override
  String get adbDisableConfirm =>
      'Disable the saved previous launcher? This requires CuteLauncher to be the current Home app. Restore it with the recovery action in this setup.';

  @override
  String get adbHint =>
      'Prototype for this device only (127.0.0.1). Enable TCP ADB in developer options, enter its port and approve the authorization prompt on the device. Wireless debugging with a pairing code is not supported yet. The private key stays on this device, outside backups.';

  @override
  String get adbHome => 'Make CuteLauncher the Home app';

  @override
  String get adbInvalid => 'Enter a port between 1024 and 65535.';

  @override
  String get adbNoRecovery =>
      'Restoration is unavailable: no other launcher or saved service state was found.';

  @override
  String get remoteSeparateAdbSession => 'Separate ADB session for each action';

  @override
  String get adbPersistentBackgroundSession =>
      'Persistent session for background commands';

  @override
  String get adbPersistentManualSession =>
      'Persistent session for manual actions';

  @override
  String get adbGeneralSessionHelp =>
      'Background commands and manual actions have separate ADB connections. Turn on the corresponding switch to keep that connection open after its first successful request. Turn it off to open a new connection for each operation.';

  @override
  String get adbPort => 'TCP ADB port';

  @override
  String get adbReady => 'ADB access confirmed.';

  @override
  String get adbRootWarning =>
      'CuteLauncher connected to ADB as root. Leaving root ADB debugging enabled is unsafe.';

  @override
  String get adbRestore => 'Restore the previous launcher';

  @override
  String get adbSuccess => 'Change applied and verified.';

  @override
  String get adbTitle => 'ADB setup';

  @override
  String get adbUnavailable =>
      'Unable to connect. Check TCP ADB, the port and the authorization prompt.';

  @override
  String get nightModeScheduled => 'Use schedule';

  @override
  String get nightModeTitle => 'Night mode';

  @override
  String get nightModeScope =>
      'Overlay permission is needed to dim other apps. Without it, dimming works inside CuteLauncher. The TCL filter needs no overlay permission. Above 80% opacity Android may block touch input in other apps; remote buttons still work.';

  @override
  String get nightModeEnd => 'End';

  @override
  String get nightModeStart => 'Start';

  @override
  String get nightModeDim => 'Dimming';

  @override
  String get nightModeWarmth => 'Warm filter';

  @override
  String get nightModeScheduleHint =>
      'Uses the device’s local time. Overnight periods are supported. Equal start and end times disable the scheduled filter.';

  @override
  String get nightModeEnabled => 'Enable night mode';

  @override
  String get nightModePermission => 'Allow display over other apps';

  @override
  String get nightModePermissionGranted => 'Display over other apps allowed';

  @override
  String get backupDownloadsFailed => 'Could not save the backup to Downloads.';

  @override
  String get backupSaveDownloads => 'Save backup to Downloads';

  @override
  String get adbRestoreAccessibility => 'Restore accessibility access';

  @override
  String get nightModeAdbConfirm =>
      'Allow CuteLauncher to display over other apps using local ADB? Enable TCP debugging first and authorize the connection. Uses the port saved in the ADB wizard, or 5555.';

  @override
  String get nightModeAdbPermission => 'Grant permission through ADB';

  @override
  String get nightModeNotificationsHint =>
      'The notification lets you turn the filter off outside CuteLauncher. Without it, use this menu.';

  @override
  String get nightModeNotificationsAllowed => 'Night mode notification allowed';

  @override
  String get nightModeNotifications => 'Allow night mode notification';

  @override
  String get categoryLastVisibleHint =>
      'At least one category must remain visible.';

  @override
  String get diagnosticsClear => 'Clear report';

  @override
  String get diagnosticsReady => 'Report ready';

  @override
  String get diagnosticsCreate => 'Create report';

  @override
  String get diagnosticsOperations => 'Recorded operations';

  @override
  String get diagnosticsCopied => 'Report copied';

  @override
  String get diagnosticsSharingNotice =>
      'Send the diagnostics file only to the author of CuteLauncher in a private message. The file contains information about the device, the system, and how CuteLauncher is running.\n\nThe extended report also includes a list of installed apps, their versions and status, and the names, contents, and order of sections.';

  @override
  String get diagnosticsStartRecording => 'Start extended diagnostics';

  @override
  String get diagnosticsFinishRecording => 'Finish recording and create report';

  @override
  String get diagnosticsStopRecording => 'Stop recording';

  @override
  String get diagnosticsCreateExtended => 'Create extended report';

  @override
  String get diagnosticsRecordingActive => 'Extended recording in progress';

  @override
  String get diagnosticsRecordingStopped => 'Recording finished';

  @override
  String get diagnosticsExtendedReady => 'Extended report ready';

  @override
  String get diagnosticsRecordingFailed =>
      'Could not start extended recording.';

  @override
  String get diagnosticsHint =>
      'A basic report includes device details, permissions, settings, and up to 20 recent operations. For a detailed report, start extended diagnostics, reproduce the issue, and return here. Recording lasts up to 10 minutes. The extended report includes detailed logs, compatibility results, apps, and sections. Nothing is sent automatically.';

  @override
  String get diagnosticsTitle => 'Error diagnostics';

  @override
  String get diagnosticsCopyFailed => 'Could not copy the report.';

  @override
  String get diagnosticsCopy => 'Copy report';

  @override
  String get diagnosticsCreating => 'Creating report…';

  @override
  String get tclBlueLightTitle => 'TCL blue light filter';

  @override
  String get tclBlueLightError =>
      'Could not read or verify the TCL filter setting. Refresh its state and try again.';

  @override
  String get tclBlueLightUnsupported =>
      'The TCL filter interface is unavailable on this device.';

  @override
  String get tclBlueLightRefresh => 'Refresh TCL filter state';

  @override
  String get tclBlueLightHint =>
      'Controls the built-in Eye Health Protection filter of the TV. It can also follow the night mode schedule.';

  @override
  String get nightSolarSchedule => 'Sunset and sunrise';

  @override
  String get nightNextStart => 'Next start';

  @override
  String get nightScheduleTimeHint =>
      'Times use the device time zone. Negative offsets are earlier; positive offsets are later.';

  @override
  String get nightTemperature => 'Filter color temperature';

  @override
  String get nightScheduleSettings => 'Schedule settings';

  @override
  String get nightCityName => 'City name';

  @override
  String get nightSkipUntilNext => 'Disable night mode until the next sunset';

  @override
  String get nightSunriseOffset => 'End relative to sunrise';

  @override
  String get nightEnableUntilMorning =>
      'Enable night mode until the next sunrise';

  @override
  String get nightPermissions => 'Permissions';

  @override
  String get nightTclSchedule => 'Include TCL filter in schedule';

  @override
  String get nightSearchCity => 'Search';

  @override
  String get nightRefreshSun => 'Refresh sunrise and sunset';

  @override
  String get nightSolarUnavailable =>
      'Choose a city and refresh sun times. If sunrise or sunset is unavailable, the solar schedule pauses.';

  @override
  String get nightSunsetOffset => 'Start relative to sunset';

  @override
  String get nightCityHint =>
      'Choose your city instead of granting location access. The selected coordinates are sent to Sunrise-Sunset.org, or GeoNames as a fallback, to retrieve sun times.';

  @override
  String get nightResumeSchedule => 'Return to schedule';

  @override
  String get nightScheduleSource => 'Schedule type';

  @override
  String get nightSolarCached =>
      'Using cached sun times; internet refresh will retry automatically.';

  @override
  String get nightTclScheduleHint =>
      'Uses the same schedule while night mode is enabled. Manual changes to the TCL filter last until the next scheduled transition. No overlay permission is needed.';

  @override
  String get nightRefreshPermission => 'Refresh permission status';

  @override
  String get nightCityNotFound => 'No cities found. Try another name.';

  @override
  String get nightNoOffset => 'No offset';

  @override
  String get nightManualSchedule => 'Custom schedule';

  @override
  String get nightChooseCity => 'Choose city';

  @override
  String get nightPermissionUnknown => 'Overlay permission status is unknown';

  @override
  String get nightNextEnd => 'Next end';

  @override
  String get nightTemporaryOff => 'Dimming temporarily off until';

  @override
  String get nightCitySearchFailed =>
      'Could not search for cities. Check your internet connection.';

  @override
  String get nightSolarAttribution =>
      'Sunrise and sunset times come from Sunrise-Sunset.org, with GeoNames as a fallback. When offline, the device calculates missing times.';

  @override
  String get nightTemporaryOn => 'Dimming temporarily on until';

  @override
  String get homeScreen => 'Home screen';

  @override
  String get appearanceSettings => 'Appearance';

  @override
  String get generalSettings => 'Advanced';

  @override
  String get advancedSettings => 'Advanced';

  @override
  String get controlAndStartup => 'Launcher and device controls';

  @override
  String get sectionsAndOrder => 'Sections and order';

  @override
  String get topPanel => 'Top panel';

  @override
  String get tileStyle => 'Tile style';

  @override
  String get tilesAndLabels => 'Tiles and labels';

  @override
  String get highlightAndAnimation => 'Highlight and animation';

  @override
  String get androidTvSettings => 'Android TV settings';

  @override
  String get weatherSettings => 'Weather settings';

  @override
  String get showHighlightOutline => 'Show highlight outline';

  @override
  String get resetTilesAndPanel => 'Reset tile and panel settings';

  @override
  String get resetTilesAndPanelHint =>
      'Reset additional tile, label, highlight and top panel parameters? Wallpaper, accent color, tile style and label visibility are preserved.';

  @override
  String get panelAppearanceSettings => 'Top panel appearance';

  @override
  String get panelSharedHint => 'Change the appearance in tile settings.';

  @override
  String get effectsCompatibilityHint =>
      'Additional appearance: the outline is always visible and does not pulse. Dimensional style has no legacy outline; classic does not pulse. Intensity affects scale and shadow; scaling is space-limited.';

  @override
  String get sizeAndLayout => 'Size and layout';

  @override
  String get labelsGroup => 'Labels';

  @override
  String get surfaceGroup => 'Surface';

  @override
  String get clockAndDateGroup => 'Clock and date';

  @override
  String get networkAndTrafficGroup => 'Network and traffic';

  @override
  String get buttonsGroup => 'Buttons';

  @override
  String get notificationAppsHint =>
      'Select apps whose notifications should be blocked. An enabled switch means notifications are blocked. The list stays in alphabetical order.';

  @override
  String get notificationPanelLink => 'Top panel appearance';

  @override
  String get overlayAccessAdb => 'Display over other apps (ADB)';

  @override
  String get tileStyleModern => 'Modern';

  @override
  String get tileStyleVolume => 'Dimensional';

  @override
  String get showTime => 'Show time';

  @override
  String get showDate => 'Show date';

  @override
  String get showWeather => 'Show weather';

  @override
  String get showNetwork => 'Show network status';

  @override
  String get showTraffic => 'Show traffic';

  @override
  String get scheduledBrightness => 'Scheduled brightness';

  @override
  String get followTileStyle => 'Follow style';

  @override
  String get androidTvSettingsHint => 'Open the device system settings';

  @override
  String get autoHideTopPanel => 'Automatically hide the panel';

  @override
  String get showSectionTitles => 'Show section titles';

  @override
  String get usageDaily => 'Daily';

  @override
  String get usageWeekly => 'Weekly';

  @override
  String get usageMonthly => 'Monthly';

  @override
  String get onlineWallpaperAddress => 'Image address (HTTPS)';

  @override
  String get watchNextAppLimits => 'Limits per app';

  @override
  String get watchNextAppLimitsHint =>
      'Source limits apply before the overall limit. Unlimited keeps only the overall limit; hidden content stays hidden.';

  @override
  String get rememberCategoryFocus => 'Remember last focused card';

  @override
  String get automaticBackups => 'Settings backups and sync';

  @override
  String get automaticBackupsHint =>
      'Daily copies of settings, wallpapers and banners while the launcher is active. A missed copy runs after returning to the launcher. Stored privately on this device, up to 256 MiB total; removing the app or its data deletes them. Keep an external backup too.';

  @override
  String get automaticBackupsEnabled => 'Daily automatic backup';

  @override
  String get automaticBackupsKeep => 'Copies to keep';

  @override
  String get automaticBackupCreateNow => 'Create a restore point now';

  @override
  String get automaticBackupFailed =>
      'Backup operation failed. Check free space and try again.';

  @override
  String get restorePoints => 'Restore points';

  @override
  String get noRestorePoints => 'No restore points yet';

  @override
  String get updatePrereleases => 'Update to prereleases';

  @override
  String get topPanelObjectsTitle => 'Top panel items';

  @override
  String get quickPanelObjectsTitle => 'Quick settings items';

  @override
  String get topPanelObjects => 'Items and order';

  @override
  String get panelTextBackground => 'Text and button background';

  @override
  String get panelTextBackgroundColor => 'Text and button background color';

  @override
  String get panelTextColor => 'Text and button color';

  @override
  String get panelTextSize => 'Text and button size';

  @override
  String get panelHeight => 'Panel height';

  @override
  String get panelFont => 'Text font';

  @override
  String get fontSans => 'Sans serif';

  @override
  String get fontSerif => 'Serif';

  @override
  String get fontMono => 'Monospace';

  @override
  String get fontCondensed => 'Condensed';

  @override
  String get trafficPermissionGranted => 'Traffic statistics access granted';

  @override
  String get background => 'Background';

  @override
  String get backgroundParameters => 'Source settings';

  @override
  String get resetAppearanceHint =>
      'Reset background, accent, tiles, labels, highlighting and animation?';

  @override
  String get wallpaperDimming => 'Dimming strength';

  @override
  String get wallpaperPlacement => 'Placement';

  @override
  String get wallpaperVideoPlayer => 'Video player';

  @override
  String get wallpaperDisplay => 'Wallpaper display';

  @override
  String get wallpaperContain => 'Show whole image';

  @override
  String get wallpaperBlurred => 'Over blurred copy';

  @override
  String get wallpaperCover => 'Fill screen';

  @override
  String get wallpaperBrightness => 'Wallpaper brightness';

  @override
  String get wallpaperSaturation => 'Saturation';

  @override
  String get categoryPadding => 'Category padding';

  @override
  String get categoryLight => 'Light';

  @override
  String get categoryBlue => 'Blue';

  @override
  String get categoryPurple => 'Purple';

  @override
  String get categoryAllRows => 'All';

  @override
  String get categoryTeal => 'Teal';

  @override
  String get categoryMaxRows => 'Visible grid rows';

  @override
  String get categoryDark => 'Dark';

  @override
  String get categoryAppearance => 'Category appearance';

  @override
  String get categoryBackground => 'Category background';

  @override
  String get categoryTransparent => 'Transparent';

  @override
  String get slideshowInterval => 'Change interval';

  @override
  String get slideshowFolderSelected => 'Folder access saved on this device.';

  @override
  String get slideshowRandom => 'Random order';

  @override
  String get wallpaperSlideshow => 'Folder slideshow';

  @override
  String get slideshowNext => 'Next image';

  @override
  String get slideshowFolderRequired =>
      'Choose a folder to start the slideshow.';

  @override
  String get slideshowHint =>
      'Up to 1,000 images and 4,000 folder entries; files up to 8 MiB. Corrupt files are skipped and the last good image is retained. Changes stop in the background. Choose the folder again after restoring on another device.';

  @override
  String get slideshowSeconds => 's';

  @override
  String get slideshowError =>
      'Unable to read images. Choose an accessible folder containing valid images.';

  @override
  String get slideshowFolder => 'Choose folder';

  @override
  String get slideshowRecursive => 'Include subfolders';

  @override
  String get weatherSourceKeyRequired =>
      'Add an API key for this weather source.';

  @override
  String get weatherOpenWeatherCredit =>
      'Weather: OpenWeather (openweathermap.org). Daily values summarize the available three-hour forecast periods.';

  @override
  String get weatherOpenWeatherHint =>
      'Use your key for Current Weather and 5 day / 3 hour Forecast. Each update makes two requests; access and limits depend on your plan.';

  @override
  String get weatherOpenWeatherKey => 'OpenWeather API key';

  @override
  String get mediaPause => 'Pause';

  @override
  String get showNowPlaying => 'Show Now playing on Home';

  @override
  String get nowPlayingAccessHint =>
      'Media controls require notification access for CuteLauncher. Only actions provided by the player are shown.';

  @override
  String get nowPlaying => 'Now playing';

  @override
  String get mediaNext => 'Next track';

  @override
  String get mediaPlay => 'Resume';

  @override
  String get mediaControlError =>
      'The player is unavailable or did not accept this action.';

  @override
  String get nightUsageAccess => 'Allow usage access';

  @override
  String get nightExcludedAppsHint =>
      'The overlay and scheduled TCL filter pause in selected apps. Usage access is required; without it, exclusions cannot be applied.';

  @override
  String get nightExcludedApps => 'Excluded apps';

  @override
  String get adbPairPort => 'Pairing port';

  @override
  String get adbPairOverlayHint =>
      'Open Wireless debugging and Pair with pairing code. Keep the system code dialog open. This form becomes active after 30 seconds. Enter both ports and the code shown by Android.';

  @override
  String get adbOverlaySettings => 'Return control to Settings for 30 seconds';

  @override
  String get adbTlsHint =>
      'Use Wireless debugging in Developer options. Pairing and connection have different ports. If your firmware has no pairing-code screen or blocks overlay windows, use TCP / RSA instead. All connections remain local to this device.';

  @override
  String get adbPaired =>
      'Paired. Check the connection using the Wireless debugging connection port.';

  @override
  String get adbTransport => 'Connection method';

  @override
  String get adbPairCode => 'Six-digit code';

  @override
  String get adbOverlayRequired =>
      'Code entry over Settings requires permission to display over other apps.';

  @override
  String get adbOverlayPermission => 'Allow display over other apps';

  @override
  String get adbTlsUnsupported =>
      'This firmware cannot open the required Settings screen or pairing overlay. Use TCP / RSA.';

  @override
  String get adbConnectPort => 'Connection port';

  @override
  String get adbTls => 'TLS / pairing code';

  @override
  String get adbTcp => 'TCP / RSA';

  @override
  String get adbPairingFailed =>
      'Pairing failed. Check the code and pairing port, keep the Android code dialog open, and try again.';

  @override
  String get adbTlsDisabled =>
      'Wireless debugging is disabled or its state is unavailable. Enable it in Developer options.';

  @override
  String get adbPairOverlay => 'Enter pairing code over Settings';

  @override
  String get adbPair => 'Pair';

  @override
  String get adbDeveloperSettings => 'Open Developer options';

  @override
  String get adbTwoWindowsHint =>
      'If this firmware supports two windows, keep the system pairing dialog open beside CuteLauncher and enter its code here. Direct pairing is available only while both windows are open.';

  @override
  String get adbTwoWindows => 'Open Settings in a second window';

  @override
  String get autoLaunchBoot => 'After device boot';

  @override
  String get autoLaunchOff => 'Disabled';

  @override
  String get autoLaunchTitle => 'Autostart';

  @override
  String get autoLaunchDelay => 'Launch delay';

  @override
  String get autoLaunchHdmi => 'Switch to a selected HDMI input';

  @override
  String get autoLaunchWake => 'After wake';

  @override
  String get autoLaunchHint =>
      'Choose an app or HDMI input to open after device startup or wake. Set the event and delay below. The action runs once when Android shows CuteLauncher. Any remote input or leaving the home screen cancels the wait. You can freely change HDMI inputs afterward. Set CuteLauncher as the default launcher or enable Start on boot if needed. Wake detection requires CuteLauncher to remain running.';

  @override
  String autoLaunchSeconds(int seconds) {
    return '$seconds seconds';
  }

  @override
  String get autoLaunchApp => 'Open a selected app';

  @override
  String get autoLaunchTarget => 'Launch target';

  @override
  String get autoLaunchUnavailable =>
      'The target is unavailable or the firmware does not allow this action.';

  @override
  String get autoLaunchCancelled => 'Delayed launch cancelled.';

  @override
  String get syncTitle => 'Exchange settings';

  @override
  String get syncHint =>
      'Save a settings file, transfer it to another device and open it there. Exchange the file back to bring both devices up to date. Interface, tile style and display preferences are shared. Apps, sections, wallpaper files, permissions, HOME, launch rules and secrets stay on this device. This is manual exchange; no account or background network connection is used.';

  @override
  String get syncExport => 'Save changes to a file';

  @override
  String get syncImport => 'Open changes from another device';

  @override
  String get syncSaved => 'Settings exchange file saved.';

  @override
  String get syncFailed =>
      'Unable to exchange settings. No partial import is kept. Check the file or open it again if settings changed during review.';

  @override
  String get syncPreviewHint =>
      'Review changes before applying. For conflicts, select each row to choose this device or the file. Keeping this device is selected initially. Cancel leaves settings unchanged.';

  @override
  String get syncNoChanges =>
      'No new settings. Apply to acknowledge the shared history.';

  @override
  String syncLocalValue(String value) {
    return 'This device: $value';
  }

  @override
  String syncFileValue(String value) {
    return 'From file: $value';
  }

  @override
  String get syncKeepLocal => 'Conflict: keep this device';

  @override
  String get syncUseFile => 'Conflict: use the file';

  @override
  String get syncApply => 'Apply reviewed changes';

  @override
  String get syncApplied =>
      'Settings exchanged. Save a new file to send the result back.';

  @override
  String syncStyleParameters(int count) {
    return 'Custom style: $count parameters (differences below)';
  }

  @override
  String get cloudBackups => 'Cloud backups';

  @override
  String get cloudHelp =>
      'WebDAV / Nextcloud. Enter the HTTPS address of an existing folder and an app password. Transfers are manual; this folder stores the latest copy.';

  @override
  String get cloudUrl => 'Folder HTTPS address';

  @override
  String get cloudUser => 'Username';

  @override
  String get cloudPassword => 'App password';

  @override
  String get cloudConnect => 'Check and save account';

  @override
  String get cloudCheck => 'Check connection';

  @override
  String get cloudDisconnect => 'Disconnect account';

  @override
  String get cloudDisconnectConfirm =>
      'Remove this account from the device? Copies in the cloud will remain.';

  @override
  String get cloudUpload => 'Save a copy to the cloud';

  @override
  String get cloudDownload => 'Restore from the cloud';

  @override
  String get cloudUploadConfirm =>
      'Replace cutelauncher_backup.json in this folder with the current settings and data?';

  @override
  String get cloudSuccess => 'Done';

  @override
  String get cloudConfigurationError =>
      'Check the HTTPS folder address, username and app password.';

  @override
  String get cloudAuthorizationError =>
      'Access denied. Check your account and folder permissions.';

  @override
  String get cloudMissingError => 'The folder or backup was not found.';

  @override
  String get cloudUnsupportedError =>
      'This address does not support the required WebDAV operations. Redirects are not followed; enter the final folder address.';

  @override
  String get cloudNetworkError =>
      'Connection failed or timed out. Try again when the network is available.';

  @override
  String get cloudFailed =>
      'Could not complete the backup action. Check storage access and try again.';

  @override
  String get cloudStorageError =>
      'Account storage is unavailable. Disconnect and configure the account again.';

  @override
  String get adbPermissionChecking => 'Checking access…';

  @override
  String get adbPermissionConnected => 'ADB connected · grant permission';

  @override
  String get adbPermissionDisconnected =>
      'ADB disconnected · set up connection';

  @override
  String get adbSetupIntro =>
      'Enable debugging and network ADB in the device developer settings, then trust CuteLauncher. All ADB actions are at your own risk.';

  @override
  String get adbOpenConnectionSettings => 'Open ADB connection settings';

  @override
  String get adbConnectionBlock => 'ADB connection';

  @override
  String get adbNotChecked => 'Connection not checked';

  @override
  String get adbApplied => 'Already applied';

  @override
  String get adbNotApplied => 'Not applied yet';

  @override
  String get adbDefaultBlock => 'Default launcher';

  @override
  String get adbSystemDefault => 'Open system default launcher setting';

  @override
  String get adbAssignDefault => 'Set CuteLauncher as default launcher via ADB';

  @override
  String get adbRestoreDefault =>
      'Restore the previous default launcher via ADB';

  @override
  String get adbDefaultHint =>
      'Use ADB if the system menu cannot set the default launcher.';

  @override
  String get adbBuiltinHint =>
      'Disabling the built-in launcher may cause some remote buttons and manufacturer-specific menus to stop working. Re-enable the built-in launcher to undo this.';

  @override
  String get adbHomeBlock => 'Home button and startup';

  @override
  String get adbEnableService =>
      'Enable CuteLauncher accessibility service via ADB';

  @override
  String get adbHomeOverride => 'Override the Home button';

  @override
  String get adbHomeOptional =>
      'If the built-in launcher is disabled, overriding Home and launching at device startup are optional.';

  @override
  String get adbEnableBuiltin => 'Enable built-in launcher via ADB';

  @override
  String get adbDisableBuiltin => 'Disable built-in launcher via ADB';

  @override
  String get adbNoBuiltin =>
      'No built-in Google TV / Android TV launchers found.';

  @override
  String get adbChanged =>
      'State changed. Check the connection and confirm the action again.';

  @override
  String get adbEffectHome =>
      'CuteLauncher will ask Android to make it the default launcher and then verify the result. The current launcher will be saved for restoration.';

  @override
  String get adbEffectRestore =>
      'The previous launcher will be enabled and made default. If unavailable or not saved, the first available other launcher is selected. This does not disable Home Button Fix.';

  @override
  String get adbEffectDisable =>
      'The built-in launcher app will be disabled for the Android user. Manufacturer-specific menus and buttons may stop working. The app is not uninstalled.';

  @override
  String get adbRecoveryHomeDisable =>
      'The entire Google TV setup wizard, including its recovery home screen, will also be disabled so that CuteLauncher can become the default launcher. Setup wizard features will be unavailable until restoration. The original states of both packages will be saved for restoration.';

  @override
  String get adbRecoveryHomeRestore =>
      'The Google TV setup wizard will also return to its saved state.';

  @override
  String get adbDisableHomeUnavailable =>
      'Another home screen has a higher priority. It cannot be disabled safely by this launcher.';

  @override
  String get adbEffectEnable =>
      'The built-in launcher will be restored to its saved state, or enabled if no state was saved. The system may select it as the default launcher again.';

  @override
  String get adbEffectAccessibility =>
      'CuteLauncher accessibility service will be enabled. It can receive Home events; interception is controlled by a separate switch. Other services are preserved.';

  @override
  String get adbEffectAccessibilityRestore =>
      'CuteLauncher service will return to its state before ADB access was granted. Other accessibility services are preserved.';

  @override
  String get adbEffectOverlay =>
      'CuteLauncher will be allowed to display windows over other apps, including the night filter.';

  @override
  String get adbEffectNotifications =>
      'CuteLauncher will receive notification access through its own listener service.';

  @override
  String get adbEffectWatchNext =>
      'CuteLauncher will receive access to Continue watching data.';

  @override
  String get adbEffectUsage =>
      'CuteLauncher will receive usage statistics access for traffic and foreground app detection.';

  @override
  String get adbEffectWriteSettings =>
      'CuteLauncher will be allowed to change system brightness settings.';

  @override
  String get adbNoAvailableLauncher =>
      'No other installed launchers were found. Restoration is unavailable.';

  @override
  String get adbUnsupported =>
      'Unavailable on this device: no supported ADB command.';

  @override
  String get adbHomeUnchanged =>
      'Android kept the current launcher. To open CuteLauncher with the Home button, set up Home Button Fix.';

  @override
  String get nightBatteryExempt => 'CuteLauncher is exempt from optimization';

  @override
  String get nightBatteryHint =>
      'May help the schedule run in the background. Does not guarantee the process survives standby.';

  @override
  String get nightBatteryOptimized => 'CuteLauncher is subject to optimization';

  @override
  String get nightBatteryTitle => 'Battery optimization';

  @override
  String get nightBatteryUnavailable =>
      'System settings are unavailable on this firmware or access was denied.';

  @override
  String get nightBatteryUnknown => 'Exemption status unknown';

  @override
  String get nightBatteryOpenApps => 'Open Apps settings';

  @override
  String get nightBatteryGuide =>
      '1. In Apps settings, open Special app access.\n2. Select Battery optimization (sometimes Energy saver).\n3. Find CuteLauncher; select All apps if needed.\n4. Disable optimization or select Unrestricted.\nMenu names and availability depend on the device firmware.';

  @override
  String get updateNotifications => 'Show update notifications';

  @override
  String get diagnosticsSave => 'Save report to file';

  @override
  String get diagnosticsSaved => 'Report saved';

  @override
  String get diagnosticsSaveFailed =>
      'Could not save the report. Check the file manager and destination folder.';

  @override
  String get memoryCacheSize => 'Image cache size';

  @override
  String get memoryProcess => 'App memory';

  @override
  String get memoryImages => 'Image caches';

  @override
  String get diagnosticsExportOpened =>
      'Choose a folder in the file manager and save the report.';

  @override
  String get adbDisableService =>
      'Disable CuteLauncher accessibility service via ADB';

  @override
  String get adbDefaultSettings => 'Default launcher settings';

  @override
  String get adbHomeSettings => 'Home button settings';

  @override
  String get adbAccessibilitySettings => 'Open accessibility settings';

  @override
  String get adbAccessibilityGuide =>
      'Enable the CuteLauncher service in Android settings, then return to the launcher.';

  @override
  String get adbEffectAccessibilityDisable =>
      'The CuteLauncher service will be disabled. Home interception will stop. Other accessibility services are preserved.';

  @override
  String get backupAutoEnabled => 'Automatic backup';

  @override
  String get backupClientId => 'Client ID';

  @override
  String get backupClientSecret => 'Client Secret';

  @override
  String get backupCloudImportConfirm =>
      'All local settings, categories and images will be replaced with cloud data. Continue?';

  @override
  String get backupConfigured => 'Configured';

  @override
  String get backupConfigureConnection => 'Configure connection';

  @override
  String get backupCheckingConnection => 'Checking connection…';

  @override
  String get backupConnectionVerified => 'Connection check passed';

  @override
  String get backupConnectionCheckFailed => 'Could not check the connection.';

  @override
  String get backupConnection => 'Connection settings';

  @override
  String get backupCreated => 'Created';

  @override
  String get backupDaily => 'Daily';

  @override
  String get backupDriveHelp =>
      'Select Connect Google Drive and confirm the code on your phone. Backups are visible in the CuteLauncher folder in Google Drive, where you can download or delete them. Keep file names unchanged for in-app restore. Reconnect after upgrading from hidden backups; old backups are not migrated automatically.';

  @override
  String get backupFrequency => 'Backup frequency';

  @override
  String get backupHourly => 'Hourly';

  @override
  String get backupLocal => 'Local copies';

  @override
  String get backupMinutes => 'min';

  @override
  String get backupMode => 'Mode';

  @override
  String get backupNever => 'No backup yet';

  @override
  String get backupNotConfigured => 'Not configured';

  @override
  String get backupOptions => 'Backup options';

  @override
  String get backupSaveMode => 'Automatic backup';

  @override
  String get backupScope => 'Backup across devices';

  @override
  String get backupSyncScope => 'Synchronization across devices';

  @override
  String get backupSeparate => 'Separate for each device';

  @override
  String get backupShared => 'Same settings for all devices';

  @override
  String get backupStorage => 'Storage';

  @override
  String get backupSyncHelp =>
      'Download data and upload changes. The latest change wins conflicts. Device clocks must be correct. Synchronization runs while the launcher is open.';

  @override
  String get backupSyncLimit => 'Check no more often than';

  @override
  String get backupSyncMode => 'Settings sync';

  @override
  String get backupSyncOptions => 'Synchronization options';

  @override
  String get backupTime => 'Backup time';

  @override
  String get backupWeekday => 'Day of week';

  @override
  String get backupWeekly => 'Weekly';

  @override
  String get backupGoogleDrive => 'Google Drive';

  @override
  String get backupLocalHelp =>
      'Local copies are deleted with the app or its data. Keep a copy outside the device too.';

  @override
  String get panelObjectOrder => 'Object order';

  @override
  String get panelInformationGroup => 'Information';

  @override
  String get panelOrderHint =>
      '◄ / ► selects or finishes moving; ▲ / ▼ reorders objects and moves them between sides at group boundaries; OK / Back finishes moving.';

  @override
  String get panelTextBackgroundTransparency =>
      'Text and button background transparency';

  @override
  String get weatherCityHint =>
      'Enter the city name in English, for example Moscow.';

  @override
  String get weatherCityNotFound =>
      'Could not identify the city. Select it in location settings.';

  @override
  String get weatherLocationAutomatic => 'Get automatically';

  @override
  String get weatherLocationAutomaticHint =>
      'Get device coordinates. Location permission is required.';

  @override
  String get weatherLocationManual => 'Enter manually';

  @override
  String get manualLocationInput => 'Input method';

  @override
  String get manualLocationCity => 'City';

  @override
  String get manualLocationCoordinates => 'Coordinates';

  @override
  String get weatherLocationPermissionDenied =>
      'Allow location access in Android settings and try again.';

  @override
  String get weatherLocationUnavailable =>
      'Could not obtain coordinates. Check Android location settings or enter a city manually.';

  @override
  String get nightFilterSettings => 'Filter settings';

  @override
  String get nightScheduleMenu => 'Schedule';

  @override
  String get nightScheduleInactive => 'Schedule is off';

  @override
  String get nightLocation => 'Location';

  @override
  String get nightLocationAutomatic => 'Get automatically';

  @override
  String get nightLocationManual => 'Enter manually';

  @override
  String get nightLocationFailed =>
      'Location unavailable. Check permission and system location settings.';

  @override
  String get nightCitySearchHint =>
      'Enter the city name. You can add a region or country after a comma.';

  @override
  String get nightOverlayBrief =>
      'Allows the filter to appear over other apps.';

  @override
  String get weatherGetLocation => 'Get location';

  @override
  String get backupLastCreated => 'Last backup';

  @override
  String get backupManagement => 'Manage backups';

  @override
  String get backupCopyList => 'Backup list';

  @override
  String get backupRefreshCopyList => 'Refresh backup list';

  @override
  String get backupCreateNow => 'Create backup now';

  @override
  String get backupFolderPath => 'Backup folder';

  @override
  String get backupPrivateFolder => 'Private application folder';

  @override
  String get backupRestoreCopy => 'Restore this backup';

  @override
  String get backupDeleteConfirm => 'Delete the selected backup?';

  @override
  String get blockedAppsGroup => 'Blocked apps';

  @override
  String get notificationSettingsButton => 'Notification settings';

  @override
  String get hidePersistentNotificationsHint =>
      'Hide persistent notifications in the list and over other apps.';

  @override
  String get nightTransitionTime => 'Transition time';

  @override
  String get brightnessSolar => 'Use night mode schedule';

  @override
  String get brightnessAfterSunrise => 'After sunrise';

  @override
  String get brightnessAfterSunset => 'After sunset';

  @override
  String get brightnessTransitionTime => 'Brightness transition time';

  @override
  String get brightnessSolarUnavailable =>
      'Night mode schedule is unavailable. Check its times and location.';

  @override
  String get persistentNotificationCannotDelete =>
      'This persistent notification cannot be deleted. You can only block it.';

  @override
  String get diagnosticsCreateFailed =>
      'Could not create the diagnostic report. Try again.';

  @override
  String get backupListFailed =>
      'Could not load the backup list. Check access to the selected storage.';

  @override
  String get updateInstallerFailed =>
      'Could not open the update installer. Try again and check that the Android installer is available.';

  @override
  String get backupFolderFailed =>
      'Could not select or save the backup folder. Choose an accessible folder and try again.';

  @override
  String get updateDownloadFailed =>
      'Could not download the update. Check your internet connection and available storage.';

  @override
  String get backupDeleteFailed =>
      'Could not delete the backup. Check delete permissions and try again.';

  @override
  String get updateCheckFailed =>
      'Could not check for updates. Check your internet connection and try again.';

  @override
  String get backupCreateFailed =>
      'Could not create the backup. Check storage access and available space.';

  @override
  String get wallpaperChangeFailed =>
      'Could not change the wallpaper. Check file access and try again.';

  @override
  String get backupDownloadsFolder => 'Downloads / CuteLauncher';

  @override
  String get backupChooseFolder => 'Choose a folder in file manager';

  @override
  String get backupFolderPickerUnavailable =>
      'No folder picker is available on this device. Choose Downloads / CuteLauncher or the internal app folder.';

  @override
  String get driveConfigurationError =>
      'Google Drive credentials are missing or invalid. Enter the Client ID and Client Secret of your TV OAuth client.';

  @override
  String get driveCodeExpired =>
      'Google Drive sign-in timed out. Select Check and save account to get a new code.';

  @override
  String get brightnessAfterNightStart => 'Nighttime';

  @override
  String get brightnessAfterNightEnd => 'Daytime';

  @override
  String get backupSyncSettings => 'Settings to synchronize';

  @override
  String get backupSyncHomeGroup => 'Home screen, sections and apps';

  @override
  String get backupSyncAppearanceGroup => 'Appearance, wallpapers and banners';

  @override
  String get backupSyncDisplayGroup => 'Night mode, brightness and screensaver';

  @override
  String get backupSyncControlsGroup => 'Launcher and device controls';

  @override
  String get backupSyncGeneralGroup => 'Language, updates and other settings';

  @override
  String get backupSyncGroupsHelp =>
      'Disabled blocks stay on this device. Choose synchronization blocks separately on each device.';

  @override
  String get backupSyncGroupsFailed =>
      'Could not save the settings selection for synchronization. Try again.';

  @override
  String get tileLayoutMode => 'Tile layout';

  @override
  String get tileLayoutAuto => 'Automatic by tile size';

  @override
  String get tileLayoutColumns => 'Fixed column count';

  @override
  String get tileLayoutRows => 'Fixed row count';

  @override
  String get tileRowCount => 'Row count';

  @override
  String get useGlobalTileSettings => 'Use global settings';

  @override
  String get centerSelection => 'Selection position';

  @override
  String get selectionBottom => 'Bottom';

  @override
  String get selectionLower => 'Lower middle';

  @override
  String get selectionCenter => 'Center';

  @override
  String get selectionUpper => 'Upper middle';

  @override
  String get selectionTop => 'Top';

  @override
  String get settingsStyle => 'Settings style';

  @override
  String get tileFocusEnlargement => 'Focus enlargement';

  @override
  String get tileFocusShadowStrength => 'Shadow strength';

  @override
  String get tileFocusLift => 'Lift';

  @override
  String get tileFocusLiftHeight => 'Lift height';

  @override
  String get tileFocusBorderColor => 'Focus border color';

  @override
  String get tileFocusAccentColor => 'Accent color';

  @override
  String get tileFocusDynamicColor => 'Dynamic colors';

  @override
  String get tileSizeFromColumns =>
      'Tile size is determined by the column count and section width.';

  @override
  String get resetSectionToGlobal => 'Reset settings to shared values';

  @override
  String get resetSectionToGlobalHint =>
      'Restore shared section titles, icons and background, and reset padding?';

  @override
  String get resetStyleSection => 'Reset this section';

  @override
  String get resetStyleSectionHint => 'Restore defaults for this section only?';

  @override
  String get notificationStyle => 'Notification style';

  @override
  String get styleBackgroundColor => 'Background color';

  @override
  String get styleTransparency => 'Background transparency';

  @override
  String get styleTextSize => 'Text size';

  @override
  String get styleTextColor => 'Text color';

  @override
  String get noticeSize => 'Notification size';

  @override
  String get noticeStylePreview => 'Notification preview';

  @override
  String get backupSyncHomeOptions => 'Behavior and general options';

  @override
  String get backupSyncBackground => 'Background and custom banners';

  @override
  String get backupSyncTiles => 'Tile, menu and notification style';

  @override
  String get backupSyncWeatherSource => 'Source and location';

  @override
  String get backupSyncWeatherDisplay =>
      'Weather display and temperature units';

  @override
  String get backupSyncNotificationSettings =>
      'Notification display and filters';

  @override
  String get backupSyncOther => 'Other settings';

  @override
  String get tileFocusBorderStyle => 'Border style';

  @override
  String get tileFocusOutline => 'Outline';

  @override
  String get tileFocusGlow => 'Glow';

  @override
  String get tileFocusNoBorder => 'No border';

  @override
  String get tileShowFocusShadow => 'Show shadow';

  @override
  String get homeLayoutRow => 'Horizontal row';

  @override
  String get homeLayoutRows => 'Multiple rows';

  @override
  String get homeLayoutGrid => 'Grid';

  @override
  String get homeCardCount => 'Visible cards across';

  @override
  String get homeAuto => 'Auto';

  @override
  String get homeFree => 'Free scrolling';

  @override
  String get homeAnchored => 'Anchored section';

  @override
  String get homeScrollMode => 'Section scrolling';

  @override
  String get homeSectionPosition => 'Active section position';

  @override
  String get homeLabelMode => 'Application labels';

  @override
  String get homeLabelNone => 'No labels';

  @override
  String get homeLabelSelected => 'Selected application only';

  @override
  String get homeLabelAll => 'All applications';

  @override
  String get homeInherited => 'Inherited value';

  @override
  String get homeOwnReset => 'Restore common settings';

  @override
  String get homeParameters => 'Home screen behavior';

  @override
  String get homeSectionStyle => 'Section appearance';

  @override
  String get homeSectionGap => 'Space between sections';

  @override
  String get homeSectionIcons => 'Section icons';

  @override
  String get sectionTitleIcon => 'Section heading icon';

  @override
  String get sectionIconPhotos => 'Photos';

  @override
  String get sectionIconFolder => 'Folder';

  @override
  String get sectionIconReading => 'Reading';

  @override
  String get sectionIconKids => 'Kids';

  @override
  String get sectionIconSmartHome => 'Smart home';

  @override
  String get sectionIconTravel => 'Travel';

  @override
  String get sectionIconPodcasts => 'Podcasts';

  @override
  String get homeInactiveTransparency => 'Inactive section transparency';

  @override
  String get homeFadeInactiveFeeds => 'Also fade inactive feeds';

  @override
  String get homeResetSection => 'Restore inherited section appearance';

  @override
  String get homeCalculatedSize => 'Size is calculated from the card count';

  @override
  String homeGapLimited(int gap) {
    return 'Spacing is limited to $gap to keep the selected card count.';
  }

  @override
  String get homeResetLayout => 'Reset section layout';

  @override
  String homeVisibleRows(int count) {
    return 'Fully visible rows: $count';
  }

  @override
  String get homeStylePartial =>
      'Applies only to sections that inherit this value and support it in their current layout.';

  @override
  String get homeStyleUnavailable =>
      'Unavailable in the current section settings. Check the layout and local overrides.';

  @override
  String get homeStyleNeedsRows => 'Available for multiple rows or a grid.';

  @override
  String get homeStyleNeedsLabels =>
      'Enable labels to change their size and color.';

  @override
  String get homeStyleNeedsAllLabels =>
      'Position applies only to labels on all cards. The selected title stays below the section.';

  @override
  String get homeStyleNeedsScale => 'Select the enlargement focus effect.';

  @override
  String get homeStyleNeedsLift => 'Select the lift focus effect.';

  @override
  String get homeStyleNeedsBorder => 'Enable an outline or glow first.';

  @override
  String get homeStyleNeedsTitle =>
      'Enable the section title to show its icon.';

  @override
  String get homeStyleEconomy =>
      'Disabled by memory saving. The saved value is retained.';

  @override
  String get homeStyleOpaque =>
      'Increase the tile background transparency to see blur.';

  @override
  String get homeStyleOverridden =>
      'Visible sections use their own values. Choose “Use global” in a section to apply this setting.';

  @override
  String get homeStyleIconHint =>
      'Icon size affects cards with an app icon. TV banners fill the card independently.';

  @override
  String get homeStyleShadowHint =>
      'Memory saving limits the shadow of inactive cards to 4. Focus shadow is configured separately.';

  @override
  String get homeStyleTransparent =>
      'The tile background color is invisible at 100% transparency. Lower the background transparency to see the color.';

  @override
  String get homeStyleSingleColumn =>
      'A single-column grid has no horizontal gaps.';

  @override
  String get homeStyleAutoOnly =>
      'Size changes only in sections with Auto card count that inherit the global size.';

  @override
  String get sleepTimerThirtySeconds => '30 seconds (test)';

  @override
  String get sleepTimer => 'Sleep timer';

  @override
  String sleepTimerMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String sleepTimerHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String get sleepTimerHourAndHalf => '1.5 hours';

  @override
  String get sleepTimerAllowExact => 'Allow precise timers';

  @override
  String get sleepTimerExactRequired =>
      'Allow precise timers in Android settings, then select a duration again.';

  @override
  String get sleepTimerAccessRequired =>
      'Enable CuteLauncher accessibility or connect local ADB in Settings → Other → ADB.';

  @override
  String get sleepTimerFailed =>
      'Could not set or complete the sleep timer. Check accessibility and local ADB.';

  @override
  String get nightIgnoreHdmiInputs => 'Ignore HDMI inputs';

  @override
  String get nightIgnoreHdmiInputsHint =>
      'Pause the night filter while watching HDMI. Usage access is required; input detection depends on the device firmware.';

  @override
  String get inputsSettings => 'Input settings';

  @override
  String get inputsUseCecNames => 'Use device names from CEC';

  @override
  String get inputsNamesHint =>
      'Name priority: your name in CuteLauncher → CEC (if enabled) → name from Android settings → standard input name.';

  @override
  String get inputNameHint => 'Leave empty for an automatic name';

  @override
  String get inputsSaveFailed => 'Could not save input settings';

  @override
  String get inputIcon => 'Input icon';

  @override
  String get inputIconTv => 'TV';

  @override
  String get inputIconGame => 'Game console';

  @override
  String get inputIconComputer => 'Computer';

  @override
  String get inputIconReceiver => 'Receiver';

  @override
  String get inputIconDisc => 'Disc player';

  @override
  String get inputIconStream => 'Streaming device';

  @override
  String get nightInputExclusions => 'Input exclusions';

  @override
  String get nightSelectInputs => 'Select inputs to ignore';

  @override
  String get nightNoInputsSelected =>
      'No inputs selected. The filter will apply to every input.';

  @override
  String get nightPictureExclusions => 'Picture mode exclusions';

  @override
  String get nightPictureExclusionsHint =>
      'Select modes that pause dimming, the warm overlay and the linked TCL filter. The schedule is preserved. Detection has been verified on TCL; usage access is not required.';

  @override
  String get nightPictureUnavailable =>
      'The current picture mode is unavailable on this firmware. Your selection is saved; exclusions apply only when detection succeeds.';

  @override
  String get nightPictureCurrent => 'Current mode';

  @override
  String get nightPictureRefresh => 'Refresh current mode';

  @override
  String get nightPictureCode => 'Mode code';

  @override
  String get nightPictureStandard => 'Standard';

  @override
  String get nightPictureDynamic => 'Dynamic';

  @override
  String get nightPictureMovie => 'Movie';

  @override
  String get nightPictureSport => 'Sport';

  @override
  String get nightPictureIntelligent => 'Intelligent';

  @override
  String get nightPictureBright => 'Bright (Dolby Vision)';

  @override
  String get nightPictureOrdinary => 'Standard';

  @override
  String get systemApplications => 'System apps';

  @override
  String get removeFromCategory => 'Remove from category';

  @override
  String get noRemovableCategories =>
      'This app has not been manually added to any sections. Apps cannot be removed from the standard automatic sections (All Apps, TV Apps, Non-TV Apps); use Hide. Favorites can be edited manually.';

  @override
  String get remoteButtonsTitle => 'Remote button remapper';

  @override
  String get remoteButtonsStart => 'Check buttons (120 s)';

  @override
  String get remoteButtonsStop => 'Stop checking';

  @override
  String get remoteButtonsControlsHint =>
      'Start the test, then press buttons in any menu or open app. Stop it here or wait 120 seconds.';

  @override
  String get remoteButtonsHint =>
      'After the test, the report is saved at the displayed path, replacing the previous report. Copy it using ADB: adb pull <path>. Some system and manufacturer buttons may be unavailable to the service.';

  @override
  String get remoteButtonsEmpty =>
      'No events yet. If a button opens an app, return here to see the result.';

  @override
  String get remoteButtonsService => 'Service connected';

  @override
  String get remoteButtonsRefresh => 'Refresh';

  @override
  String get remoteBindings => 'Button assignments';

  @override
  String get remoteMappingsEnabled => 'Enable remapping';

  @override
  String get remoteMappingsAdd => 'Add assignment';

  @override
  String get remoteMappingKey => 'Button';

  @override
  String get remoteMappingAction => 'Action';

  @override
  String get remoteMappingChooseAction => 'Choose an action';

  @override
  String get remoteMappingNavigationGroup => 'Remote buttons (keycode)';

  @override
  String get remoteMappingPowerTimerGroup => 'Power and timer';

  @override
  String get remotePickerNavigate => 'Navigate';

  @override
  String get remotePickerSelect => 'Select';

  @override
  String get remoteMappingScreenSoundGroup => 'Screen and sound';

  @override
  String get remoteMappingAutomationGroup => 'Automation';

  @override
  String get remoteMappingLiveTv => 'Open live TV';

  @override
  String get remoteMappingTclEpg => 'TCL TV guide';

  @override
  String get remoteMappingAdbCommand => 'ADB command';

  @override
  String get remoteMappingAdbImport => 'Import command from file';

  @override
  String get remoteMappingAdbHelp =>
      'Enter an ADB shell command or choose a UTF-8 TXT or SH file. The command runs on this device when you press the assigned button.';

  @override
  String get remoteMappingAdbInvalid =>
      'Enter an ADB command up to 4,096 characters.';

  @override
  String get remoteMappingDisplaySettings => 'Display settings';

  @override
  String get remoteMappingMenu => 'Menu';

  @override
  String get remoteMappingPageUp => 'Page up';

  @override
  String get remoteMappingPageDown => 'Page down';

  @override
  String get remoteMappingCopy => 'Copy';

  @override
  String get remoteMappingPaste => 'Paste';

  @override
  String get remoteMappingChannelUp => 'Channel +';

  @override
  String get remoteMappingChannelDown => 'Channel −';

  @override
  String get remoteMappingLastChannel => 'Last channel';

  @override
  String get remoteMappingMediaPlayPause => 'Play / pause';

  @override
  String get remoteMappingMediaPlay => 'Play';

  @override
  String get remoteMappingMediaStop => 'Stop';

  @override
  String get remoteMappingMediaPrevious => 'Previous track';

  @override
  String get remoteMappingMediaRewind => 'Rewind';

  @override
  String get remoteMappingMediaFastForward => 'Fast-forward';

  @override
  String get remoteMappingMediaRecord => 'Record';

  @override
  String get remoteMappingMediaAudioTrack => 'Audio track';

  @override
  String get remoteMappingCaptions => 'Captions';

  @override
  String get remoteMappingSoundSettings => 'Sound settings';

  @override
  String get remoteMappingManageAppsSettings => 'Manage apps';

  @override
  String get remoteMappingStorageSettings => 'Storage';

  @override
  String get remoteMappingCaptioningSettings => 'Caption settings';

  @override
  String get remoteMappingBluetoothSettings => 'Bluetooth settings';

  @override
  String get remoteMappingMute => 'Toggle mute';

  @override
  String get remoteMappingNeedsAdb => 'Requires ADB';

  @override
  String get remoteMappingLearn => 'Learn a remote button';

  @override
  String get remoteMappingLearnHint =>
      'Press an extra remote button within 30 seconds. Navigation, Power, voice search and volume cannot be assigned.';

  @override
  String get remoteMappingsHint =>
      'Assignments require the accessibility service. They are paused in the editor and during diagnostics. Home, Back, arrows and OK keep their normal navigation.';

  @override
  String get remoteMappingsReset => 'Reset assignments';

  @override
  String get remoteMappingsResetConfirm =>
      'Delete all assignments and turn remapping off?';

  @override
  String get remoteMappingInvalid =>
      'Could not save. Check the button and target. Webhooks require HTTPS or HTTP on a local network.';

  @override
  String get remoteMappingBack => 'Back';

  @override
  String get remoteMappingProfile => 'Profile';

  @override
  String get remoteMappingChannels => 'Channels';

  @override
  String get remoteMappingQuickSettings => 'TCL quick settings';

  @override
  String get remoteMappingTrigger => 'Press type';

  @override
  String get remoteMappingPress => 'Short press';

  @override
  String get remoteMappingHold => 'Hold';

  @override
  String get remoteMappingHoldHint =>
      'Hold for 650 ms: fires once, without the short action. If only hold is assigned, a short tap does nothing.';

  @override
  String get remotePanelDescription =>
      'The quick settings panel keeps your widgets within reach over other apps. To open it with your remote, assign the Quick settings panel action to a button of your choice.';

  @override
  String get remotePanel => 'Quick settings panel';

  @override
  String get remotePanelSettingsBackground => 'Use settings background color';

  @override
  String get remotePanelPreview => 'Open panel';

  @override
  String get settingsHelp => 'More information';

  @override
  String get settingsHelpScroll => '▲ / ▼ — scroll text';

  @override
  String get panelClockStyle => 'Clock appearance';

  @override
  String get clockPreset => 'Font style';

  @override
  String get clockCustom => 'Custom';

  @override
  String get clockWeight => 'Font weight';

  @override
  String get clockGlow => 'Text glow';

  @override
  String get clockAnimate => 'Animate digits';

  @override
  String get clockBackground => 'Clock background';

  @override
  String get clockRadius => 'Background corner radius';

  @override
  String get dateCalendarEnabled => 'Open calendar when pressing the date';

  @override
  String get calendarTitle => 'Calendar';

  @override
  String get dateSettings => 'Date settings';

  @override
  String get clockSharedBackground =>
      'Use the same background as other objects';

  @override
  String get clockDefaultBackground => 'Default background';

  @override
  String get remotePanelInheritAppearance => 'Use top panel appearance';

  @override
  String get remotePanelDisabledInLauncher =>
      'The quick settings panel is disabled while CuteLauncher is on screen.';

  @override
  String get remoteAccessSettings => 'Access settings';

  @override
  String get remoteButtonsTest => 'Button test';

  @override
  String remoteMappingDeleteConfirm(String name) {
    return 'Delete the assignment “$name”?';
  }

  @override
  String get remoteMappingConflict =>
      'This button and press type are already assigned. Choose another button or press type.';

  @override
  String get cleanerTitle => 'App disabling manager';

  @override
  String get cleanerRefresh => 'Refresh applications';

  @override
  String get cleanerSnapshot => 'Save original state';

  @override
  String get cleanerRestore => 'Restore baseline state';

  @override
  String get cleanerSnapshotSaved => 'Original state saved';

  @override
  String get cleanerExportSnapshot => 'Export original state';

  @override
  String get cleanerSafe => 'Disable verified applications';

  @override
  String get cleanerNoSafe =>
      'No matching system application list exists for this model and firmware.';

  @override
  String get cleanerLocal => 'Disable using a local list';

  @override
  String get cleanerProject => 'Project catalog lists';

  @override
  String get cleanerRemoteProject => 'Refresh catalog from GitHub';

  @override
  String get cleanerExternal => 'CleanYourTV examples';

  @override
  String get cleanerDisabledExport => 'Export disabled-app report to file';

  @override
  String get cleanerInventoryExport => 'Export application report';

  @override
  String get cleanerApps => 'All applications';

  @override
  String get cleanerEnable => 'Enable application';

  @override
  String get cleanerDisable => 'Disable application';

  @override
  String get cleanerProtected => 'Protected from disabling';

  @override
  String get cleanerUnknown =>
      'Purpose and dependencies are unconfirmed. Disabling risk is unknown.';

  @override
  String get cleanerConfirm => 'Apply change?';

  @override
  String get cleanerConfirmText =>
      'The listed apps and related features will be affected. Original states are saved before changes. Recovery requires this launcher and ADB to remain available.';

  @override
  String get cleanerObserved =>
      'Observed list: disabling safety has not been verified.';

  @override
  String get cleanerMismatch =>
      'The list belongs to a different firmware and will not be applied.';

  @override
  String get cleanerMissing => 'No available packages to change.';

  @override
  String get cleanerFailure =>
      'Action did not complete. Check ADB connectivity and the list format.';

  @override
  String get cleanerPartial =>
      'Changes completed partially. Recovery journal is saved; refresh the list and restore if needed.';

  @override
  String get cleanerDone => 'Done';

  @override
  String get cleanerSaved => 'File saved or handed to the file manager';

  @override
  String get cleanerGitUnavailable =>
      'Catalog unavailable. For private Git, use the bundled catalog or a file; no access tokens are stored in the APK.';

  @override
  String get cleanerSystem => 'System application';

  @override
  String get cleanerUser => 'User application';

  @override
  String get cleanerRisk => 'Disabling risk';

  @override
  String get cleanerHelp =>
      'The manager uses local ADB to change app availability without removing APKs or app data. The baseline and manual states are in Backup and recovery. Observed lists and external examples do not prove that disabling is safe. Reports are saved to files and submitted to the project Git manually; nothing is uploaded automatically.';

  @override
  String get cleanerSkipped =>
      'Skipped: protected, missing or already in the requested state';

  @override
  String get cleanerUnidentified => 'Application not identified.';

  @override
  String get cleanerPending => 'Changed by manager';

  @override
  String get cleanerNoSnapshot => 'Original state not saved yet';

  @override
  String get interfaceStyle => 'Interface style';

  @override
  String get interfaceStandard => 'Standard';

  @override
  String get interfaceCalm => 'Calm';

  @override
  String get interfaceGlass => 'Glass';

  @override
  String get interfaceSoft => 'Soft';

  @override
  String get interfaceOutline => 'Outline';

  @override
  String get interfaceFont => 'Interface font';

  @override
  String get interfaceSystemFont => 'System';

  @override
  String get combinedInformation => 'Combine time, date and weather';

  @override
  String get adaptiveLandscape => 'Adaptive landscape';

  @override
  String get landscapeDemoSpring => 'Spring';

  @override
  String get landscapeDemoSummer => 'Summer';

  @override
  String get landscapeDemoAutumn => 'Autumn';

  @override
  String get landscapeDemoWinter => 'Winter';

  @override
  String get landscapeDemoClear => 'Clear';

  @override
  String get landscapeDemoCloudy => 'Cloudy';

  @override
  String get landscapeDemoFog => 'Fog';

  @override
  String get landscapeDemoDrizzle => 'Drizzle';

  @override
  String get landscapeDemoDownpour => 'Downpour';

  @override
  String get landscapeDemoSleet => 'Rain and snow';

  @override
  String get landscapeDemoLightSnow => 'Light snowfall';

  @override
  String get landscapeDemoBlizzard => 'Blizzard';

  @override
  String get landscapeDemoScattered => 'Scattered clouds';

  @override
  String get landscapeDemoOvercast => 'Overcast';

  @override
  String get landscapeDemoThunderstorm => 'Thunderstorm with lightning';

  @override
  String get landscapeDemoRainbow => 'Rainbow after rain';

  @override
  String get landscapeDemoStart => 'Demonstrate changes';

  @override
  String get landscapeDemoStop => 'Stop';

  @override
  String get landscapeVariant => 'Landscape style';

  @override
  String get landscapeIllustrated => 'Illustrated';

  @override
  String get landscapeRealistic => 'Realistic';

  @override
  String get landscapeTimeOfDay => 'Time of day';

  @override
  String get landscapeSeasons => 'Seasons';

  @override
  String get landscapeHemisphere => 'Hemisphere';

  @override
  String get landscapeAuto => 'Automatic';

  @override
  String get landscapeNorth => 'Northern';

  @override
  String get landscapeSouth => 'Southern';

  @override
  String get landscapeClouds => 'Clouds';

  @override
  String get landscapePrecipitation => 'Rain and snow';

  @override
  String get landscapeFog => 'Fog';

  @override
  String get landscapeMotion => 'Animate weather';

  @override
  String get wallpaperPrecipitationHelp =>
      'Show rain and snow based on the current weather. The animation pauses during videos. Lightning appears during thunderstorms and shooting stars on clear nights.';

  @override
  String get landscapeSunrise => 'Sunrise';

  @override
  String get landscapeSunset => 'Sunset';

  @override
  String get landscapeScheduleCurrent => 'Current schedule';

  @override
  String get landscapeHelp =>
      'Auto calculates sunrise and sunset on the device using the saved location. When sun times are unavailable, it uses the custom schedule. Seasons follow the local month and hemisphere; automatic hemisphere uses weather coordinates, then Night mode coordinates, then the Northern Hemisphere. With time of day off, the scene stays in daylight; with seasons off, it stays in summer. Weather uses current data from the selected weather source, without extra requests. Missing or stale weather shows clear skies. Clouds, precipitation and fog can be disabled independently. Motion is off by default, stops when Home is hidden, and is disabled in memory saving mode or when reduced motion is requested.';

  @override
  String get inputConnected => 'Connected';

  @override
  String get inputStandby => 'Connected · standby';

  @override
  String get inputDisconnected => 'Disconnected';

  @override
  String get inputStateUnknown => 'Connection status unavailable';

  @override
  String get weatherMetNorwayCredit =>
      'Data: MET Norway, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Forecast adapted from https://api.met.no/. No API key; days use the device time zone, min/max cover available periods. Precipitation probability is unavailable.';

  @override
  String get informationGroup => 'Clock, date and weather';

  @override
  String get informationSettings => 'Block settings';

  @override
  String get informationAppearance => 'Block appearance';

  @override
  String get informationSize => 'Block size';

  @override
  String get informationPosition => 'Clock and text position';

  @override
  String get informationClockLeft => 'Clock left, text right';

  @override
  String get informationClockRight => 'Text left, clock right';

  @override
  String get informationSpacing => 'Space between clock and text';

  @override
  String get informationBackground => 'Block background';

  @override
  String get homeResetTilesHint =>
      'Restore common values for all tiles and labels on this screen?';

  @override
  String get homeResetLayoutHint =>
      'Reset this section’s layout, restore its common appearance and reset padding? Apps and their order will be kept.';

  @override
  String get networkSummary => 'Network';

  @override
  String get networkConnected => 'Internet available';

  @override
  String get networkOffline => 'No internet access';

  @override
  String get networkDisconnected => 'Disconnected';

  @override
  String get networkConnection => 'Connection';

  @override
  String get networkSignal => 'Signal';

  @override
  String get networkLinkSpeed => 'Wi-Fi link speed';

  @override
  String get networkTrafficRate => 'Device traffic · receive / send';

  @override
  String get networkSystemSettings => 'System network settings';

  @override
  String get networkUnavailable => 'Unavailable';

  @override
  String get networkMobile => 'Mobile network';

  @override
  String get networkFrequency => 'Frequency';

  @override
  String get networkWifiChannel => 'Channel';

  @override
  String get networkMbps => 'Mbps';

  @override
  String get networkKbps => 'KB/s';

  @override
  String get networkReadFailed => 'Could not read network status';

  @override
  String get clockItalic => 'Italic';

  @override
  String get settingsWrapNavigation => 'Wrap settings navigation';

  @override
  String get panelWrapNavigation => 'Wrap panel navigation';

  @override
  String get panelWrapNavigationHelp =>
      'Left and right wrap between the outermost panel buttons. Hold an arrow to keep moving across both sides.';

  @override
  String get networkReceive => 'Receive';

  @override
  String get networkSend => 'Send';

  @override
  String get landscapeCelestialBodies => 'Sun and moon';

  @override
  String get landscapeStarRotation => 'Star rotation';

  @override
  String get tvPowerTitle => 'Power management';

  @override
  String remotePowerWithConfirmation(String action) {
    return '$action (with confirmation)';
  }

  @override
  String remotePowerWithoutConfirmation(String action) {
    return '$action (without confirmation)';
  }

  @override
  String get tvPowerOff => 'Turn off device';

  @override
  String get tvPowerReboot => 'Restart device';

  @override
  String get tvPowerOffConfirm => 'Put the device in standby?';

  @override
  String get tvPowerRebootConfirm =>
      'Restart the device? Open apps will close.';

  @override
  String get tvPowerSent => 'Command sent';

  @override
  String get tvPowerFailed =>
      'Could not send the command. Check ADB or accessibility access.';

  @override
  String get tvPowerHelp =>
      'Sleep puts the device in standby through the CuteLauncher accessibility service or local ADB. Shutdown and restart require local ADB. On a TV box, the command controls the box; TV behavior depends on HDMI-CEC and firmware.';

  @override
  String get cleanerLists => 'Disable lists';

  @override
  String get cleanerRecovery => 'App state backups';

  @override
  String get cleanerExports => 'Reports';

  @override
  String get cleanerUpdating => 'Updating application list…';

  @override
  String get cleanerRefreshRequired => 'Refresh the application list first.';

  @override
  String get cleanerPreinstalled => 'Preinstalled application';

  @override
  String get cleanerNotSystem => 'This is not a system application.';

  @override
  String get cleanerMinimalRisk => 'Minimal';

  @override
  String get cleanerCacheFailure =>
      'Could not save the list for the next visit.';

  @override
  String get cleanerUserApps => 'User applications';

  @override
  String get cleanerPreinstalledApps => 'Preinstalled applications';

  @override
  String get cleanerSystemApps => 'System applications';

  @override
  String get cleanerBaseline => 'Baseline original state';

  @override
  String get cleanerManualStates => 'Manage manual states';

  @override
  String get cleanerManualSave => 'Save current state';

  @override
  String get cleanerDateName => 'Use date and time';

  @override
  String get cleanerCustomName => 'Enter a name';

  @override
  String get cleanerStateExport => 'Export saved state to file';

  @override
  String get cleanerStateRestoreHelp =>
      'Saved enabled and disabled application states for this firmware will be restored. Apps installed after the copy was created remain unchanged. Missing apps and attempts to disable protected components are skipped. App data is not restored.';

  @override
  String get cleanerCopiesHelp =>
      'The baseline is created once on the first successful list refresh. The launcher cannot delete or overwrite it. It is tied to the firmware. Manual states capture current app modes with a name and date and can be restored, deleted or exported. Copies contain neither APKs nor app data. Recovery requires local ADB. When crash-loop protection activates, the launcher attempts to restore the baseline automatically. Clearing launcher data or uninstalling it also removes these copies; root access cannot be prevented.';

  @override
  String get cleanerSearch => 'Search by name';

  @override
  String get cleanerCatalogUpdateRequired =>
      'Refresh the catalog from GitHub first.';

  @override
  String get cleanerNoSearchResults => 'No matching entries.';

  @override
  String get cleanerAlreadyDisabled =>
      'All applications from this list present on this device are already disabled.';

  @override
  String get cleanerAlreadyEnabled =>
      'All applications from this list present on this device are already enabled.';

  @override
  String get cleanerNoInstalled =>
      'No matching applications from this list are installed on this device.';

  @override
  String get cleanerListProtected =>
      'The remaining applications are protected from disabling.';

  @override
  String get cleanerSnapshotFailed =>
      'Could not save the snapshot. No applications were disabled.';

  @override
  String get cleanerDisableAllPreinstalled => 'Disable all preinstalled apps';

  @override
  String get cleanerEnableAllPreinstalled => 'Enable all preinstalled apps';

  @override
  String get cleanerPreinstalledList => 'Preinstalled application list';

  @override
  String cleanerBeforeList(String listName) {
    return 'Before applying list: $listName';
  }

  @override
  String get sleepTimerSettings => 'Sleep timer settings';

  @override
  String get sleepTimerPresets => 'Timer intervals';

  @override
  String get sleepTimerDisplay => 'Display while active';

  @override
  String get sleepTimerRemaining => 'Time remaining';

  @override
  String get sleepTimerEndTime => 'Shutdown time';

  @override
  String get sleepTimerBoth => 'Remaining and shutdown time';

  @override
  String get sleepTimerShowSeconds => 'Show seconds';

  @override
  String get sleepTimerShowOverApps => 'Show timer over apps';

  @override
  String get sleepTimerOverlayHelp =>
      'Enable the CuteLauncher accessibility service to display it over apps.';

  @override
  String get sleepTimerCloseAfterSelection =>
      'Close widget after selecting a timer';

  @override
  String get sleepTimerAdd => 'Add timer';

  @override
  String get sleepTimerEdit => 'Edit timer';

  @override
  String get sleepTimerHoursLabel => 'Hours';

  @override
  String get sleepTimerMinutesLabel => 'Minutes';

  @override
  String get sleepTimerSecondsLabel => 'Seconds';

  @override
  String get sleepTimerInvalidDuration =>
      'Enter a positive duration: hours 0–999999, minutes and seconds 0–59.';

  @override
  String get sleepTimerDeleteConfirmation =>
      'Delete this timer? The running countdown will continue.';

  @override
  String get sleepTimerResetConfirmation =>
      'Restore the default timers and their order? Custom timers will be removed. The running countdown will continue.';

  @override
  String get sleepTimerReorderHint =>
      '◄ / ► or hold OK to move. ▲ / ▼ changes order and moves timers between visible and hidden lists. OK finishes moving.';

  @override
  String get sleepTimerSaveFailed => 'Could not save timer settings.';

  @override
  String get sleepTimerVisible => 'Visible';

  @override
  String get sleepTimerHidden => 'Hidden';

  @override
  String get sleepTimerReset => 'Reset timers';

  @override
  String get cleanerListSnapshotHelp =>
      'Disabling a list automatically saves a snapshot of only the selected apps. Restoring it leaves other apps unchanged. The limit is 100 manual and automatic snapshots. If saving fails, disabling does not start.';

  @override
  String get trafficSettings => 'Traffic settings';

  @override
  String get trafficTitle => 'Traffic';

  @override
  String get trafficReceived => 'Received';

  @override
  String get trafficSent => 'Sent';

  @override
  String get trafficTotal => 'Total';

  @override
  String get stopApp => 'Stop';

  @override
  String get restartApp => 'Restart';

  @override
  String get appRestartLaunchFailed =>
      'The app was stopped, but couldn\'t be opened.';

  @override
  String get backgroundImageFormats =>
      'Images: JPEG, PNG, WebP, GIF, BMP — up to 8 MiB, 48 megapixels and 16,384 pixels per side.';

  @override
  String get backgroundMediaFormats =>
      'Images: JPEG, PNG, WebP, GIF, BMP — up to 8 MiB, 48 megapixels and 16,384 pixels per side.\nVideo: MP4/M4V, WebM, MKV — up to 256 MiB and 3840×2160. Codec support depends on the device; MP4 with H.264 is preferred. Video loops silently and pauses outside Home. Videos are excluded from backups.';

  @override
  String get backgroundFormatError =>
      'Unsupported format or damaged file. Choose a valid file in one of the listed formats.';

  @override
  String backgroundFileTooLarge(String maxMiB) {
    return 'The file is too large. Maximum size: $maxMiB MiB. Choose a smaller file.';
  }

  @override
  String get backgroundImageResolutionError =>
      'The image is too large: up to 48 megapixels and 16,384 pixels per side.';

  @override
  String get backgroundVideoResolutionError =>
      'Video resolution is too high. Choose up to 3840×2160 (or 2160×3840).';

  @override
  String get backgroundVideoCodecError =>
      'The device could not play this video: the codec is unsupported or the file is damaged. Try MP4 with H.264.';

  @override
  String get backgroundFileApplied => 'File selected. Background updated.';

  @override
  String get noticePosition => 'Notification position';

  @override
  String get noticeBottomRight => 'Bottom right';

  @override
  String get noticeBottomLeft => 'Bottom left';

  @override
  String get noticeTopRight => 'Top right';

  @override
  String get noticeTopLeft => 'Top left';

  @override
  String get overlayAppearance => 'Appearance over apps';

  @override
  String get overlayAppearanceTopPanel => 'Same as the top panel';

  @override
  String get overlayAppearanceDark => 'Dark';

  @override
  String get overlayWhereToShow => 'Where to show';

  @override
  String get overlayAtPanelWidget =>
      'At the widget’s position in the top panel';

  @override
  String get notificationOpenFailed =>
      'Could not open the notification action. It may no longer be available.';

  @override
  String get adbWifiOverride => 'Disable anyway…';

  @override
  String get adbWifiRiskTitle => 'Disable despite the risk?';

  @override
  String get adbWifiRiskEffect =>
      'The built-in launcher and Google setup wizard will be disabled.';

  @override
  String get adbWifiRiskLoss =>
      'Android may delete saved Wi-Fi networks. Wi-Fi connectivity and wireless ADB may become unavailable.';

  @override
  String get adbWifiRiskRecovery =>
      'Re-enabling the setup wizard will not automatically restore deleted networks. You will need to reconnect to Wi-Fi and enter the password.';

  @override
  String get adbWifiRiskConsent =>
      'Continue only if you know the Wi-Fi password.';

  @override
  String get adbWifiDisable => 'Disable';

  @override
  String get recentAppsTitle => 'Open apps';

  @override
  String get recentAppsPanelType => 'Panel';

  @override
  String get recentAppsAutomatic => 'Automatic';

  @override
  String get recentAppsCustom => 'CuteLauncher panel';

  @override
  String get recentAppsSystem => 'Built-in panel';

  @override
  String get recentAppsOpen => 'Open panel';

  @override
  String get recentAppsRefresh => 'Refresh';

  @override
  String get recentAppsCloseAll => 'Close all';

  @override
  String get recentAppsEmpty => 'No TV apps with open tasks';

  @override
  String get recentAppsUnavailable => 'Open apps unavailable.';

  @override
  String get recentAppsAdbRequired => 'Connect local ADB to view open apps.';

  @override
  String get recentAppsAccessibilityRequired =>
      'Enable the CuteLauncher service in Accessibility settings.';

  @override
  String get recentAppsHelp =>
      'Only TV apps with open tasks are shown. Close all stops user apps in this list. CuteLauncher stays open. Assign a button in the remapper. The CuteLauncher panel needs ADB and accessibility access.';

  @override
  String get recentAppsHomeHint =>
      'Home supports hold only. A short press returns to CuteLauncher. The assignment also works outside the launcher.';

  @override
  String get sectionRulesHelp =>
      'Standard sections can be renamed, moved or hidden, but not deleted; at least one must stay visible. All Apps, TV Apps and Non-TV Apps are filled automatically by launch type, not app name; Hide removes an app from all three. Favorites and custom sections are filled manually. Sort apps manually, by name, frequency or last launch; adjust appearance per section. Continue Watching shows app recommendations and can be hidden or moved.';

  @override
  String get remoteMappingNamePlaceholder => 'Button name';

  @override
  String get remoteMappingAssign => 'Assign button';

  @override
  String get remoteMappingCapture => 'Capture';

  @override
  String remoteMappingCaptured(String key) {
    return 'Captured button: $key';
  }

  @override
  String get remoteMappingCaptureHint =>
      'Select Capture, then press the remote button. You can capture again. Select OK to accept.';

  @override
  String get remoteMappingCaptureTimeout =>
      'No button captured. Select Capture and try again.';

  @override
  String get remoteMappingCaptureFailed =>
      'Could not capture the button. Check accessibility service access and try again.';

  @override
  String get remoteMappingServiceRequired =>
      'Connect the accessibility service in the remapper access settings to capture a button.';

  @override
  String get remoteMappingKeyRequired =>
      'No button assigned. Select Assign button and capture a remote button.';

  @override
  String get remoteMappingHomeHoldRequired =>
      'Select Hold for the Home button.';

  @override
  String get remoteMappingAppRequired => 'Select an app to launch.';

  @override
  String get remoteMappingUrlRequired =>
      'Enter a Webhook URL or import it from a file.';

  @override
  String get remoteMappingUrlInvalid =>
      'Invalid Webhook URL. Use HTTPS or local HTTP with a request path, without spaces, credentials or a # fragment.';

  @override
  String get remoteMappingSaveFailed =>
      'Could not save the assignment on this device. Try saving again; your editor values are retained.';

  @override
  String get remoteMappingDeleteFailed =>
      'Could not delete the assignment on this device. Try again.';

  @override
  String get remoteMappingRecents => 'Open apps panel';

  @override
  String get remoteMappingImport => 'Import URL from file';

  @override
  String get remoteMappingImportHint =>
      'Choose a UTF-8 text file containing only the Webhook URL, without commands or explanations. Line breaks are removed.';

  @override
  String get remoteMappingImportInvalid =>
      'The file must contain only a valid Webhook URL: HTTPS or local HTTP, without commands or explanations.';

  @override
  String get remoteMappingImportFailed =>
      'Could not read the file. Choose an accessible UTF-8 text file up to 64 KB.';

  @override
  String get vpnTitle => 'VPN';

  @override
  String get vpnSettings => 'VPN settings';

  @override
  String get vpnApp => 'VPN app';

  @override
  String get vpnAutomatic => 'Automatic';

  @override
  String get vpnNone => 'Not selected';

  @override
  String get vpnProfile => 'VPN profile';

  @override
  String get vpnOnlyActive => 'Show only when connected';

  @override
  String get vpnShowName => 'Show app name';

  @override
  String get vpnColor => 'Highlight connection with color';

  @override
  String get vpnNotify => 'Notify about command results';

  @override
  String get vpnConnected => 'VPN connected';

  @override
  String get vpnDisconnected => 'VPN disconnected';

  @override
  String get vpnUnknown => 'VPN status unavailable';

  @override
  String get vpnConnect => 'Connect';

  @override
  String get vpnDisconnect => 'Disconnect';

  @override
  String get vpnOpenApp => 'Open VPN app';

  @override
  String get vpnAndroidSettings => 'Android VPN settings';

  @override
  String get vpnAllowControl => 'Allow VPN control';

  @override
  String get vpnFailed => 'VPN action failed';

  @override
  String get vpnUnsupported =>
      'This client does not support direct control. You can open the app.';

  @override
  String get vpnOther =>
      'Another or unidentified VPN is connected. Control is unavailable.';

  @override
  String get vpnStartup => 'VPN on device startup';

  @override
  String get vpnPending => 'Waiting for VPN connection';

  @override
  String get vpnHelp =>
      'Automatic selection detects the active VPN and remembers it for reconnection. App and profile detection requires connected local ADB. Direct control supports AmneziaWG and WireGuard with control permission and remote control enabled in the client. Happ and MantaRay use the profile selected in the client.';

  @override
  String get vpnProfileHelp =>
      'Enter the exact profile name from the VPN app: up to 15 Latin letters, digits and _ = + . - characters. Manual connections supply the name automatically when available.';

  @override
  String get vpnStartupHelp =>
      'VPN starts in addition to normal startup actions. Configure the client profile and permissions first. Network waiting is bounded; an active VPN is not replaced. Wake is observed only while the launcher process is running.';

  @override
  String get vpnStartupMethod => 'VPN startup method';

  @override
  String get vpnStartupClient => 'Through the VPN app';

  @override
  String get vpnStartupAlwaysOn => 'Android always-on VPN';

  @override
  String get vpnAlwaysOnManaged =>
      'Android always-on mode manages this VPN. Disable that mode in startup or Android settings.';

  @override
  String get vpnRestartRequired =>
      'Restart the device to apply the system mode.';

  @override
  String get vpnAlwaysOnHelp =>
      'Assigns a configured client as always-on VPN through local TCP ADB. Android applies the selection after restarting the device. Blocking connections without VPN is neither enabled nor changed. Leaving this mode restores the previous system selection.';

  @override
  String get vpnClientConfirmation =>
      'Confirm the command in the MantaRay window.';

  @override
  String get informationTapAction => 'On block press';

  @override
  String get informationShowBoth => 'Weather and calendar';

  @override
  String get weatherTextFormat => 'Weather text format';

  @override
  String get weatherTextTemperature => 'Temperature';

  @override
  String get weatherTextApparent => 'Feels like';

  @override
  String get weatherTextConditions => 'Conditions';

  @override
  String get weatherTextHumidity => 'Humidity';

  @override
  String get weatherTextLow => 'Today’s low';

  @override
  String get weatherTextHigh => 'Today’s high';

  @override
  String get weatherTextLiteral => 'Custom text';

  @override
  String get weatherTextNewline => 'Line break';

  @override
  String get weatherTextBefore => 'Before the block';

  @override
  String get weatherTextAfter => 'After the block';

  @override
  String get weatherTextYourFormat => 'Your format';

  @override
  String get weatherTextAdd => 'Add a block';

  @override
  String get weatherTextMoveEarlier => 'Move earlier';

  @override
  String get weatherTextMoveLater => 'Move later';

  @override
  String get weatherTextHelp =>
      'Enter text and tokens in curly braces, or insert them at the cursor with the buttons. Tokens are case-insensitive. Parentheses around a single value disappear when its data is unavailable. Double literal curly braces. One line break is allowed. You can type letters, numbers, spaces and any printable symbols, for example: () [] / : ; + − ° % ·.';

  @override
  String get weatherTextSaveError => 'Could not save the weather text format.';

  @override
  String get weatherTextSampleCity => 'London';

  @override
  String weatherTextMetersPerSecond(String speed) {
    return '$speed m/s';
  }

  @override
  String weatherFeelsLike(String temperature) {
    return 'Feels like $temperature';
  }

  @override
  String get weatherForecastTitle => 'Weather forecast';

  @override
  String get weatherForecastPeriod => 'Forecast period';

  @override
  String weatherForecastDays(int days) {
    return '$days days';
  }

  @override
  String get weatherForecastView => 'Forecast view';

  @override
  String get weatherForecastCards => 'Compact cards';

  @override
  String get weatherForecastList => 'Detailed list';

  @override
  String weatherForecastAvailable(int available, int requested) {
    return 'Available days: $available of $requested';
  }

  @override
  String get weatherForecastTvTime => 'Forecast dates use device time';

  @override
  String get weatherClear => 'Clear';

  @override
  String get weatherCloudy => 'Cloudy';

  @override
  String get weatherFog => 'Fog';

  @override
  String get weatherWind => 'Wind';

  @override
  String get weatherPrecipitation => 'Precipitation';

  @override
  String get showVolume => 'Show volume';

  @override
  String get remoteBatteryTitle => 'Remote battery';

  @override
  String remoteBatteryCurrent(int value) {
    return 'Current charge: $value%';
  }

  @override
  String get remoteBatteryToday => 'Tracking this level since today';

  @override
  String remoteBatteryHeld(String duration) {
    return 'This level has held for $duration';
  }

  @override
  String remoteBatteryDropToday(int value) {
    return 'Down $value% today';
  }

  @override
  String remoteBatteryDrop(int value, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '$days day',
    );
    return 'Down $value% over the last $_temp0';
  }

  @override
  String remoteBatteryWeekly(String rate) {
    return 'Average drain: $rate% per week';
  }

  @override
  String remoteBatteryEstimate(String duration) {
    return 'About $duration until empty';
  }

  @override
  String remoteBatteryLast(int value, String date) {
    return 'Last reading: $value% · $date';
  }

  @override
  String get remoteBatteryHistory => 'Charge history';

  @override
  String remoteBatteryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days',
      one: '$n day',
    );
    return '$_temp0';
  }

  @override
  String remoteBatteryWeeks(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n weeks',
      one: '$n week',
    );
    return '$_temp0';
  }

  @override
  String remoteBatteryMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n months',
      one: '$n month',
    );
    return '$_temp0';
  }

  @override
  String get remoteBatteryBluetoothPermission => 'Bluetooth access';

  @override
  String get remoteBatteryDevice => 'Device to display';

  @override
  String get remoteBatteryBluetoothAddress => 'Bluetooth address';

  @override
  String get remoteBatterySelectionFailed => 'Could not select the device';

  @override
  String get remoteBatteryShowPercent => 'Show battery percentage';

  @override
  String get remoteBatteryColorLowCharge => 'Color widget when battery is low';

  @override
  String get remoteBatteryLowThreshold => 'Low battery threshold';

  @override
  String get audioStatusTitle => 'Volume and audio output';

  @override
  String get audioOutputTv => 'Speakers';

  @override
  String get audioOutputHeadphones => 'Headphones';

  @override
  String get audioOutputMultiple => 'Multiple';

  @override
  String get audioMuted => 'Muted';

  @override
  String get backgroundStartupTitle => 'Background apps';

  @override
  String get backgroundStartupFailed => 'Could not load or save settings';

  @override
  String get backgroundStartupRetry => 'Retry';

  @override
  String get backgroundStartupEmpty => 'No user apps';

  @override
  String get backgroundStartupUnavailable => 'Background launch unavailable';

  @override
  String get backgroundStartupRequested => 'Launch requested';

  @override
  String get backgroundStartupHelp =>
      'Select apps to launch once in the background after device boot. CuteLauncher must open within one minute of boot: set it as Home or enable launcher startup on boot. Apps start one by one behind Home; selecting a checkbox does not start them immediately. Remote input or leaving the launcher cancels remaining launches. Waking from sleep does not launch them again. Some apps do not support this mode and cannot be selected. Launching does not enable features inside an app or guarantee continuous operation: grant permissions and configure background operation in the app itself. Android and the device firmware may stop it. Selections stay on this device only.';

  @override
  String get backgroundStartupToggle => 'Background autostart';

  @override
  String get systemWidgetSettings => 'System widget settings';

  @override
  String get systemShowCpu => 'Show CPU in panel';

  @override
  String get systemShowRam => 'Show RAM in panel';

  @override
  String get systemStorage => 'Storage: free / total';

  @override
  String get systemUptime => 'Uptime (hours:minutes)';

  @override
  String get systemShowTemperature => 'Show CPU temperature in panel';

  @override
  String get systemTemperature => 'CPU temperature';

  @override
  String get systemAvailable => 'Available RAM';

  @override
  String get systemHistory => 'Last hour · average and peaks';

  @override
  String get systemNow => 'Now';

  @override
  String get systemHourAgo => '−60 min';

  @override
  String get systemUpdateInterval => 'Update interval';

  @override
  String get systemWidgetHelp =>
      'Readings update at the selected interval of 1–10 seconds (5 by default) while the panel is visible. Graphs show minute averages and peaks. Other apps, sleep and read failures leave gaps. History stays in memory and resets when the launcher process restarts. CPU and temperature depend on the firmware. Turn off all panel readings to show only the icon.';

  @override
  String get slideshowBrowseFolders => 'Browse folders';

  @override
  String get slideshowEnterFolderPath => 'Enter folder path';

  @override
  String get slideshowSystemPicker => 'Choose in external file browser';

  @override
  String get slideshowFolderPath => 'Folder path';

  @override
  String get slideshowUseFolder => 'Use this folder';

  @override
  String get slideshowParentFolder => 'Parent folder';

  @override
  String get slideshowStoragePermission =>
      'Allow file access in Android settings to use the built-in file browser.';

  @override
  String get slideshowPickerUnavailable =>
      'This device has no folder picker. Use the built-in browser or enter a path manually.';

  @override
  String get slideshowFolderUnavailable =>
      'Folder unavailable. Check the path, storage connection and file access permission.';

  @override
  String get slideshowStorageHelp =>
      'The built-in browser reads folders on the device and connected storage. On Android 11 or newer, allow all files access; on Android 9–10, allow storage access. You can enter a path manually, such as /storage/emulated/0/Pictures. Files are not modified.';

  @override
  String get fileBrowserTitle => 'Choose a file';

  @override
  String get filePickerChoose => 'Choose a file browser';

  @override
  String get filePickerSystem => 'External file browser';

  @override
  String get filePickerBuiltIn => 'Built-in file browser';

  @override
  String get fileBrowserEmpty => 'No items to display';

  @override
  String get fileBrowserUnavailable =>
      'Unable to open this location. Check access and try again.';

  @override
  String get networkAndVpnGroup => 'Network and VPN';

  @override
  String get soundAndInputsGroup => 'Sound and inputs';

  @override
  String get timerAndNightModeGroup => 'Timer and night mode';

  @override
  String get systemSettingsGroup => 'System settings';

  @override
  String get appChannelsTitle => 'App feeds';

  @override
  String get appChannelsHelp =>
      'Choose up to 16 feeds. Availability depends on channels published by apps and the device firmware. Empty feeds are hidden. Selection stays on this device.';

  @override
  String get appChannelsUnavailable =>
      'Unable to read feeds. Check TV listings access.';

  @override
  String get appChannelsEmpty => 'No app feeds available.';

  @override
  String get appChannelsLaunchFailed => 'Unable to open this content.';

  @override
  String get appChannelsSaveFailed =>
      'Unable to save selection. Select up to 16 feeds.';

  @override
  String get sectionDeleteConfirm =>
      'Delete this section? Installed applications will remain.';

  @override
  String get sectionDeleteFailed => 'Could not delete the section. Try again.';

  @override
  String get appChannelsAccess => 'App feeds access';

  @override
  String get appChannelsMissing => 'Unavailable feed';

  @override
  String get wallpaperRefresh => 'Refresh wallpaper';

  @override
  String get quickActionsTitle => 'Quick actions';

  @override
  String get quickActionsSettings => 'Quick action settings';

  @override
  String get quickActionsEmpty => 'Choose commands in the menu settings.';

  @override
  String get quickActionsWallpaperUnavailable =>
      'This background does not support manual changes.';

  @override
  String get quickActionsWallpaperFailed => 'Could not refresh the wallpaper.';

  @override
  String get quickActionsSleep => 'Sleep';

  @override
  String get quickActionsShutdownConfirm => 'Shut down the device completely?';

  @override
  String get quickActionsScreensaverUnavailable =>
      'The screensaver cannot be started.';

  @override
  String get quickActionsPowerHelp =>
      'Sleep requires CuteLauncher’s accessibility service or local ADB. Shutdown and restart require local ADB.';

  @override
  String get wallpaperDimmingHelp =>
      '100% preserves the background’s original dimming; 200% doubles it. This is not the opacity of a black overlay.';

  @override
  String get resetLauncherSettings => 'Reset all settings';

  @override
  String get resetLauncherSettingsConfirmation =>
      'All CuteLauncher settings and local data will be deleted, including sections, Favorites, remote mappings, connections and files in app storage. CuteLauncher will close; the next launch will be like a fresh installation. Access must be granted again. Files outside CuteLauncher storage and other apps will be kept.';

  @override
  String get resetLauncherSettingsError =>
      'Could not complete the settings reset. Try again.';

  @override
  String get fileBrowserCurrentFolder => 'Current folder';

  @override
  String get fileBrowserFileName => 'File name';

  @override
  String get fileBrowserNoFolders => 'No subfolders';

  @override
  String get fileBrowserNoFiles => 'No matching files';

  @override
  String get fileBrowserPartial => 'Only part of this folder is shown';

  @override
  String get fileBrowserReadNameHint => '← Parent folder · → Full name';

  @override
  String fileBrowserSavedTo(String path) {
    return 'Saved: $path';
  }

  @override
  String get backupDriveConnect => 'Connect Google Drive';

  @override
  String get discardChangesTitle => 'Discard changes?';

  @override
  String get discardChangesMessage => 'Unsaved changes will be lost.';

  @override
  String get backgroundFileUnavailable => 'File unavailable';

  @override
  String get backupLastSuccess => 'Last successful action:';

  @override
  String get informationObjectPlacement => 'Placement';

  @override
  String get informationPlacement => 'Block placement';

  @override
  String get informationOnBackground => 'On wallpaper';

  @override
  String get informationBackgroundPosition => 'Block position';

  @override
  String get informationBackgroundOffset => 'Horizontal offset';

  @override
  String get informationBackgroundResetOffset => 'Reset offset';

  @override
  String get informationBackgroundContentAlignment => 'Alignment within block';

  @override
  String get informationBackgroundHelp =>
      'Choose top panel, wallpaper or hidden separately for the clock, date and weather. Wallpaper elements do not respond to input or move tiles. Quick settings remain independent. Both switches apply to the entire background block: time, date and weather. The first removes mountain overlap; the second places the block above clouds, precipitation and fog.';

  @override
  String get informationAboveLandscape => 'Above landscape';

  @override
  String get informationAboveWeather => 'Above weather effects';

  @override
  String get informationTime => 'Clock';

  @override
  String get informationDate => 'Date';

  @override
  String get backgroundInformationAppearance => 'Wallpaper appearance';

  @override
  String onlineWallpaperFailureStage(String stage) {
    String _temp0 = intl.Intl.selectLogic(stage, {
      'initialize': 'Storage initialization',
      'metadata': 'Source request',
      'download': 'Image download',
      'validation': 'Image validation',
      'save': 'Wallpaper saving',
      'other': 'Wallpaper saving',
    });
    return '$_temp0';
  }

  @override
  String onlineWallpaperFailureReason(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'dns': 'Could not resolve the server address (DNS).',
      'connection':
          'Could not establish or maintain a connection to the server.',
      'tls': 'Secure connection or certificate error (TLS).',
      'timeout': 'The request timed out.',
      'http': 'The server returned an error.',
      'redirect': 'Invalid redirect or too many redirects.',
      'insecureUrl': 'Unsafe URL: HTTPS without login details is required.',
      'tooLarge': 'The response exceeds the size limit.',
      'dimensions': 'Image dimensions exceed the limit.',
      'invalidResponse': 'The source returned invalid data.',
      'noImage': 'The source returned no new matching images.',
      'invalidImage': 'The file is corrupt or the image format is unsupported.',
      'storage': 'Could not read or write wallpaper files.',
      'unknown': 'Unknown error.',
      'other': 'Unknown error.',
    });
    return '$_temp0';
  }

  @override
  String get informationPanelAppearance => 'Panel appearance';

  @override
  String get informationData => 'Formats and data';

  @override
  String get informationGroupingMinimum => 'At least two elements are required';

  @override
  String get screenshotSceneMode => 'Screenshot mode';

  @override
  String get screenshotSceneHour => 'Hours';

  @override
  String get screenshotSceneMinute => 'Minutes';

  @override
  String get screenshotSceneHelp =>
      'Sets the landscape and wallpaper clock time, and the landscape weather. Remains active after closing settings. System time, weather data and saved settings are unchanged. This build restarts at 16:00 with cloudy weather.';

  @override
  String get autoLaunchWaitForInternet => 'Wait for internet';

  @override
  String get autoLaunchWaitForInternetHelp =>
      'After the delay, wait up to 60 seconds for validated internet access, then launch the app. Remote input or leaving Home cancels the launch.';

  @override
  String get remoteMappingIgnore => 'Ignore button';

  @override
  String get remoteMappingBlackScreen => 'Toggle Black Screen';

  @override
  String get remoteMappingToggleNightMode => 'Toggle night mode';

  @override
  String get remoteMappingToggleDiagnostics =>
      'Extended diagnostics (start/stop)';

  @override
  String get remoteMappingUpdateLauncher => 'Update launcher';

  @override
  String remoteMappingUpdateFound(String version) {
    return 'Update $version is available. Press again to install.';
  }

  @override
  String get remoteMappingScreenshot => 'Take screenshot';

  @override
  String get remoteMappingBlackOverlay => 'Black screen';

  @override
  String get remoteMappingBlackOverlayHelp =>
      'Press once to hide the picture. Press again or press Back to show it. The device stays on.';

  @override
  String get remoteMappingTclScreenOff => 'Turn off TCL screen';

  @override
  String get remoteMappingTclScreenOffHelp =>
      'Activates the TV’s Audio Only mode on compatible TCL models. If Android blocks the request, a local ADB connection is required.';

  @override
  String get remoteMappingBlackScreenHelp =>
      'Press once to show the black overlay and again to hide it. Requires the paid version of Black Screen by jApp and permission to display over other apps.';

  @override
  String get adbHomeDependencyProtected =>
      'Disabling is blocked: a system-function dependency was found or could not be checked. See diagnostics for details.';

  @override
  String get cleanerOperationResultTitle => 'Last operation result';

  @override
  String get cleanerUnchanged => 'Unchanged';

  @override
  String get cleanerNotAttempted => 'Not attempted';

  @override
  String get cleanerPackageMissing => 'Application is missing';

  @override
  String get cleanerReadFailed => 'Could not read the state';

  @override
  String get cleanerJournalFailed => 'Could not save the recovery journal';

  @override
  String get cleanerCommandFailed => 'The command failed';

  @override
  String get cleanerVerificationFailed => 'The new state was not confirmed';

  @override
  String get inputsCecStateOnly => 'Use only CEC for HDMI state';

  @override
  String get inputsCecStateOnlyHelp =>
      'Enable if firmware reports incorrect port states. Only CEC data is used; without it, the state is unknown. All inputs remain listed.';

  @override
  String get backgroundInformationOrderHint =>
      'OK or ◄ / ► — start or finish moving; ▲ / ▼ — change the order from top to bottom; Back — finish.';

  @override
  String get homeStyleNeedsSectionBackground =>
      'Choose a section background color.';

  @override
  String get updateWrongPackage =>
      'This APK is for another app. Download a CuteLauncher update from the official source.';

  @override
  String get updateNotNewer =>
      'The downloaded APK has the same or an older build. Only a newer build can be installed.';

  @override
  String get updateSignersUnavailable =>
      'Android did not provide the certificates for the installed app or APK. The signature could not be checked; installation is blocked.';

  @override
  String get updateSignatureMismatch =>
      'The APK signature differs from the installed CuteLauncher signature. Update blocked. Tell the author where you obtained the installed version.';

  @override
  String get updateInvalidFile =>
      'Android could not read the APK: the file is missing, empty, too large or unrecognized. Download the update again.';

  @override
  String get updateWhatsNew => 'What’s new';

  @override
  String get updateNotesUnavailable => 'Update notes are unavailable.';

  @override
  String get updateVerificationFailed =>
      'An error occurred while checking the APK. Installation blocked. Try again; if it happens again, send the author a diagnostic report.';

  @override
  String get updateChecking => 'Checking for updates…';

  @override
  String updateDownloading(int percent) {
    return 'Downloading update… $percent%';
  }

  @override
  String get updateVerifying => 'Verifying update file…';

  @override
  String get updateReady => 'Update ready to install';

  @override
  String get feedFormat => 'Artwork format';

  @override
  String get feedFormatAuto => 'Auto';

  @override
  String get feedFormatLandscape => 'Landscape';

  @override
  String get feedFormatPortrait => 'Portrait';

  @override
  String get feedFormatHelp =>
      'Auto chooses one format per feed from app metadata or the first three loaded covers and remembers it on this device. Ties use landscape. Other proportions are shown in full on a background. You can choose the format manually.';

  @override
  String get networkSpeedTitle => 'Network speed';

  @override
  String get networkSpeedSettings => 'Network speed settings';

  @override
  String get networkSpeedInterval => 'Update interval';

  @override
  String get networkSpeedHelp =>
      'Average receive and send rates across the device’s network interfaces. This is current traffic, not a connection speed test. Readings pause when hidden, in the background or while the screen is off. When sampling resumes, the last reading stays visible until a new one is available.';

  @override
  String networkSpeedUnit(String unit) {
    return '$unit/s';
  }

  @override
  String get customDateFormat => 'Custom format';

  @override
  String get customDateFormatError =>
      'Use date symbols from the guide. Quote literal text and close all quotes.';

  @override
  String get customDateFormatHelp =>
      'd / dd — day\nM / MM — month number\nMMM / MMMM — short / full month name\nEEE / EEEE — short / full weekday\nyy / yyyy — year\nL…LLLL — standalone month\nD…DDD — day of year; G — era\nSeparators: spaces, . / - ,\nLiteral text: \'Date:\'; one apostrophe: \'\'\nCase matters. Time symbols are not supported.\nExample: EEEE, d. MMMM yyyy';

  @override
  String get apodWallpaper => 'NASA APOD — astronomy picture of the day';

  @override
  String get apodWallpaperHint =>
      'A daily image from NASA APOD. Video days use a recent image. Image sizes and aspect ratios vary. Author credits and the publication link appear here. Images belong to their respective owners.';

  @override
  String get backupDriveClientImport => 'Import Client ID and Secret from JSON';

  @override
  String get backupDriveClientImported =>
      'Client details imported. Connect Google Drive.';

  @override
  String get backupDriveClientImportFailed =>
      'Could not import client details. Select a Google Cloud JSON for TVs and Limited Input devices, up to 64 KiB.';

  @override
  String get dateFormatPreview => 'Preview';

  @override
  String get backupDriveConnectionStatus => 'Google Drive connection status';

  @override
  String get backupDriveReconnect => 'Reconnect Google Drive';

  @override
  String get syncFilesEmpty => 'No sync files yet';

  @override
  String get syncFilesLoadFailed =>
      'Could not load sync files. Check storage access.';

  @override
  String get backupSyncNow => 'Sync now';

  @override
  String get backupSyncAutomatic => 'Automatic sync';

  @override
  String get backupLastSync => 'Last sync';

  @override
  String get backupNotSynced => 'Not synced yet';

  @override
  String get backupFileTitle => 'Backup file';

  @override
  String get backupSyncRefresh => 'Refresh';

  @override
  String get backupSyncRefreshFailed =>
      'Could not synchronize settings. Check storage access and try again.';

  @override
  String get backupThisTv => 'This device';

  @override
  String get backupOtherTv => 'Another device';

  @override
  String get backupTvUnknown => 'Unknown device';

  @override
  String get panelTooltips => 'Show tooltips in all panels';

  @override
  String get networkStorageTitle => 'Network storage';

  @override
  String get usbStorageTitle => 'USB drives';

  @override
  String get storageScreenUnavailable => 'Storage settings are unavailable.';

  @override
  String get appSections => 'App sections';

  @override
  String get noAppSections => 'This app is not in any section.';

  @override
  String get volumeWidgetSettings => 'Volume settings';

  @override
  String get volumeWidgetContent => 'Widget content';

  @override
  String get volumeWidgetContentBoth => 'Volume and output';

  @override
  String get volumeWidgetContentVolume => 'Volume only';

  @override
  String get volumeWidgetContentOutput => 'Output only';

  @override
  String get volumeUpdateInterval => 'Update interval';

  @override
  String get showVolumeOverlay => 'Show volume over apps';

  @override
  String get volumeOverlayHelp =>
      'The CuteLauncher accessibility service must be enabled.';

  @override
  String get clockHoursColor => 'Hours color';

  @override
  String get clockMinutesColor => 'Minutes color';

  @override
  String get clockColorMode => 'Clock color mode';

  @override
  String get clockSingleColor => 'One clock color';

  @override
  String get clockSplitColors => 'Separate clock colors';

  @override
  String get clockShowColon => 'Show colon';

  @override
  String get appLaunchGroup => 'Launch';

  @override
  String get applicationInfoSettings => 'App info settings';

  @override
  String get applicationInfoCheckOnOpen => 'Check status on opening';

  @override
  String get applicationInfoButtonsHint => 'OK — show or hide · ◄ / ► — move';

  @override
  String get applicationInfoMovingHint => '▲ / ▼ — move · OK or Back — finish';

  @override
  String get applicationInfoProcessHelp =>
      'The launcher can check once at opening. Stop and Restart only appear when the app is found running. If the manual check is hidden and the automatic check is off, these actions cannot appear.';

  @override
  String get applicationInfoNoActions => 'No actions to show';

  @override
  String get appManagementGroup => 'Manage app';

  @override
  String get appCheckProcess => 'Check status';

  @override
  String get appProcessNotChecked => 'Status not checked';

  @override
  String get appProcessRunning => 'Running';

  @override
  String get appProcessStopped => 'Not running';

  @override
  String get weatherCustomServer => 'Custom server (Open-Meteo)';

  @override
  String get widgetsSettingsTitle => 'Widget settings';

  @override
  String get widgetSettings => 'Widget settings';

  @override
  String get weatherServerUrlImport => 'Import address from file';

  @override
  String get weatherServerUrlImportError =>
      'Import failed: Choose a UTF-8 text file up to 4 KB containing only the base HTTPS server address.';

  @override
  String get weatherImportReadError =>
      'Could not read the import file. Check file access.';

  @override
  String get weatherImportEncodingError =>
      'Import failed: the file is not UTF-8.';

  @override
  String get weatherImportTooLargeError =>
      'Import failed: the file exceeds 4 KB.';

  @override
  String get weatherImportSaveError =>
      'Could not save the value. Try entering or importing it again.';

  @override
  String get weatherTokenInvalid => 'Invalid token format.';

  @override
  String get weatherServerUrl => 'Server HTTPS address';

  @override
  String get weatherServerUrlHint =>
      'Enter a base HTTPS URL without /v1/forecast, credentials, a query or a fragment.';

  @override
  String get weatherServerCoordinates => 'Enter coordinates';

  @override
  String get weatherServerCoordinatesHint =>
      'Enter latitude and longitude separated by a comma, using decimal points. Example: 50.0, 30.0.';

  @override
  String get weatherIconPack => 'Weather icon set';

  @override
  String get weatherIconSize => 'Weather icon size';

  @override
  String get weatherIconsStandard => 'Standard';

  @override
  String get weatherIconsOutline => 'Outline';

  @override
  String get weatherIconsSolid => 'Filled';

  @override
  String get weatherIconsDuotone => 'Two-tone';

  @override
  String get weatherIconsPixel => 'Pixel';

  @override
  String get weatherTextColor => 'Weather text color';

  @override
  String get weatherIconColor => 'Weather icon color';

  @override
  String get weatherIconFollowsText => 'Match weather text';

  @override
  String get informationDateColor => 'Date color';

  @override
  String get clockTextColor => 'Clock color';

  @override
  String get weatherServerToken => 'Bearer token (optional)';

  @override
  String get weatherServerTokenImport => 'Import token from file';

  @override
  String get weatherServerTokenImportError =>
      'Import failed: Choose a UTF-8 text file up to 4 KB containing only the token.';

  @override
  String get weatherCheckConnection => 'Check connection';

  @override
  String get weatherServerAccessError =>
      'The server denied access. Check the token and server permissions.';

  @override
  String get weatherServerParametersError =>
      'The server rejected the request parameters or coordinates.';

  @override
  String get informationComposition => 'Object formats';

  @override
  String get informationLayout => 'Block layout';

  @override
  String get informationPositionSize => 'Position and size';

  @override
  String get informationTypography => 'Font and digits';

  @override
  String get informationColors => 'Colors and effects';

  @override
  String get informationLayers => 'Background layers';

  @override
  String get informationAvoidOverlap => 'Keep settings clear of the block';

  @override
  String get weatherPresetBrief => 'Brief';

  @override
  String get weatherPresetFeels => 'Feels like';

  @override
  String get weatherPresetDetails => 'Detailed';

  @override
  String get informationAvoidOverlapHelp =>
      'While editing the background, settings temporarily use the side that overlaps the block least. A separate preview appears if neither side is clear. The usual menu side returns on exit.';

  @override
  String get informationProfileHelp =>
      'Panel and background formats and colors are independent. The weather source is shared. Quick settings and the forecast use the top panel appearance; quick settings keep their own visibility and grouping.';

  @override
  String get weatherCompactLayout =>
      'When weather shares a combined block with the date, its line break is displayed as a space. The saved format is unchanged.';

  @override
  String get weatherFormatInvalid =>
      'Add a weather field. Up to 12 blocks, one line break and 60 characters per text field are allowed.';

  @override
  String get fileManagerPreference => 'How to choose files';

  @override
  String get fileManagerAsk => 'Ask every time';

  @override
  String get fileManagerBuiltIn => 'Built-in';

  @override
  String get fileManagerExternal => 'External';

  @override
  String get fileBrowserStartFolder => 'Starting folder';

  @override
  String get fileBrowserStorage => 'Device storage';

  @override
  String get fileBrowserDownloads => 'Downloads';

  @override
  String get fileBrowserLastFolder => 'Last opened folder';

  @override
  String get fileBrowserSort => 'Sort by';

  @override
  String get fileBrowserSortName => 'Name';

  @override
  String get fileBrowserSortDate => 'Date modified';

  @override
  String get fileBrowserSortSize => 'Size';

  @override
  String get fileBrowserOrder => 'Sort order';

  @override
  String get fileBrowserAscending => 'Ascending';

  @override
  String get fileBrowserDescending => 'Descending';

  @override
  String get fileBrowserFoldersFirst => 'Folders always first';

  @override
  String get fileBrowserShowHidden => 'Show hidden files and folders';

  @override
  String get fileBrowserShowDetails => 'Show size and date';

  @override
  String get fileBrowserOptionsHelp =>
      'The selected folder or the original folder of the selected image opens first. The last opened folder is remembered separately for each action, including after cancellation. If a folder is unavailable, device storage or Downloads opens. Folder history stays on this device.';

  @override
  String get fileBrowserSaveFailed => 'Could not save file browser settings.';

  @override
  String get settingsSectionStyle => 'Group appearance';

  @override
  String get settingsSectionAccentBand => 'Accent strip';

  @override
  String get settingsSectionSurface => 'Shared surface';

  @override
  String get panelTextAndButtonsGroup => 'Text and buttons';

  @override
  String get settingsGroupScene => 'Scene';

  @override
  String get settingsGroupSky => 'Sky and weather';

  @override
  String get settingsGroupAnimation => 'Animation and preview';

  @override
  String get settingsGroupSource => 'Source';

  @override
  String get settingsGroupImageChange => 'Image changes';

  @override
  String get settingsGroupBrightness => 'Brightness levels';

  @override
  String get settingsGroupDisplay => 'Display';

  @override
  String get settingsGroupCredentials => 'Connection details';

  @override
  String get settingsGroupClient => 'Client parameters';

  @override
  String get settingsGroupAccount => 'Account connection';

  @override
  String get settingsGroupIndicators => 'Indicators and messages';

  @override
  String get nightModePanelFill => 'Accent color for the moon';

  @override
  String get settingsGroupFocusShape => 'Focus appearance';

  @override
  String get settingsGroupBorder => 'Border';

  @override
  String get settingsGroupMotion => 'Motion';

  @override
  String get settingsGroupControl => 'Controls';

  @override
  String get settingsGroupPositionSize => 'Position and size';

  @override
  String get settingsGroupGroupsBackground => 'Groups and background';

  @override
  String get settingsGroupText => 'Text';

  @override
  String get settingsGroupLayout => 'Layout';

  @override
  String get settingsGroupHeadings => 'Headings';

  @override
  String get settingsGroupLaunchTarget => 'What to launch';

  @override
  String get settingsGroupLaunchTiming => 'When to launch';

  @override
  String get settingsGroupBlockPosition => 'Block position';

  @override
  String get settingsGroupBlockContent => 'Block content';

  @override
  String get settingsGroupLayers => 'Display layers';

  @override
  String get settingsGroupAccess => 'Access';

  @override
  String get settingsGroupContent => 'Content';

  @override
  String get settingsGroupSourcesLimits => 'Sources and limits';

  @override
  String get settingsGroupCards => 'Cards';

  @override
  String get settingsGroupStorage => 'Storage';

  @override
  String get settingsGroupMode => 'Mode';

  @override
  String get settingsGroupExceptions => 'Exceptions';

  @override
  String get settingsGroupCurrentAction => 'Current action';

  @override
  String get settingsGroupHours => 'Operating hours';

  @override
  String get settingsGroupSourceAccess => 'Source and access';

  @override
  String get settingsGroupUpdate => 'Updates';

  @override
  String get settingsGroupSystemCommands => 'System and commands';

  @override
  String get weatherTemplateWarning => 'Warning';

  @override
  String get weatherTemplateDescription => 'Description without icon';

  @override
  String get weatherTemplateIcon => 'Icon';

  @override
  String get weatherTemplateBracesError =>
      'Check matching curly braces. Double a brace to display it literally.';

  @override
  String get weatherTemplateUnknownError => 'Unknown token:';

  @override
  String get weatherTemplateBreakError => 'Only one line break is allowed.';

  @override
  String get weatherTemplateValueError => 'Add at least one weather token.';

  @override
  String get weatherTemplateLengthError =>
      'The format is too long: up to 2048 characters and 64 elements.';

  @override
  String get sectionTitleSize => 'Section title size';

  @override
  String get sectionTitleGap => 'Space below title';

  @override
  String get backupSyncResume => 'Resume synchronization';

  @override
  String get backupSyncUseLocal => 'Use settings from this device';

  @override
  String get backupSyncUseRemote => 'Use settings from storage';

  @override
  String get backupSyncMergeLocal => 'Merge and prefer this device';

  @override
  String get backupSyncMergeRemote => 'Merge and prefer storage';

  @override
  String backupSyncPreviousDate(String date) {
    return 'This device last synchronized: $date';
  }

  @override
  String backupSyncRemoteDate(String date) {
    return 'Copy in storage: $date';
  }

  @override
  String get appPermissionsTitle => 'App permissions';

  @override
  String get appPermissionsGrant => 'Grant permissions and enable';

  @override
  String get appPermissionsRestore => 'Restore when disabled';

  @override
  String get appPermissionsReconnect => 'Reconnect service';

  @override
  String get appPermissionsDisable => 'Disable service and recovery';

  @override
  String get appPermissionsAutoStart => 'Autostart';

  @override
  String get appPermissionsBackground => 'Background activity';

  @override
  String get appPermissionsPending =>
      'Recovery starts after granting access here.';

  @override
  String get appPermissionsRetry =>
      'Recovery is pending. Check ADB; retries are automatic.';

  @override
  String get appPermissionsIdentity =>
      'App identity changed. Grant access again.';

  @override
  String get appPermissionsEmpty =>
      'No other apps with accessibility services.';

  @override
  String get appPermissionsError =>
      'Could not complete the operation. Check ADB and refresh the status. Some changes may have been applied.';

  @override
  String get appPermissionsConfirm =>
      'Allow this app to use accessibility, autostart and background activity, then enable its service? Only operations supported by the firmware are applied. Accessibility can read interface events and act on your behalf.';

  @override
  String get appPermissionsHelp =>
      'Recovery is on by default for services you authorize here. It restores permissions and service activation, including after disabling them in Android settings. Turning recovery off keeps current access. Disabling the service also stops recovery; autostart and background permissions remain. Reconnecting only restarts this service, without fixing app bugs. ADB is required and Android may delay checks. Autostart does not open the app screen. Statuses reflect the latest check; unsupported operations are not granted.';

  @override
  String get weatherFieldUnsupported => 'Not supported by this source';

  @override
  String get weatherFieldMissing => 'No data in the current response';

  @override
  String get weatherCityOnly => 'City only';

  @override
  String get weatherMissingAsDash => 'Dashes for missing data';

  @override
  String get weatherPanelAlignment => 'Top panel weather line alignment';

  @override
  String get syncProtection => 'Tokens and protection';

  @override
  String get syncKey => 'Shared synchronization key';

  @override
  String get syncKeyShow => 'Show key';

  @override
  String get syncKeyCreate => 'Create key';

  @override
  String get syncKeyInvalid => 'Enter a 64-character hexadecimal key.';

  @override
  String get syncKeyHelp =>
      'Use the same key on all devices to synchronize tokens and accounts. Create it on one device and transfer it to the others. Keep it safe: protected data cannot be read without it. When changing the key, update every device. Android permissions and hardware keys remain local.';

  @override
  String get syncFiles => 'Synchronization files';

  @override
  String get syncCleanup => 'Clean up old files';

  @override
  String get syncCleanupFailed =>
      'Some old files could not be removed. Try cleaning up again.';

  @override
  String get syncDeleteConfirm => 'Delete the selected synchronization file?';

  @override
  String get syncDeleteFailed =>
      'Could not delete the synchronization file. Check delete permissions and try again.';

  @override
  String get backupAccount => 'Account';

  @override
  String get backupNewAccount => 'Connect another account';

  @override
  String get backupSetupWizard => 'Setup wizard';

  @override
  String get backupSetupSummary => 'Summary';

  @override
  String get backupSetupNext => 'Next';

  @override
  String get backupSetupBack => 'Back';

  @override
  String get backupFirstCopy => 'Create the first backup now';

  @override
  String get backupSyncAll => 'Synchronize everything';

  @override
  String get backupFirstExchange => 'First exchange';

  @override
  String get backupNoRemote =>
      'No settings in storage. This device will upload its settings.';

  @override
  String get backupSetupStart => 'Enable';

  @override
  String get backupPassword => 'Data encryption password';

  @override
  String get backupPasswordRepeat => 'Repeat password';

  @override
  String get backupPasswordMismatch => 'Passwords do not match';

  @override
  String get backupAccountLocalHelp =>
      'Use a connected account or another account of the same type. Storage credentials stay on this device. Backup and synchronization manage their files separately.';

  @override
  String get backupPasswordOptionalHelp =>
      'Optional. Encrypts the entire file, including transferable tokens. Without a password, the file is unencrypted. An empty value disables encryption. Other devices need the same password to read encrypted files.';

  @override
  String get backupYandexDisk => 'Yandex Disk';

  @override
  String get backupYandexHelp =>
      'Enter the Client ID and Client Secret of a Yandex OAuth app with access to its Disk app folder. Connect and confirm the code on your phone. Use the same OAuth client and account on all devices to share backups.';

  @override
  String get backupYandexConnect => 'Connect Yandex Disk';

  @override
  String get backupYandexReconnect => 'Reconnect Yandex Disk';

  @override
  String get backupYandexConnectionStatus => 'Yandex Disk connection status';

  @override
  String get yandexCodeExpired =>
      'Yandex Disk sign-in timed out. Select Connect Yandex Disk to get a new code.';

  @override
  String get yandexConfigurationError =>
      'Client ID / Client Secret — Yandex OAuth';

  @override
  String get backupSmb => 'Samba / SMB 2–3';

  @override
  String get smbUrl => 'Folder SMB address';

  @override
  String get smbUrlExample =>
      'Example: smb://192.168.1.10/Backups/CuteLauncher';

  @override
  String get smbAddressImport => 'Import SMB address from file';

  @override
  String get smbAddressImportError =>
      'Could not import the SMB address. Choose a UTF-8 text file containing one smb:// address.';

  @override
  String get smbPassword => 'Password';

  @override
  String get smbAnonymousAccess => 'Anonymous access';

  @override
  String get smbHelp =>
      'Enter an existing network folder: smb://server/share/CuteLauncher. Enter a username and password with access to the folder; use DOMAIN\\user for a domain account. Enable anonymous access if the server allows connections without credentials. SMB 2 and 3 are negotiated automatically. Backups and synchronization require read, write and delete permissions.';

  @override
  String get recentRamTitle => 'RAM';

  @override
  String recentRamUsed(String used, String total, String percent) {
    return 'Used $used of $total · $percent%';
  }

  @override
  String recentRamAvailable(String value) {
    return 'Available $value';
  }

  @override
  String get recentRamUnloaded => 'Unloaded';

  @override
  String get recentRamUnavailable => 'No data';

  @override
  String recentRamMiB(String value) {
    return '$value MiB';
  }

  @override
  String recentRamGiB(String value) {
    return '$value GiB';
  }

  @override
  String recentRamApp(String value) {
    return '≈ $value';
  }

  @override
  String get backupExistingSettingsHelp =>
      'The selected storage already contains synchronization settings. Choose what to do with them: apply them to this device, replace them with this device’s settings, or merge them. If settings differ during merging, your selected priority will be used. The exchange starts after confirmation on the final wizard step.';

  @override
  String get launcherSettings => 'Launcher settings';

  @override
  String get launcherFunctions => 'Launcher features';

  @override
  String get widgetsAndPanels => 'Widgets and panels';

  @override
  String get launcherDefaultAndAdb => 'Default launcher and ADB';

  @override
  String get defaultLauncherViaAdb => 'Set via ADB';

  @override
  String get defaultLauncherViaAccessibility =>
      'Set default launcher via accessibility';

  @override
  String get automationAndComfort => 'Automation and comfort';

  @override
  String get maintenanceAndBackup => 'Maintenance and backups';

  @override
  String get performanceAndDiagnostics => 'Performance and diagnostics';

  @override
  String get nightModeAndBrightness => 'Night mode and brightness';

  @override
  String get systemAndNotifications => 'System and notifications';

  @override
  String get settingsGeneralGroup => 'General';

  @override
  String get settingsManagementGroup => 'Backups and sync';

  @override
  String get settingsMaintenanceGroup => 'Maintenance';

  @override
  String get supportDeveloper => 'Support the developer';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get mediaFolderSource => 'Photos or videos from a folder';

  @override
  String get mediaFolderHelp =>
      'Photos change after the selected interval. Turn on Video rotation to loop each video until the same interval expires. When it’s off, videos change at the end of playback.';

  @override
  String get mediaFolderTimedVideo => 'Video rotation';

  @override
  String get mediaFolderNext => 'Next file';

  @override
  String get mediaFolderError =>
      'Unable to open folder files. Check access and file formats.';

  @override
  String get settingsScreensaverGroup => 'Screensaver';

  @override
  String get homeSectionsGroup => 'Sections and apps';

  @override
  String get homeVisualGroup => 'Appearance';

  @override
  String get feedsAndOrder => 'Feeds and order';

  @override
  String get visibleFeeds => 'Visible feeds';

  @override
  String get hiddenFeeds => 'Hidden feeds';

  @override
  String get appChannelsOrderHint =>
      '◄ / ► starts moving. ▲ / ▼ reorders feeds and moves them between lists. OK or Back finishes.';

  @override
  String get controlAndAccessGroup => 'Controls and access';

  @override
  String get repairsAndDiagnosticsGroup => 'Fixes and diagnostics';

  @override
  String get appsAndServicesGroup => 'Apps and services';

  @override
  String get deviceAndStatusGroup => 'Device and status';

  @override
  String get supportProjectGroup => 'Project support';

  @override
  String get deletionGroup => 'Deletion';

  @override
  String get memoryOff => 'Off';

  @override
  String get memoryArtworkDisk => 'Icons and banners on disk';

  @override
  String get memoryDiskCaches => 'Disk caches';

  @override
  String get memoryClearOne => 'Clear';

  @override
  String get memoryCacheHelp => 'How caches work';

  @override
  String get memoryCacheExplanation =>
      'RAM keeps images ready for faster access. Higher limits can use more RAM. Decoded images are ready to display.\n\nDisk copies survive restarts. On slow storage, try turning a cache off. This removes its copies and may increase network traffic as posters reload. Custom banners are kept.\n\nPreloading prepares nearby cards. If scrolling stutters, reduce the number of cards or turn preloading off.';

  @override
  String get memoryLimitsLocked =>
      'Memory saving limits RAM and preloading. Disk limits remain editable.';

  @override
  String get memoryOccupied => 'Memory in use';

  @override
  String get memorySettings => 'Limits and caches';

  @override
  String get memoryDecodedApps => 'Decoded app and interface images';

  @override
  String get memoryDecodedPosters => 'Decoded posters';

  @override
  String get memoryPreload => 'Poster preload (cards)';

  @override
  String get memoryBackgroundClear =>
      'Clear RAM caches when leaving the launcher';

  @override
  String get memoryResetLimits => 'Restore default memory limits';

  @override
  String get memoryClearDisk => 'Clear all image caches on disk';

  @override
  String get memoryFreed => 'Space freed';

  @override
  String get memoryDiskFailed => 'Could not clear the disk cache. Try again.';

  @override
  String get memoryLimitsFailed => 'Could not save memory settings. Try again.';

  @override
  String get memoryClearRam => 'Clear RAM caches';

  @override
  String get posterCacheRam => 'Poster cache in RAM';

  @override
  String get posterCacheDisk => 'Poster cache on disk';

  @override
  String get memoryAppChannelPosters => 'App feed posters';

  @override
  String get posterCacheSaveFailed => 'Couldn’t save the poster cache limit.';

  @override
  String get appChannelsSectionSettings => 'Section settings';

  @override
  String get appFeedLiveBadge => 'LIVE';

  @override
  String get appFeedShowGenre => 'Show genre';

  @override
  String get appFeedRatingFormat => 'Rating format';

  @override
  String get settingsLoadFailed => 'Could not load settings.';

  @override
  String get diagnosticsReportsAndRecording => 'Reports and recording';

  @override
  String get diagnosticsClearRecordingConfirm =>
      'Stop recording and delete the data collected this session?';

  @override
  String get appChannelVisible => 'Show feed';

  @override
  String get renameAppChannel => 'Rename feed';

  @override
  String get feedAppNameInTitle => 'App name in feed title';

  @override
  String get movingSectionsHint =>
      '▲ / ▼ — move · OK or Back — finish. Cross the list boundary to hide or show the section.';

  @override
  String get cuteLauncherSettings => 'CuteLauncher settings';

  @override
  String get hiddenSectionBadge => 'Hidden';

  @override
  String get buttonsAndFocus => 'Buttons and focus';

  @override
  String get systemTiles => 'System tiles';

  @override
  String get compatibilityGroup => 'Compatibility';

  @override
  String get storageDevicesGroup => 'Storage devices';

  @override
  String get overAppsGroup => 'Over other apps';

  @override
  String get remotePanelAssignButton => 'Assign a button to open the panel';

  @override
  String get launcherChooseInAndroid => 'Choose launcher in Android';

  @override
  String get openAndroidSettings => 'Open Android settings';

  @override
  String get applicationsTabAll => 'All';

  @override
  String get applicationsTabSystem => 'System';

  @override
  String get applicationsTabHidden => 'Hidden';

  @override
  String get fileSettingsGroup => 'Files';

  @override
  String get builtInBrowserOptions => 'Built-in file browser options';

  @override
  String get remoteMappingsLimit =>
      'There are already 64 button mappings. Remove one to add another.';

  @override
  String get groupTimerChoice => 'Timer selection';

  @override
  String get groupTimerDisplay => 'Timer display';

  @override
  String get groupServiceStatus => 'Service status';

  @override
  String get groupServiceControl => 'Service controls';

  @override
  String get groupFeedPosters => 'Feed posters';

  @override
  String get groupAppImages => 'App tiles';

  @override
  String get groupDecodedImages => 'Decoded images (RAM)';

  @override
  String get groupLandscapeSeasons => 'Landscape and seasons';

  @override
  String get groupAllFeedScrolling => 'Label scrolling in all feeds';

  @override
  String get groupVpnConnection => 'VPN connection';

  @override
  String get groupVpnTiming => 'When to start the VPN';

  @override
  String get groupLowBattery => 'Low battery';

  @override
  String get groupCollectData => 'Data collection';

  @override
  String get groupResultsExport => 'Results and export';

  @override
  String get groupStorageProtection => 'Storage and security';

  @override
  String get groupAutomation => 'Automation';

  @override
  String get groupOnDevice => 'On this device';

  @override
  String get groupFromList => 'From a list';

  @override
  String get wallpaperFreeze => 'Freeze wallpaper';

  @override
  String get wallpaperUnfreeze => 'Unfreeze wallpaper';

  @override
  String get wallpaperDownload => 'Download wallpaper';

  @override
  String get wallpaperDownloaded => 'Wallpaper saved to Downloads.';

  @override
  String get wallpaperDownloadFailed =>
      'Could not save the wallpaper to Downloads.';

  @override
  String get wallpaperFreezeFailed =>
      'Could not change the wallpaper rotation.';

  @override
  String get newYearTitle => 'New Year decorations';

  @override
  String get disableNewYearWallpaper => 'Turn off New Year wallpapers';

  @override
  String get enableNewYearWallpaper => 'Enable New Year wallpapers';

  @override
  String get newYearWallpaperSettings => 'New Year wallpaper settings';

  @override
  String get newYearYear => 'New Year';

  @override
  String get newYearUpcomingWish => 'Wishing you a happy New Year!';

  @override
  String get newYearWish => 'Happy New Year!';

  @override
  String get newYearIntro =>
      'May your mandarins be sweet, your remote easy to find, and your favourite films as much fun on the hundredth viewing with the people you love. May your only argument be what to watch, and may CuteLauncher open it on the first press.';

  @override
  String get newYearAppearance => 'Decoration settings';

  @override
  String get newYearCountdownTitle => 'Time until the New Year…';

  @override
  String get newYearMidnightPreview => 'Preview New Year’s midnight';

  @override
  String get newYearWhen => 'When to enable';

  @override
  String get newYearDates => 'December 1 through January 10';

  @override
  String get newYearAlways => 'Always on';

  @override
  String get newYearOff => 'Off';

  @override
  String get newYearMotion => 'Animate decorations';

  @override
  String get newYearWidgetsAndGarland => 'Widgets and string lights';

  @override
  String get newYearTilesAndSections => 'Tiles and sections';

  @override
  String get newYearDesktop => 'Home screen';

  @override
  String get newYearWidgetColor => 'Widget colour';

  @override
  String get newYearWidgets => 'Decorate widgets';

  @override
  String get newYearGarland => 'String lights';

  @override
  String get newYearPath => 'Light arrangement';

  @override
  String get newYearTop => 'Across the top';

  @override
  String get newYearFrames => 'Two outlines';

  @override
  String get newYearToys => 'Tree ornaments';

  @override
  String get newYearLeft => 'Left set';

  @override
  String get newYearRight => 'Right set';

  @override
  String get newYearGlass => 'Vintage glass';

  @override
  String get newYearCrystal => 'Ice crystals';

  @override
  String get newYearForest => 'Woodland ornaments';

  @override
  String get newYearSweets => 'Gingerbread and candy';

  @override
  String get newYearSky => 'Starry sky';

  @override
  String get newYearWood => 'Painted wood';

  @override
  String get newYearCycle => 'Alternate';

  @override
  String get newYearSpruce => 'Fir branches';

  @override
  String get newYearGifts => 'Presents on the home screen';

  @override
  String get newYearSnow => 'Snow on non-adaptive wallpapers';

  @override
  String get newYearTinsel => 'Decorate tiles';

  @override
  String get newYearAppTiles => 'App tiles';

  @override
  String get newYearTileTinsel => 'Tinsel';

  @override
  String get newYearVelvet => 'Velvet bow';

  @override
  String get newYearOpenedGift => 'Partly unwrapped gift';

  @override
  String get newYearFrostedGlass => 'Frosted glass';

  @override
  String get newYearTreePendant => 'Hanging ornaments';

  @override
  String get newYearRibbonColor => 'Ribbon color';

  @override
  String get newYearRibbon => 'Section title ribbons';

  @override
  String get newYearPanels => 'Settings panels';

  @override
  String get newYearBeads => 'Glass beads around the edge';

  @override
  String get newYearDivider => 'Fir branch under the header';

  @override
  String get newYearCorner => 'Baubles in the corner';

  @override
  String get newYearAccents => 'Lights beside headings';

  @override
  String get backupCopiesTitle => 'Backups';

  @override
  String get backupSetupCopy => 'Set up backups';

  @override
  String get backupSetupSync => 'Set up synchronization';

  @override
  String get backupCreating => 'Creating a backup';

  @override
  String get backupExchanging => 'Synchronizing';

  @override
  String get backupChooseAccount => 'Choose an account';

  @override
  String get backupCreateAccount => 'Create new';

  @override
  String get backupSelectThis => 'Use this account';

  @override
  String get backupAccountName => 'Account name';

  @override
  String get backupDeleteAccount => 'Delete account';

  @override
  String get backupLocalSettings => 'Local backup settings';

  @override
  String get backupSetPassword => 'Set password';

  @override
  String get backupChangePassword => 'Change password';

  @override
  String get backupRemovePassword => 'Remove password';

  @override
  String get backupStay => 'Stay';

  @override
  String get backupDiscard => 'Discard changes';

  @override
  String get backupPasswordTitle => 'Backup password';

  @override
  String get backupExchangeHint =>
      'Comparing TV settings with stored settings.';

  @override
  String get backupCreatingHint =>
      'Saving TV settings to the selected storage.';

  @override
  String get backupCopyOptions => 'Backup settings';

  @override
  String get backupStorageMissing => 'Storage is not configured';

  @override
  String get backupSetupHint => 'Choose storage for this TV’s settings.';

  @override
  String get backupAfterSetup => 'After setup';

  @override
  String get backupPasswordSet => 'Set';

  @override
  String get backupPasswordUnset => 'Not set';

  @override
  String get backupCopyFailedTitle => 'Backup failed';

  @override
  String get backupSyncFailedTitle => 'Synchronization failed';
}
