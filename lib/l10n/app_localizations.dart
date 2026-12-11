import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
    Locale('uk'),
    Locale('zh'),
  ];

  /// No description provided for @aerialCollection.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get aerialCollection;

  /// No description provided for @aerialShuffle.
  ///
  /// In en, this message translates to:
  /// **'Shuffle all collections'**
  String get aerialShuffle;

  /// No description provided for @aerialHint.
  ///
  /// In en, this message translates to:
  /// **'Videos play silently on a loop. The current clip stays available offline. Each download is limited to 256 MiB.'**
  String get aerialHint;

  /// No description provided for @aerialUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not load a new video.'**
  String get aerialUnavailable;

  /// No description provided for @aerialDownload.
  ///
  /// In en, this message translates to:
  /// **'Video download'**
  String get aerialDownload;

  /// No description provided for @aerialValidation.
  ///
  /// In en, this message translates to:
  /// **'Playback check'**
  String get aerialValidation;

  /// No description provided for @weatherWindDirection.
  ///
  /// In en, this message translates to:
  /// **'Wind direction'**
  String get weatherWindDirection;

  /// No description provided for @weatherPrecipitationProbability.
  ///
  /// In en, this message translates to:
  /// **'Precipitation probability'**
  String get weatherPrecipitationProbability;

  /// No description provided for @smoothRowScroll.
  ///
  /// In en, this message translates to:
  /// **'Smooth row scrolling'**
  String get smoothRowScroll;

  /// No description provided for @rowScrollSpeed.
  ///
  /// In en, this message translates to:
  /// **'Row scrolling speed'**
  String get rowScrollSpeed;

  /// No description provided for @smoothSectionScroll.
  ///
  /// In en, this message translates to:
  /// **'Smooth scrolling between sections'**
  String get smoothSectionScroll;

  /// No description provided for @sectionScrollSpeed.
  ///
  /// In en, this message translates to:
  /// **'Section scrolling speed'**
  String get sectionScrollSpeed;

  /// No description provided for @replaceAppLayoutPending.
  ///
  /// In en, this message translates to:
  /// **'The app is installed. Its section positions will be restored the next time the app list refreshes.'**
  String get replaceAppLayoutPending;

  /// No description provided for @replaceApp.
  ///
  /// In en, this message translates to:
  /// **'Replace from APK'**
  String get replaceApp;

  /// No description provided for @replaceInSection.
  ///
  /// In en, this message translates to:
  /// **'Replace in section'**
  String get replaceInSection;

  /// No description provided for @replaceAppConfirm.
  ///
  /// In en, this message translates to:
  /// **'ADB will remove {oldApp} and its data, then install {newApp}. The new app will take its place in your sections.'**
  String replaceAppConfirm(String oldApp, String newApp);

  /// No description provided for @replaceAppInvalid.
  ///
  /// In en, this message translates to:
  /// **'Choose a valid standalone APK compatible with this TV.'**
  String get replaceAppInvalid;

  /// No description provided for @replaceAppInstalled.
  ///
  /// In en, this message translates to:
  /// **'The selected app is already installed. Choose another APK.'**
  String get replaceAppInstalled;

  /// No description provided for @replaceAppPartial.
  ///
  /// In en, this message translates to:
  /// **'The old app was removed. Installation could not be confirmed. Check the installed apps and install the selected APK if needed.'**
  String get replaceAppPartial;

  /// No description provided for @remoteMappingActionsRequired.
  ///
  /// In en, this message translates to:
  /// **'The action list is empty. Select “{addAction}”.'**
  String remoteMappingActionsRequired(String addAction);

  /// No description provided for @remoteDpadUp.
  ///
  /// In en, this message translates to:
  /// **'Up'**
  String get remoteDpadUp;

  /// No description provided for @remoteDpadDown.
  ///
  /// In en, this message translates to:
  /// **'Down'**
  String get remoteDpadDown;

  /// No description provided for @remoteDpadLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get remoteDpadLeft;

  /// No description provided for @remoteDpadRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get remoteDpadRight;

  /// No description provided for @remoteAddAction.
  ///
  /// In en, this message translates to:
  /// **'Add action'**
  String get remoteAddAction;

  /// No description provided for @remoteRemoveAction.
  ///
  /// In en, this message translates to:
  /// **'Remove selected action'**
  String get remoteRemoveAction;

  /// No description provided for @remoteActionDelay.
  ///
  /// In en, this message translates to:
  /// **'Pause before action (seconds)'**
  String get remoteActionDelay;

  /// No description provided for @screenshotSaveFolder.
  ///
  /// In en, this message translates to:
  /// **'Save folder'**
  String get screenshotSaveFolder;

  /// No description provided for @screenshotDelay.
  ///
  /// In en, this message translates to:
  /// **'Capture delay'**
  String get screenshotDelay;

  /// No description provided for @screenshotSettingsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save screenshot settings.'**
  String get screenshotSettingsSaveFailed;

  /// No description provided for @screenshotCaptureFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the screenshot. Check local ADB and the save folder.'**
  String get screenshotCaptureFailed;

  /// No description provided for @screenshotSettingsHelp.
  ///
  /// In en, this message translates to:
  /// **'Capture the screen here or assign the action to a remote button. Both use local ADB.'**
  String get screenshotSettingsHelp;

  /// No description provided for @appIconPack.
  ///
  /// In en, this message translates to:
  /// **'App icon pack'**
  String get appIconPack;

  /// No description provided for @appIconPackHint.
  ///
  /// In en, this message translates to:
  /// **'Install an ADW, Apex or Nova icon pack on the TV, then reopen this list.'**
  String get appIconPackHint;

  /// No description provided for @videoFolderSource.
  ///
  /// In en, this message translates to:
  /// **'Videos from folder'**
  String get videoFolderSource;

  /// No description provided for @videoFolderPlayback.
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get videoFolderPlayback;

  /// No description provided for @videoFolderNext.
  ///
  /// In en, this message translates to:
  /// **'Next video'**
  String get videoFolderNext;

  /// No description provided for @videoFolderError.
  ///
  /// In en, this message translates to:
  /// **'No playable videos. Check the folder, file access and video formats.'**
  String get videoFolderError;

  /// No description provided for @videoFolderHelp.
  ///
  /// In en, this message translates to:
  /// **'Videos play silently in a loop. Date order starts with the most recently modified file. Subfolders are excluded. Formats: MP4/M4V, WebM and MKV. The size limit is 256 MiB when known, and the resolution limit is 3840×2160.'**
  String get videoFolderHelp;

  /// No description provided for @scrollContentLabels.
  ///
  /// In en, this message translates to:
  /// **'Scroll long labels in content rows'**
  String get scrollContentLabels;

  /// No description provided for @contentLabelScrollMode.
  ///
  /// In en, this message translates to:
  /// **'Label scrolling mode'**
  String get contentLabelScrollMode;

  /// No description provided for @contentLabelScrollRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get contentLabelScrollRestart;

  /// No description provided for @contentLabelScrollLoop.
  ///
  /// In en, this message translates to:
  /// **'Loop'**
  String get contentLabelScrollLoop;

  /// No description provided for @contentAppTileStyle.
  ///
  /// In en, this message translates to:
  /// **'Appearance source'**
  String get contentAppTileStyle;

  /// No description provided for @contentTileOwnAppearance.
  ///
  /// In en, this message translates to:
  /// **'Custom appearance'**
  String get contentTileOwnAppearance;

  /// No description provided for @contentTileCommonAppearance.
  ///
  /// In en, this message translates to:
  /// **'Shared appearance'**
  String get contentTileCommonAppearance;

  /// No description provided for @contentUseSourceLabels.
  ///
  /// In en, this message translates to:
  /// **'Use labels from the selected appearance'**
  String get contentUseSourceLabels;

  /// No description provided for @contentLabelSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected card only'**
  String get contentLabelSelected;

  /// No description provided for @contentLabelAll.
  ///
  /// In en, this message translates to:
  /// **'All cards'**
  String get contentLabelAll;

  /// No description provided for @weatherTextResetFormat.
  ///
  /// In en, this message translates to:
  /// **'Reset format'**
  String get weatherTextResetFormat;

  /// No description provided for @settingsReportFile.
  ///
  /// In en, this message translates to:
  /// **'Report file'**
  String get settingsReportFile;

  /// No description provided for @homeVisibleRowsLabel.
  ///
  /// In en, this message translates to:
  /// **'Fully visible rows'**
  String get homeVisibleRowsLabel;

  /// No description provided for @watchNextEmpty.
  ///
  /// In en, this message translates to:
  /// **'No Continue Watching cards yet'**
  String get watchNextEmpty;

  /// No description provided for @inputsUnavailableStatus.
  ///
  /// In en, this message translates to:
  /// **'No inputs available'**
  String get inputsUnavailableStatus;

  /// No description provided for @remoteButtonsNoEvents.
  ///
  /// In en, this message translates to:
  /// **'No events yet'**
  String get remoteButtonsNoEvents;

  /// No description provided for @informationBackgroundVerticalOffset.
  ///
  /// In en, this message translates to:
  /// **'Vertical offset'**
  String get informationBackgroundVerticalOffset;

  /// No description provided for @informationResetPositionSize.
  ///
  /// In en, this message translates to:
  /// **'Reset all settings on this screen'**
  String get informationResetPositionSize;

  /// No description provided for @weatherIconsGeometric.
  ///
  /// In en, this message translates to:
  /// **'Geometric'**
  String get weatherIconsGeometric;

  /// No description provided for @weatherIconsCircled.
  ///
  /// In en, this message translates to:
  /// **'Circled'**
  String get weatherIconsCircled;

  /// No description provided for @informationCommonAppearance.
  ///
  /// In en, this message translates to:
  /// **'Shared settings'**
  String get informationCommonAppearance;

  /// No description provided for @informationTimeFormat.
  ///
  /// In en, this message translates to:
  /// **'Time format'**
  String get informationTimeFormat;

  /// No description provided for @informationDateFormat.
  ///
  /// In en, this message translates to:
  /// **'Date format'**
  String get informationDateFormat;

  /// No description provided for @informationInheritPanelTypography.
  ///
  /// In en, this message translates to:
  /// **'Inherit top panel appearance'**
  String get informationInheritPanelTypography;

  /// No description provided for @informationResetTypography.
  ///
  /// In en, this message translates to:
  /// **'Reset settings'**
  String get informationResetTypography;

  /// No description provided for @alignSectionTitles.
  ///
  /// In en, this message translates to:
  /// **'Align section titles with tiles'**
  String get alignSectionTitles;

  /// No description provided for @homeAppName.
  ///
  /// In en, this message translates to:
  /// **'App name on Home'**
  String get homeAppName;

  /// No description provided for @restoreSystemAppName.
  ///
  /// In en, this message translates to:
  /// **'Restore system name'**
  String get restoreSystemAppName;

  /// No description provided for @settingsScrollbar.
  ///
  /// In en, this message translates to:
  /// **'Scrollbar'**
  String get settingsScrollbar;

  /// No description provided for @settingsScrollbarHidden.
  ///
  /// In en, this message translates to:
  /// **'Hide completely'**
  String get settingsScrollbarHidden;

  /// No description provided for @settingsScrollbarOnScroll.
  ///
  /// In en, this message translates to:
  /// **'Show while scrolling'**
  String get settingsScrollbarOnScroll;

  /// No description provided for @settingsScrollbarAlways.
  ///
  /// In en, this message translates to:
  /// **'Always show'**
  String get settingsScrollbarAlways;

  /// No description provided for @volumeKeysTitle.
  ///
  /// In en, this message translates to:
  /// **'Hold volume buttons'**
  String get volumeKeysTitle;

  /// No description provided for @volumeKeysMode.
  ///
  /// In en, this message translates to:
  /// **'Workaround mode'**
  String get volumeKeysMode;

  /// No description provided for @volumeKeysAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto: while the panel is visible'**
  String get volumeKeysAuto;

  /// No description provided for @volumeKeysTimed.
  ///
  /// In en, this message translates to:
  /// **'Timed pause'**
  String get volumeKeysTimed;

  /// No description provided for @volumeKeysRepeat.
  ///
  /// In en, this message translates to:
  /// **'Custom repeat'**
  String get volumeKeysRepeat;

  /// No description provided for @volumeKeysDuration.
  ///
  /// In en, this message translates to:
  /// **'Pause duration'**
  String get volumeKeysDuration;

  /// No description provided for @volumeKeysHelp.
  ///
  /// In en, this message translates to:
  /// **'On some Android TV and Google TV devices, accessibility key interception disrupts native volume repeat. This can affect every app while the service is enabled.\n\n“Auto: while the panel is visible” is the recommended default when enabling the remapper. Showing the indicator releases key filtering. After the selected pause, the window is checked: the pause extends while it is visible, up to one minute. If the window is unavailable, a timer is used.\n\n“Timed pause” restores filtering after the selected 3, 5, 10, 15 or 30 seconds following the last recognized panel appearance. Try it if Auto is unreliable; increase the duration if the pause is too short.\n\n“Custom repeat” adjusts volume until you release the button. It requires firmware to deliver both volume press and release events to the service. It cannot help if the events are unavailable; double steps may also occur. Use another mode if it behaves incorrectly.\n\nButton assignments and Home interception are temporarily unavailable during a pause. The first hold may change one step: release and hold again while the indicator is visible. “Disabled” restores native volume handling and preserves assignments. Your selected mode survives turning the remapper off and on.'**
  String get volumeKeysHelp;

  /// No description provided for @fileStorageSettingsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This firmware does not provide an all-files access screen. Use the external file browser or install a compatible file manager.'**
  String get fileStorageSettingsUnavailable;

  /// No description provided for @tileImageMode.
  ///
  /// In en, this message translates to:
  /// **'Tile image'**
  String get tileImageMode;

  /// No description provided for @tileBannerImageMode.
  ///
  /// In en, this message translates to:
  /// **'Apps with a banner'**
  String get tileBannerImageMode;

  /// No description provided for @tileIconImageMode.
  ///
  /// In en, this message translates to:
  /// **'Apps without a banner'**
  String get tileIconImageMode;

  /// No description provided for @tileImageContain.
  ///
  /// In en, this message translates to:
  /// **'Fit whole image'**
  String get tileImageContain;

  /// No description provided for @tileImageCover.
  ///
  /// In en, this message translates to:
  /// **'Fill with cropping'**
  String get tileImageCover;

  /// No description provided for @tileImageEdgeColor.
  ///
  /// In en, this message translates to:
  /// **'Fit with edge color'**
  String get tileImageEdgeColor;

  /// No description provided for @tileImageIcon.
  ///
  /// In en, this message translates to:
  /// **'Icon with edge color'**
  String get tileImageIcon;

  /// No description provided for @tileImageModeHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose modes separately for apps with and without banners. A mode applies when the tile shape crops the image or leaves empty margins. Fit the whole image, enlarge with cropping while preserving proportions, or fill the free area with the nearest edge color. Replacing the banner with an icon and its edge colors is available only for apps with a banner. The icon size setting is preserved.'**
  String get tileImageModeHelp;

  /// No description provided for @wallhavenWallpaperHint.
  ///
  /// In en, this message translates to:
  /// **'Random Wallhaven wallpapers matching your theme: SFW, 16:9, Full HD or higher. No account or API key needed. Updates run while the launcher is open; previous wallpapers are kept on failure.'**
  String get wallhavenWallpaperHint;

  /// No description provided for @renderCompatibilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Compatible graphics output'**
  String get renderCompatibilityTitle;

  /// No description provided for @renderCompatibilityAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Enabled automatically for this device'**
  String get renderCompatibilityAutomatic;

  /// No description provided for @renderCompatibilityApply.
  ///
  /// In en, this message translates to:
  /// **'Apply and restart launcher'**
  String get renderCompatibilityApply;

  /// No description provided for @renderCompatibilityFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read or apply the setting'**
  String get renderCompatibilityFailed;

  /// No description provided for @renderCompatibilityHelp.
  ///
  /// In en, this message translates to:
  /// **'Try this mode if the interface flickers with night dimming. It is enabled automatically on verified models. On other devices, the choice is saved only on this device and applies after restarting the launcher. It may increase graphics load.'**
  String get renderCompatibilityHelp;

  /// No description provided for @diagnosticsHubTitle.
  ///
  /// In en, this message translates to:
  /// **'Diagnostics'**
  String get diagnosticsHubTitle;

  /// No description provided for @tvCompatibilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Device compatibility check'**
  String get tvCompatibilityTitle;

  /// No description provided for @tvCompatibilityRun.
  ///
  /// In en, this message translates to:
  /// **'Run check'**
  String get tvCompatibilityRun;

  /// No description provided for @tvCompatibilityResults.
  ///
  /// In en, this message translates to:
  /// **'Compatibility check results'**
  String get tvCompatibilityResults;

  /// No description provided for @compatibilityReportDate.
  ///
  /// In en, this message translates to:
  /// **'Check date'**
  String get compatibilityReportDate;

  /// No description provided for @compatibilityLauncherVersion.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher version'**
  String get compatibilityLauncherVersion;

  /// No description provided for @diagnosticsExport.
  ///
  /// In en, this message translates to:
  /// **'Export report'**
  String get diagnosticsExport;

  /// No description provided for @diagnosticsCopyClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copy to clipboard'**
  String get diagnosticsCopyClipboard;

  /// No description provided for @diagnosticsSaveDisk.
  ///
  /// In en, this message translates to:
  /// **'Save to disk'**
  String get diagnosticsSaveDisk;

  /// No description provided for @tvCompatibilityHelp.
  ///
  /// In en, this message translates to:
  /// **'Reads device, firmware, permission and system capability metadata. No settings, packages or HOME are changed; ADB is not connected, and no apps or system screens are launched. Results describe availability reported by Android, not physical remote, HDMI or end-to-end operation. Export includes the model and full firmware identity for the device catalog, without serial number, IP, Wi-Fi networks, accounts or installed app lists. Nothing is sent automatically. The latest report stays in memory until you leave Diagnostics; running a new check replaces it.'**
  String get tvCompatibilityHelp;

  /// No description provided for @compatibilityAndroidTv.
  ///
  /// In en, this message translates to:
  /// **'Android TV support'**
  String get compatibilityAndroidTv;

  /// No description provided for @compatibilityAndroidVersion.
  ///
  /// In en, this message translates to:
  /// **'Android version'**
  String get compatibilityAndroidVersion;

  /// No description provided for @compatibilityHomeRegistered.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher registered as HOME'**
  String get compatibilityHomeRegistered;

  /// No description provided for @compatibilityDefaultHome.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher selected as home screen'**
  String get compatibilityDefaultHome;

  /// No description provided for @compatibilityHomeSelection.
  ///
  /// In en, this message translates to:
  /// **'HOME selection priority'**
  String get compatibilityHomeSelection;

  /// No description provided for @compatibilityOverlay.
  ///
  /// In en, this message translates to:
  /// **'Display over other apps'**
  String get compatibilityOverlay;

  /// No description provided for @compatibilityNotifications.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher notifications'**
  String get compatibilityNotifications;

  /// No description provided for @compatibilityNotificationListener.
  ///
  /// In en, this message translates to:
  /// **'Notification access'**
  String get compatibilityNotificationListener;

  /// No description provided for @compatibilityAccessibility.
  ///
  /// In en, this message translates to:
  /// **'Accessibility service'**
  String get compatibilityAccessibility;

  /// No description provided for @compatibilityWriteSettings.
  ///
  /// In en, this message translates to:
  /// **'Write system settings'**
  String get compatibilityWriteSettings;

  /// No description provided for @compatibilityUsageStats.
  ///
  /// In en, this message translates to:
  /// **'Usage statistics access'**
  String get compatibilityUsageStats;

  /// No description provided for @compatibilityWatchNext.
  ///
  /// In en, this message translates to:
  /// **'Watch Next access'**
  String get compatibilityWatchNext;

  /// No description provided for @compatibilityTvInputs.
  ///
  /// In en, this message translates to:
  /// **'System TV input list'**
  String get compatibilityTvInputs;

  /// No description provided for @compatibilityDocumentExport.
  ///
  /// In en, this message translates to:
  /// **'JSON export handler'**
  String get compatibilityDocumentExport;

  /// No description provided for @compatibilityScreensaverSelection.
  ///
  /// In en, this message translates to:
  /// **'System screensaver selection'**
  String get compatibilityScreensaverSelection;

  /// No description provided for @compatibilityAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available according to Android'**
  String get compatibilityAvailable;

  /// No description provided for @compatibilityNotGranted.
  ///
  /// In en, this message translates to:
  /// **'Permission not granted'**
  String get compatibilityNotGranted;

  /// No description provided for @compatibilityNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Not configured or list empty'**
  String get compatibilityNotConfigured;

  /// No description provided for @compatibilityRestricted.
  ///
  /// In en, this message translates to:
  /// **'System restriction detected'**
  String get compatibilityRestricted;

  /// No description provided for @compatibilityUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Support not detected'**
  String get compatibilityUnsupported;

  /// No description provided for @compatibilityUnknown.
  ///
  /// In en, this message translates to:
  /// **'Could not determine'**
  String get compatibilityUnknown;

  /// No description provided for @appArtworkBackground.
  ///
  /// In en, this message translates to:
  /// **'Selected app colours'**
  String get appArtworkBackground;

  /// No description provided for @appArtworkBackgroundHelp.
  ///
  /// In en, this message translates to:
  /// **'The focused app\'s banner or icon becomes a soft colour background. The selected gradient appears before an image is ready or if it cannot be read. Changes pause while the launcher is in the background. Your other wallpapers are kept.'**
  String get appArtworkBackgroundHelp;

  /// No description provided for @adbWifiOwnedTitle.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi belongs to the setup wizard'**
  String get adbWifiOwnedTitle;

  /// No description provided for @adbWifiOwned.
  ///
  /// In en, this message translates to:
  /// **'No changes made: a saved Wi-Fi network was created by the Google setup wizard. Disabling it may delete the network and disconnect the device.\n\n1. Make sure you know the Wi-Fi password.\n2. Open Android network settings, select that network and choose Forget network.\n3. Reconnect through the regular Android network settings.\n4. Return to CuteLauncher, check ADB and try disabling the built-in launcher again.\n\nIf this message returns, keep the built-in launcher enabled: the firmware may assign the network to the setup wizard again.'**
  String get adbWifiOwned;

  /// No description provided for @adbWifiUnknown.
  ///
  /// In en, this message translates to:
  /// **'Not changed: the owners of saved Wi-Fi networks could not be verified. Disabling the setup wizard is blocked to protect your connection. Check ADB and try again; some firmware does not provide this information.'**
  String get adbWifiUnknown;

  /// No description provided for @backgroundSource.
  ///
  /// In en, this message translates to:
  /// **'Background source'**
  String get backgroundSource;

  /// No description provided for @noAvailableCategories.
  ///
  /// In en, this message translates to:
  /// **'There are no sections available to add this app to.'**
  String get noAvailableCategories;

  /// No description provided for @redditWallpaperTheme.
  ///
  /// In en, this message translates to:
  /// **'Wallpaper theme'**
  String get redditWallpaperTheme;

  /// No description provided for @redditThemeAll.
  ///
  /// In en, this message translates to:
  /// **'Mixed'**
  String get redditThemeAll;

  /// No description provided for @redditThemeNature.
  ///
  /// In en, this message translates to:
  /// **'Nature'**
  String get redditThemeNature;

  /// No description provided for @redditThemeSpace.
  ///
  /// In en, this message translates to:
  /// **'Space'**
  String get redditThemeSpace;

  /// No description provided for @redditThemeCity.
  ///
  /// In en, this message translates to:
  /// **'Cities'**
  String get redditThemeCity;

  /// No description provided for @redditThemeMinimal.
  ///
  /// In en, this message translates to:
  /// **'Minimalism'**
  String get redditThemeMinimal;

  /// No description provided for @redditWallpaperResolution.
  ///
  /// In en, this message translates to:
  /// **'Minimum resolution'**
  String get redditWallpaperResolution;

  /// No description provided for @redditWallpaperHint.
  ///
  /// In en, this message translates to:
  /// **'Each successful refresh downloads a different landscape image from the selected Reddit community. Resolution is the minimum original size; images are not upscaled. Refresh runs while the launcher is open and resumes when you return. Adult content, videos and galleries are skipped. If Reddit blocks access or no matching image is found, the previous wallpaper remains.'**
  String get redditWallpaperHint;

  /// No description provided for @dialogCommandDetails.
  ///
  /// In en, this message translates to:
  /// **'Show ADB commands'**
  String get dialogCommandDetails;

  /// No description provided for @dialogAssign.
  ///
  /// In en, this message translates to:
  /// **'Assign'**
  String get dialogAssign;

  /// No description provided for @dialogApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get dialogApply;

  /// No description provided for @settingsValueNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get settingsValueNotSet;

  /// No description provided for @settingsMenuPosition.
  ///
  /// In en, this message translates to:
  /// **'Settings menu position'**
  String get settingsMenuPosition;

  /// No description provided for @settingsMenuLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get settingsMenuLeft;

  /// No description provided for @settingsMenuRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get settingsMenuRight;

  /// No description provided for @actionCompleted.
  ///
  /// In en, this message translates to:
  /// **'Action completed'**
  String get actionCompleted;

  /// No description provided for @showRepositoryQrCode.
  ///
  /// In en, this message translates to:
  /// **'Repository QR code'**
  String get showRepositoryQrCode;

  /// No description provided for @discussionQrCode.
  ///
  /// In en, this message translates to:
  /// **'4PDA discussion QR code'**
  String get discussionQrCode;

  /// No description provided for @resetSections.
  ///
  /// In en, this message translates to:
  /// **'Reset section settings'**
  String get resetSections;

  /// No description provided for @resetSectionsConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Restore default sections? Custom sections, spacers and Favorites contents will be removed.'**
  String get resetSectionsConfirmation;

  /// No description provided for @cardFocusMode.
  ///
  /// In en, this message translates to:
  /// **'Focus on return Home'**
  String get cardFocusMode;

  /// No description provided for @cardFocusRemember.
  ///
  /// In en, this message translates to:
  /// **'Keep selected card'**
  String get cardFocusRemember;

  /// No description provided for @cardFocusFirst.
  ///
  /// In en, this message translates to:
  /// **'First card'**
  String get cardFocusFirst;

  /// No description provided for @cardFocusSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings button'**
  String get cardFocusSettings;

  /// No description provided for @aboutFlauncher.
  ///
  /// In en, this message translates to:
  /// **'About CuteLauncher'**
  String get aboutFlauncher;

  /// No description provided for @addCategory.
  ///
  /// In en, this message translates to:
  /// **'Add category'**
  String get addCategory;

  /// No description provided for @addSection.
  ///
  /// In en, this message translates to:
  /// **'Add section'**
  String get addSection;

  /// No description provided for @alphabetical.
  ///
  /// In en, this message translates to:
  /// **'Alphabetical'**
  String get alphabetical;

  /// No description provided for @appCardHighlightAnimation.
  ///
  /// In en, this message translates to:
  /// **'Highlight outline pulse'**
  String get appCardHighlightAnimation;

  /// No description provided for @appInfo.
  ///
  /// In en, this message translates to:
  /// **'Application info'**
  String get appInfo;

  /// No description provided for @appKeyClick.
  ///
  /// In en, this message translates to:
  /// **'Key sounds'**
  String get appKeyClick;

  /// No description provided for @applications.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get applications;

  /// No description provided for @autoHideAppBar.
  ///
  /// In en, this message translates to:
  /// **'Automatically hide status bar'**
  String get autoHideAppBar;

  /// No description provided for @backButtonAction.
  ///
  /// In en, this message translates to:
  /// **'Back button action'**
  String get backButtonAction;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @columnCount.
  ///
  /// In en, this message translates to:
  /// **'Column count'**
  String get columnCount;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @dateAndTimeFormat.
  ///
  /// In en, this message translates to:
  /// **'Date and time format'**
  String get dateAndTimeFormat;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @dialogOptionBackButtonActionFirstFeedCard.
  ///
  /// In en, this message translates to:
  /// **'First card in current section'**
  String get dialogOptionBackButtonActionFirstFeedCard;

  /// No description provided for @dialogOptionBackButtonActionSectionStartThenUp.
  ///
  /// In en, this message translates to:
  /// **'First card, then up one section at a time'**
  String get dialogOptionBackButtonActionSectionStartThenUp;

  /// No description provided for @dialogOptionBackButtonActionDoNothing.
  ///
  /// In en, this message translates to:
  /// **'Do nothing'**
  String get dialogOptionBackButtonActionDoNothing;

  /// No description provided for @dialogOptionBackButtonActionShowScreensaver.
  ///
  /// In en, this message translates to:
  /// **'Show screensaver'**
  String get dialogOptionBackButtonActionShowScreensaver;

  /// No description provided for @dialogOptionBackButtonActionShowClock.
  ///
  /// In en, this message translates to:
  /// **'Show clock'**
  String get dialogOptionBackButtonActionShowClock;

  /// No description provided for @dialogTextNoFileExplorer.
  ///
  /// In en, this message translates to:
  /// **'Please install a file explorer in order to pick a picture.'**
  String get dialogTextNoFileExplorer;

  /// No description provided for @dialogTitleBackButtonAction.
  ///
  /// In en, this message translates to:
  /// **'Choose the back button action'**
  String get dialogTitleBackButtonAction;

  /// No description provided for @disambiguateCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'{title} (Category)'**
  String disambiguateCategoryTitle(String title);

  /// No description provided for @formattedDate.
  ///
  /// In en, this message translates to:
  /// **'Formatted date: {dateString}'**
  String formattedDate(String dateString);

  /// No description provided for @formattedTime.
  ///
  /// In en, this message translates to:
  /// **'Formatted time: {timeString}'**
  String formattedTime(String timeString);

  /// No description provided for @gradient.
  ///
  /// In en, this message translates to:
  /// **'Gradient'**
  String get gradient;

  /// No description provided for @favoriteApps.
  ///
  /// In en, this message translates to:
  /// **'Favorite Apps'**
  String get favoriteApps;

  /// No description provided for @grid.
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get grid;

  /// No description provided for @height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get height;

  /// No description provided for @hide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hide;

  /// No description provided for @hiddenApplications.
  ///
  /// In en, this message translates to:
  /// **'Hidden Apps'**
  String get hiddenApplications;

  /// No description provided for @launcherSections.
  ///
  /// In en, this message translates to:
  /// **'Sections'**
  String get launcherSections;

  /// No description provided for @layout.
  ///
  /// In en, this message translates to:
  /// **'Layout'**
  String get layout;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @manual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get manual;

  /// No description provided for @modifySection.
  ///
  /// In en, this message translates to:
  /// **'Modify section'**
  String get modifySection;

  /// No description provided for @mustNotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Must not be empty'**
  String get mustNotBeEmpty;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @newSection.
  ///
  /// In en, this message translates to:
  /// **'New section'**
  String get newSection;

  /// No description provided for @noDateFormatSpecified.
  ///
  /// In en, this message translates to:
  /// **'No date format specified'**
  String get noDateFormatSpecified;

  /// No description provided for @noTimeFormatSpecified.
  ///
  /// In en, this message translates to:
  /// **'No time format specified'**
  String get noTimeFormatSpecified;

  /// No description provided for @nonTvApplications.
  ///
  /// In en, this message translates to:
  /// **'Non-TV Apps'**
  String get nonTvApplications;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @orSelectFormatSpecifiers.
  ///
  /// In en, this message translates to:
  /// **'Or select format specifiers'**
  String get orSelectFormatSpecifiers;

  /// No description provided for @openImage.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get openImage;

  /// No description provided for @picture.
  ///
  /// In en, this message translates to:
  /// **'Local image or video'**
  String get picture;

  /// No description provided for @removeFrom.
  ///
  /// In en, this message translates to:
  /// **'Remove from {name}'**
  String removeFrom(String name);

  /// No description provided for @renameCategory.
  ///
  /// In en, this message translates to:
  /// **'Rename category'**
  String get renameCategory;

  /// No description provided for @reorder.
  ///
  /// In en, this message translates to:
  /// **'Reorder'**
  String get reorder;

  /// No description provided for @row.
  ///
  /// In en, this message translates to:
  /// **'Row'**
  String get row;

  /// No description provided for @rowHeight.
  ///
  /// In en, this message translates to:
  /// **'Row height'**
  String get rowHeight;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @spacer.
  ///
  /// In en, this message translates to:
  /// **'Spacer'**
  String get spacer;

  /// No description provided for @spacerMaxHeightRequirement.
  ///
  /// In en, this message translates to:
  /// **'Must be greater than 0 and less than or equal to 500'**
  String get spacerMaxHeightRequirement;

  /// No description provided for @statusBar.
  ///
  /// In en, this message translates to:
  /// **'Status bar'**
  String get statusBar;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @show.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get show;

  /// No description provided for @showCategoryTitles.
  ///
  /// In en, this message translates to:
  /// **'Show category titles'**
  String get showCategoryTitles;

  /// No description provided for @themes.
  ///
  /// In en, this message translates to:
  /// **'Themes'**
  String get themes;

  /// No description provided for @hideHighlightOutlineOnHomescreen.
  ///
  /// In en, this message translates to:
  /// **'Hide highlight outline on homescreen'**
  String get hideHighlightOutlineOnHomescreen;

  /// No description provided for @appSelectorTransitionAnimation.
  ///
  /// In en, this message translates to:
  /// **'Smooth highlight transitions'**
  String get appSelectorTransitionAnimation;

  /// No description provided for @sort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sort;

  /// No description provided for @systemSettings.
  ///
  /// In en, this message translates to:
  /// **'Android settings'**
  String get systemSettings;

  /// No description provided for @textAboutDialog.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher is an Android TV launcher based on LTvLauncher by LeanBitLab and FLauncher by Étienne Fesser.\n\nCuteLauncher by Kirill Shchetinnikov. GNU GPLv3.\nRepository: {repoUrl}.'**
  String textAboutDialog(String repoUrl);

  /// No description provided for @textEmptyCategory.
  ///
  /// In en, this message translates to:
  /// **'This section is empty. Press OK to manage sections.'**
  String get textEmptyCategory;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @titleStatusBarSettingsPage.
  ///
  /// In en, this message translates to:
  /// **'Choose what to display in the status bar'**
  String get titleStatusBarSettingsPage;

  /// No description provided for @tvApplications.
  ///
  /// In en, this message translates to:
  /// **'TV Apps'**
  String get tvApplications;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @typeInTheDateFormat.
  ///
  /// In en, this message translates to:
  /// **'Type in the date format'**
  String get typeInTheDateFormat;

  /// No description provided for @typeInTheHourFormat.
  ///
  /// In en, this message translates to:
  /// **'Type in the hour format'**
  String get typeInTheHourFormat;

  /// No description provided for @uninstall.
  ///
  /// In en, this message translates to:
  /// **'Uninstall'**
  String get uninstall;

  /// No description provided for @wallpaper.
  ///
  /// In en, this message translates to:
  /// **'Wallpaper'**
  String get wallpaper;

  /// No description provided for @withEllipsisAddTo.
  ///
  /// In en, this message translates to:
  /// **'Add to...'**
  String get withEllipsisAddTo;

  /// No description provided for @timeBasedWallpaper.
  ///
  /// In en, this message translates to:
  /// **'Day/Night image'**
  String get timeBasedWallpaper;

  /// No description provided for @pickDayWallpaper.
  ///
  /// In en, this message translates to:
  /// **'Choose day image'**
  String get pickDayWallpaper;

  /// No description provided for @pickNightWallpaper.
  ///
  /// In en, this message translates to:
  /// **'Choose night image'**
  String get pickNightWallpaper;

  /// No description provided for @accessibility.
  ///
  /// In en, this message translates to:
  /// **'Accessibility'**
  String get accessibility;

  /// No description provided for @defaultLauncherIsDefault.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher is the default launcher'**
  String get defaultLauncherIsDefault;

  /// No description provided for @defaultLauncherNotDefault.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher is not the default launcher'**
  String get defaultLauncherNotDefault;

  /// No description provided for @setAsDefaultLauncher.
  ///
  /// In en, this message translates to:
  /// **'Set as default launcher'**
  String get setAsDefaultLauncher;

  /// No description provided for @defaultLauncherDescription.
  ///
  /// In en, this message translates to:
  /// **'When set as the default launcher, the Home button will always return to CuteLauncher. The device will also boot directly into CuteLauncher.'**
  String get defaultLauncherDescription;

  /// No description provided for @inputs.
  ///
  /// In en, this message translates to:
  /// **'Inputs'**
  String get inputs;

  /// No description provided for @inputsUnavailableHint.
  ///
  /// In en, this message translates to:
  /// **'This device provides no available inputs. The switch is disabled and the icon is hidden. On a TV box, this option does not control the connected TV’s HDMI inputs.'**
  String get inputsUnavailableHint;

  /// No description provided for @inputSources.
  ///
  /// In en, this message translates to:
  /// **'Input Sources'**
  String get inputSources;

  /// No description provided for @backupAndRestore.
  ///
  /// In en, this message translates to:
  /// **'Backup & Restore'**
  String get backupAndRestore;

  /// No description provided for @exportBackup.
  ///
  /// In en, this message translates to:
  /// **'Export to file'**
  String get exportBackup;

  /// No description provided for @importBackup.
  ///
  /// In en, this message translates to:
  /// **'Import from file'**
  String get importBackup;

  /// No description provided for @exportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Backup exported successfully to {path}'**
  String exportSuccess(String path);

  /// No description provided for @importSuccess.
  ///
  /// In en, this message translates to:
  /// **'Backup imported successfully'**
  String get importSuccess;

  /// No description provided for @importConfirm.
  ///
  /// In en, this message translates to:
  /// **'Restore this backup? Its layout will replace the current layout. Settings missing from the backup or containing invalid values may revert to their defaults.'**
  String get importConfirm;

  /// No description provided for @importError.
  ///
  /// In en, this message translates to:
  /// **'Could not restore settings from the backup. Check the file and try again.'**
  String get importError;

  /// No description provided for @exportError.
  ///
  /// In en, this message translates to:
  /// **'Failed to export backup: {error}'**
  String exportError(String error);

  /// No description provided for @shareBackup.
  ///
  /// In en, this message translates to:
  /// **'Share Backup'**
  String get shareBackup;

  /// No description provided for @shareBackupDescription.
  ///
  /// In en, this message translates to:
  /// **'Share backup with other devices on local network'**
  String get shareBackupDescription;

  /// No description provided for @stopSharing.
  ///
  /// In en, this message translates to:
  /// **'Stop Sharing'**
  String get stopSharing;

  /// No description provided for @localNetworkSharingActive.
  ///
  /// In en, this message translates to:
  /// **'Local network sharing is active!'**
  String get localNetworkSharingActive;

  /// No description provided for @localNetworkSharingInstructions.
  ///
  /// In en, this message translates to:
  /// **'Connect another device to the same Wi-Fi network and open the following URL in a web browser:'**
  String get localNetworkSharingInstructions;

  /// No description provided for @localNetworkSharingDetails.
  ///
  /// In en, this message translates to:
  /// **'Here you can download your device’s settings and layout or upload a backup file back to this device.'**
  String get localNetworkSharingDetails;

  /// No description provided for @failedToStartServer.
  ///
  /// In en, this message translates to:
  /// **'Failed to start sharing server: {error}'**
  String failedToStartServer(String error);

  /// No description provided for @notificationBell.
  ///
  /// In en, this message translates to:
  /// **'Notification icon'**
  String get notificationBell;

  /// No description provided for @autoHideNotificationBell.
  ///
  /// In en, this message translates to:
  /// **'Hide icon when there are no notifications'**
  String get autoHideNotificationBell;

  /// No description provided for @continueWatching.
  ///
  /// In en, this message translates to:
  /// **'Continue Watching'**
  String get continueWatching;

  /// No description provided for @showContinueWatchingOnHome.
  ///
  /// In en, this message translates to:
  /// **'Show Continue Watching on Home'**
  String get showContinueWatchingOnHome;

  /// No description provided for @permissionDeniedContinueWatching.
  ///
  /// In en, this message translates to:
  /// **'Permission required to show Continue Watching'**
  String get permissionDeniedContinueWatching;

  /// No description provided for @interface.
  ///
  /// In en, this message translates to:
  /// **'Interface'**
  String get interface;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @accentColor.
  ///
  /// In en, this message translates to:
  /// **'Accent Color'**
  String get accentColor;

  /// No description provided for @miscellaneous.
  ///
  /// In en, this message translates to:
  /// **'Miscellaneous'**
  String get miscellaneous;

  /// No description provided for @brightnessScheduler.
  ///
  /// In en, this message translates to:
  /// **'Brightness Scheduler'**
  String get brightnessScheduler;

  /// No description provided for @screensaverSettings.
  ///
  /// In en, this message translates to:
  /// **'Choose screensaver in Android TV'**
  String get screensaverSettings;

  /// No description provided for @screensaverClockStyle.
  ///
  /// In en, this message translates to:
  /// **'Screensaver Clock Style'**
  String get screensaverClockStyle;

  /// No description provided for @dataUsagePeriod.
  ///
  /// In en, this message translates to:
  /// **'Traffic counting period'**
  String get dataUsagePeriod;

  /// No description provided for @notificationAccess.
  ///
  /// In en, this message translates to:
  /// **'Notification Access'**
  String get notificationAccess;

  /// No description provided for @granted.
  ///
  /// In en, this message translates to:
  /// **'Granted'**
  String get granted;

  /// No description provided for @permissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Permission Required'**
  String get permissionRequired;

  /// No description provided for @systemWidePopupAlert.
  ///
  /// In en, this message translates to:
  /// **'System-wide Popup Alert'**
  String get systemWidePopupAlert;

  /// No description provided for @overlayPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Overlay Permission Required'**
  String get overlayPermissionRequired;

  /// No description provided for @enabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get enabled;

  /// No description provided for @disabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get disabled;

  /// No description provided for @showAppNamesBelowIcons.
  ///
  /// In en, this message translates to:
  /// **'Show app labels'**
  String get showAppNamesBelowIcons;

  /// No description provided for @dataUsage.
  ///
  /// In en, this message translates to:
  /// **'Data Usage'**
  String get dataUsage;

  /// No description provided for @networkIndicator.
  ///
  /// In en, this message translates to:
  /// **'Network Indicator'**
  String get networkIndicator;

  /// No description provided for @homeButtonFix.
  ///
  /// In en, this message translates to:
  /// **'Home button'**
  String get homeButtonFix;

  /// No description provided for @startOnBoot.
  ///
  /// In en, this message translates to:
  /// **'Start when the device turns on'**
  String get startOnBoot;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get appLanguage;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get systemDefault;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @spanish.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get spanish;

  /// No description provided for @ukrainian.
  ///
  /// In en, this message translates to:
  /// **'Ukrainian'**
  String get ukrainian;

  /// No description provided for @chinese.
  ///
  /// In en, this message translates to:
  /// **'Chinese'**
  String get chinese;

  /// No description provided for @french.
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get french;

  /// No description provided for @german.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get german;

  /// No description provided for @japanese.
  ///
  /// In en, this message translates to:
  /// **'Japanese'**
  String get japanese;

  /// No description provided for @portuguese.
  ///
  /// In en, this message translates to:
  /// **'Portuguese'**
  String get portuguese;

  /// No description provided for @russian.
  ///
  /// In en, this message translates to:
  /// **'Russian'**
  String get russian;

  /// No description provided for @italian.
  ///
  /// In en, this message translates to:
  /// **'Italian'**
  String get italian;

  /// No description provided for @hindi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get hindi;

  /// No description provided for @korean.
  ///
  /// In en, this message translates to:
  /// **'Korean'**
  String get korean;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @turkish.
  ///
  /// In en, this message translates to:
  /// **'Turkish'**
  String get turkish;

  /// No description provided for @hidePersistentNotifications.
  ///
  /// In en, this message translates to:
  /// **'Hide Persistent Notifications'**
  String get hidePersistentNotifications;

  /// No description provided for @hidePersistentNotificationsDesc.
  ///
  /// In en, this message translates to:
  /// **'Hide ongoing background service and system notifications'**
  String get hidePersistentNotificationsDesc;

  /// No description provided for @blockedNotificationApps.
  ///
  /// In en, this message translates to:
  /// **'Block notifications from apps'**
  String get blockedNotificationApps;

  /// No description provided for @blockAppNotifications.
  ///
  /// In en, this message translates to:
  /// **'Block Notifications'**
  String get blockAppNotifications;

  /// No description provided for @unblockAppNotifications.
  ///
  /// In en, this message translates to:
  /// **'Unblock Notifications'**
  String get unblockAppNotifications;

  /// No description provided for @noBlockedApps.
  ///
  /// In en, this message translates to:
  /// **'No blocked apps'**
  String get noBlockedApps;

  /// No description provided for @persistentNotification.
  ///
  /// In en, this message translates to:
  /// **'Persistent'**
  String get persistentNotification;

  /// No description provided for @unblockAll.
  ///
  /// In en, this message translates to:
  /// **'Unblock All'**
  String get unblockAll;

  /// No description provided for @weather.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get weather;

  /// No description provided for @showWeatherWarnings.
  ///
  /// In en, this message translates to:
  /// **'Show Weather & Rain Warnings'**
  String get showWeatherWarnings;

  /// No description provided for @temperatureUnit.
  ///
  /// In en, this message translates to:
  /// **'Temperature Unit'**
  String get temperatureUnit;

  /// No description provided for @celsius.
  ///
  /// In en, this message translates to:
  /// **'Celsius (°C)'**
  String get celsius;

  /// No description provided for @fahrenheit.
  ///
  /// In en, this message translates to:
  /// **'Fahrenheit (°F)'**
  String get fahrenheit;

  /// No description provided for @breezyWeatherSetupHint.
  ///
  /// In en, this message translates to:
  /// **'Install Breezy Weather and enable \'Local data sharing\' / \'Gadgetbridge\' in its settings to see weather and rain warnings.'**
  String get breezyWeatherSetupHint;

  /// No description provided for @displayAndScreensaver.
  ///
  /// In en, this message translates to:
  /// **'Night mode and brightness'**
  String get displayAndScreensaver;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @continueWatchingDescription.
  ///
  /// In en, this message translates to:
  /// **'Show recently watched movies and TV shows from supported apps on your home screen'**
  String get continueWatchingDescription;

  /// No description provided for @continueWatchingPermissionDesc.
  ///
  /// In en, this message translates to:
  /// **'Special permission is required to read watch history from TV apps. You can grant it using the button below or via ADB:'**
  String get continueWatchingPermissionDesc;

  /// No description provided for @requestPermission.
  ///
  /// In en, this message translates to:
  /// **'Request Permission'**
  String get requestPermission;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @openApp.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openApp;

  /// No description provided for @notificationOptions.
  ///
  /// In en, this message translates to:
  /// **'Notification Options'**
  String get notificationOptions;

  /// No description provided for @noBlockedAppsDesc.
  ///
  /// In en, this message translates to:
  /// **'All applications are currently allowed to show notifications'**
  String get noBlockedAppsDesc;

  /// No description provided for @notificationsAllowed.
  ///
  /// In en, this message translates to:
  /// **'Notifications Allowed'**
  String get notificationsAllowed;

  /// No description provided for @notificationsBlocked.
  ///
  /// In en, this message translates to:
  /// **'Notifications Blocked'**
  String get notificationsBlocked;

  /// No description provided for @dpadDismissHint.
  ///
  /// In en, this message translates to:
  /// **'◄ — dismiss · OK — options · ► — block app'**
  String get dpadDismissHint;

  /// No description provided for @watchNextDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not remove the item from Continue Watching. Try again.'**
  String get watchNextDeleteError;

  /// No description provided for @hideLauncherTile.
  ///
  /// In en, this message translates to:
  /// **'Hide CuteLauncher in the app grid'**
  String get hideLauncherTile;

  /// No description provided for @hideAndroidSettingsTile.
  ///
  /// In en, this message translates to:
  /// **'Hide Android settings in app tiles'**
  String get hideAndroidSettingsTile;

  /// No description provided for @animateTileReordering.
  ///
  /// In en, this message translates to:
  /// **'Animate tile reordering'**
  String get animateTileReordering;

  /// No description provided for @imageInputRejected.
  ///
  /// In en, this message translates to:
  /// **'This image is damaged or too large (maximum 8 MiB and 48 megapixels). Choose another image.'**
  String get imageInputRejected;

  /// No description provided for @memoryAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced diagnostics'**
  String get memoryAdvanced;

  /// No description provided for @memoryLauncherTitle.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher memory'**
  String get memoryLauncherTitle;

  /// No description provided for @memoryUsage.
  ///
  /// In en, this message translates to:
  /// **'Memory usage'**
  String get memoryUsage;

  /// No description provided for @memoryChange.
  ///
  /// In en, this message translates to:
  /// **'{delta} since the previous measurement'**
  String memoryChange(String delta);

  /// No description provided for @memoryCacheFiles.
  ///
  /// In en, this message translates to:
  /// **'Image files in memory'**
  String get memoryCacheFiles;

  /// No description provided for @memoryCacheEntries.
  ///
  /// In en, this message translates to:
  /// **'Items: {count}'**
  String memoryCacheEntries(int count);

  /// No description provided for @memoryCacheResult.
  ///
  /// In en, this message translates to:
  /// **'Image caches: {before} → {after}'**
  String memoryCacheResult(String before, String after);

  /// No description provided for @memoryStale.
  ///
  /// In en, this message translates to:
  /// **'Could not update memory. The previous measurement is shown.'**
  String get memoryStale;

  /// No description provided for @memoryTechnical.
  ///
  /// In en, this message translates to:
  /// **'Technical details'**
  String get memoryTechnical;

  /// No description provided for @memoryObserve.
  ///
  /// In en, this message translates to:
  /// **'Memory observation'**
  String get memoryObserve;

  /// No description provided for @memoryObserveStart.
  ///
  /// In en, this message translates to:
  /// **'Observe for 1 minute'**
  String get memoryObserveStart;

  /// No description provided for @memoryObserveStop.
  ///
  /// In en, this message translates to:
  /// **'Stop observation'**
  String get memoryObserveStop;

  /// No description provided for @memoryObserveRunning.
  ///
  /// In en, this message translates to:
  /// **'Recording · up to 1 minute'**
  String get memoryObserveRunning;

  /// No description provided for @memoryObserveFinished.
  ///
  /// In en, this message translates to:
  /// **'Recording stopped'**
  String get memoryObserveFinished;

  /// No description provided for @memoryObserveEmpty.
  ///
  /// In en, this message translates to:
  /// **'No measurements recorded'**
  String get memoryObserveEmpty;

  /// No description provided for @memorySeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String memorySeconds(num seconds);

  /// No description provided for @memoryReadingHelp.
  ///
  /// In en, this message translates to:
  /// **'Understanding the measurements'**
  String get memoryReadingHelp;

  /// No description provided for @memorySaverHelp.
  ///
  /// In en, this message translates to:
  /// **'What memory saving changes'**
  String get memorySaverHelp;

  /// No description provided for @memorySaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save memory saving mode. Try again.'**
  String get memorySaveFailed;

  /// No description provided for @memoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Memory'**
  String get memoryTitle;

  /// No description provided for @memoryRefresh.
  ///
  /// In en, this message translates to:
  /// **'Measure memory'**
  String get memoryRefresh;

  /// No description provided for @memoryMeasuring.
  ///
  /// In en, this message translates to:
  /// **'Measuring…'**
  String get memoryMeasuring;

  /// No description provided for @memoryClear.
  ///
  /// In en, this message translates to:
  /// **'Clear image caches'**
  String get memoryClear;

  /// No description provided for @memorySaver.
  ///
  /// In en, this message translates to:
  /// **'Memory saving'**
  String get memorySaver;

  /// No description provided for @memorySaverDescription.
  ///
  /// In en, this message translates to:
  /// **'Memory saving mode:\n\n• Reduces image caches and the poster preload window.\n• Disables tile, panel and wallpaper background blur, and outline pulsing.\n• Limits shadows on unfocused tiles.\n• Clears caches when the app goes into the background.\n• After 6 seconds in the background, the Home screen is unloaded from memory. Tiles reload when you return.\n\nThese effects are unavailable in settings while memory saving is enabled. Their saved values return when the mode is disabled. Images may reload more often.'**
  String get memorySaverDescription;

  /// No description provided for @memoryPss.
  ///
  /// In en, this message translates to:
  /// **'Process share (PSS)'**
  String get memoryPss;

  /// No description provided for @memoryRss.
  ///
  /// In en, this message translates to:
  /// **'Resident process memory (RSS)'**
  String get memoryRss;

  /// No description provided for @memoryEncodedCache.
  ///
  /// In en, this message translates to:
  /// **'Cached image files'**
  String get memoryEncodedCache;

  /// No description provided for @memoryDecodedCache.
  ///
  /// In en, this message translates to:
  /// **'Cached decoded images'**
  String get memoryDecodedCache;

  /// No description provided for @memoryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get memoryUnavailable;

  /// No description provided for @memoryUnit.
  ///
  /// In en, this message translates to:
  /// **'MiB'**
  String get memoryUnit;

  /// No description provided for @memoryMeasuredAt.
  ///
  /// In en, this message translates to:
  /// **'Measured at'**
  String get memoryMeasuredAt;

  /// No description provided for @memoryExplanation.
  ///
  /// In en, this message translates to:
  /// **'PSS and RSS overlap: do not add them together. Cache sizes are part of app memory and do not describe all memory held by active images. Clearing caches keeps your settings and files; images load again when needed. Android may return memory later. RSS here comes from the kernel and PSS from Android; they may account for graphics memory differently.'**
  String get memoryExplanation;

  /// No description provided for @memoryRecommendations.
  ///
  /// In en, this message translates to:
  /// **'For less memory, enable saving, show fewer Continue watching cards and use smaller wallpapers or a gradient.'**
  String get memoryRecommendations;

  /// No description provided for @memoryMeasurementFailed.
  ///
  /// In en, this message translates to:
  /// **'Process measurement is unavailable. Cache information is still shown.'**
  String get memoryMeasurementFailed;

  /// No description provided for @addToCategory.
  ///
  /// In en, this message translates to:
  /// **'Add to Category'**
  String get addToCategory;

  /// No description provided for @addToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to Fav'**
  String get addToFavorites;

  /// No description provided for @removeFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Remove from Fav'**
  String get removeFromFavorites;

  /// No description provided for @setCustomBanner.
  ///
  /// In en, this message translates to:
  /// **'Set Custom Banner'**
  String get setCustomBanner;

  /// No description provided for @clearCustomBanner.
  ///
  /// In en, this message translates to:
  /// **'Clear Custom Banner'**
  String get clearCustomBanner;

  /// No description provided for @bannerSetFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not set the banner. Check access to the image and select the file again.'**
  String get bannerSetFailed;

  /// No description provided for @bannerClearFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not remove the custom banner. Try again.'**
  String get bannerClearFailed;

  /// No description provided for @grantUsagePermission.
  ///
  /// In en, this message translates to:
  /// **'Grant Usage Permission'**
  String get grantUsagePermission;

  /// No description provided for @removeFromContinueWatching.
  ///
  /// In en, this message translates to:
  /// **'Remove from Continue Watching'**
  String get removeFromContinueWatching;

  /// No description provided for @hideAllFromApp.
  ///
  /// In en, this message translates to:
  /// **'Hide all from {appName}'**
  String hideAllFromApp(String appName);

  /// No description provided for @playResume.
  ///
  /// In en, this message translates to:
  /// **'Play / Resume'**
  String get playResume;

  /// No description provided for @openNamedApp.
  ///
  /// In en, this message translates to:
  /// **'Open {appName}'**
  String openNamedApp(String appName);

  /// No description provided for @selectedAccent.
  ///
  /// In en, this message translates to:
  /// **'Selected Accent'**
  String get selectedAccent;

  /// No description provided for @homeButtonFixHint.
  ///
  /// In en, this message translates to:
  /// **'If you are using Google TV, enable \"Home Button Fix\" under Accessibility settings to make the Home button open this launcher.'**
  String get homeButtonFixHint;

  /// No description provided for @accessibilityPermission.
  ///
  /// In en, this message translates to:
  /// **'Accessibility Permission'**
  String get accessibilityPermission;

  /// No description provided for @shareFailed.
  ///
  /// In en, this message translates to:
  /// **'Share Failed'**
  String get shareFailed;

  /// No description provided for @shareBackupError.
  ///
  /// In en, this message translates to:
  /// **'Failed to share backup: {error}'**
  String shareBackupError(String error);

  /// No description provided for @exportComplete.
  ///
  /// In en, this message translates to:
  /// **'Export Success'**
  String get exportComplete;

  /// No description provided for @exportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the backup. Check folder access and available storage.'**
  String get exportFailed;

  /// No description provided for @backupLoadError.
  ///
  /// In en, this message translates to:
  /// **'Error loading backups: {error}'**
  String backupLoadError(String error);

  /// No description provided for @noBackupFiles.
  ///
  /// In en, this message translates to:
  /// **'No backup files found.'**
  String get noBackupFiles;

  /// No description provided for @importComplete.
  ///
  /// In en, this message translates to:
  /// **'Import Success'**
  String get importComplete;

  /// No description provided for @importFailed.
  ///
  /// In en, this message translates to:
  /// **'Import Failed'**
  String get importFailed;

  /// No description provided for @importAction.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importAction;

  /// No description provided for @continueWatchingApps.
  ///
  /// In en, this message translates to:
  /// **'Continue Watching Apps'**
  String get continueWatchingApps;

  /// No description provided for @blockedContinueWatching.
  ///
  /// In en, this message translates to:
  /// **'Blocked from Continue Watching'**
  String get blockedContinueWatching;

  /// No description provided for @allAppsCanContinueWatching.
  ///
  /// In en, this message translates to:
  /// **'All supported apps can show items in Continue Watching.'**
  String get allAppsCanContinueWatching;

  /// No description provided for @unblockApp.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get unblockApp;

  /// No description provided for @unblockAllApps.
  ///
  /// In en, this message translates to:
  /// **'Unblock All Apps'**
  String get unblockAllApps;

  /// No description provided for @appsWithContinueWatching.
  ///
  /// In en, this message translates to:
  /// **'Apps with Continue Watching'**
  String get appsWithContinueWatching;

  /// No description provided for @watchNextAppsHint.
  ///
  /// In en, this message translates to:
  /// **'Apps currently providing Watch Next items on your home screen'**
  String get watchNextAppsHint;

  /// No description provided for @noWatchNextApps.
  ///
  /// In en, this message translates to:
  /// **'No apps are currently providing Continue Watching items.\nWhen supported apps (such as SmartTube or streaming services) add items, they will appear here.'**
  String get noWatchNextApps;

  /// No description provided for @allInstalledApps.
  ///
  /// In en, this message translates to:
  /// **'All Installed Apps'**
  String get allInstalledApps;

  /// No description provided for @blockWatchNextHint.
  ///
  /// In en, this message translates to:
  /// **'Toggle off to block any app from adding items to Continue Watching'**
  String get blockWatchNextHint;

  /// No description provided for @cardSize.
  ///
  /// In en, this message translates to:
  /// **'Card Size'**
  String get cardSize;

  /// No description provided for @maximumItems.
  ///
  /// In en, this message translates to:
  /// **'Maximum Items'**
  String get maximumItems;

  /// No description provided for @playbackProgressBar.
  ///
  /// In en, this message translates to:
  /// **'Playback Progress Bar'**
  String get playbackProgressBar;

  /// No description provided for @playbackPercentage.
  ///
  /// In en, this message translates to:
  /// **'Playback Percentage'**
  String get playbackPercentage;

  /// No description provided for @episodeVideoDetails.
  ///
  /// In en, this message translates to:
  /// **'Episode & Video Details'**
  String get episodeVideoDetails;

  /// No description provided for @restoreHiddenPrograms.
  ///
  /// In en, this message translates to:
  /// **'Restore Hidden Programs'**
  String get restoreHiddenPrograms;

  /// No description provided for @allHiddenProgramsRestored.
  ///
  /// In en, this message translates to:
  /// **'All hidden programs restored'**
  String get allHiddenProgramsRestored;

  /// No description provided for @watchNextAccessAdb.
  ///
  /// In en, this message translates to:
  /// **'Watch Next Access (ADB Required)'**
  String get watchNextAccessAdb;

  /// No description provided for @supportLtvLauncher.
  ///
  /// In en, this message translates to:
  /// **'Support LTvLauncher'**
  String get supportLtvLauncher;

  /// No description provided for @scanToDonate.
  ///
  /// In en, this message translates to:
  /// **'Scan with your phone camera to donate:'**
  String get scanToDonate;

  /// No description provided for @openInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in Browser'**
  String get openInBrowser;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @launcherAuthor.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher by Kirill Shchetinnikov'**
  String get launcherAuthor;

  /// No description provided for @launcherCredits.
  ///
  /// In en, this message translates to:
  /// **'Android TV launcher based on LTvLauncher by LeanBitLab and FLauncher by Étienne Fesser. Licensed under GNU GPLv3.'**
  String get launcherCredits;

  /// No description provided for @projectCredits.
  ///
  /// In en, this message translates to:
  /// **'Project & Credits'**
  String get projectCredits;

  /// No description provided for @launcherRepository.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher Repository'**
  String get launcherRepository;

  /// No description provided for @originalProject.
  ///
  /// In en, this message translates to:
  /// **'Original project: LTvLauncher'**
  String get originalProject;

  /// No description provided for @noInputsDetected.
  ///
  /// In en, this message translates to:
  /// **'No inputs detected'**
  String get noInputsDetected;

  /// No description provided for @reorderSectionsHint.
  ///
  /// In en, this message translates to:
  /// **'▲ / ▼ — select a section · OK — open · ◄ / ► — start moving'**
  String get reorderSectionsHint;

  /// No description provided for @customName.
  ///
  /// In en, this message translates to:
  /// **'Custom Name'**
  String get customName;

  /// No description provided for @mostUsed.
  ///
  /// In en, this message translates to:
  /// **'Launch frequency'**
  String get mostUsed;

  /// No description provided for @lastUsed.
  ///
  /// In en, this message translates to:
  /// **'Last Used'**
  String get lastUsed;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// No description provided for @allCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'All caught up!'**
  String get allCaughtUp;

  /// No description provided for @notificationAccessAdb.
  ///
  /// In en, this message translates to:
  /// **'Notification Access (ADB Required)'**
  String get notificationAccessAdb;

  /// No description provided for @openAppInfo.
  ///
  /// In en, this message translates to:
  /// **'Open App Info'**
  String get openAppInfo;

  /// No description provided for @overlayPermission.
  ///
  /// In en, this message translates to:
  /// **'Overlay Permission'**
  String get overlayPermission;

  /// No description provided for @clockMinimal.
  ///
  /// In en, this message translates to:
  /// **'Minimal'**
  String get clockMinimal;

  /// No description provided for @clockMinimalDescription.
  ///
  /// In en, this message translates to:
  /// **'Thin, elegant font (Default)'**
  String get clockMinimalDescription;

  /// No description provided for @clockBold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get clockBold;

  /// No description provided for @clockBoldDescription.
  ///
  /// In en, this message translates to:
  /// **'Thick, highly visible font'**
  String get clockBoldDescription;

  /// No description provided for @clockRetro.
  ///
  /// In en, this message translates to:
  /// **'Retro'**
  String get clockRetro;

  /// No description provided for @clockRetroDescription.
  ///
  /// In en, this message translates to:
  /// **'Monospaced, retro terminal style'**
  String get clockRetroDescription;

  /// No description provided for @clockElegant.
  ///
  /// In en, this message translates to:
  /// **'Elegant'**
  String get clockElegant;

  /// No description provided for @clockElegantDescription.
  ///
  /// In en, this message translates to:
  /// **'Classic serif typeface'**
  String get clockElegantDescription;

  /// No description provided for @clockNeon.
  ///
  /// In en, this message translates to:
  /// **'Neon'**
  String get clockNeon;

  /// No description provided for @clockNeonDescription.
  ///
  /// In en, this message translates to:
  /// **'Ultra-thin, glowing style'**
  String get clockNeonDescription;

  /// No description provided for @clockPixel.
  ///
  /// In en, this message translates to:
  /// **'Pixel'**
  String get clockPixel;

  /// No description provided for @clockPixelDescription.
  ///
  /// In en, this message translates to:
  /// **'Bold monospaced, arcade feel'**
  String get clockPixelDescription;

  /// No description provided for @clockDigital.
  ///
  /// In en, this message translates to:
  /// **'Digital'**
  String get clockDigital;

  /// No description provided for @clockDigitalDescription.
  ///
  /// In en, this message translates to:
  /// **'Clean monospaced display'**
  String get clockDigitalDescription;

  /// No description provided for @themeDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get themeDefault;

  /// No description provided for @themePremium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get themePremium;

  /// No description provided for @themeClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get themeClassic;

  /// No description provided for @themeCapsule.
  ///
  /// In en, this message translates to:
  /// **'Capsule'**
  String get themeCapsule;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @actionCancelled.
  ///
  /// In en, this message translates to:
  /// **'Action cancelled'**
  String get actionCancelled;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @accessibilityGuide.
  ///
  /// In en, this message translates to:
  /// **'Open the device settings manually, then Accessibility → CuteLauncher Home Button Fix, and enable the service. The location and name of this menu depend on your device manufacturer.'**
  String get accessibilityGuide;

  /// No description provided for @notificationPermissionGuide.
  ///
  /// In en, this message translates to:
  /// **'The notification access settings could not be opened on this device. Allowing outgoing notifications in App Info does not grant access to notifications from other apps.\n\nConnect your device via ADB and run:'**
  String get notificationPermissionGuide;

  /// No description provided for @overlayPermissionGuide.
  ///
  /// In en, this message translates to:
  /// **'The overlay permission settings could not be opened automatically.\n\nTo enable popups over other apps, connect your device via ADB and run:'**
  String get overlayPermissionGuide;

  /// No description provided for @watchNextPermissionGuide.
  ///
  /// In en, this message translates to:
  /// **'To read Continue Watching cards from other apps, Android TV requires READ_WRITE_WATCH_NEXT_PROGRAMS.\n\nConnect your device via ADB and run:'**
  String get watchNextPermissionGuide;

  /// No description provided for @watchNextAccess.
  ///
  /// In en, this message translates to:
  /// **'Continue Watching access'**
  String get watchNextAccess;

  /// No description provided for @itemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String itemsCount(int count);

  /// No description provided for @displayUpToItems.
  ///
  /// In en, this message translates to:
  /// **'Display up to {count} recent items'**
  String displayUpToItems(int count);

  /// No description provided for @unlimitedItems.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get unlimitedItems;

  /// No description provided for @allAvailableItems.
  ///
  /// In en, this message translates to:
  /// **'Display all available items'**
  String get allAvailableItems;

  /// No description provided for @defaultOption.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get defaultOption;

  /// No description provided for @manage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get manage;

  /// No description provided for @blockedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} blocked'**
  String blockedCount(int count);

  /// No description provided for @hiddenCount.
  ///
  /// In en, this message translates to:
  /// **'{count} hidden'**
  String hiddenCount(int count);

  /// No description provided for @blockedWatchNextCount.
  ///
  /// In en, this message translates to:
  /// **'Blocked from Continue Watching ({count})'**
  String blockedWatchNextCount(int count);

  /// No description provided for @sizeExtraSmall.
  ///
  /// In en, this message translates to:
  /// **'Extra Small'**
  String get sizeExtraSmall;

  /// No description provided for @sizeVerySmall.
  ///
  /// In en, this message translates to:
  /// **'Very Small'**
  String get sizeVerySmall;

  /// No description provided for @sizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get sizeSmall;

  /// No description provided for @sizeCompact.
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get sizeCompact;

  /// No description provided for @sizeMediumSmall.
  ///
  /// In en, this message translates to:
  /// **'Medium Small'**
  String get sizeMediumSmall;

  /// No description provided for @sizeMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get sizeMedium;

  /// No description provided for @sizeStandardDefault.
  ///
  /// In en, this message translates to:
  /// **'Standard (Default)'**
  String get sizeStandardDefault;

  /// No description provided for @sizeMediumLarge.
  ///
  /// In en, this message translates to:
  /// **'Medium Large'**
  String get sizeMediumLarge;

  /// No description provided for @sizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get sizeLarge;

  /// No description provided for @sizeVeryLarge.
  ///
  /// In en, this message translates to:
  /// **'Very Large'**
  String get sizeVeryLarge;

  /// No description provided for @sizeExtraLarge.
  ///
  /// In en, this message translates to:
  /// **'Extra Large'**
  String get sizeExtraLarge;

  /// No description provided for @sizeHuge.
  ///
  /// In en, this message translates to:
  /// **'Huge'**
  String get sizeHuge;

  /// No description provided for @tvApps.
  ///
  /// In en, this message translates to:
  /// **'TV Apps'**
  String get tvApps;

  /// No description provided for @nonTvApps.
  ///
  /// In en, this message translates to:
  /// **'Non-TV Apps'**
  String get nonTvApps;

  /// No description provided for @moviesShows.
  ///
  /// In en, this message translates to:
  /// **'Movies & Shows'**
  String get moviesShows;

  /// No description provided for @music.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get music;

  /// No description provided for @games.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get games;

  /// No description provided for @entertainment.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get entertainment;

  /// No description provided for @liveTv.
  ///
  /// In en, this message translates to:
  /// **'Live TV'**
  String get liveTv;

  /// No description provided for @sports.
  ///
  /// In en, this message translates to:
  /// **'Sports'**
  String get sports;

  /// No description provided for @news.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get news;

  /// No description provided for @tools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get tools;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @customSectionName.
  ///
  /// In en, this message translates to:
  /// **'Custom...'**
  String get customSectionName;

  /// No description provided for @selectSectionName.
  ///
  /// In en, this message translates to:
  /// **'Select a name'**
  String get selectSectionName;

  /// No description provided for @weeklyUsage.
  ///
  /// In en, this message translates to:
  /// **'Weekly: '**
  String get weeklyUsage;

  /// No description provided for @monthlyUsage.
  ///
  /// In en, this message translates to:
  /// **'Monthly: '**
  String get monthlyUsage;

  /// No description provided for @dailyUsage.
  ///
  /// In en, this message translates to:
  /// **'Daily: '**
  String get dailyUsage;

  /// No description provided for @appError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get appError;

  /// No description provided for @weatherRain.
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get weatherRain;

  /// No description provided for @weatherSnow.
  ///
  /// In en, this message translates to:
  /// **'Snow'**
  String get weatherSnow;

  /// No description provided for @weatherStorm.
  ///
  /// In en, this message translates to:
  /// **'Storm'**
  String get weatherStorm;

  /// No description provided for @weatherToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get weatherToday;

  /// No description provided for @weatherTomorrow.
  ///
  /// In en, this message translates to:
  /// **'tomorrow'**
  String get weatherTomorrow;

  /// No description provided for @weatherOnDay.
  ///
  /// In en, this message translates to:
  /// **'on {day}'**
  String weatherOnDay(String day);

  /// No description provided for @weatherWarning.
  ///
  /// In en, this message translates to:
  /// **'{probability}{condition} {day}'**
  String weatherWarning(String probability, String condition, String day);

  /// No description provided for @backupShareTitle.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher Backup'**
  String get backupShareTitle;

  /// No description provided for @noApplicationsFound.
  ///
  /// In en, this message translates to:
  /// **'No applications found'**
  String get noApplicationsFound;

  /// No description provided for @invalidDateFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid format'**
  String get invalidDateFormat;

  /// No description provided for @selectDateFormats.
  ///
  /// In en, this message translates to:
  /// **'Select formats below'**
  String get selectDateFormats;

  /// No description provided for @activeItemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} active item(s)'**
  String activeItemsCount(int count);

  /// No description provided for @colorPurple.
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get colorPurple;

  /// No description provided for @colorTeal.
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get colorTeal;

  /// No description provided for @colorBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get colorBlue;

  /// No description provided for @colorOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get colorOrange;

  /// No description provided for @colorPink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get colorPink;

  /// No description provided for @colorGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get colorGreen;

  /// No description provided for @colorWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get colorWhite;

  /// No description provided for @colorYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get colorYellow;

  /// No description provided for @colorRed.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get colorRed;

  /// No description provided for @colorCyan.
  ///
  /// In en, this message translates to:
  /// **'Cyan'**
  String get colorCyan;

  /// No description provided for @colorIndigo.
  ///
  /// In en, this message translates to:
  /// **'Indigo'**
  String get colorIndigo;

  /// No description provided for @colorLime.
  ///
  /// In en, this message translates to:
  /// **'Lime'**
  String get colorLime;

  /// No description provided for @colorAmber.
  ///
  /// In en, this message translates to:
  /// **'Amber'**
  String get colorAmber;

  /// No description provided for @colorRose.
  ///
  /// In en, this message translates to:
  /// **'Rose'**
  String get colorRose;

  /// No description provided for @colorIceBlue.
  ///
  /// In en, this message translates to:
  /// **'Ice Blue'**
  String get colorIceBlue;

  /// No description provided for @memoryFeatures.
  ///
  /// In en, this message translates to:
  /// **'Memory by feature (caches)'**
  String get memoryFeatures;

  /// No description provided for @memoryAppIcons.
  ///
  /// In en, this message translates to:
  /// **'App icons (RAM)'**
  String get memoryAppIcons;

  /// No description provided for @memoryAppBanners.
  ///
  /// In en, this message translates to:
  /// **'App banners (RAM)'**
  String get memoryAppBanners;

  /// No description provided for @memoryWatchNextPosters.
  ///
  /// In en, this message translates to:
  /// **'Continue Watching posters'**
  String get memoryWatchNextPosters;

  /// No description provided for @memoryOtherCaches.
  ///
  /// In en, this message translates to:
  /// **'Other encoded image caches'**
  String get memoryOtherCaches;

  /// No description provided for @memoryFeaturesExplanation.
  ///
  /// In en, this message translates to:
  /// **'These are retained image bytes, already included in the encoded cache total. Zero means no retained bytes in that cache, not that the feature uses no memory. Wallpapers and displayed images share the decoded cache above; active images may be outside it. Weather, notifications, Dart objects and the engine cannot be split by feature here. Shared interface graphics are reported above by Android and already included in PSS. Their memory is part of the process total. Do not add these overlapping values.'**
  String get memoryFeaturesExplanation;

  /// No description provided for @memoryGraphics.
  ///
  /// In en, this message translates to:
  /// **'Interface graphics (included in PSS)'**
  String get memoryGraphics;

  /// No description provided for @categoryVisible.
  ///
  /// In en, this message translates to:
  /// **'Show category'**
  String get categoryVisible;

  /// No description provided for @hiddenCategories.
  ///
  /// In en, this message translates to:
  /// **'Hidden categories'**
  String get hiddenCategories;

  /// No description provided for @visibleCategories.
  ///
  /// In en, this message translates to:
  /// **'Visible categories'**
  String get visibleCategories;

  /// No description provided for @backupSavedToSelectedLocation.
  ///
  /// In en, this message translates to:
  /// **'Backup saved to the selected location'**
  String get backupSavedToSelectedLocation;

  /// No description provided for @tileHorizontalGap.
  ///
  /// In en, this message translates to:
  /// **'Horizontal spacing'**
  String get tileHorizontalGap;

  /// No description provided for @tileVerticalGap.
  ///
  /// In en, this message translates to:
  /// **'Vertical spacing'**
  String get tileVerticalGap;

  /// No description provided for @tileShadow.
  ///
  /// In en, this message translates to:
  /// **'Shadow'**
  String get tileShadow;

  /// No description provided for @tileCornerRadius.
  ///
  /// In en, this message translates to:
  /// **'Corner rounding'**
  String get tileCornerRadius;

  /// No description provided for @tileIconScale.
  ///
  /// In en, this message translates to:
  /// **'Icon size'**
  String get tileIconScale;

  /// No description provided for @tileBackgroundColor.
  ///
  /// In en, this message translates to:
  /// **'Tile background'**
  String get tileBackgroundColor;

  /// No description provided for @tileLabelSize.
  ///
  /// In en, this message translates to:
  /// **'Label size'**
  String get tileLabelSize;

  /// No description provided for @resetAppearance.
  ///
  /// In en, this message translates to:
  /// **'Reset appearance'**
  String get resetAppearance;

  /// No description provided for @tileAppearance.
  ///
  /// In en, this message translates to:
  /// **'Tile appearance'**
  String get tileAppearance;

  /// No description provided for @tileLabelColor.
  ///
  /// In en, this message translates to:
  /// **'Label color'**
  String get tileLabelColor;

  /// No description provided for @tilePreviewName.
  ///
  /// In en, this message translates to:
  /// **'Sample application'**
  String get tilePreviewName;

  /// No description provided for @tileProportions.
  ///
  /// In en, this message translates to:
  /// **'Tile proportions'**
  String get tileProportions;

  /// No description provided for @tileLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get tileLarge;

  /// No description provided for @tileLabelBelow.
  ///
  /// In en, this message translates to:
  /// **'Below the tile'**
  String get tileLabelBelow;

  /// No description provided for @tileLabelInside.
  ///
  /// In en, this message translates to:
  /// **'Inside the tile'**
  String get tileLabelInside;

  /// No description provided for @tileFocusScale.
  ///
  /// In en, this message translates to:
  /// **'Enlarge'**
  String get tileFocusScale;

  /// No description provided for @tileMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get tileMedium;

  /// No description provided for @tileFocusBorder.
  ///
  /// In en, this message translates to:
  /// **'No movement'**
  String get tileFocusBorder;

  /// No description provided for @tileSize.
  ///
  /// In en, this message translates to:
  /// **'Tile size'**
  String get tileSize;

  /// No description provided for @tileCompact.
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get tileCompact;

  /// No description provided for @tileLabelPosition.
  ///
  /// In en, this message translates to:
  /// **'Label position'**
  String get tileLabelPosition;

  /// No description provided for @tileFocusEffect.
  ///
  /// In en, this message translates to:
  /// **'Focus effect'**
  String get tileFocusEffect;

  /// No description provided for @tileFocusStrength.
  ///
  /// In en, this message translates to:
  /// **'Highlight intensity'**
  String get tileFocusStrength;

  /// No description provided for @panelIndependent.
  ///
  /// In en, this message translates to:
  /// **'Custom settings'**
  String get panelIndependent;

  /// No description provided for @panelAppearance.
  ///
  /// In en, this message translates to:
  /// **'Top panel style'**
  String get panelAppearance;

  /// No description provided for @panelBackground.
  ///
  /// In en, this message translates to:
  /// **'Panel background'**
  String get panelBackground;

  /// No description provided for @blurPerformanceHint.
  ///
  /// In en, this message translates to:
  /// **'Blur may reduce smoothness. It is disabled while memory saving is on.'**
  String get blurPerformanceHint;

  /// No description provided for @tileBlur.
  ///
  /// In en, this message translates to:
  /// **'Blur behind tiles'**
  String get tileBlur;

  /// No description provided for @panelBlur.
  ///
  /// In en, this message translates to:
  /// **'Blur behind top panel'**
  String get panelBlur;

  /// No description provided for @panelShared.
  ///
  /// In en, this message translates to:
  /// **'Like panels'**
  String get panelShared;

  /// No description provided for @weatherMinutes.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get weatherMinutes;

  /// No description provided for @weatherOpenMeteoCredit.
  ///
  /// In en, this message translates to:
  /// **'Weather: Open-Meteo (open-meteo.com), CC BY 4.0. Free API for non-commercial use.'**
  String get weatherOpenMeteoCredit;

  /// No description provided for @weatherRateLimit.
  ///
  /// In en, this message translates to:
  /// **'Request limit reached. Try later.'**
  String get weatherRateLimit;

  /// No description provided for @weatherYandexCredit.
  ///
  /// In en, this message translates to:
  /// **'Weather: Yandex Weather (yandex.ru/pogoda). Access depends on your API plan.'**
  String get weatherYandexCredit;

  /// No description provided for @yandexWeather.
  ///
  /// In en, this message translates to:
  /// **'Yandex Weather (REST)'**
  String get yandexWeather;

  /// No description provided for @weatherAuthorizationError.
  ///
  /// In en, this message translates to:
  /// **'The weather provider rejected the request. Check the API key and access to the selected service.'**
  String get weatherAuthorizationError;

  /// No description provided for @weatherYandexHint.
  ///
  /// In en, this message translates to:
  /// **'Requires a key with REST forecast access. A key for another Yandex plan may not work.'**
  String get weatherYandexHint;

  /// No description provided for @weatherSource.
  ///
  /// In en, this message translates to:
  /// **'Weather source'**
  String get weatherSource;

  /// No description provided for @weatherInterval.
  ///
  /// In en, this message translates to:
  /// **'Update interval'**
  String get weatherInterval;

  /// No description provided for @weatherLongitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude (-180 to 180)'**
  String get weatherLongitude;

  /// No description provided for @weatherKeyRequired.
  ///
  /// In en, this message translates to:
  /// **'Add a Yandex API key.'**
  String get weatherKeyRequired;

  /// No description provided for @weatherLocationName.
  ///
  /// In en, this message translates to:
  /// **'City name (optional)'**
  String get weatherLocationName;

  /// No description provided for @weatherLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get weatherLocation;

  /// No description provided for @weatherApiKey.
  ///
  /// In en, this message translates to:
  /// **'Yandex API key'**
  String get weatherApiKey;

  /// No description provided for @weatherInvalidResponse.
  ///
  /// In en, this message translates to:
  /// **'The weather source returned invalid data.'**
  String get weatherInvalidResponse;

  /// No description provided for @weatherUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Weather is unavailable. Previously received data is retained if available. Retries are limited to once every 5 minutes.'**
  String get weatherUnavailable;

  /// No description provided for @weatherStale.
  ///
  /// In en, this message translates to:
  /// **'Previous weather'**
  String get weatherStale;

  /// No description provided for @weatherLatitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude (-90 to 90)'**
  String get weatherLatitude;

  /// No description provided for @weatherCoordinatesError.
  ///
  /// In en, this message translates to:
  /// **'Choose a city, enter coordinates, or detect the location automatically.'**
  String get weatherCoordinatesError;

  /// No description provided for @weatherRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh weather'**
  String get weatherRefresh;

  /// No description provided for @weatherKeyPrivate.
  ///
  /// In en, this message translates to:
  /// **'Stored only on this device, excluded from backups. Empty input removes the key.'**
  String get weatherKeyPrivate;

  /// No description provided for @weatherUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get weatherUpdated;

  /// No description provided for @onlineWallpaperError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load this image. Previous wallpaper is retained. Select “Refresh wallpaper” to retry the download.'**
  String get onlineWallpaperError;

  /// No description provided for @onlineWallpaperHint.
  ///
  /// In en, this message translates to:
  /// **'The last image is kept offline (up to 8 MiB).'**
  String get onlineWallpaperHint;

  /// No description provided for @onlineWallpaperHours.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get onlineWallpaperHours;

  /// No description provided for @onlineWallpaperInterval.
  ///
  /// In en, this message translates to:
  /// **'Download interval'**
  String get onlineWallpaperInterval;

  /// No description provided for @onlineWallpaper.
  ///
  /// In en, this message translates to:
  /// **'Online wallpaper'**
  String get onlineWallpaper;

  /// No description provided for @onlineWallpaperUrlError.
  ///
  /// In en, this message translates to:
  /// **'Enter a direct HTTPS image URL without login details.'**
  String get onlineWallpaperUrlError;

  /// No description provided for @onlineWallpaperEnabled.
  ///
  /// In en, this message translates to:
  /// **'Use online wallpaper'**
  String get onlineWallpaperEnabled;

  /// No description provided for @onlineWallpaperSource.
  ///
  /// In en, this message translates to:
  /// **'Image source'**
  String get onlineWallpaperSource;

  /// No description provided for @bingWallpaper.
  ///
  /// In en, this message translates to:
  /// **'Bing image of the day'**
  String get bingWallpaper;

  /// No description provided for @onlineWallpaperUrlSource.
  ///
  /// In en, this message translates to:
  /// **'Direct HTTPS URL'**
  String get onlineWallpaperUrlSource;

  /// No description provided for @updatePlayOnly.
  ///
  /// In en, this message translates to:
  /// **'This installation receives updates through Google Play.'**
  String get updatePlayOnly;

  /// No description provided for @updateCheck.
  ///
  /// In en, this message translates to:
  /// **'Check now'**
  String get updateCheck;

  /// No description provided for @updateInstalled.
  ///
  /// In en, this message translates to:
  /// **'Installed'**
  String get updateInstalled;

  /// No description provided for @updateDownloadInstall.
  ///
  /// In en, this message translates to:
  /// **'Download and install'**
  String get updateDownloadInstall;

  /// No description provided for @updateNoRelease.
  ///
  /// In en, this message translates to:
  /// **'No newer compatible release is available.'**
  String get updateNoRelease;

  /// No description provided for @updateIncompatible.
  ///
  /// In en, this message translates to:
  /// **'The APK does not match this application, certificate or a newer version. Installation was blocked.'**
  String get updateIncompatible;

  /// No description provided for @updateError.
  ///
  /// In en, this message translates to:
  /// **'Unable to check, download or open the installer. Try again later.'**
  String get updateError;

  /// No description provided for @updateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Update available'**
  String get updateAvailable;

  /// No description provided for @appUpdates.
  ///
  /// In en, this message translates to:
  /// **'Application updates'**
  String get appUpdates;

  /// No description provided for @updatePermission.
  ///
  /// In en, this message translates to:
  /// **'Allow installation from this application in Android settings, return here and press Install again.'**
  String get updatePermission;

  /// No description provided for @updateInstall.
  ///
  /// In en, this message translates to:
  /// **'Install downloaded update'**
  String get updateInstall;

  /// No description provided for @updateHint.
  ///
  /// In en, this message translates to:
  /// **'Source: GitHub / KirillShchetinnikov/CuteLauncher-Releases. Automatic checks run while the launcher is open. Download starts when you choose it; Android asks you to confirm installation. Your data is kept.'**
  String get updateHint;

  /// No description provided for @updateAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Check automatically once a day'**
  String get updateAutomatic;

  /// No description provided for @allApplications.
  ///
  /// In en, this message translates to:
  /// **'All applications'**
  String get allApplications;

  /// No description provided for @adbAccessibility.
  ///
  /// In en, this message translates to:
  /// **'Enable Home Button Fix'**
  String get adbAccessibility;

  /// No description provided for @adbAuthorization.
  ///
  /// In en, this message translates to:
  /// **'Approve ADB authorization on the device, then try again.'**
  String get adbAuthorization;

  /// No description provided for @adbChangeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Apply this system setting through ADB? The previous Home app is saved before changing it; other accessibility services are preserved.'**
  String get adbChangeConfirm;

  /// No description provided for @adbCheck.
  ///
  /// In en, this message translates to:
  /// **'Check connection'**
  String get adbCheck;

  /// No description provided for @adbDenied.
  ///
  /// In en, this message translates to:
  /// **'The system did not allow or confirm this change.'**
  String get adbDenied;

  /// No description provided for @adbDisable.
  ///
  /// In en, this message translates to:
  /// **'Disable the previous launcher'**
  String get adbDisable;

  /// No description provided for @adbDisableConfirm.
  ///
  /// In en, this message translates to:
  /// **'Disable the saved previous launcher? This requires CuteLauncher to be the current Home app. Restore it with the recovery action in this setup.'**
  String get adbDisableConfirm;

  /// No description provided for @adbHint.
  ///
  /// In en, this message translates to:
  /// **'Prototype for this device only (127.0.0.1). Enable TCP ADB in developer options, enter its port and approve the authorization prompt on the device. Wireless debugging with a pairing code is not supported yet. The private key stays on this device, outside backups.'**
  String get adbHint;

  /// No description provided for @adbHome.
  ///
  /// In en, this message translates to:
  /// **'Make CuteLauncher the Home app'**
  String get adbHome;

  /// No description provided for @adbInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a port between 1024 and 65535.'**
  String get adbInvalid;

  /// No description provided for @adbNoRecovery.
  ///
  /// In en, this message translates to:
  /// **'Restoration is unavailable: no other launcher or saved service state was found.'**
  String get adbNoRecovery;

  /// No description provided for @remoteSeparateAdbSession.
  ///
  /// In en, this message translates to:
  /// **'Separate ADB session for each action'**
  String get remoteSeparateAdbSession;

  /// No description provided for @adbPersistentBackgroundSession.
  ///
  /// In en, this message translates to:
  /// **'Persistent session for background commands'**
  String get adbPersistentBackgroundSession;

  /// No description provided for @adbPersistentManualSession.
  ///
  /// In en, this message translates to:
  /// **'Persistent session for manual actions'**
  String get adbPersistentManualSession;

  /// No description provided for @adbGeneralSessionHelp.
  ///
  /// In en, this message translates to:
  /// **'Background commands and manual actions have separate ADB connections. Turn on the corresponding switch to keep that connection open after its first successful request. Turn it off to open a new connection for each operation.'**
  String get adbGeneralSessionHelp;

  /// No description provided for @adbPort.
  ///
  /// In en, this message translates to:
  /// **'TCP ADB port'**
  String get adbPort;

  /// No description provided for @adbReady.
  ///
  /// In en, this message translates to:
  /// **'ADB access confirmed.'**
  String get adbReady;

  /// No description provided for @adbRootWarning.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher connected to ADB as root. Leaving root ADB debugging enabled is unsafe.'**
  String get adbRootWarning;

  /// No description provided for @adbRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore the previous launcher'**
  String get adbRestore;

  /// No description provided for @adbSuccess.
  ///
  /// In en, this message translates to:
  /// **'Change applied and verified.'**
  String get adbSuccess;

  /// No description provided for @adbTitle.
  ///
  /// In en, this message translates to:
  /// **'ADB setup'**
  String get adbTitle;

  /// No description provided for @adbUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unable to connect. Check TCP ADB, the port and the authorization prompt.'**
  String get adbUnavailable;

  /// No description provided for @nightModeScheduled.
  ///
  /// In en, this message translates to:
  /// **'Use schedule'**
  String get nightModeScheduled;

  /// No description provided for @nightModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Night mode'**
  String get nightModeTitle;

  /// No description provided for @nightModeScope.
  ///
  /// In en, this message translates to:
  /// **'Overlay permission is needed to dim other apps. Without it, dimming works inside CuteLauncher. The TCL filter needs no overlay permission. Above 80% opacity Android may block touch input in other apps; remote buttons still work.'**
  String get nightModeScope;

  /// No description provided for @nightModeEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get nightModeEnd;

  /// No description provided for @nightModeStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get nightModeStart;

  /// No description provided for @nightModeDim.
  ///
  /// In en, this message translates to:
  /// **'Dimming'**
  String get nightModeDim;

  /// No description provided for @nightModeWarmth.
  ///
  /// In en, this message translates to:
  /// **'Warm filter'**
  String get nightModeWarmth;

  /// No description provided for @nightModeScheduleHint.
  ///
  /// In en, this message translates to:
  /// **'Uses the device’s local time. Overnight periods are supported. Equal start and end times disable the scheduled filter.'**
  String get nightModeScheduleHint;

  /// No description provided for @nightModeEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enable night mode'**
  String get nightModeEnabled;

  /// No description provided for @nightModePermission.
  ///
  /// In en, this message translates to:
  /// **'Allow display over other apps'**
  String get nightModePermission;

  /// No description provided for @nightModePermissionGranted.
  ///
  /// In en, this message translates to:
  /// **'Display over other apps allowed'**
  String get nightModePermissionGranted;

  /// No description provided for @backupDownloadsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the backup to Downloads.'**
  String get backupDownloadsFailed;

  /// No description provided for @backupSaveDownloads.
  ///
  /// In en, this message translates to:
  /// **'Save backup to Downloads'**
  String get backupSaveDownloads;

  /// No description provided for @adbRestoreAccessibility.
  ///
  /// In en, this message translates to:
  /// **'Restore accessibility access'**
  String get adbRestoreAccessibility;

  /// No description provided for @nightModeAdbConfirm.
  ///
  /// In en, this message translates to:
  /// **'Allow CuteLauncher to display over other apps using local ADB? Enable TCP debugging first and authorize the connection. Uses the port saved in the ADB wizard, or 5555.'**
  String get nightModeAdbConfirm;

  /// No description provided for @nightModeAdbPermission.
  ///
  /// In en, this message translates to:
  /// **'Grant permission through ADB'**
  String get nightModeAdbPermission;

  /// No description provided for @nightModeNotificationsHint.
  ///
  /// In en, this message translates to:
  /// **'The notification lets you turn the filter off outside CuteLauncher. Without it, use this menu.'**
  String get nightModeNotificationsHint;

  /// No description provided for @nightModeNotificationsAllowed.
  ///
  /// In en, this message translates to:
  /// **'Night mode notification allowed'**
  String get nightModeNotificationsAllowed;

  /// No description provided for @nightModeNotifications.
  ///
  /// In en, this message translates to:
  /// **'Allow night mode notification'**
  String get nightModeNotifications;

  /// No description provided for @categoryLastVisibleHint.
  ///
  /// In en, this message translates to:
  /// **'At least one category must remain visible.'**
  String get categoryLastVisibleHint;

  /// No description provided for @diagnosticsClear.
  ///
  /// In en, this message translates to:
  /// **'Clear report'**
  String get diagnosticsClear;

  /// No description provided for @diagnosticsReady.
  ///
  /// In en, this message translates to:
  /// **'Report ready'**
  String get diagnosticsReady;

  /// No description provided for @diagnosticsCreate.
  ///
  /// In en, this message translates to:
  /// **'Create report'**
  String get diagnosticsCreate;

  /// No description provided for @diagnosticsOperations.
  ///
  /// In en, this message translates to:
  /// **'Recorded operations'**
  String get diagnosticsOperations;

  /// No description provided for @diagnosticsCopied.
  ///
  /// In en, this message translates to:
  /// **'Report copied'**
  String get diagnosticsCopied;

  /// No description provided for @diagnosticsSharingNotice.
  ///
  /// In en, this message translates to:
  /// **'Send the diagnostics file only to the author of CuteLauncher in a private message. The file contains information about the device, the system, and how CuteLauncher is running.\n\nThe extended report also includes a list of installed apps, their versions and status, and the names, contents, and order of sections.'**
  String get diagnosticsSharingNotice;

  /// No description provided for @diagnosticsStartRecording.
  ///
  /// In en, this message translates to:
  /// **'Start extended diagnostics'**
  String get diagnosticsStartRecording;

  /// No description provided for @diagnosticsFinishRecording.
  ///
  /// In en, this message translates to:
  /// **'Finish recording and create report'**
  String get diagnosticsFinishRecording;

  /// No description provided for @diagnosticsStopRecording.
  ///
  /// In en, this message translates to:
  /// **'Stop recording'**
  String get diagnosticsStopRecording;

  /// No description provided for @diagnosticsCreateExtended.
  ///
  /// In en, this message translates to:
  /// **'Create extended report'**
  String get diagnosticsCreateExtended;

  /// No description provided for @diagnosticsRecordingActive.
  ///
  /// In en, this message translates to:
  /// **'Extended recording in progress'**
  String get diagnosticsRecordingActive;

  /// No description provided for @diagnosticsRecordingStopped.
  ///
  /// In en, this message translates to:
  /// **'Recording finished'**
  String get diagnosticsRecordingStopped;

  /// No description provided for @diagnosticsExtendedReady.
  ///
  /// In en, this message translates to:
  /// **'Extended report ready'**
  String get diagnosticsExtendedReady;

  /// No description provided for @diagnosticsRecordingFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not start extended recording.'**
  String get diagnosticsRecordingFailed;

  /// No description provided for @diagnosticsHint.
  ///
  /// In en, this message translates to:
  /// **'A basic report includes device details, permissions, settings, and up to 20 recent operations. For a detailed report, start extended diagnostics, reproduce the issue, and return here. Recording lasts up to 10 minutes. The extended report includes detailed logs, compatibility results, apps, and sections. Nothing is sent automatically.'**
  String get diagnosticsHint;

  /// No description provided for @diagnosticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Error diagnostics'**
  String get diagnosticsTitle;

  /// No description provided for @diagnosticsCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not copy the report.'**
  String get diagnosticsCopyFailed;

  /// No description provided for @diagnosticsCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy report'**
  String get diagnosticsCopy;

  /// No description provided for @diagnosticsCreating.
  ///
  /// In en, this message translates to:
  /// **'Creating report…'**
  String get diagnosticsCreating;

  /// No description provided for @tclBlueLightTitle.
  ///
  /// In en, this message translates to:
  /// **'TCL blue light filter'**
  String get tclBlueLightTitle;

  /// No description provided for @tclBlueLightError.
  ///
  /// In en, this message translates to:
  /// **'Could not read or verify the TCL filter setting. Refresh its state and try again.'**
  String get tclBlueLightError;

  /// No description provided for @tclBlueLightUnsupported.
  ///
  /// In en, this message translates to:
  /// **'The TCL filter interface is unavailable on this device.'**
  String get tclBlueLightUnsupported;

  /// No description provided for @tclBlueLightRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh TCL filter state'**
  String get tclBlueLightRefresh;

  /// No description provided for @tclBlueLightHint.
  ///
  /// In en, this message translates to:
  /// **'Controls the built-in Eye Health Protection filter of the TV. It can also follow the night mode schedule.'**
  String get tclBlueLightHint;

  /// No description provided for @nightSolarSchedule.
  ///
  /// In en, this message translates to:
  /// **'Sunset and sunrise'**
  String get nightSolarSchedule;

  /// No description provided for @nightNextStart.
  ///
  /// In en, this message translates to:
  /// **'Next start'**
  String get nightNextStart;

  /// No description provided for @nightScheduleTimeHint.
  ///
  /// In en, this message translates to:
  /// **'Times use the device time zone. Negative offsets are earlier; positive offsets are later.'**
  String get nightScheduleTimeHint;

  /// No description provided for @nightTemperature.
  ///
  /// In en, this message translates to:
  /// **'Filter color temperature'**
  String get nightTemperature;

  /// No description provided for @nightScheduleSettings.
  ///
  /// In en, this message translates to:
  /// **'Schedule settings'**
  String get nightScheduleSettings;

  /// No description provided for @nightCityName.
  ///
  /// In en, this message translates to:
  /// **'City name'**
  String get nightCityName;

  /// No description provided for @nightSkipUntilNext.
  ///
  /// In en, this message translates to:
  /// **'Disable night mode until the next sunset'**
  String get nightSkipUntilNext;

  /// No description provided for @nightSunriseOffset.
  ///
  /// In en, this message translates to:
  /// **'End relative to sunrise'**
  String get nightSunriseOffset;

  /// No description provided for @nightEnableUntilMorning.
  ///
  /// In en, this message translates to:
  /// **'Enable night mode until the next sunrise'**
  String get nightEnableUntilMorning;

  /// No description provided for @nightPermissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get nightPermissions;

  /// No description provided for @nightTclSchedule.
  ///
  /// In en, this message translates to:
  /// **'Include TCL filter in schedule'**
  String get nightTclSchedule;

  /// No description provided for @nightSearchCity.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get nightSearchCity;

  /// No description provided for @nightRefreshSun.
  ///
  /// In en, this message translates to:
  /// **'Refresh sunrise and sunset'**
  String get nightRefreshSun;

  /// No description provided for @nightSolarUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Choose a city and refresh sun times. If sunrise or sunset is unavailable, the solar schedule pauses.'**
  String get nightSolarUnavailable;

  /// No description provided for @nightSunsetOffset.
  ///
  /// In en, this message translates to:
  /// **'Start relative to sunset'**
  String get nightSunsetOffset;

  /// No description provided for @nightCityHint.
  ///
  /// In en, this message translates to:
  /// **'Choose your city instead of granting location access. The selected coordinates are sent to Sunrise-Sunset.org, or GeoNames as a fallback, to retrieve sun times.'**
  String get nightCityHint;

  /// No description provided for @nightResumeSchedule.
  ///
  /// In en, this message translates to:
  /// **'Return to schedule'**
  String get nightResumeSchedule;

  /// No description provided for @nightScheduleSource.
  ///
  /// In en, this message translates to:
  /// **'Schedule type'**
  String get nightScheduleSource;

  /// No description provided for @nightSolarCached.
  ///
  /// In en, this message translates to:
  /// **'Using cached sun times; internet refresh will retry automatically.'**
  String get nightSolarCached;

  /// No description provided for @nightTclScheduleHint.
  ///
  /// In en, this message translates to:
  /// **'Uses the same schedule while night mode is enabled. Manual changes to the TCL filter last until the next scheduled transition. No overlay permission is needed.'**
  String get nightTclScheduleHint;

  /// No description provided for @nightRefreshPermission.
  ///
  /// In en, this message translates to:
  /// **'Refresh permission status'**
  String get nightRefreshPermission;

  /// No description provided for @nightCityNotFound.
  ///
  /// In en, this message translates to:
  /// **'No cities found. Try another name.'**
  String get nightCityNotFound;

  /// No description provided for @nightNoOffset.
  ///
  /// In en, this message translates to:
  /// **'No offset'**
  String get nightNoOffset;

  /// No description provided for @nightManualSchedule.
  ///
  /// In en, this message translates to:
  /// **'Custom schedule'**
  String get nightManualSchedule;

  /// No description provided for @nightChooseCity.
  ///
  /// In en, this message translates to:
  /// **'Choose city'**
  String get nightChooseCity;

  /// No description provided for @nightPermissionUnknown.
  ///
  /// In en, this message translates to:
  /// **'Overlay permission status is unknown'**
  String get nightPermissionUnknown;

  /// No description provided for @nightNextEnd.
  ///
  /// In en, this message translates to:
  /// **'Next end'**
  String get nightNextEnd;

  /// No description provided for @nightTemporaryOff.
  ///
  /// In en, this message translates to:
  /// **'Dimming temporarily off until'**
  String get nightTemporaryOff;

  /// No description provided for @nightCitySearchFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not search for cities. Check your internet connection.'**
  String get nightCitySearchFailed;

  /// No description provided for @nightSolarAttribution.
  ///
  /// In en, this message translates to:
  /// **'Sunrise and sunset times come from Sunrise-Sunset.org, with GeoNames as a fallback. When offline, the device calculates missing times.'**
  String get nightSolarAttribution;

  /// No description provided for @nightTemporaryOn.
  ///
  /// In en, this message translates to:
  /// **'Dimming temporarily on until'**
  String get nightTemporaryOn;

  /// No description provided for @homeScreen.
  ///
  /// In en, this message translates to:
  /// **'Home screen'**
  String get homeScreen;

  /// No description provided for @appearanceSettings.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceSettings;

  /// No description provided for @generalSettings.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get generalSettings;

  /// No description provided for @advancedSettings.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get advancedSettings;

  /// No description provided for @controlAndStartup.
  ///
  /// In en, this message translates to:
  /// **'Launcher and device controls'**
  String get controlAndStartup;

  /// No description provided for @sectionsAndOrder.
  ///
  /// In en, this message translates to:
  /// **'Sections and order'**
  String get sectionsAndOrder;

  /// No description provided for @topPanel.
  ///
  /// In en, this message translates to:
  /// **'Top panel'**
  String get topPanel;

  /// No description provided for @tileStyle.
  ///
  /// In en, this message translates to:
  /// **'Tile style'**
  String get tileStyle;

  /// No description provided for @tilesAndLabels.
  ///
  /// In en, this message translates to:
  /// **'Tiles and labels'**
  String get tilesAndLabels;

  /// No description provided for @highlightAndAnimation.
  ///
  /// In en, this message translates to:
  /// **'Highlight and animation'**
  String get highlightAndAnimation;

  /// No description provided for @androidTvSettings.
  ///
  /// In en, this message translates to:
  /// **'Android TV settings'**
  String get androidTvSettings;

  /// No description provided for @weatherSettings.
  ///
  /// In en, this message translates to:
  /// **'Weather settings'**
  String get weatherSettings;

  /// No description provided for @showHighlightOutline.
  ///
  /// In en, this message translates to:
  /// **'Show highlight outline'**
  String get showHighlightOutline;

  /// No description provided for @resetTilesAndPanel.
  ///
  /// In en, this message translates to:
  /// **'Reset tile and panel settings'**
  String get resetTilesAndPanel;

  /// No description provided for @resetTilesAndPanelHint.
  ///
  /// In en, this message translates to:
  /// **'Reset additional tile, label, highlight and top panel parameters? Wallpaper, accent color, tile style and label visibility are preserved.'**
  String get resetTilesAndPanelHint;

  /// No description provided for @panelAppearanceSettings.
  ///
  /// In en, this message translates to:
  /// **'Top panel appearance'**
  String get panelAppearanceSettings;

  /// No description provided for @panelSharedHint.
  ///
  /// In en, this message translates to:
  /// **'Change the appearance in tile settings.'**
  String get panelSharedHint;

  /// No description provided for @effectsCompatibilityHint.
  ///
  /// In en, this message translates to:
  /// **'Additional appearance: the outline is always visible and does not pulse. Dimensional style has no legacy outline; classic does not pulse. Intensity affects scale and shadow; scaling is space-limited.'**
  String get effectsCompatibilityHint;

  /// No description provided for @sizeAndLayout.
  ///
  /// In en, this message translates to:
  /// **'Size and layout'**
  String get sizeAndLayout;

  /// No description provided for @labelsGroup.
  ///
  /// In en, this message translates to:
  /// **'Labels'**
  String get labelsGroup;

  /// No description provided for @surfaceGroup.
  ///
  /// In en, this message translates to:
  /// **'Surface'**
  String get surfaceGroup;

  /// No description provided for @clockAndDateGroup.
  ///
  /// In en, this message translates to:
  /// **'Clock and date'**
  String get clockAndDateGroup;

  /// No description provided for @networkAndTrafficGroup.
  ///
  /// In en, this message translates to:
  /// **'Network and traffic'**
  String get networkAndTrafficGroup;

  /// No description provided for @buttonsGroup.
  ///
  /// In en, this message translates to:
  /// **'Buttons'**
  String get buttonsGroup;

  /// No description provided for @notificationAppsHint.
  ///
  /// In en, this message translates to:
  /// **'Select apps whose notifications should be blocked. An enabled switch means notifications are blocked. The list stays in alphabetical order.'**
  String get notificationAppsHint;

  /// No description provided for @notificationPanelLink.
  ///
  /// In en, this message translates to:
  /// **'Top panel appearance'**
  String get notificationPanelLink;

  /// No description provided for @overlayAccessAdb.
  ///
  /// In en, this message translates to:
  /// **'Display over other apps (ADB)'**
  String get overlayAccessAdb;

  /// No description provided for @tileStyleModern.
  ///
  /// In en, this message translates to:
  /// **'Modern'**
  String get tileStyleModern;

  /// No description provided for @tileStyleVolume.
  ///
  /// In en, this message translates to:
  /// **'Dimensional'**
  String get tileStyleVolume;

  /// No description provided for @showTime.
  ///
  /// In en, this message translates to:
  /// **'Show time'**
  String get showTime;

  /// No description provided for @showDate.
  ///
  /// In en, this message translates to:
  /// **'Show date'**
  String get showDate;

  /// No description provided for @showWeather.
  ///
  /// In en, this message translates to:
  /// **'Show weather'**
  String get showWeather;

  /// No description provided for @showNetwork.
  ///
  /// In en, this message translates to:
  /// **'Show network status'**
  String get showNetwork;

  /// No description provided for @showTraffic.
  ///
  /// In en, this message translates to:
  /// **'Show traffic'**
  String get showTraffic;

  /// No description provided for @scheduledBrightness.
  ///
  /// In en, this message translates to:
  /// **'Scheduled brightness'**
  String get scheduledBrightness;

  /// No description provided for @followTileStyle.
  ///
  /// In en, this message translates to:
  /// **'Follow style'**
  String get followTileStyle;

  /// No description provided for @androidTvSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'Open the device system settings'**
  String get androidTvSettingsHint;

  /// No description provided for @autoHideTopPanel.
  ///
  /// In en, this message translates to:
  /// **'Automatically hide the panel'**
  String get autoHideTopPanel;

  /// No description provided for @showSectionTitles.
  ///
  /// In en, this message translates to:
  /// **'Show section titles'**
  String get showSectionTitles;

  /// No description provided for @usageDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get usageDaily;

  /// No description provided for @usageWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get usageWeekly;

  /// No description provided for @usageMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get usageMonthly;

  /// No description provided for @onlineWallpaperAddress.
  ///
  /// In en, this message translates to:
  /// **'Image address (HTTPS)'**
  String get onlineWallpaperAddress;

  /// No description provided for @watchNextAppLimits.
  ///
  /// In en, this message translates to:
  /// **'Limits per app'**
  String get watchNextAppLimits;

  /// No description provided for @watchNextAppLimitsHint.
  ///
  /// In en, this message translates to:
  /// **'Source limits apply before the overall limit. Unlimited keeps only the overall limit; hidden content stays hidden.'**
  String get watchNextAppLimitsHint;

  /// No description provided for @rememberCategoryFocus.
  ///
  /// In en, this message translates to:
  /// **'Remember last focused card'**
  String get rememberCategoryFocus;

  /// No description provided for @automaticBackups.
  ///
  /// In en, this message translates to:
  /// **'Settings backups and sync'**
  String get automaticBackups;

  /// No description provided for @automaticBackupsHint.
  ///
  /// In en, this message translates to:
  /// **'Daily copies of settings, wallpapers and banners while the launcher is active. A missed copy runs after returning to the launcher. Stored privately on this device, up to 256 MiB total; removing the app or its data deletes them. Keep an external backup too.'**
  String get automaticBackupsHint;

  /// No description provided for @automaticBackupsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Daily automatic backup'**
  String get automaticBackupsEnabled;

  /// No description provided for @automaticBackupsKeep.
  ///
  /// In en, this message translates to:
  /// **'Copies to keep'**
  String get automaticBackupsKeep;

  /// No description provided for @automaticBackupCreateNow.
  ///
  /// In en, this message translates to:
  /// **'Create a restore point now'**
  String get automaticBackupCreateNow;

  /// No description provided for @automaticBackupFailed.
  ///
  /// In en, this message translates to:
  /// **'Backup operation failed. Check free space and try again.'**
  String get automaticBackupFailed;

  /// No description provided for @restorePoints.
  ///
  /// In en, this message translates to:
  /// **'Restore points'**
  String get restorePoints;

  /// No description provided for @noRestorePoints.
  ///
  /// In en, this message translates to:
  /// **'No restore points yet'**
  String get noRestorePoints;

  /// No description provided for @updatePrereleases.
  ///
  /// In en, this message translates to:
  /// **'Update to prereleases'**
  String get updatePrereleases;

  /// No description provided for @topPanelObjectsTitle.
  ///
  /// In en, this message translates to:
  /// **'Top panel items'**
  String get topPanelObjectsTitle;

  /// No description provided for @quickPanelObjectsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick settings items'**
  String get quickPanelObjectsTitle;

  /// No description provided for @topPanelObjects.
  ///
  /// In en, this message translates to:
  /// **'Items and order'**
  String get topPanelObjects;

  /// No description provided for @panelTextBackground.
  ///
  /// In en, this message translates to:
  /// **'Text and button background'**
  String get panelTextBackground;

  /// No description provided for @panelTextBackgroundColor.
  ///
  /// In en, this message translates to:
  /// **'Text and button background color'**
  String get panelTextBackgroundColor;

  /// No description provided for @panelTextColor.
  ///
  /// In en, this message translates to:
  /// **'Text and button color'**
  String get panelTextColor;

  /// No description provided for @panelTextSize.
  ///
  /// In en, this message translates to:
  /// **'Text and button size'**
  String get panelTextSize;

  /// No description provided for @panelHeight.
  ///
  /// In en, this message translates to:
  /// **'Panel height'**
  String get panelHeight;

  /// No description provided for @panelFont.
  ///
  /// In en, this message translates to:
  /// **'Text font'**
  String get panelFont;

  /// No description provided for @fontSans.
  ///
  /// In en, this message translates to:
  /// **'Sans serif'**
  String get fontSans;

  /// No description provided for @fontSerif.
  ///
  /// In en, this message translates to:
  /// **'Serif'**
  String get fontSerif;

  /// No description provided for @fontMono.
  ///
  /// In en, this message translates to:
  /// **'Monospace'**
  String get fontMono;

  /// No description provided for @fontCondensed.
  ///
  /// In en, this message translates to:
  /// **'Condensed'**
  String get fontCondensed;

  /// No description provided for @trafficPermissionGranted.
  ///
  /// In en, this message translates to:
  /// **'Traffic statistics access granted'**
  String get trafficPermissionGranted;

  /// No description provided for @background.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get background;

  /// No description provided for @backgroundParameters.
  ///
  /// In en, this message translates to:
  /// **'Source settings'**
  String get backgroundParameters;

  /// No description provided for @resetAppearanceHint.
  ///
  /// In en, this message translates to:
  /// **'Reset background, accent, tiles, labels, highlighting and animation?'**
  String get resetAppearanceHint;

  /// No description provided for @wallpaperDimming.
  ///
  /// In en, this message translates to:
  /// **'Dimming strength'**
  String get wallpaperDimming;

  /// No description provided for @wallpaperPlacement.
  ///
  /// In en, this message translates to:
  /// **'Placement'**
  String get wallpaperPlacement;

  /// No description provided for @wallpaperVideoPlayer.
  ///
  /// In en, this message translates to:
  /// **'Video player'**
  String get wallpaperVideoPlayer;

  /// No description provided for @wallpaperDisplay.
  ///
  /// In en, this message translates to:
  /// **'Wallpaper display'**
  String get wallpaperDisplay;

  /// No description provided for @wallpaperContain.
  ///
  /// In en, this message translates to:
  /// **'Show whole image'**
  String get wallpaperContain;

  /// No description provided for @wallpaperBlurred.
  ///
  /// In en, this message translates to:
  /// **'Over blurred copy'**
  String get wallpaperBlurred;

  /// No description provided for @wallpaperCover.
  ///
  /// In en, this message translates to:
  /// **'Fill screen'**
  String get wallpaperCover;

  /// No description provided for @wallpaperBrightness.
  ///
  /// In en, this message translates to:
  /// **'Wallpaper brightness'**
  String get wallpaperBrightness;

  /// No description provided for @wallpaperSaturation.
  ///
  /// In en, this message translates to:
  /// **'Saturation'**
  String get wallpaperSaturation;

  /// No description provided for @categoryPadding.
  ///
  /// In en, this message translates to:
  /// **'Category padding'**
  String get categoryPadding;

  /// No description provided for @categoryLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get categoryLight;

  /// No description provided for @categoryBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get categoryBlue;

  /// No description provided for @categoryPurple.
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get categoryPurple;

  /// No description provided for @categoryAllRows.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get categoryAllRows;

  /// No description provided for @categoryTeal.
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get categoryTeal;

  /// No description provided for @categoryMaxRows.
  ///
  /// In en, this message translates to:
  /// **'Visible grid rows'**
  String get categoryMaxRows;

  /// No description provided for @categoryDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get categoryDark;

  /// No description provided for @categoryAppearance.
  ///
  /// In en, this message translates to:
  /// **'Category appearance'**
  String get categoryAppearance;

  /// No description provided for @categoryBackground.
  ///
  /// In en, this message translates to:
  /// **'Category background'**
  String get categoryBackground;

  /// No description provided for @categoryTransparent.
  ///
  /// In en, this message translates to:
  /// **'Transparent'**
  String get categoryTransparent;

  /// No description provided for @slideshowInterval.
  ///
  /// In en, this message translates to:
  /// **'Change interval'**
  String get slideshowInterval;

  /// No description provided for @slideshowFolderSelected.
  ///
  /// In en, this message translates to:
  /// **'Folder access saved on this device.'**
  String get slideshowFolderSelected;

  /// No description provided for @slideshowRandom.
  ///
  /// In en, this message translates to:
  /// **'Random order'**
  String get slideshowRandom;

  /// No description provided for @wallpaperSlideshow.
  ///
  /// In en, this message translates to:
  /// **'Folder slideshow'**
  String get wallpaperSlideshow;

  /// No description provided for @slideshowNext.
  ///
  /// In en, this message translates to:
  /// **'Next image'**
  String get slideshowNext;

  /// No description provided for @slideshowFolderRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a folder to start the slideshow.'**
  String get slideshowFolderRequired;

  /// No description provided for @slideshowHint.
  ///
  /// In en, this message translates to:
  /// **'Up to 1,000 images and 4,000 folder entries; files up to 8 MiB. Corrupt files are skipped and the last good image is retained. Changes stop in the background. Choose the folder again after restoring on another device.'**
  String get slideshowHint;

  /// No description provided for @slideshowSeconds.
  ///
  /// In en, this message translates to:
  /// **'s'**
  String get slideshowSeconds;

  /// No description provided for @slideshowError.
  ///
  /// In en, this message translates to:
  /// **'Unable to read images. Choose an accessible folder containing valid images.'**
  String get slideshowError;

  /// No description provided for @slideshowFolder.
  ///
  /// In en, this message translates to:
  /// **'Choose folder'**
  String get slideshowFolder;

  /// No description provided for @slideshowRecursive.
  ///
  /// In en, this message translates to:
  /// **'Include subfolders'**
  String get slideshowRecursive;

  /// No description provided for @weatherSourceKeyRequired.
  ///
  /// In en, this message translates to:
  /// **'Add an API key for this weather source.'**
  String get weatherSourceKeyRequired;

  /// No description provided for @weatherOpenWeatherCredit.
  ///
  /// In en, this message translates to:
  /// **'Weather: OpenWeather (openweathermap.org). Daily values summarize the available three-hour forecast periods.'**
  String get weatherOpenWeatherCredit;

  /// No description provided for @weatherOpenWeatherHint.
  ///
  /// In en, this message translates to:
  /// **'Use your key for Current Weather and 5 day / 3 hour Forecast. Each update makes two requests; access and limits depend on your plan.'**
  String get weatherOpenWeatherHint;

  /// No description provided for @weatherOpenWeatherKey.
  ///
  /// In en, this message translates to:
  /// **'OpenWeather API key'**
  String get weatherOpenWeatherKey;

  /// No description provided for @mediaPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get mediaPause;

  /// No description provided for @showNowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Show Now playing on Home'**
  String get showNowPlaying;

  /// No description provided for @nowPlayingAccessHint.
  ///
  /// In en, this message translates to:
  /// **'Media controls require notification access for CuteLauncher. Only actions provided by the player are shown.'**
  String get nowPlayingAccessHint;

  /// No description provided for @nowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now playing'**
  String get nowPlaying;

  /// No description provided for @mediaNext.
  ///
  /// In en, this message translates to:
  /// **'Next track'**
  String get mediaNext;

  /// No description provided for @mediaPlay.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get mediaPlay;

  /// No description provided for @mediaControlError.
  ///
  /// In en, this message translates to:
  /// **'The player is unavailable or did not accept this action.'**
  String get mediaControlError;

  /// No description provided for @nightUsageAccess.
  ///
  /// In en, this message translates to:
  /// **'Allow usage access'**
  String get nightUsageAccess;

  /// No description provided for @nightExcludedAppsHint.
  ///
  /// In en, this message translates to:
  /// **'The overlay and scheduled TCL filter pause in selected apps. Usage access is required; without it, exclusions cannot be applied.'**
  String get nightExcludedAppsHint;

  /// No description provided for @nightExcludedApps.
  ///
  /// In en, this message translates to:
  /// **'Excluded apps'**
  String get nightExcludedApps;

  /// No description provided for @adbPairPort.
  ///
  /// In en, this message translates to:
  /// **'Pairing port'**
  String get adbPairPort;

  /// No description provided for @adbPairOverlayHint.
  ///
  /// In en, this message translates to:
  /// **'Open Wireless debugging and Pair with pairing code. Keep the system code dialog open. This form becomes active after 30 seconds. Enter both ports and the code shown by Android.'**
  String get adbPairOverlayHint;

  /// No description provided for @adbOverlaySettings.
  ///
  /// In en, this message translates to:
  /// **'Return control to Settings for 30 seconds'**
  String get adbOverlaySettings;

  /// No description provided for @adbTlsHint.
  ///
  /// In en, this message translates to:
  /// **'Use Wireless debugging in Developer options. Pairing and connection have different ports. If your firmware has no pairing-code screen or blocks overlay windows, use TCP / RSA instead. All connections remain local to this device.'**
  String get adbTlsHint;

  /// No description provided for @adbPaired.
  ///
  /// In en, this message translates to:
  /// **'Paired. Check the connection using the Wireless debugging connection port.'**
  String get adbPaired;

  /// No description provided for @adbTransport.
  ///
  /// In en, this message translates to:
  /// **'Connection method'**
  String get adbTransport;

  /// No description provided for @adbPairCode.
  ///
  /// In en, this message translates to:
  /// **'Six-digit code'**
  String get adbPairCode;

  /// No description provided for @adbOverlayRequired.
  ///
  /// In en, this message translates to:
  /// **'Code entry over Settings requires permission to display over other apps.'**
  String get adbOverlayRequired;

  /// No description provided for @adbOverlayPermission.
  ///
  /// In en, this message translates to:
  /// **'Allow display over other apps'**
  String get adbOverlayPermission;

  /// No description provided for @adbTlsUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This firmware cannot open the required Settings screen or pairing overlay. Use TCP / RSA.'**
  String get adbTlsUnsupported;

  /// No description provided for @adbConnectPort.
  ///
  /// In en, this message translates to:
  /// **'Connection port'**
  String get adbConnectPort;

  /// No description provided for @adbTls.
  ///
  /// In en, this message translates to:
  /// **'TLS / pairing code'**
  String get adbTls;

  /// No description provided for @adbTcp.
  ///
  /// In en, this message translates to:
  /// **'TCP / RSA'**
  String get adbTcp;

  /// No description provided for @adbPairingFailed.
  ///
  /// In en, this message translates to:
  /// **'Pairing failed. Check the code and pairing port, keep the Android code dialog open, and try again.'**
  String get adbPairingFailed;

  /// No description provided for @adbTlsDisabled.
  ///
  /// In en, this message translates to:
  /// **'Wireless debugging is disabled or its state is unavailable. Enable it in Developer options.'**
  String get adbTlsDisabled;

  /// No description provided for @adbPairOverlay.
  ///
  /// In en, this message translates to:
  /// **'Enter pairing code over Settings'**
  String get adbPairOverlay;

  /// No description provided for @adbPair.
  ///
  /// In en, this message translates to:
  /// **'Pair'**
  String get adbPair;

  /// No description provided for @adbDeveloperSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Developer options'**
  String get adbDeveloperSettings;

  /// No description provided for @adbTwoWindowsHint.
  ///
  /// In en, this message translates to:
  /// **'If this firmware supports two windows, keep the system pairing dialog open beside CuteLauncher and enter its code here. Direct pairing is available only while both windows are open.'**
  String get adbTwoWindowsHint;

  /// No description provided for @adbTwoWindows.
  ///
  /// In en, this message translates to:
  /// **'Open Settings in a second window'**
  String get adbTwoWindows;

  /// No description provided for @autoLaunchBoot.
  ///
  /// In en, this message translates to:
  /// **'After device boot'**
  String get autoLaunchBoot;

  /// No description provided for @autoLaunchOff.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get autoLaunchOff;

  /// No description provided for @autoLaunchTitle.
  ///
  /// In en, this message translates to:
  /// **'Autostart'**
  String get autoLaunchTitle;

  /// No description provided for @autoLaunchDelay.
  ///
  /// In en, this message translates to:
  /// **'Launch delay'**
  String get autoLaunchDelay;

  /// No description provided for @autoLaunchHdmi.
  ///
  /// In en, this message translates to:
  /// **'Switch to a selected HDMI input'**
  String get autoLaunchHdmi;

  /// No description provided for @autoLaunchWake.
  ///
  /// In en, this message translates to:
  /// **'After wake'**
  String get autoLaunchWake;

  /// No description provided for @autoLaunchHint.
  ///
  /// In en, this message translates to:
  /// **'Choose an app or HDMI input to open after device startup or wake. Set the event and delay below. The action runs once when Android shows CuteLauncher. Any remote input or leaving the home screen cancels the wait. You can freely change HDMI inputs afterward. Set CuteLauncher as the default launcher or enable Start on boot if needed. Wake detection requires CuteLauncher to remain running.'**
  String get autoLaunchHint;

  /// No description provided for @autoLaunchSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} seconds'**
  String autoLaunchSeconds(int seconds);

  /// No description provided for @autoLaunchApp.
  ///
  /// In en, this message translates to:
  /// **'Open a selected app'**
  String get autoLaunchApp;

  /// No description provided for @autoLaunchTarget.
  ///
  /// In en, this message translates to:
  /// **'Launch target'**
  String get autoLaunchTarget;

  /// No description provided for @autoLaunchUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The target is unavailable or the firmware does not allow this action.'**
  String get autoLaunchUnavailable;

  /// No description provided for @autoLaunchCancelled.
  ///
  /// In en, this message translates to:
  /// **'Delayed launch cancelled.'**
  String get autoLaunchCancelled;

  /// No description provided for @syncTitle.
  ///
  /// In en, this message translates to:
  /// **'Exchange settings'**
  String get syncTitle;

  /// No description provided for @syncHint.
  ///
  /// In en, this message translates to:
  /// **'Save a settings file, transfer it to another device and open it there. Exchange the file back to bring both devices up to date. Interface, tile style and display preferences are shared. Apps, sections, wallpaper files, permissions, HOME, launch rules and secrets stay on this device. This is manual exchange; no account or background network connection is used.'**
  String get syncHint;

  /// No description provided for @syncExport.
  ///
  /// In en, this message translates to:
  /// **'Save changes to a file'**
  String get syncExport;

  /// No description provided for @syncImport.
  ///
  /// In en, this message translates to:
  /// **'Open changes from another device'**
  String get syncImport;

  /// No description provided for @syncSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings exchange file saved.'**
  String get syncSaved;

  /// No description provided for @syncFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to exchange settings. No partial import is kept. Check the file or open it again if settings changed during review.'**
  String get syncFailed;

  /// No description provided for @syncPreviewHint.
  ///
  /// In en, this message translates to:
  /// **'Review changes before applying. For conflicts, select each row to choose this device or the file. Keeping this device is selected initially. Cancel leaves settings unchanged.'**
  String get syncPreviewHint;

  /// No description provided for @syncNoChanges.
  ///
  /// In en, this message translates to:
  /// **'No new settings. Apply to acknowledge the shared history.'**
  String get syncNoChanges;

  /// No description provided for @syncLocalValue.
  ///
  /// In en, this message translates to:
  /// **'This device: {value}'**
  String syncLocalValue(String value);

  /// No description provided for @syncFileValue.
  ///
  /// In en, this message translates to:
  /// **'From file: {value}'**
  String syncFileValue(String value);

  /// No description provided for @syncKeepLocal.
  ///
  /// In en, this message translates to:
  /// **'Conflict: keep this device'**
  String get syncKeepLocal;

  /// No description provided for @syncUseFile.
  ///
  /// In en, this message translates to:
  /// **'Conflict: use the file'**
  String get syncUseFile;

  /// No description provided for @syncApply.
  ///
  /// In en, this message translates to:
  /// **'Apply reviewed changes'**
  String get syncApply;

  /// No description provided for @syncApplied.
  ///
  /// In en, this message translates to:
  /// **'Settings exchanged. Save a new file to send the result back.'**
  String get syncApplied;

  /// No description provided for @syncStyleParameters.
  ///
  /// In en, this message translates to:
  /// **'Custom style: {count} parameters (differences below)'**
  String syncStyleParameters(int count);

  /// No description provided for @cloudBackups.
  ///
  /// In en, this message translates to:
  /// **'Cloud backups'**
  String get cloudBackups;

  /// No description provided for @cloudHelp.
  ///
  /// In en, this message translates to:
  /// **'WebDAV / Nextcloud. Enter the HTTPS address of an existing folder and an app password. Transfers are manual; this folder stores the latest copy.'**
  String get cloudHelp;

  /// No description provided for @cloudUrl.
  ///
  /// In en, this message translates to:
  /// **'Folder HTTPS address'**
  String get cloudUrl;

  /// No description provided for @cloudUser.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get cloudUser;

  /// No description provided for @cloudPassword.
  ///
  /// In en, this message translates to:
  /// **'App password'**
  String get cloudPassword;

  /// No description provided for @cloudConnect.
  ///
  /// In en, this message translates to:
  /// **'Check and save account'**
  String get cloudConnect;

  /// No description provided for @cloudCheck.
  ///
  /// In en, this message translates to:
  /// **'Check connection'**
  String get cloudCheck;

  /// No description provided for @cloudDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect account'**
  String get cloudDisconnect;

  /// No description provided for @cloudDisconnectConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove this account from the device? Copies in the cloud will remain.'**
  String get cloudDisconnectConfirm;

  /// No description provided for @cloudUpload.
  ///
  /// In en, this message translates to:
  /// **'Save a copy to the cloud'**
  String get cloudUpload;

  /// No description provided for @cloudDownload.
  ///
  /// In en, this message translates to:
  /// **'Restore from the cloud'**
  String get cloudDownload;

  /// No description provided for @cloudUploadConfirm.
  ///
  /// In en, this message translates to:
  /// **'Replace cutelauncher_backup.json in this folder with the current settings and data?'**
  String get cloudUploadConfirm;

  /// No description provided for @cloudSuccess.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get cloudSuccess;

  /// No description provided for @cloudConfigurationError.
  ///
  /// In en, this message translates to:
  /// **'Check the HTTPS folder address, username and app password.'**
  String get cloudConfigurationError;

  /// No description provided for @cloudAuthorizationError.
  ///
  /// In en, this message translates to:
  /// **'Access denied. Check your account and folder permissions.'**
  String get cloudAuthorizationError;

  /// No description provided for @cloudMissingError.
  ///
  /// In en, this message translates to:
  /// **'The folder or backup was not found.'**
  String get cloudMissingError;

  /// No description provided for @cloudUnsupportedError.
  ///
  /// In en, this message translates to:
  /// **'This address does not support the required WebDAV operations. Redirects are not followed; enter the final folder address.'**
  String get cloudUnsupportedError;

  /// No description provided for @cloudNetworkError.
  ///
  /// In en, this message translates to:
  /// **'Connection failed or timed out. Try again when the network is available.'**
  String get cloudNetworkError;

  /// No description provided for @cloudFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not complete the backup action. Check storage access and try again.'**
  String get cloudFailed;

  /// No description provided for @cloudStorageError.
  ///
  /// In en, this message translates to:
  /// **'Account storage is unavailable. Disconnect and configure the account again.'**
  String get cloudStorageError;

  /// No description provided for @adbPermissionChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking access…'**
  String get adbPermissionChecking;

  /// No description provided for @adbPermissionConnected.
  ///
  /// In en, this message translates to:
  /// **'ADB connected · grant permission'**
  String get adbPermissionConnected;

  /// No description provided for @adbPermissionDisconnected.
  ///
  /// In en, this message translates to:
  /// **'ADB disconnected · set up connection'**
  String get adbPermissionDisconnected;

  /// No description provided for @adbSetupIntro.
  ///
  /// In en, this message translates to:
  /// **'Enable debugging and network ADB in the device developer settings, then trust CuteLauncher. All ADB actions are at your own risk.'**
  String get adbSetupIntro;

  /// No description provided for @adbOpenConnectionSettings.
  ///
  /// In en, this message translates to:
  /// **'Open ADB connection settings'**
  String get adbOpenConnectionSettings;

  /// No description provided for @adbConnectionBlock.
  ///
  /// In en, this message translates to:
  /// **'ADB connection'**
  String get adbConnectionBlock;

  /// No description provided for @adbNotChecked.
  ///
  /// In en, this message translates to:
  /// **'Connection not checked'**
  String get adbNotChecked;

  /// No description provided for @adbApplied.
  ///
  /// In en, this message translates to:
  /// **'Already applied'**
  String get adbApplied;

  /// No description provided for @adbNotApplied.
  ///
  /// In en, this message translates to:
  /// **'Not applied yet'**
  String get adbNotApplied;

  /// No description provided for @adbDefaultBlock.
  ///
  /// In en, this message translates to:
  /// **'Default launcher'**
  String get adbDefaultBlock;

  /// No description provided for @adbSystemDefault.
  ///
  /// In en, this message translates to:
  /// **'Open system default launcher setting'**
  String get adbSystemDefault;

  /// No description provided for @adbAssignDefault.
  ///
  /// In en, this message translates to:
  /// **'Set CuteLauncher as default launcher via ADB'**
  String get adbAssignDefault;

  /// No description provided for @adbRestoreDefault.
  ///
  /// In en, this message translates to:
  /// **'Restore the previous default launcher via ADB'**
  String get adbRestoreDefault;

  /// No description provided for @adbDefaultHint.
  ///
  /// In en, this message translates to:
  /// **'Use ADB if the system menu cannot set the default launcher.'**
  String get adbDefaultHint;

  /// No description provided for @adbBuiltinHint.
  ///
  /// In en, this message translates to:
  /// **'Disabling the built-in launcher may cause some remote buttons and manufacturer-specific menus to stop working. Re-enable the built-in launcher to undo this.'**
  String get adbBuiltinHint;

  /// No description provided for @adbHomeBlock.
  ///
  /// In en, this message translates to:
  /// **'Home button and startup'**
  String get adbHomeBlock;

  /// No description provided for @adbEnableService.
  ///
  /// In en, this message translates to:
  /// **'Enable CuteLauncher accessibility service via ADB'**
  String get adbEnableService;

  /// No description provided for @adbHomeOverride.
  ///
  /// In en, this message translates to:
  /// **'Override the Home button'**
  String get adbHomeOverride;

  /// No description provided for @adbHomeOptional.
  ///
  /// In en, this message translates to:
  /// **'If the built-in launcher is disabled, overriding Home and launching at device startup are optional.'**
  String get adbHomeOptional;

  /// No description provided for @adbEnableBuiltin.
  ///
  /// In en, this message translates to:
  /// **'Enable built-in launcher via ADB'**
  String get adbEnableBuiltin;

  /// No description provided for @adbDisableBuiltin.
  ///
  /// In en, this message translates to:
  /// **'Disable built-in launcher via ADB'**
  String get adbDisableBuiltin;

  /// No description provided for @adbNoBuiltin.
  ///
  /// In en, this message translates to:
  /// **'No built-in Google TV / Android TV launchers found.'**
  String get adbNoBuiltin;

  /// No description provided for @adbChanged.
  ///
  /// In en, this message translates to:
  /// **'State changed. Check the connection and confirm the action again.'**
  String get adbChanged;

  /// No description provided for @adbEffectHome.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher will ask Android to make it the default launcher and then verify the result. The current launcher will be saved for restoration.'**
  String get adbEffectHome;

  /// No description provided for @adbEffectRestore.
  ///
  /// In en, this message translates to:
  /// **'The previous launcher will be enabled and made default. If unavailable or not saved, the first available other launcher is selected. This does not disable Home Button Fix.'**
  String get adbEffectRestore;

  /// No description provided for @adbEffectDisable.
  ///
  /// In en, this message translates to:
  /// **'The built-in launcher app will be disabled for the Android user. Manufacturer-specific menus and buttons may stop working. The app is not uninstalled.'**
  String get adbEffectDisable;

  /// No description provided for @adbRecoveryHomeDisable.
  ///
  /// In en, this message translates to:
  /// **'The entire Google TV setup wizard, including its recovery home screen, will also be disabled so that CuteLauncher can become the default launcher. Setup wizard features will be unavailable until restoration. The original states of both packages will be saved for restoration.'**
  String get adbRecoveryHomeDisable;

  /// No description provided for @adbRecoveryHomeRestore.
  ///
  /// In en, this message translates to:
  /// **'The Google TV setup wizard will also return to its saved state.'**
  String get adbRecoveryHomeRestore;

  /// No description provided for @adbDisableHomeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Another home screen has a higher priority. It cannot be disabled safely by this launcher.'**
  String get adbDisableHomeUnavailable;

  /// No description provided for @adbEffectEnable.
  ///
  /// In en, this message translates to:
  /// **'The built-in launcher will be restored to its saved state, or enabled if no state was saved. The system may select it as the default launcher again.'**
  String get adbEffectEnable;

  /// No description provided for @adbEffectAccessibility.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher accessibility service will be enabled. It can receive Home events; interception is controlled by a separate switch. Other services are preserved.'**
  String get adbEffectAccessibility;

  /// No description provided for @adbEffectAccessibilityRestore.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher service will return to its state before ADB access was granted. Other accessibility services are preserved.'**
  String get adbEffectAccessibilityRestore;

  /// No description provided for @adbEffectOverlay.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher will be allowed to display windows over other apps, including the night filter.'**
  String get adbEffectOverlay;

  /// No description provided for @adbEffectNotifications.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher will receive notification access through its own listener service.'**
  String get adbEffectNotifications;

  /// No description provided for @adbEffectWatchNext.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher will receive access to Continue watching data.'**
  String get adbEffectWatchNext;

  /// No description provided for @adbEffectUsage.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher will receive usage statistics access for traffic and foreground app detection.'**
  String get adbEffectUsage;

  /// No description provided for @adbEffectWriteSettings.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher will be allowed to change system brightness settings.'**
  String get adbEffectWriteSettings;

  /// No description provided for @adbNoAvailableLauncher.
  ///
  /// In en, this message translates to:
  /// **'No other installed launchers were found. Restoration is unavailable.'**
  String get adbNoAvailableLauncher;

  /// No description provided for @adbUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Unavailable on this device: no supported ADB command.'**
  String get adbUnsupported;

  /// No description provided for @adbHomeUnchanged.
  ///
  /// In en, this message translates to:
  /// **'Android kept the current launcher. To open CuteLauncher with the Home button, set up Home Button Fix.'**
  String get adbHomeUnchanged;

  /// No description provided for @nightBatteryExempt.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher is exempt from optimization'**
  String get nightBatteryExempt;

  /// No description provided for @nightBatteryHint.
  ///
  /// In en, this message translates to:
  /// **'May help the schedule run in the background. Does not guarantee the process survives standby.'**
  String get nightBatteryHint;

  /// No description provided for @nightBatteryOptimized.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher is subject to optimization'**
  String get nightBatteryOptimized;

  /// No description provided for @nightBatteryTitle.
  ///
  /// In en, this message translates to:
  /// **'Battery optimization'**
  String get nightBatteryTitle;

  /// No description provided for @nightBatteryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'System settings are unavailable on this firmware or access was denied.'**
  String get nightBatteryUnavailable;

  /// No description provided for @nightBatteryUnknown.
  ///
  /// In en, this message translates to:
  /// **'Exemption status unknown'**
  String get nightBatteryUnknown;

  /// No description provided for @nightBatteryOpenApps.
  ///
  /// In en, this message translates to:
  /// **'Open Apps settings'**
  String get nightBatteryOpenApps;

  /// No description provided for @nightBatteryGuide.
  ///
  /// In en, this message translates to:
  /// **'1. In Apps settings, open Special app access.\n2. Select Battery optimization (sometimes Energy saver).\n3. Find CuteLauncher; select All apps if needed.\n4. Disable optimization or select Unrestricted.\nMenu names and availability depend on the device firmware.'**
  String get nightBatteryGuide;

  /// No description provided for @updateNotifications.
  ///
  /// In en, this message translates to:
  /// **'Show update notifications'**
  String get updateNotifications;

  /// No description provided for @diagnosticsSave.
  ///
  /// In en, this message translates to:
  /// **'Save report to file'**
  String get diagnosticsSave;

  /// No description provided for @diagnosticsSaved.
  ///
  /// In en, this message translates to:
  /// **'Report saved'**
  String get diagnosticsSaved;

  /// No description provided for @diagnosticsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the report. Check the file manager and destination folder.'**
  String get diagnosticsSaveFailed;

  /// No description provided for @memoryCacheSize.
  ///
  /// In en, this message translates to:
  /// **'Image cache size'**
  String get memoryCacheSize;

  /// No description provided for @memoryProcess.
  ///
  /// In en, this message translates to:
  /// **'App memory'**
  String get memoryProcess;

  /// No description provided for @memoryImages.
  ///
  /// In en, this message translates to:
  /// **'Image caches'**
  String get memoryImages;

  /// No description provided for @diagnosticsExportOpened.
  ///
  /// In en, this message translates to:
  /// **'Choose a folder in the file manager and save the report.'**
  String get diagnosticsExportOpened;

  /// No description provided for @adbDisableService.
  ///
  /// In en, this message translates to:
  /// **'Disable CuteLauncher accessibility service via ADB'**
  String get adbDisableService;

  /// No description provided for @adbDefaultSettings.
  ///
  /// In en, this message translates to:
  /// **'Default launcher settings'**
  String get adbDefaultSettings;

  /// No description provided for @adbHomeSettings.
  ///
  /// In en, this message translates to:
  /// **'Home button settings'**
  String get adbHomeSettings;

  /// No description provided for @adbAccessibilitySettings.
  ///
  /// In en, this message translates to:
  /// **'Open accessibility settings'**
  String get adbAccessibilitySettings;

  /// No description provided for @adbAccessibilityGuide.
  ///
  /// In en, this message translates to:
  /// **'Enable the CuteLauncher service in Android settings, then return to the launcher.'**
  String get adbAccessibilityGuide;

  /// No description provided for @adbEffectAccessibilityDisable.
  ///
  /// In en, this message translates to:
  /// **'The CuteLauncher service will be disabled. Home interception will stop. Other accessibility services are preserved.'**
  String get adbEffectAccessibilityDisable;

  /// No description provided for @backupAutoEnabled.
  ///
  /// In en, this message translates to:
  /// **'Automatic backup'**
  String get backupAutoEnabled;

  /// No description provided for @backupClientId.
  ///
  /// In en, this message translates to:
  /// **'Client ID'**
  String get backupClientId;

  /// No description provided for @backupClientSecret.
  ///
  /// In en, this message translates to:
  /// **'Client Secret'**
  String get backupClientSecret;

  /// No description provided for @backupCloudImportConfirm.
  ///
  /// In en, this message translates to:
  /// **'All local settings, categories and images will be replaced with cloud data. Continue?'**
  String get backupCloudImportConfirm;

  /// No description provided for @backupConfigured.
  ///
  /// In en, this message translates to:
  /// **'Configured'**
  String get backupConfigured;

  /// No description provided for @backupConfigureConnection.
  ///
  /// In en, this message translates to:
  /// **'Configure connection'**
  String get backupConfigureConnection;

  /// No description provided for @backupCheckingConnection.
  ///
  /// In en, this message translates to:
  /// **'Checking connection…'**
  String get backupCheckingConnection;

  /// No description provided for @backupConnectionVerified.
  ///
  /// In en, this message translates to:
  /// **'Connection check passed'**
  String get backupConnectionVerified;

  /// No description provided for @backupConnectionCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not check the connection.'**
  String get backupConnectionCheckFailed;

  /// No description provided for @backupConnection.
  ///
  /// In en, this message translates to:
  /// **'Connection settings'**
  String get backupConnection;

  /// No description provided for @backupCreated.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get backupCreated;

  /// No description provided for @backupDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get backupDaily;

  /// No description provided for @backupDriveHelp.
  ///
  /// In en, this message translates to:
  /// **'Select Connect Google Drive and confirm the code on your phone. Backups are visible in the CuteLauncher folder in Google Drive, where you can download or delete them. Keep file names unchanged for in-app restore. Reconnect after upgrading from hidden backups; old backups are not migrated automatically.'**
  String get backupDriveHelp;

  /// No description provided for @backupFrequency.
  ///
  /// In en, this message translates to:
  /// **'Backup frequency'**
  String get backupFrequency;

  /// No description provided for @backupHourly.
  ///
  /// In en, this message translates to:
  /// **'Hourly'**
  String get backupHourly;

  /// No description provided for @backupLocal.
  ///
  /// In en, this message translates to:
  /// **'Local copies'**
  String get backupLocal;

  /// No description provided for @backupMinutes.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get backupMinutes;

  /// No description provided for @backupMode.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get backupMode;

  /// No description provided for @backupNever.
  ///
  /// In en, this message translates to:
  /// **'No backup yet'**
  String get backupNever;

  /// No description provided for @backupNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Not configured'**
  String get backupNotConfigured;

  /// No description provided for @backupOptions.
  ///
  /// In en, this message translates to:
  /// **'Backup options'**
  String get backupOptions;

  /// No description provided for @backupSaveMode.
  ///
  /// In en, this message translates to:
  /// **'Automatic backup'**
  String get backupSaveMode;

  /// No description provided for @backupScope.
  ///
  /// In en, this message translates to:
  /// **'Backup across devices'**
  String get backupScope;

  /// No description provided for @backupSyncScope.
  ///
  /// In en, this message translates to:
  /// **'Synchronization across devices'**
  String get backupSyncScope;

  /// No description provided for @backupSeparate.
  ///
  /// In en, this message translates to:
  /// **'Separate for each device'**
  String get backupSeparate;

  /// No description provided for @backupShared.
  ///
  /// In en, this message translates to:
  /// **'Same settings for all devices'**
  String get backupShared;

  /// No description provided for @backupStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get backupStorage;

  /// No description provided for @backupSyncHelp.
  ///
  /// In en, this message translates to:
  /// **'Download data and upload changes. The latest change wins conflicts. Device clocks must be correct. Synchronization runs while the launcher is open.'**
  String get backupSyncHelp;

  /// No description provided for @backupSyncLimit.
  ///
  /// In en, this message translates to:
  /// **'Check no more often than'**
  String get backupSyncLimit;

  /// No description provided for @backupSyncMode.
  ///
  /// In en, this message translates to:
  /// **'Settings sync'**
  String get backupSyncMode;

  /// No description provided for @backupSyncOptions.
  ///
  /// In en, this message translates to:
  /// **'Synchronization options'**
  String get backupSyncOptions;

  /// No description provided for @backupTime.
  ///
  /// In en, this message translates to:
  /// **'Backup time'**
  String get backupTime;

  /// No description provided for @backupWeekday.
  ///
  /// In en, this message translates to:
  /// **'Day of week'**
  String get backupWeekday;

  /// No description provided for @backupWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get backupWeekly;

  /// No description provided for @backupGoogleDrive.
  ///
  /// In en, this message translates to:
  /// **'Google Drive'**
  String get backupGoogleDrive;

  /// No description provided for @backupLocalHelp.
  ///
  /// In en, this message translates to:
  /// **'Local copies are deleted with the app or its data. Keep a copy outside the device too.'**
  String get backupLocalHelp;

  /// No description provided for @panelObjectOrder.
  ///
  /// In en, this message translates to:
  /// **'Object order'**
  String get panelObjectOrder;

  /// No description provided for @panelInformationGroup.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get panelInformationGroup;

  /// No description provided for @panelOrderHint.
  ///
  /// In en, this message translates to:
  /// **'◄ / ► selects or finishes moving; ▲ / ▼ reorders objects and moves them between sides at group boundaries; OK / Back finishes moving.'**
  String get panelOrderHint;

  /// No description provided for @panelTextBackgroundTransparency.
  ///
  /// In en, this message translates to:
  /// **'Text and button background transparency'**
  String get panelTextBackgroundTransparency;

  /// No description provided for @weatherCityHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the city name in English, for example Moscow.'**
  String get weatherCityHint;

  /// No description provided for @weatherCityNotFound.
  ///
  /// In en, this message translates to:
  /// **'Could not identify the city. Select it in location settings.'**
  String get weatherCityNotFound;

  /// No description provided for @weatherLocationAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Get automatically'**
  String get weatherLocationAutomatic;

  /// No description provided for @weatherLocationAutomaticHint.
  ///
  /// In en, this message translates to:
  /// **'Get device coordinates. Location permission is required.'**
  String get weatherLocationAutomaticHint;

  /// No description provided for @weatherLocationManual.
  ///
  /// In en, this message translates to:
  /// **'Enter manually'**
  String get weatherLocationManual;

  /// No description provided for @manualLocationInput.
  ///
  /// In en, this message translates to:
  /// **'Input method'**
  String get manualLocationInput;

  /// No description provided for @manualLocationCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get manualLocationCity;

  /// No description provided for @manualLocationCoordinates.
  ///
  /// In en, this message translates to:
  /// **'Coordinates'**
  String get manualLocationCoordinates;

  /// No description provided for @weatherLocationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Allow location access in Android settings and try again.'**
  String get weatherLocationPermissionDenied;

  /// No description provided for @weatherLocationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not obtain coordinates. Check Android location settings or enter a city manually.'**
  String get weatherLocationUnavailable;

  /// No description provided for @nightFilterSettings.
  ///
  /// In en, this message translates to:
  /// **'Filter settings'**
  String get nightFilterSettings;

  /// No description provided for @nightScheduleMenu.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get nightScheduleMenu;

  /// No description provided for @nightScheduleInactive.
  ///
  /// In en, this message translates to:
  /// **'Schedule is off'**
  String get nightScheduleInactive;

  /// No description provided for @nightLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get nightLocation;

  /// No description provided for @nightLocationAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Get automatically'**
  String get nightLocationAutomatic;

  /// No description provided for @nightLocationManual.
  ///
  /// In en, this message translates to:
  /// **'Enter manually'**
  String get nightLocationManual;

  /// No description provided for @nightLocationFailed.
  ///
  /// In en, this message translates to:
  /// **'Location unavailable. Check permission and system location settings.'**
  String get nightLocationFailed;

  /// No description provided for @nightCitySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the city name. You can add a region or country after a comma.'**
  String get nightCitySearchHint;

  /// No description provided for @nightOverlayBrief.
  ///
  /// In en, this message translates to:
  /// **'Allows the filter to appear over other apps.'**
  String get nightOverlayBrief;

  /// No description provided for @weatherGetLocation.
  ///
  /// In en, this message translates to:
  /// **'Get location'**
  String get weatherGetLocation;

  /// No description provided for @backupLastCreated.
  ///
  /// In en, this message translates to:
  /// **'Last backup'**
  String get backupLastCreated;

  /// No description provided for @backupManagement.
  ///
  /// In en, this message translates to:
  /// **'Manage backups'**
  String get backupManagement;

  /// No description provided for @backupCopyList.
  ///
  /// In en, this message translates to:
  /// **'Backup list'**
  String get backupCopyList;

  /// No description provided for @backupRefreshCopyList.
  ///
  /// In en, this message translates to:
  /// **'Refresh backup list'**
  String get backupRefreshCopyList;

  /// No description provided for @backupCreateNow.
  ///
  /// In en, this message translates to:
  /// **'Create backup now'**
  String get backupCreateNow;

  /// No description provided for @backupFolderPath.
  ///
  /// In en, this message translates to:
  /// **'Backup folder'**
  String get backupFolderPath;

  /// No description provided for @backupPrivateFolder.
  ///
  /// In en, this message translates to:
  /// **'Private application folder'**
  String get backupPrivateFolder;

  /// No description provided for @backupRestoreCopy.
  ///
  /// In en, this message translates to:
  /// **'Restore this backup'**
  String get backupRestoreCopy;

  /// No description provided for @backupDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete the selected backup?'**
  String get backupDeleteConfirm;

  /// No description provided for @blockedAppsGroup.
  ///
  /// In en, this message translates to:
  /// **'Blocked apps'**
  String get blockedAppsGroup;

  /// No description provided for @notificationSettingsButton.
  ///
  /// In en, this message translates to:
  /// **'Notification settings'**
  String get notificationSettingsButton;

  /// No description provided for @hidePersistentNotificationsHint.
  ///
  /// In en, this message translates to:
  /// **'Hide persistent notifications in the list and over other apps.'**
  String get hidePersistentNotificationsHint;

  /// No description provided for @nightTransitionTime.
  ///
  /// In en, this message translates to:
  /// **'Transition time'**
  String get nightTransitionTime;

  /// No description provided for @brightnessSolar.
  ///
  /// In en, this message translates to:
  /// **'Use night mode schedule'**
  String get brightnessSolar;

  /// No description provided for @brightnessAfterSunrise.
  ///
  /// In en, this message translates to:
  /// **'After sunrise'**
  String get brightnessAfterSunrise;

  /// No description provided for @brightnessAfterSunset.
  ///
  /// In en, this message translates to:
  /// **'After sunset'**
  String get brightnessAfterSunset;

  /// No description provided for @brightnessTransitionTime.
  ///
  /// In en, this message translates to:
  /// **'Brightness transition time'**
  String get brightnessTransitionTime;

  /// No description provided for @brightnessSolarUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Night mode schedule is unavailable. Check its times and location.'**
  String get brightnessSolarUnavailable;

  /// No description provided for @persistentNotificationCannotDelete.
  ///
  /// In en, this message translates to:
  /// **'This persistent notification cannot be deleted. You can only block it.'**
  String get persistentNotificationCannotDelete;

  /// No description provided for @diagnosticsCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create the diagnostic report. Try again.'**
  String get diagnosticsCreateFailed;

  /// No description provided for @backupListFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the backup list. Check access to the selected storage.'**
  String get backupListFailed;

  /// No description provided for @updateInstallerFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the update installer. Try again and check that the Android installer is available.'**
  String get updateInstallerFailed;

  /// No description provided for @backupFolderFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not select or save the backup folder. Choose an accessible folder and try again.'**
  String get backupFolderFailed;

  /// No description provided for @updateDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not download the update. Check your internet connection and available storage.'**
  String get updateDownloadFailed;

  /// No description provided for @backupDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the backup. Check delete permissions and try again.'**
  String get backupDeleteFailed;

  /// No description provided for @updateCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not check for updates. Check your internet connection and try again.'**
  String get updateCheckFailed;

  /// No description provided for @backupCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create the backup. Check storage access and available space.'**
  String get backupCreateFailed;

  /// No description provided for @wallpaperChangeFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not change the wallpaper. Check file access and try again.'**
  String get wallpaperChangeFailed;

  /// No description provided for @backupDownloadsFolder.
  ///
  /// In en, this message translates to:
  /// **'Downloads / CuteLauncher'**
  String get backupDownloadsFolder;

  /// No description provided for @backupChooseFolder.
  ///
  /// In en, this message translates to:
  /// **'Choose a folder in file manager'**
  String get backupChooseFolder;

  /// No description provided for @backupFolderPickerUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No folder picker is available on this device. Choose Downloads / CuteLauncher or the internal app folder.'**
  String get backupFolderPickerUnavailable;

  /// No description provided for @driveConfigurationError.
  ///
  /// In en, this message translates to:
  /// **'Google Drive credentials are missing or invalid. Enter the Client ID and Client Secret of your TV OAuth client.'**
  String get driveConfigurationError;

  /// No description provided for @driveCodeExpired.
  ///
  /// In en, this message translates to:
  /// **'Google Drive sign-in timed out. Select Check and save account to get a new code.'**
  String get driveCodeExpired;

  /// No description provided for @brightnessAfterNightStart.
  ///
  /// In en, this message translates to:
  /// **'Nighttime'**
  String get brightnessAfterNightStart;

  /// No description provided for @brightnessAfterNightEnd.
  ///
  /// In en, this message translates to:
  /// **'Daytime'**
  String get brightnessAfterNightEnd;

  /// No description provided for @backupSyncSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings to synchronize'**
  String get backupSyncSettings;

  /// No description provided for @backupSyncHomeGroup.
  ///
  /// In en, this message translates to:
  /// **'Home screen, sections and apps'**
  String get backupSyncHomeGroup;

  /// No description provided for @backupSyncAppearanceGroup.
  ///
  /// In en, this message translates to:
  /// **'Appearance, wallpapers and banners'**
  String get backupSyncAppearanceGroup;

  /// No description provided for @backupSyncDisplayGroup.
  ///
  /// In en, this message translates to:
  /// **'Night mode, brightness and screensaver'**
  String get backupSyncDisplayGroup;

  /// No description provided for @backupSyncControlsGroup.
  ///
  /// In en, this message translates to:
  /// **'Launcher and device controls'**
  String get backupSyncControlsGroup;

  /// No description provided for @backupSyncGeneralGroup.
  ///
  /// In en, this message translates to:
  /// **'Language, updates and other settings'**
  String get backupSyncGeneralGroup;

  /// No description provided for @backupSyncGroupsHelp.
  ///
  /// In en, this message translates to:
  /// **'Disabled blocks stay on this device. Choose synchronization blocks separately on each device.'**
  String get backupSyncGroupsHelp;

  /// No description provided for @backupSyncGroupsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the settings selection for synchronization. Try again.'**
  String get backupSyncGroupsFailed;

  /// No description provided for @tileLayoutMode.
  ///
  /// In en, this message translates to:
  /// **'Tile layout'**
  String get tileLayoutMode;

  /// No description provided for @tileLayoutAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic by tile size'**
  String get tileLayoutAuto;

  /// No description provided for @tileLayoutColumns.
  ///
  /// In en, this message translates to:
  /// **'Fixed column count'**
  String get tileLayoutColumns;

  /// No description provided for @tileLayoutRows.
  ///
  /// In en, this message translates to:
  /// **'Fixed row count'**
  String get tileLayoutRows;

  /// No description provided for @tileRowCount.
  ///
  /// In en, this message translates to:
  /// **'Row count'**
  String get tileRowCount;

  /// No description provided for @useGlobalTileSettings.
  ///
  /// In en, this message translates to:
  /// **'Use global settings'**
  String get useGlobalTileSettings;

  /// No description provided for @centerSelection.
  ///
  /// In en, this message translates to:
  /// **'Selection position'**
  String get centerSelection;

  /// No description provided for @selectionBottom.
  ///
  /// In en, this message translates to:
  /// **'Bottom'**
  String get selectionBottom;

  /// No description provided for @selectionLower.
  ///
  /// In en, this message translates to:
  /// **'Lower middle'**
  String get selectionLower;

  /// No description provided for @selectionCenter.
  ///
  /// In en, this message translates to:
  /// **'Center'**
  String get selectionCenter;

  /// No description provided for @selectionUpper.
  ///
  /// In en, this message translates to:
  /// **'Upper middle'**
  String get selectionUpper;

  /// No description provided for @selectionTop.
  ///
  /// In en, this message translates to:
  /// **'Top'**
  String get selectionTop;

  /// No description provided for @settingsStyle.
  ///
  /// In en, this message translates to:
  /// **'Settings style'**
  String get settingsStyle;

  /// No description provided for @tileFocusEnlargement.
  ///
  /// In en, this message translates to:
  /// **'Focus enlargement'**
  String get tileFocusEnlargement;

  /// No description provided for @tileFocusShadowStrength.
  ///
  /// In en, this message translates to:
  /// **'Shadow strength'**
  String get tileFocusShadowStrength;

  /// No description provided for @tileFocusLift.
  ///
  /// In en, this message translates to:
  /// **'Lift'**
  String get tileFocusLift;

  /// No description provided for @tileFocusLiftHeight.
  ///
  /// In en, this message translates to:
  /// **'Lift height'**
  String get tileFocusLiftHeight;

  /// No description provided for @tileFocusBorderColor.
  ///
  /// In en, this message translates to:
  /// **'Focus border color'**
  String get tileFocusBorderColor;

  /// No description provided for @tileFocusAccentColor.
  ///
  /// In en, this message translates to:
  /// **'Accent color'**
  String get tileFocusAccentColor;

  /// No description provided for @tileFocusDynamicColor.
  ///
  /// In en, this message translates to:
  /// **'Dynamic colors'**
  String get tileFocusDynamicColor;

  /// No description provided for @tileSizeFromColumns.
  ///
  /// In en, this message translates to:
  /// **'Tile size is determined by the column count and section width.'**
  String get tileSizeFromColumns;

  /// No description provided for @resetSectionToGlobal.
  ///
  /// In en, this message translates to:
  /// **'Reset settings to shared values'**
  String get resetSectionToGlobal;

  /// No description provided for @resetSectionToGlobalHint.
  ///
  /// In en, this message translates to:
  /// **'Restore shared section titles, icons and background, and reset padding?'**
  String get resetSectionToGlobalHint;

  /// No description provided for @resetStyleSection.
  ///
  /// In en, this message translates to:
  /// **'Reset this section'**
  String get resetStyleSection;

  /// No description provided for @resetStyleSectionHint.
  ///
  /// In en, this message translates to:
  /// **'Restore defaults for this section only?'**
  String get resetStyleSectionHint;

  /// No description provided for @notificationStyle.
  ///
  /// In en, this message translates to:
  /// **'Notification style'**
  String get notificationStyle;

  /// No description provided for @styleBackgroundColor.
  ///
  /// In en, this message translates to:
  /// **'Background color'**
  String get styleBackgroundColor;

  /// No description provided for @styleTransparency.
  ///
  /// In en, this message translates to:
  /// **'Background transparency'**
  String get styleTransparency;

  /// No description provided for @styleTextSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get styleTextSize;

  /// No description provided for @styleTextColor.
  ///
  /// In en, this message translates to:
  /// **'Text color'**
  String get styleTextColor;

  /// No description provided for @noticeSize.
  ///
  /// In en, this message translates to:
  /// **'Notification size'**
  String get noticeSize;

  /// No description provided for @noticeStylePreview.
  ///
  /// In en, this message translates to:
  /// **'Notification preview'**
  String get noticeStylePreview;

  /// No description provided for @backupSyncHomeOptions.
  ///
  /// In en, this message translates to:
  /// **'Behavior and general options'**
  String get backupSyncHomeOptions;

  /// No description provided for @backupSyncBackground.
  ///
  /// In en, this message translates to:
  /// **'Background and custom banners'**
  String get backupSyncBackground;

  /// No description provided for @backupSyncTiles.
  ///
  /// In en, this message translates to:
  /// **'Tile, menu and notification style'**
  String get backupSyncTiles;

  /// No description provided for @backupSyncWeatherSource.
  ///
  /// In en, this message translates to:
  /// **'Source and location'**
  String get backupSyncWeatherSource;

  /// No description provided for @backupSyncWeatherDisplay.
  ///
  /// In en, this message translates to:
  /// **'Weather display and temperature units'**
  String get backupSyncWeatherDisplay;

  /// No description provided for @backupSyncNotificationSettings.
  ///
  /// In en, this message translates to:
  /// **'Notification display and filters'**
  String get backupSyncNotificationSettings;

  /// No description provided for @backupSyncOther.
  ///
  /// In en, this message translates to:
  /// **'Other settings'**
  String get backupSyncOther;

  /// No description provided for @tileFocusBorderStyle.
  ///
  /// In en, this message translates to:
  /// **'Border style'**
  String get tileFocusBorderStyle;

  /// No description provided for @tileFocusOutline.
  ///
  /// In en, this message translates to:
  /// **'Outline'**
  String get tileFocusOutline;

  /// No description provided for @tileFocusGlow.
  ///
  /// In en, this message translates to:
  /// **'Glow'**
  String get tileFocusGlow;

  /// No description provided for @tileFocusNoBorder.
  ///
  /// In en, this message translates to:
  /// **'No border'**
  String get tileFocusNoBorder;

  /// No description provided for @tileShowFocusShadow.
  ///
  /// In en, this message translates to:
  /// **'Show shadow'**
  String get tileShowFocusShadow;

  /// No description provided for @homeLayoutRow.
  ///
  /// In en, this message translates to:
  /// **'Horizontal row'**
  String get homeLayoutRow;

  /// No description provided for @homeLayoutRows.
  ///
  /// In en, this message translates to:
  /// **'Multiple rows'**
  String get homeLayoutRows;

  /// No description provided for @homeLayoutGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get homeLayoutGrid;

  /// No description provided for @homeCardCount.
  ///
  /// In en, this message translates to:
  /// **'Visible cards across'**
  String get homeCardCount;

  /// No description provided for @homeAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get homeAuto;

  /// No description provided for @homeFree.
  ///
  /// In en, this message translates to:
  /// **'Free scrolling'**
  String get homeFree;

  /// No description provided for @homeAnchored.
  ///
  /// In en, this message translates to:
  /// **'Anchored section'**
  String get homeAnchored;

  /// No description provided for @homeScrollMode.
  ///
  /// In en, this message translates to:
  /// **'Section scrolling'**
  String get homeScrollMode;

  /// No description provided for @homeSectionPosition.
  ///
  /// In en, this message translates to:
  /// **'Active section position'**
  String get homeSectionPosition;

  /// No description provided for @homeLabelMode.
  ///
  /// In en, this message translates to:
  /// **'Application labels'**
  String get homeLabelMode;

  /// No description provided for @homeLabelNone.
  ///
  /// In en, this message translates to:
  /// **'No labels'**
  String get homeLabelNone;

  /// No description provided for @homeLabelSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected application only'**
  String get homeLabelSelected;

  /// No description provided for @homeLabelAll.
  ///
  /// In en, this message translates to:
  /// **'All applications'**
  String get homeLabelAll;

  /// No description provided for @homeInherited.
  ///
  /// In en, this message translates to:
  /// **'Inherited value'**
  String get homeInherited;

  /// No description provided for @homeOwnReset.
  ///
  /// In en, this message translates to:
  /// **'Restore common settings'**
  String get homeOwnReset;

  /// No description provided for @homeParameters.
  ///
  /// In en, this message translates to:
  /// **'Home screen behavior'**
  String get homeParameters;

  /// No description provided for @homeSectionStyle.
  ///
  /// In en, this message translates to:
  /// **'Section appearance'**
  String get homeSectionStyle;

  /// No description provided for @homeSectionGap.
  ///
  /// In en, this message translates to:
  /// **'Space between sections'**
  String get homeSectionGap;

  /// No description provided for @homeSectionIcons.
  ///
  /// In en, this message translates to:
  /// **'Section icons'**
  String get homeSectionIcons;

  /// No description provided for @sectionTitleIcon.
  ///
  /// In en, this message translates to:
  /// **'Section heading icon'**
  String get sectionTitleIcon;

  /// No description provided for @sectionIconPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get sectionIconPhotos;

  /// No description provided for @sectionIconFolder.
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get sectionIconFolder;

  /// No description provided for @sectionIconReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get sectionIconReading;

  /// No description provided for @sectionIconKids.
  ///
  /// In en, this message translates to:
  /// **'Kids'**
  String get sectionIconKids;

  /// No description provided for @sectionIconSmartHome.
  ///
  /// In en, this message translates to:
  /// **'Smart home'**
  String get sectionIconSmartHome;

  /// No description provided for @sectionIconTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get sectionIconTravel;

  /// No description provided for @sectionIconPodcasts.
  ///
  /// In en, this message translates to:
  /// **'Podcasts'**
  String get sectionIconPodcasts;

  /// No description provided for @homeInactiveTransparency.
  ///
  /// In en, this message translates to:
  /// **'Inactive section transparency'**
  String get homeInactiveTransparency;

  /// No description provided for @homeFadeInactiveFeeds.
  ///
  /// In en, this message translates to:
  /// **'Also fade inactive feeds'**
  String get homeFadeInactiveFeeds;

  /// No description provided for @homeResetSection.
  ///
  /// In en, this message translates to:
  /// **'Restore inherited section appearance'**
  String get homeResetSection;

  /// No description provided for @homeCalculatedSize.
  ///
  /// In en, this message translates to:
  /// **'Size is calculated from the card count'**
  String get homeCalculatedSize;

  /// No description provided for @homeGapLimited.
  ///
  /// In en, this message translates to:
  /// **'Spacing is limited to {gap} to keep the selected card count.'**
  String homeGapLimited(int gap);

  /// No description provided for @homeResetLayout.
  ///
  /// In en, this message translates to:
  /// **'Reset section layout'**
  String get homeResetLayout;

  /// No description provided for @homeVisibleRows.
  ///
  /// In en, this message translates to:
  /// **'Fully visible rows: {count}'**
  String homeVisibleRows(int count);

  /// No description provided for @homeStylePartial.
  ///
  /// In en, this message translates to:
  /// **'Applies only to sections that inherit this value and support it in their current layout.'**
  String get homeStylePartial;

  /// No description provided for @homeStyleUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable in the current section settings. Check the layout and local overrides.'**
  String get homeStyleUnavailable;

  /// No description provided for @homeStyleNeedsRows.
  ///
  /// In en, this message translates to:
  /// **'Available for multiple rows or a grid.'**
  String get homeStyleNeedsRows;

  /// No description provided for @homeStyleNeedsLabels.
  ///
  /// In en, this message translates to:
  /// **'Enable labels to change their size and color.'**
  String get homeStyleNeedsLabels;

  /// No description provided for @homeStyleNeedsAllLabels.
  ///
  /// In en, this message translates to:
  /// **'Position applies only to labels on all cards. The selected title stays below the section.'**
  String get homeStyleNeedsAllLabels;

  /// No description provided for @homeStyleNeedsScale.
  ///
  /// In en, this message translates to:
  /// **'Select the enlargement focus effect.'**
  String get homeStyleNeedsScale;

  /// No description provided for @homeStyleNeedsLift.
  ///
  /// In en, this message translates to:
  /// **'Select the lift focus effect.'**
  String get homeStyleNeedsLift;

  /// No description provided for @homeStyleNeedsBorder.
  ///
  /// In en, this message translates to:
  /// **'Enable an outline or glow first.'**
  String get homeStyleNeedsBorder;

  /// No description provided for @homeStyleNeedsTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable the section title to show its icon.'**
  String get homeStyleNeedsTitle;

  /// No description provided for @homeStyleEconomy.
  ///
  /// In en, this message translates to:
  /// **'Disabled by memory saving. The saved value is retained.'**
  String get homeStyleEconomy;

  /// No description provided for @homeStyleOpaque.
  ///
  /// In en, this message translates to:
  /// **'Increase the tile background transparency to see blur.'**
  String get homeStyleOpaque;

  /// No description provided for @homeStyleOverridden.
  ///
  /// In en, this message translates to:
  /// **'Visible sections use their own values. Choose “Use global” in a section to apply this setting.'**
  String get homeStyleOverridden;

  /// No description provided for @homeStyleIconHint.
  ///
  /// In en, this message translates to:
  /// **'Icon size affects cards with an app icon. TV banners fill the card independently.'**
  String get homeStyleIconHint;

  /// No description provided for @homeStyleShadowHint.
  ///
  /// In en, this message translates to:
  /// **'Memory saving limits the shadow of inactive cards to 4. Focus shadow is configured separately.'**
  String get homeStyleShadowHint;

  /// No description provided for @homeStyleTransparent.
  ///
  /// In en, this message translates to:
  /// **'The tile background color is invisible at 100% transparency. Lower the background transparency to see the color.'**
  String get homeStyleTransparent;

  /// No description provided for @homeStyleSingleColumn.
  ///
  /// In en, this message translates to:
  /// **'A single-column grid has no horizontal gaps.'**
  String get homeStyleSingleColumn;

  /// No description provided for @homeStyleAutoOnly.
  ///
  /// In en, this message translates to:
  /// **'Size changes only in sections with Auto card count that inherit the global size.'**
  String get homeStyleAutoOnly;

  /// No description provided for @sleepTimerThirtySeconds.
  ///
  /// In en, this message translates to:
  /// **'30 seconds (test)'**
  String get sleepTimerThirtySeconds;

  /// No description provided for @sleepTimer.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer'**
  String get sleepTimer;

  /// No description provided for @sleepTimerMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String sleepTimerMinutes(int minutes);

  /// No description provided for @sleepTimerHours.
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, =1{1 hour} other{{hours} hours}}'**
  String sleepTimerHours(int hours);

  /// No description provided for @sleepTimerHourAndHalf.
  ///
  /// In en, this message translates to:
  /// **'1.5 hours'**
  String get sleepTimerHourAndHalf;

  /// No description provided for @sleepTimerAllowExact.
  ///
  /// In en, this message translates to:
  /// **'Allow precise timers'**
  String get sleepTimerAllowExact;

  /// No description provided for @sleepTimerExactRequired.
  ///
  /// In en, this message translates to:
  /// **'Allow precise timers in Android settings, then select a duration again.'**
  String get sleepTimerExactRequired;

  /// No description provided for @sleepTimerAccessRequired.
  ///
  /// In en, this message translates to:
  /// **'Enable CuteLauncher accessibility or connect local ADB in Settings → Other → ADB.'**
  String get sleepTimerAccessRequired;

  /// No description provided for @sleepTimerFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not set or complete the sleep timer. Check accessibility and local ADB.'**
  String get sleepTimerFailed;

  /// No description provided for @nightIgnoreHdmiInputs.
  ///
  /// In en, this message translates to:
  /// **'Ignore HDMI inputs'**
  String get nightIgnoreHdmiInputs;

  /// No description provided for @nightIgnoreHdmiInputsHint.
  ///
  /// In en, this message translates to:
  /// **'Pause the night filter while watching HDMI. Usage access is required; input detection depends on the device firmware.'**
  String get nightIgnoreHdmiInputsHint;

  /// No description provided for @inputsSettings.
  ///
  /// In en, this message translates to:
  /// **'Input settings'**
  String get inputsSettings;

  /// No description provided for @inputsUseCecNames.
  ///
  /// In en, this message translates to:
  /// **'Use device names from CEC'**
  String get inputsUseCecNames;

  /// No description provided for @inputsNamesHint.
  ///
  /// In en, this message translates to:
  /// **'Name priority: your name in CuteLauncher → CEC (if enabled) → name from Android settings → standard input name.'**
  String get inputsNamesHint;

  /// No description provided for @inputNameHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty for an automatic name'**
  String get inputNameHint;

  /// No description provided for @inputsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save input settings'**
  String get inputsSaveFailed;

  /// No description provided for @inputIcon.
  ///
  /// In en, this message translates to:
  /// **'Input icon'**
  String get inputIcon;

  /// No description provided for @inputIconTv.
  ///
  /// In en, this message translates to:
  /// **'TV'**
  String get inputIconTv;

  /// No description provided for @inputIconGame.
  ///
  /// In en, this message translates to:
  /// **'Game console'**
  String get inputIconGame;

  /// No description provided for @inputIconComputer.
  ///
  /// In en, this message translates to:
  /// **'Computer'**
  String get inputIconComputer;

  /// No description provided for @inputIconReceiver.
  ///
  /// In en, this message translates to:
  /// **'Receiver'**
  String get inputIconReceiver;

  /// No description provided for @inputIconDisc.
  ///
  /// In en, this message translates to:
  /// **'Disc player'**
  String get inputIconDisc;

  /// No description provided for @inputIconStream.
  ///
  /// In en, this message translates to:
  /// **'Streaming device'**
  String get inputIconStream;

  /// No description provided for @nightInputExclusions.
  ///
  /// In en, this message translates to:
  /// **'Input exclusions'**
  String get nightInputExclusions;

  /// No description provided for @nightSelectInputs.
  ///
  /// In en, this message translates to:
  /// **'Select inputs to ignore'**
  String get nightSelectInputs;

  /// No description provided for @nightNoInputsSelected.
  ///
  /// In en, this message translates to:
  /// **'No inputs selected. The filter will apply to every input.'**
  String get nightNoInputsSelected;

  /// No description provided for @nightPictureExclusions.
  ///
  /// In en, this message translates to:
  /// **'Picture mode exclusions'**
  String get nightPictureExclusions;

  /// No description provided for @nightPictureExclusionsHint.
  ///
  /// In en, this message translates to:
  /// **'Select modes that pause dimming, the warm overlay and the linked TCL filter. The schedule is preserved. Detection has been verified on TCL; usage access is not required.'**
  String get nightPictureExclusionsHint;

  /// No description provided for @nightPictureUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The current picture mode is unavailable on this firmware. Your selection is saved; exclusions apply only when detection succeeds.'**
  String get nightPictureUnavailable;

  /// No description provided for @nightPictureCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current mode'**
  String get nightPictureCurrent;

  /// No description provided for @nightPictureRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh current mode'**
  String get nightPictureRefresh;

  /// No description provided for @nightPictureCode.
  ///
  /// In en, this message translates to:
  /// **'Mode code'**
  String get nightPictureCode;

  /// No description provided for @nightPictureStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get nightPictureStandard;

  /// No description provided for @nightPictureDynamic.
  ///
  /// In en, this message translates to:
  /// **'Dynamic'**
  String get nightPictureDynamic;

  /// No description provided for @nightPictureMovie.
  ///
  /// In en, this message translates to:
  /// **'Movie'**
  String get nightPictureMovie;

  /// No description provided for @nightPictureSport.
  ///
  /// In en, this message translates to:
  /// **'Sport'**
  String get nightPictureSport;

  /// No description provided for @nightPictureIntelligent.
  ///
  /// In en, this message translates to:
  /// **'Intelligent'**
  String get nightPictureIntelligent;

  /// No description provided for @nightPictureBright.
  ///
  /// In en, this message translates to:
  /// **'Bright (Dolby Vision)'**
  String get nightPictureBright;

  /// No description provided for @nightPictureOrdinary.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get nightPictureOrdinary;

  /// No description provided for @systemApplications.
  ///
  /// In en, this message translates to:
  /// **'System apps'**
  String get systemApplications;

  /// No description provided for @removeFromCategory.
  ///
  /// In en, this message translates to:
  /// **'Remove from category'**
  String get removeFromCategory;

  /// No description provided for @noRemovableCategories.
  ///
  /// In en, this message translates to:
  /// **'This app has not been manually added to any sections. Apps cannot be removed from the standard automatic sections (All Apps, TV Apps, Non-TV Apps); use Hide. Favorites can be edited manually.'**
  String get noRemovableCategories;

  /// No description provided for @remoteButtonsTitle.
  ///
  /// In en, this message translates to:
  /// **'Remote button remapper'**
  String get remoteButtonsTitle;

  /// No description provided for @remoteButtonsStart.
  ///
  /// In en, this message translates to:
  /// **'Check buttons (120 s)'**
  String get remoteButtonsStart;

  /// No description provided for @remoteButtonsStop.
  ///
  /// In en, this message translates to:
  /// **'Stop checking'**
  String get remoteButtonsStop;

  /// No description provided for @remoteButtonsControlsHint.
  ///
  /// In en, this message translates to:
  /// **'Start the test, then press buttons in any menu or open app. Stop it here or wait 120 seconds.'**
  String get remoteButtonsControlsHint;

  /// No description provided for @remoteButtonsHint.
  ///
  /// In en, this message translates to:
  /// **'After the test, the report is saved at the displayed path, replacing the previous report. Copy it using ADB: adb pull <path>. Some system and manufacturer buttons may be unavailable to the service.'**
  String get remoteButtonsHint;

  /// No description provided for @remoteButtonsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No events yet. If a button opens an app, return here to see the result.'**
  String get remoteButtonsEmpty;

  /// No description provided for @remoteButtonsService.
  ///
  /// In en, this message translates to:
  /// **'Service connected'**
  String get remoteButtonsService;

  /// No description provided for @remoteButtonsRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get remoteButtonsRefresh;

  /// No description provided for @remoteBindings.
  ///
  /// In en, this message translates to:
  /// **'Button assignments'**
  String get remoteBindings;

  /// No description provided for @remoteMappingsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enable remapping'**
  String get remoteMappingsEnabled;

  /// No description provided for @remoteMappingsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add assignment'**
  String get remoteMappingsAdd;

  /// No description provided for @remoteMappingKey.
  ///
  /// In en, this message translates to:
  /// **'Button'**
  String get remoteMappingKey;

  /// No description provided for @remoteMappingAction.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get remoteMappingAction;

  /// No description provided for @remoteMappingChooseAction.
  ///
  /// In en, this message translates to:
  /// **'Choose an action'**
  String get remoteMappingChooseAction;

  /// No description provided for @remoteMappingNavigationGroup.
  ///
  /// In en, this message translates to:
  /// **'Remote buttons (keycode)'**
  String get remoteMappingNavigationGroup;

  /// No description provided for @remoteMappingPowerTimerGroup.
  ///
  /// In en, this message translates to:
  /// **'Power and timer'**
  String get remoteMappingPowerTimerGroup;

  /// No description provided for @remotePickerNavigate.
  ///
  /// In en, this message translates to:
  /// **'Navigate'**
  String get remotePickerNavigate;

  /// No description provided for @remotePickerSelect.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get remotePickerSelect;

  /// No description provided for @remoteMappingScreenSoundGroup.
  ///
  /// In en, this message translates to:
  /// **'Screen and sound'**
  String get remoteMappingScreenSoundGroup;

  /// No description provided for @remoteMappingAutomationGroup.
  ///
  /// In en, this message translates to:
  /// **'Automation'**
  String get remoteMappingAutomationGroup;

  /// No description provided for @remoteMappingLiveTv.
  ///
  /// In en, this message translates to:
  /// **'Open live TV'**
  String get remoteMappingLiveTv;

  /// No description provided for @remoteMappingTclEpg.
  ///
  /// In en, this message translates to:
  /// **'TCL TV guide'**
  String get remoteMappingTclEpg;

  /// No description provided for @remoteMappingAdbCommand.
  ///
  /// In en, this message translates to:
  /// **'ADB command'**
  String get remoteMappingAdbCommand;

  /// No description provided for @remoteMappingAdbImport.
  ///
  /// In en, this message translates to:
  /// **'Import command from file'**
  String get remoteMappingAdbImport;

  /// No description provided for @remoteMappingAdbHelp.
  ///
  /// In en, this message translates to:
  /// **'Enter an ADB shell command or choose a UTF-8 TXT or SH file. The command runs on this device when you press the assigned button.'**
  String get remoteMappingAdbHelp;

  /// No description provided for @remoteMappingAdbInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an ADB command up to 4,096 characters.'**
  String get remoteMappingAdbInvalid;

  /// No description provided for @remoteMappingDisplaySettings.
  ///
  /// In en, this message translates to:
  /// **'Display settings'**
  String get remoteMappingDisplaySettings;

  /// No description provided for @remoteMappingMenu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get remoteMappingMenu;

  /// No description provided for @remoteMappingPageUp.
  ///
  /// In en, this message translates to:
  /// **'Page up'**
  String get remoteMappingPageUp;

  /// No description provided for @remoteMappingPageDown.
  ///
  /// In en, this message translates to:
  /// **'Page down'**
  String get remoteMappingPageDown;

  /// No description provided for @remoteMappingCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get remoteMappingCopy;

  /// No description provided for @remoteMappingPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get remoteMappingPaste;

  /// No description provided for @remoteMappingChannelUp.
  ///
  /// In en, this message translates to:
  /// **'Channel +'**
  String get remoteMappingChannelUp;

  /// No description provided for @remoteMappingChannelDown.
  ///
  /// In en, this message translates to:
  /// **'Channel −'**
  String get remoteMappingChannelDown;

  /// No description provided for @remoteMappingLastChannel.
  ///
  /// In en, this message translates to:
  /// **'Last channel'**
  String get remoteMappingLastChannel;

  /// No description provided for @remoteMappingMediaPlayPause.
  ///
  /// In en, this message translates to:
  /// **'Play / pause'**
  String get remoteMappingMediaPlayPause;

  /// No description provided for @remoteMappingMediaPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get remoteMappingMediaPlay;

  /// No description provided for @remoteMappingMediaStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get remoteMappingMediaStop;

  /// No description provided for @remoteMappingMediaPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous track'**
  String get remoteMappingMediaPrevious;

  /// No description provided for @remoteMappingMediaRewind.
  ///
  /// In en, this message translates to:
  /// **'Rewind'**
  String get remoteMappingMediaRewind;

  /// No description provided for @remoteMappingMediaFastForward.
  ///
  /// In en, this message translates to:
  /// **'Fast-forward'**
  String get remoteMappingMediaFastForward;

  /// No description provided for @remoteMappingMediaRecord.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get remoteMappingMediaRecord;

  /// No description provided for @remoteMappingMediaAudioTrack.
  ///
  /// In en, this message translates to:
  /// **'Audio track'**
  String get remoteMappingMediaAudioTrack;

  /// No description provided for @remoteMappingCaptions.
  ///
  /// In en, this message translates to:
  /// **'Captions'**
  String get remoteMappingCaptions;

  /// No description provided for @remoteMappingSoundSettings.
  ///
  /// In en, this message translates to:
  /// **'Sound settings'**
  String get remoteMappingSoundSettings;

  /// No description provided for @remoteMappingManageAppsSettings.
  ///
  /// In en, this message translates to:
  /// **'Manage apps'**
  String get remoteMappingManageAppsSettings;

  /// No description provided for @remoteMappingStorageSettings.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get remoteMappingStorageSettings;

  /// No description provided for @remoteMappingCaptioningSettings.
  ///
  /// In en, this message translates to:
  /// **'Caption settings'**
  String get remoteMappingCaptioningSettings;

  /// No description provided for @remoteMappingBluetoothSettings.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth settings'**
  String get remoteMappingBluetoothSettings;

  /// No description provided for @remoteMappingMute.
  ///
  /// In en, this message translates to:
  /// **'Toggle mute'**
  String get remoteMappingMute;

  /// No description provided for @remoteMappingNeedsAdb.
  ///
  /// In en, this message translates to:
  /// **'Requires ADB'**
  String get remoteMappingNeedsAdb;

  /// No description provided for @remoteMappingLearn.
  ///
  /// In en, this message translates to:
  /// **'Learn a remote button'**
  String get remoteMappingLearn;

  /// No description provided for @remoteMappingLearnHint.
  ///
  /// In en, this message translates to:
  /// **'Press an extra remote button within 30 seconds. Navigation, Power, voice search and volume cannot be assigned.'**
  String get remoteMappingLearnHint;

  /// No description provided for @remoteMappingsHint.
  ///
  /// In en, this message translates to:
  /// **'Assignments require the accessibility service. They are paused in the editor and during diagnostics. Home, Back, arrows and OK keep their normal navigation.'**
  String get remoteMappingsHint;

  /// No description provided for @remoteMappingsReset.
  ///
  /// In en, this message translates to:
  /// **'Reset assignments'**
  String get remoteMappingsReset;

  /// No description provided for @remoteMappingsResetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete all assignments and turn remapping off?'**
  String get remoteMappingsResetConfirm;

  /// No description provided for @remoteMappingInvalid.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Check the button and target. Webhooks require HTTPS or HTTP on a local network.'**
  String get remoteMappingInvalid;

  /// No description provided for @remoteMappingBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get remoteMappingBack;

  /// No description provided for @remoteMappingProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get remoteMappingProfile;

  /// No description provided for @remoteMappingChannels.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get remoteMappingChannels;

  /// No description provided for @remoteMappingQuickSettings.
  ///
  /// In en, this message translates to:
  /// **'TCL quick settings'**
  String get remoteMappingQuickSettings;

  /// No description provided for @remoteMappingTrigger.
  ///
  /// In en, this message translates to:
  /// **'Press type'**
  String get remoteMappingTrigger;

  /// No description provided for @remoteMappingPress.
  ///
  /// In en, this message translates to:
  /// **'Short press'**
  String get remoteMappingPress;

  /// No description provided for @remoteMappingHold.
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get remoteMappingHold;

  /// No description provided for @remoteMappingHoldHint.
  ///
  /// In en, this message translates to:
  /// **'Hold for 650 ms: fires once, without the short action. If only hold is assigned, a short tap does nothing.'**
  String get remoteMappingHoldHint;

  /// No description provided for @remotePanelDescription.
  ///
  /// In en, this message translates to:
  /// **'The quick settings panel keeps your widgets within reach over other apps. To open it with your remote, assign the Quick settings panel action to a button of your choice.'**
  String get remotePanelDescription;

  /// No description provided for @remotePanel.
  ///
  /// In en, this message translates to:
  /// **'Quick settings panel'**
  String get remotePanel;

  /// No description provided for @remotePanelSettingsBackground.
  ///
  /// In en, this message translates to:
  /// **'Use settings background color'**
  String get remotePanelSettingsBackground;

  /// No description provided for @remotePanelPreview.
  ///
  /// In en, this message translates to:
  /// **'Open panel'**
  String get remotePanelPreview;

  /// No description provided for @settingsHelp.
  ///
  /// In en, this message translates to:
  /// **'More information'**
  String get settingsHelp;

  /// No description provided for @settingsHelpScroll.
  ///
  /// In en, this message translates to:
  /// **'▲ / ▼ — scroll text'**
  String get settingsHelpScroll;

  /// No description provided for @panelClockStyle.
  ///
  /// In en, this message translates to:
  /// **'Clock appearance'**
  String get panelClockStyle;

  /// No description provided for @clockPreset.
  ///
  /// In en, this message translates to:
  /// **'Font style'**
  String get clockPreset;

  /// No description provided for @clockCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get clockCustom;

  /// No description provided for @clockWeight.
  ///
  /// In en, this message translates to:
  /// **'Font weight'**
  String get clockWeight;

  /// No description provided for @clockGlow.
  ///
  /// In en, this message translates to:
  /// **'Text glow'**
  String get clockGlow;

  /// No description provided for @clockAnimate.
  ///
  /// In en, this message translates to:
  /// **'Animate digits'**
  String get clockAnimate;

  /// No description provided for @clockBackground.
  ///
  /// In en, this message translates to:
  /// **'Clock background'**
  String get clockBackground;

  /// No description provided for @clockRadius.
  ///
  /// In en, this message translates to:
  /// **'Background corner radius'**
  String get clockRadius;

  /// No description provided for @dateCalendarEnabled.
  ///
  /// In en, this message translates to:
  /// **'Open calendar when pressing the date'**
  String get dateCalendarEnabled;

  /// No description provided for @calendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendarTitle;

  /// No description provided for @dateSettings.
  ///
  /// In en, this message translates to:
  /// **'Date settings'**
  String get dateSettings;

  /// No description provided for @clockSharedBackground.
  ///
  /// In en, this message translates to:
  /// **'Use the same background as other objects'**
  String get clockSharedBackground;

  /// No description provided for @clockDefaultBackground.
  ///
  /// In en, this message translates to:
  /// **'Default background'**
  String get clockDefaultBackground;

  /// No description provided for @remotePanelInheritAppearance.
  ///
  /// In en, this message translates to:
  /// **'Use top panel appearance'**
  String get remotePanelInheritAppearance;

  /// No description provided for @remotePanelDisabledInLauncher.
  ///
  /// In en, this message translates to:
  /// **'The quick settings panel is disabled while CuteLauncher is on screen.'**
  String get remotePanelDisabledInLauncher;

  /// No description provided for @remoteAccessSettings.
  ///
  /// In en, this message translates to:
  /// **'Access settings'**
  String get remoteAccessSettings;

  /// No description provided for @remoteButtonsTest.
  ///
  /// In en, this message translates to:
  /// **'Button test'**
  String get remoteButtonsTest;

  /// No description provided for @remoteMappingDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete the assignment “{name}”?'**
  String remoteMappingDeleteConfirm(String name);

  /// No description provided for @remoteMappingConflict.
  ///
  /// In en, this message translates to:
  /// **'This button and press type are already assigned. Choose another button or press type.'**
  String get remoteMappingConflict;

  /// No description provided for @cleanerTitle.
  ///
  /// In en, this message translates to:
  /// **'App disabling manager'**
  String get cleanerTitle;

  /// No description provided for @cleanerRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh applications'**
  String get cleanerRefresh;

  /// No description provided for @cleanerSnapshot.
  ///
  /// In en, this message translates to:
  /// **'Save original state'**
  String get cleanerSnapshot;

  /// No description provided for @cleanerRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore baseline state'**
  String get cleanerRestore;

  /// No description provided for @cleanerSnapshotSaved.
  ///
  /// In en, this message translates to:
  /// **'Original state saved'**
  String get cleanerSnapshotSaved;

  /// No description provided for @cleanerExportSnapshot.
  ///
  /// In en, this message translates to:
  /// **'Export original state'**
  String get cleanerExportSnapshot;

  /// No description provided for @cleanerSafe.
  ///
  /// In en, this message translates to:
  /// **'Disable verified applications'**
  String get cleanerSafe;

  /// No description provided for @cleanerNoSafe.
  ///
  /// In en, this message translates to:
  /// **'No matching system application list exists for this model and firmware.'**
  String get cleanerNoSafe;

  /// No description provided for @cleanerLocal.
  ///
  /// In en, this message translates to:
  /// **'Disable using a local list'**
  String get cleanerLocal;

  /// No description provided for @cleanerProject.
  ///
  /// In en, this message translates to:
  /// **'Project catalog lists'**
  String get cleanerProject;

  /// No description provided for @cleanerRemoteProject.
  ///
  /// In en, this message translates to:
  /// **'Refresh catalog from GitHub'**
  String get cleanerRemoteProject;

  /// No description provided for @cleanerExternal.
  ///
  /// In en, this message translates to:
  /// **'CleanYourTV examples'**
  String get cleanerExternal;

  /// No description provided for @cleanerDisabledExport.
  ///
  /// In en, this message translates to:
  /// **'Export disabled-app report to file'**
  String get cleanerDisabledExport;

  /// No description provided for @cleanerInventoryExport.
  ///
  /// In en, this message translates to:
  /// **'Export application report'**
  String get cleanerInventoryExport;

  /// No description provided for @cleanerApps.
  ///
  /// In en, this message translates to:
  /// **'All applications'**
  String get cleanerApps;

  /// No description provided for @cleanerEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable application'**
  String get cleanerEnable;

  /// No description provided for @cleanerDisable.
  ///
  /// In en, this message translates to:
  /// **'Disable application'**
  String get cleanerDisable;

  /// No description provided for @cleanerProtected.
  ///
  /// In en, this message translates to:
  /// **'Protected from disabling'**
  String get cleanerProtected;

  /// No description provided for @cleanerUnknown.
  ///
  /// In en, this message translates to:
  /// **'Purpose and dependencies are unconfirmed. Disabling risk is unknown.'**
  String get cleanerUnknown;

  /// No description provided for @cleanerConfirm.
  ///
  /// In en, this message translates to:
  /// **'Apply change?'**
  String get cleanerConfirm;

  /// No description provided for @cleanerConfirmText.
  ///
  /// In en, this message translates to:
  /// **'The listed apps and related features will be affected. Original states are saved before changes. Recovery requires this launcher and ADB to remain available.'**
  String get cleanerConfirmText;

  /// No description provided for @cleanerObserved.
  ///
  /// In en, this message translates to:
  /// **'Observed list: disabling safety has not been verified.'**
  String get cleanerObserved;

  /// No description provided for @cleanerMismatch.
  ///
  /// In en, this message translates to:
  /// **'The list belongs to a different firmware and will not be applied.'**
  String get cleanerMismatch;

  /// No description provided for @cleanerMissing.
  ///
  /// In en, this message translates to:
  /// **'No available packages to change.'**
  String get cleanerMissing;

  /// No description provided for @cleanerFailure.
  ///
  /// In en, this message translates to:
  /// **'Action did not complete. Check ADB connectivity and the list format.'**
  String get cleanerFailure;

  /// No description provided for @cleanerPartial.
  ///
  /// In en, this message translates to:
  /// **'Changes completed partially. Recovery journal is saved; refresh the list and restore if needed.'**
  String get cleanerPartial;

  /// No description provided for @cleanerDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get cleanerDone;

  /// No description provided for @cleanerSaved.
  ///
  /// In en, this message translates to:
  /// **'File saved or handed to the file manager'**
  String get cleanerSaved;

  /// No description provided for @cleanerGitUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Catalog unavailable. For private Git, use the bundled catalog or a file; no access tokens are stored in the APK.'**
  String get cleanerGitUnavailable;

  /// No description provided for @cleanerSystem.
  ///
  /// In en, this message translates to:
  /// **'System application'**
  String get cleanerSystem;

  /// No description provided for @cleanerUser.
  ///
  /// In en, this message translates to:
  /// **'User application'**
  String get cleanerUser;

  /// No description provided for @cleanerRisk.
  ///
  /// In en, this message translates to:
  /// **'Disabling risk'**
  String get cleanerRisk;

  /// No description provided for @cleanerHelp.
  ///
  /// In en, this message translates to:
  /// **'The manager uses local ADB to change app availability without removing APKs or app data. The baseline and manual states are in Backup and recovery. Observed lists and external examples do not prove that disabling is safe. Reports are saved to files and submitted to the project Git manually; nothing is uploaded automatically.'**
  String get cleanerHelp;

  /// No description provided for @cleanerSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped: protected, missing or already in the requested state'**
  String get cleanerSkipped;

  /// No description provided for @cleanerUnidentified.
  ///
  /// In en, this message translates to:
  /// **'Application not identified.'**
  String get cleanerUnidentified;

  /// No description provided for @cleanerPending.
  ///
  /// In en, this message translates to:
  /// **'Changed by manager'**
  String get cleanerPending;

  /// No description provided for @cleanerNoSnapshot.
  ///
  /// In en, this message translates to:
  /// **'Original state not saved yet'**
  String get cleanerNoSnapshot;

  /// No description provided for @interfaceStyle.
  ///
  /// In en, this message translates to:
  /// **'Interface style'**
  String get interfaceStyle;

  /// No description provided for @interfaceStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get interfaceStandard;

  /// No description provided for @interfaceCalm.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get interfaceCalm;

  /// No description provided for @interfaceGlass.
  ///
  /// In en, this message translates to:
  /// **'Glass'**
  String get interfaceGlass;

  /// No description provided for @interfaceSoft.
  ///
  /// In en, this message translates to:
  /// **'Soft'**
  String get interfaceSoft;

  /// No description provided for @interfaceOutline.
  ///
  /// In en, this message translates to:
  /// **'Outline'**
  String get interfaceOutline;

  /// No description provided for @interfaceFont.
  ///
  /// In en, this message translates to:
  /// **'Interface font'**
  String get interfaceFont;

  /// No description provided for @interfaceSystemFont.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get interfaceSystemFont;

  /// No description provided for @combinedInformation.
  ///
  /// In en, this message translates to:
  /// **'Combine time, date and weather'**
  String get combinedInformation;

  /// No description provided for @adaptiveLandscape.
  ///
  /// In en, this message translates to:
  /// **'Adaptive landscape'**
  String get adaptiveLandscape;

  /// No description provided for @landscapeDemoSpring.
  ///
  /// In en, this message translates to:
  /// **'Spring'**
  String get landscapeDemoSpring;

  /// No description provided for @landscapeDemoSummer.
  ///
  /// In en, this message translates to:
  /// **'Summer'**
  String get landscapeDemoSummer;

  /// No description provided for @landscapeDemoAutumn.
  ///
  /// In en, this message translates to:
  /// **'Autumn'**
  String get landscapeDemoAutumn;

  /// No description provided for @landscapeDemoWinter.
  ///
  /// In en, this message translates to:
  /// **'Winter'**
  String get landscapeDemoWinter;

  /// No description provided for @landscapeDemoClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get landscapeDemoClear;

  /// No description provided for @landscapeDemoCloudy.
  ///
  /// In en, this message translates to:
  /// **'Cloudy'**
  String get landscapeDemoCloudy;

  /// No description provided for @landscapeDemoFog.
  ///
  /// In en, this message translates to:
  /// **'Fog'**
  String get landscapeDemoFog;

  /// No description provided for @landscapeDemoDrizzle.
  ///
  /// In en, this message translates to:
  /// **'Drizzle'**
  String get landscapeDemoDrizzle;

  /// No description provided for @landscapeDemoDownpour.
  ///
  /// In en, this message translates to:
  /// **'Downpour'**
  String get landscapeDemoDownpour;

  /// No description provided for @landscapeDemoSleet.
  ///
  /// In en, this message translates to:
  /// **'Rain and snow'**
  String get landscapeDemoSleet;

  /// No description provided for @landscapeDemoLightSnow.
  ///
  /// In en, this message translates to:
  /// **'Light snowfall'**
  String get landscapeDemoLightSnow;

  /// No description provided for @landscapeDemoBlizzard.
  ///
  /// In en, this message translates to:
  /// **'Blizzard'**
  String get landscapeDemoBlizzard;

  /// No description provided for @landscapeDemoScattered.
  ///
  /// In en, this message translates to:
  /// **'Scattered clouds'**
  String get landscapeDemoScattered;

  /// No description provided for @landscapeDemoOvercast.
  ///
  /// In en, this message translates to:
  /// **'Overcast'**
  String get landscapeDemoOvercast;

  /// No description provided for @landscapeDemoThunderstorm.
  ///
  /// In en, this message translates to:
  /// **'Thunderstorm with lightning'**
  String get landscapeDemoThunderstorm;

  /// No description provided for @landscapeDemoRainbow.
  ///
  /// In en, this message translates to:
  /// **'Rainbow after rain'**
  String get landscapeDemoRainbow;

  /// No description provided for @landscapeDemoStart.
  ///
  /// In en, this message translates to:
  /// **'Demonstrate changes'**
  String get landscapeDemoStart;

  /// No description provided for @landscapeDemoStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get landscapeDemoStop;

  /// No description provided for @landscapeVariant.
  ///
  /// In en, this message translates to:
  /// **'Landscape style'**
  String get landscapeVariant;

  /// No description provided for @landscapeIllustrated.
  ///
  /// In en, this message translates to:
  /// **'Illustrated'**
  String get landscapeIllustrated;

  /// No description provided for @landscapeRealistic.
  ///
  /// In en, this message translates to:
  /// **'Realistic'**
  String get landscapeRealistic;

  /// No description provided for @landscapeTimeOfDay.
  ///
  /// In en, this message translates to:
  /// **'Time of day'**
  String get landscapeTimeOfDay;

  /// No description provided for @landscapeSeasons.
  ///
  /// In en, this message translates to:
  /// **'Seasons'**
  String get landscapeSeasons;

  /// No description provided for @landscapeHemisphere.
  ///
  /// In en, this message translates to:
  /// **'Hemisphere'**
  String get landscapeHemisphere;

  /// No description provided for @landscapeAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get landscapeAuto;

  /// No description provided for @landscapeNorth.
  ///
  /// In en, this message translates to:
  /// **'Northern'**
  String get landscapeNorth;

  /// No description provided for @landscapeSouth.
  ///
  /// In en, this message translates to:
  /// **'Southern'**
  String get landscapeSouth;

  /// No description provided for @landscapeClouds.
  ///
  /// In en, this message translates to:
  /// **'Clouds'**
  String get landscapeClouds;

  /// No description provided for @landscapePrecipitation.
  ///
  /// In en, this message translates to:
  /// **'Rain and snow'**
  String get landscapePrecipitation;

  /// No description provided for @landscapeFog.
  ///
  /// In en, this message translates to:
  /// **'Fog'**
  String get landscapeFog;

  /// No description provided for @landscapeMotion.
  ///
  /// In en, this message translates to:
  /// **'Animate weather'**
  String get landscapeMotion;

  /// No description provided for @wallpaperPrecipitationHelp.
  ///
  /// In en, this message translates to:
  /// **'Show rain and snow based on the current weather. The animation pauses during videos. Lightning appears during thunderstorms and shooting stars on clear nights.'**
  String get wallpaperPrecipitationHelp;

  /// No description provided for @landscapeSunrise.
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get landscapeSunrise;

  /// No description provided for @landscapeSunset.
  ///
  /// In en, this message translates to:
  /// **'Sunset'**
  String get landscapeSunset;

  /// No description provided for @landscapeScheduleCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current schedule'**
  String get landscapeScheduleCurrent;

  /// No description provided for @landscapeHelp.
  ///
  /// In en, this message translates to:
  /// **'Auto calculates sunrise and sunset on the device using the saved location. When sun times are unavailable, it uses the custom schedule. Seasons follow the local month and hemisphere; automatic hemisphere uses weather coordinates, then Night mode coordinates, then the Northern Hemisphere. With time of day off, the scene stays in daylight; with seasons off, it stays in summer. Weather uses current data from the selected weather source, without extra requests. Missing or stale weather shows clear skies. Clouds, precipitation and fog can be disabled independently. Motion is off by default, stops when Home is hidden, and is disabled in memory saving mode or when reduced motion is requested.'**
  String get landscapeHelp;

  /// No description provided for @inputConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get inputConnected;

  /// No description provided for @inputStandby.
  ///
  /// In en, this message translates to:
  /// **'Connected · standby'**
  String get inputStandby;

  /// No description provided for @inputDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get inputDisconnected;

  /// No description provided for @inputStateUnknown.
  ///
  /// In en, this message translates to:
  /// **'Connection status unavailable'**
  String get inputStateUnknown;

  /// No description provided for @weatherMetNorwayCredit.
  ///
  /// In en, this message translates to:
  /// **'Data: MET Norway, CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). Forecast adapted from https://api.met.no/. No API key; days use the device time zone, min/max cover available periods. Precipitation probability is unavailable.'**
  String get weatherMetNorwayCredit;

  /// No description provided for @informationGroup.
  ///
  /// In en, this message translates to:
  /// **'Clock, date and weather'**
  String get informationGroup;

  /// No description provided for @informationSettings.
  ///
  /// In en, this message translates to:
  /// **'Block settings'**
  String get informationSettings;

  /// No description provided for @informationAppearance.
  ///
  /// In en, this message translates to:
  /// **'Block appearance'**
  String get informationAppearance;

  /// No description provided for @informationSize.
  ///
  /// In en, this message translates to:
  /// **'Block size'**
  String get informationSize;

  /// No description provided for @informationPosition.
  ///
  /// In en, this message translates to:
  /// **'Clock and text position'**
  String get informationPosition;

  /// No description provided for @informationClockLeft.
  ///
  /// In en, this message translates to:
  /// **'Clock left, text right'**
  String get informationClockLeft;

  /// No description provided for @informationClockRight.
  ///
  /// In en, this message translates to:
  /// **'Text left, clock right'**
  String get informationClockRight;

  /// No description provided for @informationSpacing.
  ///
  /// In en, this message translates to:
  /// **'Space between clock and text'**
  String get informationSpacing;

  /// No description provided for @informationBackground.
  ///
  /// In en, this message translates to:
  /// **'Block background'**
  String get informationBackground;

  /// No description provided for @homeResetTilesHint.
  ///
  /// In en, this message translates to:
  /// **'Restore common values for all tiles and labels on this screen?'**
  String get homeResetTilesHint;

  /// No description provided for @homeResetLayoutHint.
  ///
  /// In en, this message translates to:
  /// **'Reset this section’s layout, restore its common appearance and reset padding? Apps and their order will be kept.'**
  String get homeResetLayoutHint;

  /// No description provided for @networkSummary.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get networkSummary;

  /// No description provided for @networkConnected.
  ///
  /// In en, this message translates to:
  /// **'Internet available'**
  String get networkConnected;

  /// No description provided for @networkOffline.
  ///
  /// In en, this message translates to:
  /// **'No internet access'**
  String get networkOffline;

  /// No description provided for @networkDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get networkDisconnected;

  /// No description provided for @networkConnection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get networkConnection;

  /// No description provided for @networkSignal.
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get networkSignal;

  /// No description provided for @networkLinkSpeed.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi link speed'**
  String get networkLinkSpeed;

  /// No description provided for @networkTrafficRate.
  ///
  /// In en, this message translates to:
  /// **'Device traffic · receive / send'**
  String get networkTrafficRate;

  /// No description provided for @networkSystemSettings.
  ///
  /// In en, this message translates to:
  /// **'System network settings'**
  String get networkSystemSettings;

  /// No description provided for @networkUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get networkUnavailable;

  /// No description provided for @networkMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile network'**
  String get networkMobile;

  /// No description provided for @networkFrequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get networkFrequency;

  /// No description provided for @networkWifiChannel.
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get networkWifiChannel;

  /// No description provided for @networkMbps.
  ///
  /// In en, this message translates to:
  /// **'Mbps'**
  String get networkMbps;

  /// No description provided for @networkKbps.
  ///
  /// In en, this message translates to:
  /// **'KB/s'**
  String get networkKbps;

  /// No description provided for @networkReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read network status'**
  String get networkReadFailed;

  /// No description provided for @clockItalic.
  ///
  /// In en, this message translates to:
  /// **'Italic'**
  String get clockItalic;

  /// No description provided for @settingsWrapNavigation.
  ///
  /// In en, this message translates to:
  /// **'Wrap settings navigation'**
  String get settingsWrapNavigation;

  /// No description provided for @panelWrapNavigation.
  ///
  /// In en, this message translates to:
  /// **'Wrap panel navigation'**
  String get panelWrapNavigation;

  /// No description provided for @panelWrapNavigationHelp.
  ///
  /// In en, this message translates to:
  /// **'Left and right wrap between the outermost panel buttons. Hold an arrow to keep moving across both sides.'**
  String get panelWrapNavigationHelp;

  /// No description provided for @networkReceive.
  ///
  /// In en, this message translates to:
  /// **'Receive'**
  String get networkReceive;

  /// No description provided for @networkSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get networkSend;

  /// No description provided for @landscapeCelestialBodies.
  ///
  /// In en, this message translates to:
  /// **'Sun and moon'**
  String get landscapeCelestialBodies;

  /// No description provided for @landscapeStarRotation.
  ///
  /// In en, this message translates to:
  /// **'Star rotation'**
  String get landscapeStarRotation;

  /// No description provided for @tvPowerTitle.
  ///
  /// In en, this message translates to:
  /// **'Power management'**
  String get tvPowerTitle;

  /// No description provided for @remotePowerWithConfirmation.
  ///
  /// In en, this message translates to:
  /// **'{action} (with confirmation)'**
  String remotePowerWithConfirmation(String action);

  /// No description provided for @remotePowerWithoutConfirmation.
  ///
  /// In en, this message translates to:
  /// **'{action} (without confirmation)'**
  String remotePowerWithoutConfirmation(String action);

  /// No description provided for @tvPowerOff.
  ///
  /// In en, this message translates to:
  /// **'Turn off device'**
  String get tvPowerOff;

  /// No description provided for @tvPowerReboot.
  ///
  /// In en, this message translates to:
  /// **'Restart device'**
  String get tvPowerReboot;

  /// No description provided for @tvPowerOffConfirm.
  ///
  /// In en, this message translates to:
  /// **'Put the device in standby?'**
  String get tvPowerOffConfirm;

  /// No description provided for @tvPowerRebootConfirm.
  ///
  /// In en, this message translates to:
  /// **'Restart the device? Open apps will close.'**
  String get tvPowerRebootConfirm;

  /// No description provided for @tvPowerSent.
  ///
  /// In en, this message translates to:
  /// **'Command sent'**
  String get tvPowerSent;

  /// No description provided for @tvPowerFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send the command. Check ADB or accessibility access.'**
  String get tvPowerFailed;

  /// No description provided for @tvPowerHelp.
  ///
  /// In en, this message translates to:
  /// **'Sleep puts the device in standby through the CuteLauncher accessibility service or local ADB. Shutdown and restart require local ADB. On a TV box, the command controls the box; TV behavior depends on HDMI-CEC and firmware.'**
  String get tvPowerHelp;

  /// No description provided for @cleanerLists.
  ///
  /// In en, this message translates to:
  /// **'Disable lists'**
  String get cleanerLists;

  /// No description provided for @cleanerRecovery.
  ///
  /// In en, this message translates to:
  /// **'App state backups'**
  String get cleanerRecovery;

  /// No description provided for @cleanerExports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get cleanerExports;

  /// No description provided for @cleanerUpdating.
  ///
  /// In en, this message translates to:
  /// **'Updating application list…'**
  String get cleanerUpdating;

  /// No description provided for @cleanerRefreshRequired.
  ///
  /// In en, this message translates to:
  /// **'Refresh the application list first.'**
  String get cleanerRefreshRequired;

  /// No description provided for @cleanerPreinstalled.
  ///
  /// In en, this message translates to:
  /// **'Preinstalled application'**
  String get cleanerPreinstalled;

  /// No description provided for @cleanerNotSystem.
  ///
  /// In en, this message translates to:
  /// **'This is not a system application.'**
  String get cleanerNotSystem;

  /// No description provided for @cleanerMinimalRisk.
  ///
  /// In en, this message translates to:
  /// **'Minimal'**
  String get cleanerMinimalRisk;

  /// No description provided for @cleanerCacheFailure.
  ///
  /// In en, this message translates to:
  /// **'Could not save the list for the next visit.'**
  String get cleanerCacheFailure;

  /// No description provided for @cleanerUserApps.
  ///
  /// In en, this message translates to:
  /// **'User applications'**
  String get cleanerUserApps;

  /// No description provided for @cleanerPreinstalledApps.
  ///
  /// In en, this message translates to:
  /// **'Preinstalled applications'**
  String get cleanerPreinstalledApps;

  /// No description provided for @cleanerSystemApps.
  ///
  /// In en, this message translates to:
  /// **'System applications'**
  String get cleanerSystemApps;

  /// No description provided for @cleanerBaseline.
  ///
  /// In en, this message translates to:
  /// **'Baseline original state'**
  String get cleanerBaseline;

  /// No description provided for @cleanerManualStates.
  ///
  /// In en, this message translates to:
  /// **'Manage manual states'**
  String get cleanerManualStates;

  /// No description provided for @cleanerManualSave.
  ///
  /// In en, this message translates to:
  /// **'Save current state'**
  String get cleanerManualSave;

  /// No description provided for @cleanerDateName.
  ///
  /// In en, this message translates to:
  /// **'Use date and time'**
  String get cleanerDateName;

  /// No description provided for @cleanerCustomName.
  ///
  /// In en, this message translates to:
  /// **'Enter a name'**
  String get cleanerCustomName;

  /// No description provided for @cleanerStateExport.
  ///
  /// In en, this message translates to:
  /// **'Export saved state to file'**
  String get cleanerStateExport;

  /// No description provided for @cleanerStateRestoreHelp.
  ///
  /// In en, this message translates to:
  /// **'Saved enabled and disabled application states for this firmware will be restored. Apps installed after the copy was created remain unchanged. Missing apps and attempts to disable protected components are skipped. App data is not restored.'**
  String get cleanerStateRestoreHelp;

  /// No description provided for @cleanerCopiesHelp.
  ///
  /// In en, this message translates to:
  /// **'The baseline is created once on the first successful list refresh. The launcher cannot delete or overwrite it. It is tied to the firmware. Manual states capture current app modes with a name and date and can be restored, deleted or exported. Copies contain neither APKs nor app data. Recovery requires local ADB. When crash-loop protection activates, the launcher attempts to restore the baseline automatically. Clearing launcher data or uninstalling it also removes these copies; root access cannot be prevented.'**
  String get cleanerCopiesHelp;

  /// No description provided for @cleanerSearch.
  ///
  /// In en, this message translates to:
  /// **'Search by name'**
  String get cleanerSearch;

  /// No description provided for @cleanerCatalogUpdateRequired.
  ///
  /// In en, this message translates to:
  /// **'Refresh the catalog from GitHub first.'**
  String get cleanerCatalogUpdateRequired;

  /// No description provided for @cleanerNoSearchResults.
  ///
  /// In en, this message translates to:
  /// **'No matching entries.'**
  String get cleanerNoSearchResults;

  /// No description provided for @cleanerAlreadyDisabled.
  ///
  /// In en, this message translates to:
  /// **'All applications from this list present on this device are already disabled.'**
  String get cleanerAlreadyDisabled;

  /// No description provided for @cleanerAlreadyEnabled.
  ///
  /// In en, this message translates to:
  /// **'All applications from this list present on this device are already enabled.'**
  String get cleanerAlreadyEnabled;

  /// No description provided for @cleanerNoInstalled.
  ///
  /// In en, this message translates to:
  /// **'No matching applications from this list are installed on this device.'**
  String get cleanerNoInstalled;

  /// No description provided for @cleanerListProtected.
  ///
  /// In en, this message translates to:
  /// **'The remaining applications are protected from disabling.'**
  String get cleanerListProtected;

  /// No description provided for @cleanerSnapshotFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the snapshot. No applications were disabled.'**
  String get cleanerSnapshotFailed;

  /// No description provided for @cleanerDisableAllPreinstalled.
  ///
  /// In en, this message translates to:
  /// **'Disable all preinstalled apps'**
  String get cleanerDisableAllPreinstalled;

  /// No description provided for @cleanerEnableAllPreinstalled.
  ///
  /// In en, this message translates to:
  /// **'Enable all preinstalled apps'**
  String get cleanerEnableAllPreinstalled;

  /// No description provided for @cleanerPreinstalledList.
  ///
  /// In en, this message translates to:
  /// **'Preinstalled application list'**
  String get cleanerPreinstalledList;

  /// No description provided for @cleanerBeforeList.
  ///
  /// In en, this message translates to:
  /// **'Before applying list: {listName}'**
  String cleanerBeforeList(String listName);

  /// No description provided for @sleepTimerSettings.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer settings'**
  String get sleepTimerSettings;

  /// No description provided for @sleepTimerPresets.
  ///
  /// In en, this message translates to:
  /// **'Timer intervals'**
  String get sleepTimerPresets;

  /// No description provided for @sleepTimerDisplay.
  ///
  /// In en, this message translates to:
  /// **'Display while active'**
  String get sleepTimerDisplay;

  /// No description provided for @sleepTimerRemaining.
  ///
  /// In en, this message translates to:
  /// **'Time remaining'**
  String get sleepTimerRemaining;

  /// No description provided for @sleepTimerEndTime.
  ///
  /// In en, this message translates to:
  /// **'Shutdown time'**
  String get sleepTimerEndTime;

  /// No description provided for @sleepTimerBoth.
  ///
  /// In en, this message translates to:
  /// **'Remaining and shutdown time'**
  String get sleepTimerBoth;

  /// No description provided for @sleepTimerShowSeconds.
  ///
  /// In en, this message translates to:
  /// **'Show seconds'**
  String get sleepTimerShowSeconds;

  /// No description provided for @sleepTimerShowOverApps.
  ///
  /// In en, this message translates to:
  /// **'Show timer over apps'**
  String get sleepTimerShowOverApps;

  /// No description provided for @sleepTimerOverlayHelp.
  ///
  /// In en, this message translates to:
  /// **'Enable the CuteLauncher accessibility service to display it over apps.'**
  String get sleepTimerOverlayHelp;

  /// No description provided for @sleepTimerCloseAfterSelection.
  ///
  /// In en, this message translates to:
  /// **'Close widget after selecting a timer'**
  String get sleepTimerCloseAfterSelection;

  /// No description provided for @sleepTimerAdd.
  ///
  /// In en, this message translates to:
  /// **'Add timer'**
  String get sleepTimerAdd;

  /// No description provided for @sleepTimerEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit timer'**
  String get sleepTimerEdit;

  /// No description provided for @sleepTimerHoursLabel.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get sleepTimerHoursLabel;

  /// No description provided for @sleepTimerMinutesLabel.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get sleepTimerMinutesLabel;

  /// No description provided for @sleepTimerSecondsLabel.
  ///
  /// In en, this message translates to:
  /// **'Seconds'**
  String get sleepTimerSecondsLabel;

  /// No description provided for @sleepTimerInvalidDuration.
  ///
  /// In en, this message translates to:
  /// **'Enter a positive duration: hours 0–999999, minutes and seconds 0–59.'**
  String get sleepTimerInvalidDuration;

  /// No description provided for @sleepTimerDeleteConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Delete this timer? The running countdown will continue.'**
  String get sleepTimerDeleteConfirmation;

  /// No description provided for @sleepTimerResetConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Restore the default timers and their order? Custom timers will be removed. The running countdown will continue.'**
  String get sleepTimerResetConfirmation;

  /// No description provided for @sleepTimerReorderHint.
  ///
  /// In en, this message translates to:
  /// **'◄ / ► or hold OK to move. ▲ / ▼ changes order and moves timers between visible and hidden lists. OK finishes moving.'**
  String get sleepTimerReorderHint;

  /// No description provided for @sleepTimerSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save timer settings.'**
  String get sleepTimerSaveFailed;

  /// No description provided for @sleepTimerVisible.
  ///
  /// In en, this message translates to:
  /// **'Visible'**
  String get sleepTimerVisible;

  /// No description provided for @sleepTimerHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get sleepTimerHidden;

  /// No description provided for @sleepTimerReset.
  ///
  /// In en, this message translates to:
  /// **'Reset timers'**
  String get sleepTimerReset;

  /// No description provided for @cleanerListSnapshotHelp.
  ///
  /// In en, this message translates to:
  /// **'Disabling a list automatically saves a snapshot of only the selected apps. Restoring it leaves other apps unchanged. The limit is 100 manual and automatic snapshots. If saving fails, disabling does not start.'**
  String get cleanerListSnapshotHelp;

  /// No description provided for @trafficSettings.
  ///
  /// In en, this message translates to:
  /// **'Traffic settings'**
  String get trafficSettings;

  /// No description provided for @trafficTitle.
  ///
  /// In en, this message translates to:
  /// **'Traffic'**
  String get trafficTitle;

  /// No description provided for @trafficReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get trafficReceived;

  /// No description provided for @trafficSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get trafficSent;

  /// No description provided for @trafficTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get trafficTotal;

  /// No description provided for @stopApp.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stopApp;

  /// No description provided for @restartApp.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get restartApp;

  /// No description provided for @appRestartLaunchFailed.
  ///
  /// In en, this message translates to:
  /// **'The app was stopped, but couldn\'t be opened.'**
  String get appRestartLaunchFailed;

  /// No description provided for @backgroundImageFormats.
  ///
  /// In en, this message translates to:
  /// **'Images: JPEG, PNG, WebP, GIF, BMP — up to 8 MiB, 48 megapixels and 16,384 pixels per side.'**
  String get backgroundImageFormats;

  /// No description provided for @backgroundMediaFormats.
  ///
  /// In en, this message translates to:
  /// **'Images: JPEG, PNG, WebP, GIF, BMP — up to 8 MiB, 48 megapixels and 16,384 pixels per side.\nVideo: MP4/M4V, WebM, MKV — up to 256 MiB and 3840×2160. Codec support depends on the device; MP4 with H.264 is preferred. Video loops silently and pauses outside Home. Videos are excluded from backups.'**
  String get backgroundMediaFormats;

  /// No description provided for @backgroundFormatError.
  ///
  /// In en, this message translates to:
  /// **'Unsupported format or damaged file. Choose a valid file in one of the listed formats.'**
  String get backgroundFormatError;

  /// No description provided for @backgroundFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The file is too large. Maximum size: {maxMiB} MiB. Choose a smaller file.'**
  String backgroundFileTooLarge(String maxMiB);

  /// No description provided for @backgroundImageResolutionError.
  ///
  /// In en, this message translates to:
  /// **'The image is too large: up to 48 megapixels and 16,384 pixels per side.'**
  String get backgroundImageResolutionError;

  /// No description provided for @backgroundVideoResolutionError.
  ///
  /// In en, this message translates to:
  /// **'Video resolution is too high. Choose up to 3840×2160 (or 2160×3840).'**
  String get backgroundVideoResolutionError;

  /// No description provided for @backgroundVideoCodecError.
  ///
  /// In en, this message translates to:
  /// **'The device could not play this video: the codec is unsupported or the file is damaged. Try MP4 with H.264.'**
  String get backgroundVideoCodecError;

  /// No description provided for @backgroundFileApplied.
  ///
  /// In en, this message translates to:
  /// **'File selected. Background updated.'**
  String get backgroundFileApplied;

  /// No description provided for @noticePosition.
  ///
  /// In en, this message translates to:
  /// **'Notification position'**
  String get noticePosition;

  /// No description provided for @noticeBottomRight.
  ///
  /// In en, this message translates to:
  /// **'Bottom right'**
  String get noticeBottomRight;

  /// No description provided for @noticeBottomLeft.
  ///
  /// In en, this message translates to:
  /// **'Bottom left'**
  String get noticeBottomLeft;

  /// No description provided for @noticeTopRight.
  ///
  /// In en, this message translates to:
  /// **'Top right'**
  String get noticeTopRight;

  /// No description provided for @noticeTopLeft.
  ///
  /// In en, this message translates to:
  /// **'Top left'**
  String get noticeTopLeft;

  /// No description provided for @overlayAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance over apps'**
  String get overlayAppearance;

  /// No description provided for @overlayAppearanceTopPanel.
  ///
  /// In en, this message translates to:
  /// **'Same as the top panel'**
  String get overlayAppearanceTopPanel;

  /// No description provided for @overlayAppearanceDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get overlayAppearanceDark;

  /// No description provided for @overlayWhereToShow.
  ///
  /// In en, this message translates to:
  /// **'Where to show'**
  String get overlayWhereToShow;

  /// No description provided for @overlayAtPanelWidget.
  ///
  /// In en, this message translates to:
  /// **'At the widget’s position in the top panel'**
  String get overlayAtPanelWidget;

  /// No description provided for @notificationOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the notification action. It may no longer be available.'**
  String get notificationOpenFailed;

  /// No description provided for @adbWifiOverride.
  ///
  /// In en, this message translates to:
  /// **'Disable anyway…'**
  String get adbWifiOverride;

  /// No description provided for @adbWifiRiskTitle.
  ///
  /// In en, this message translates to:
  /// **'Disable despite the risk?'**
  String get adbWifiRiskTitle;

  /// No description provided for @adbWifiRiskEffect.
  ///
  /// In en, this message translates to:
  /// **'The built-in launcher and Google setup wizard will be disabled.'**
  String get adbWifiRiskEffect;

  /// No description provided for @adbWifiRiskLoss.
  ///
  /// In en, this message translates to:
  /// **'Android may delete saved Wi-Fi networks. Wi-Fi connectivity and wireless ADB may become unavailable.'**
  String get adbWifiRiskLoss;

  /// No description provided for @adbWifiRiskRecovery.
  ///
  /// In en, this message translates to:
  /// **'Re-enabling the setup wizard will not automatically restore deleted networks. You will need to reconnect to Wi-Fi and enter the password.'**
  String get adbWifiRiskRecovery;

  /// No description provided for @adbWifiRiskConsent.
  ///
  /// In en, this message translates to:
  /// **'Continue only if you know the Wi-Fi password.'**
  String get adbWifiRiskConsent;

  /// No description provided for @adbWifiDisable.
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get adbWifiDisable;

  /// No description provided for @recentAppsTitle.
  ///
  /// In en, this message translates to:
  /// **'Open apps'**
  String get recentAppsTitle;

  /// No description provided for @recentAppsPanelType.
  ///
  /// In en, this message translates to:
  /// **'Panel'**
  String get recentAppsPanelType;

  /// No description provided for @recentAppsAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get recentAppsAutomatic;

  /// No description provided for @recentAppsCustom.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher panel'**
  String get recentAppsCustom;

  /// No description provided for @recentAppsSystem.
  ///
  /// In en, this message translates to:
  /// **'Built-in panel'**
  String get recentAppsSystem;

  /// No description provided for @recentAppsOpen.
  ///
  /// In en, this message translates to:
  /// **'Open panel'**
  String get recentAppsOpen;

  /// No description provided for @recentAppsRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get recentAppsRefresh;

  /// No description provided for @recentAppsCloseAll.
  ///
  /// In en, this message translates to:
  /// **'Close all'**
  String get recentAppsCloseAll;

  /// No description provided for @recentAppsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No TV apps with open tasks'**
  String get recentAppsEmpty;

  /// No description provided for @recentAppsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Open apps unavailable.'**
  String get recentAppsUnavailable;

  /// No description provided for @recentAppsAdbRequired.
  ///
  /// In en, this message translates to:
  /// **'Connect local ADB to view open apps.'**
  String get recentAppsAdbRequired;

  /// No description provided for @recentAppsAccessibilityRequired.
  ///
  /// In en, this message translates to:
  /// **'Enable the CuteLauncher service in Accessibility settings.'**
  String get recentAppsAccessibilityRequired;

  /// No description provided for @recentAppsHelp.
  ///
  /// In en, this message translates to:
  /// **'Only TV apps with open tasks are shown. Close all stops user apps in this list. CuteLauncher stays open. Assign a button in the remapper. The CuteLauncher panel needs ADB and accessibility access.'**
  String get recentAppsHelp;

  /// No description provided for @recentAppsHomeHint.
  ///
  /// In en, this message translates to:
  /// **'Home supports hold only. A short press returns to CuteLauncher. The assignment also works outside the launcher.'**
  String get recentAppsHomeHint;

  /// No description provided for @sectionRulesHelp.
  ///
  /// In en, this message translates to:
  /// **'Standard sections can be renamed, moved or hidden, but not deleted; at least one must stay visible. All Apps, TV Apps and Non-TV Apps are filled automatically by launch type, not app name; Hide removes an app from all three. Favorites and custom sections are filled manually. Sort apps manually, by name, frequency or last launch; adjust appearance per section. Continue Watching shows app recommendations and can be hidden or moved.'**
  String get sectionRulesHelp;

  /// No description provided for @remoteMappingNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Button name'**
  String get remoteMappingNamePlaceholder;

  /// No description provided for @remoteMappingAssign.
  ///
  /// In en, this message translates to:
  /// **'Assign button'**
  String get remoteMappingAssign;

  /// No description provided for @remoteMappingCapture.
  ///
  /// In en, this message translates to:
  /// **'Capture'**
  String get remoteMappingCapture;

  /// No description provided for @remoteMappingCaptured.
  ///
  /// In en, this message translates to:
  /// **'Captured button: {key}'**
  String remoteMappingCaptured(String key);

  /// No description provided for @remoteMappingCaptureHint.
  ///
  /// In en, this message translates to:
  /// **'Select Capture, then press the remote button. You can capture again. Select OK to accept.'**
  String get remoteMappingCaptureHint;

  /// No description provided for @remoteMappingCaptureTimeout.
  ///
  /// In en, this message translates to:
  /// **'No button captured. Select Capture and try again.'**
  String get remoteMappingCaptureTimeout;

  /// No description provided for @remoteMappingCaptureFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not capture the button. Check accessibility service access and try again.'**
  String get remoteMappingCaptureFailed;

  /// No description provided for @remoteMappingServiceRequired.
  ///
  /// In en, this message translates to:
  /// **'Connect the accessibility service in the remapper access settings to capture a button.'**
  String get remoteMappingServiceRequired;

  /// No description provided for @remoteMappingKeyRequired.
  ///
  /// In en, this message translates to:
  /// **'No button assigned. Select Assign button and capture a remote button.'**
  String get remoteMappingKeyRequired;

  /// No description provided for @remoteMappingHomeHoldRequired.
  ///
  /// In en, this message translates to:
  /// **'Select Hold for the Home button.'**
  String get remoteMappingHomeHoldRequired;

  /// No description provided for @remoteMappingAppRequired.
  ///
  /// In en, this message translates to:
  /// **'Select an app to launch.'**
  String get remoteMappingAppRequired;

  /// No description provided for @remoteMappingUrlRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a Webhook URL or import it from a file.'**
  String get remoteMappingUrlRequired;

  /// No description provided for @remoteMappingUrlInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid Webhook URL. Use HTTPS or local HTTP with a request path, without spaces, credentials or a # fragment.'**
  String get remoteMappingUrlInvalid;

  /// No description provided for @remoteMappingSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the assignment on this device. Try saving again; your editor values are retained.'**
  String get remoteMappingSaveFailed;

  /// No description provided for @remoteMappingDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the assignment on this device. Try again.'**
  String get remoteMappingDeleteFailed;

  /// No description provided for @remoteMappingRecents.
  ///
  /// In en, this message translates to:
  /// **'Open apps panel'**
  String get remoteMappingRecents;

  /// No description provided for @remoteMappingImport.
  ///
  /// In en, this message translates to:
  /// **'Import URL from file'**
  String get remoteMappingImport;

  /// No description provided for @remoteMappingImportHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a UTF-8 text file containing only the Webhook URL, without commands or explanations. Line breaks are removed.'**
  String get remoteMappingImportHint;

  /// No description provided for @remoteMappingImportInvalid.
  ///
  /// In en, this message translates to:
  /// **'The file must contain only a valid Webhook URL: HTTPS or local HTTP, without commands or explanations.'**
  String get remoteMappingImportInvalid;

  /// No description provided for @remoteMappingImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read the file. Choose an accessible UTF-8 text file up to 64 KB.'**
  String get remoteMappingImportFailed;

  /// No description provided for @vpnTitle.
  ///
  /// In en, this message translates to:
  /// **'VPN'**
  String get vpnTitle;

  /// No description provided for @vpnSettings.
  ///
  /// In en, this message translates to:
  /// **'VPN settings'**
  String get vpnSettings;

  /// No description provided for @vpnApp.
  ///
  /// In en, this message translates to:
  /// **'VPN app'**
  String get vpnApp;

  /// No description provided for @vpnAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get vpnAutomatic;

  /// No description provided for @vpnNone.
  ///
  /// In en, this message translates to:
  /// **'Not selected'**
  String get vpnNone;

  /// No description provided for @vpnProfile.
  ///
  /// In en, this message translates to:
  /// **'VPN profile'**
  String get vpnProfile;

  /// No description provided for @vpnOnlyActive.
  ///
  /// In en, this message translates to:
  /// **'Show only when connected'**
  String get vpnOnlyActive;

  /// No description provided for @vpnShowName.
  ///
  /// In en, this message translates to:
  /// **'Show app name'**
  String get vpnShowName;

  /// No description provided for @vpnColor.
  ///
  /// In en, this message translates to:
  /// **'Highlight connection with color'**
  String get vpnColor;

  /// No description provided for @vpnNotify.
  ///
  /// In en, this message translates to:
  /// **'Notify about command results'**
  String get vpnNotify;

  /// No description provided for @vpnConnected.
  ///
  /// In en, this message translates to:
  /// **'VPN connected'**
  String get vpnConnected;

  /// No description provided for @vpnDisconnected.
  ///
  /// In en, this message translates to:
  /// **'VPN disconnected'**
  String get vpnDisconnected;

  /// No description provided for @vpnUnknown.
  ///
  /// In en, this message translates to:
  /// **'VPN status unavailable'**
  String get vpnUnknown;

  /// No description provided for @vpnConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get vpnConnect;

  /// No description provided for @vpnDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get vpnDisconnect;

  /// No description provided for @vpnOpenApp.
  ///
  /// In en, this message translates to:
  /// **'Open VPN app'**
  String get vpnOpenApp;

  /// No description provided for @vpnAndroidSettings.
  ///
  /// In en, this message translates to:
  /// **'Android VPN settings'**
  String get vpnAndroidSettings;

  /// No description provided for @vpnAllowControl.
  ///
  /// In en, this message translates to:
  /// **'Allow VPN control'**
  String get vpnAllowControl;

  /// No description provided for @vpnFailed.
  ///
  /// In en, this message translates to:
  /// **'VPN action failed'**
  String get vpnFailed;

  /// No description provided for @vpnUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This client does not support direct control. You can open the app.'**
  String get vpnUnsupported;

  /// No description provided for @vpnOther.
  ///
  /// In en, this message translates to:
  /// **'Another or unidentified VPN is connected. Control is unavailable.'**
  String get vpnOther;

  /// No description provided for @vpnStartup.
  ///
  /// In en, this message translates to:
  /// **'VPN on device startup'**
  String get vpnStartup;

  /// No description provided for @vpnPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting for VPN connection'**
  String get vpnPending;

  /// No description provided for @vpnHelp.
  ///
  /// In en, this message translates to:
  /// **'Automatic selection detects the active VPN and remembers it for reconnection. App and profile detection requires connected local ADB. Direct control supports AmneziaWG and WireGuard with control permission and remote control enabled in the client. Happ and MantaRay use the profile selected in the client.'**
  String get vpnHelp;

  /// No description provided for @vpnProfileHelp.
  ///
  /// In en, this message translates to:
  /// **'Enter the exact profile name from the VPN app: up to 15 Latin letters, digits and _ = + . - characters. Manual connections supply the name automatically when available.'**
  String get vpnProfileHelp;

  /// No description provided for @vpnStartupHelp.
  ///
  /// In en, this message translates to:
  /// **'VPN starts in addition to normal startup actions. Configure the client profile and permissions first. Network waiting is bounded; an active VPN is not replaced. Wake is observed only while the launcher process is running.'**
  String get vpnStartupHelp;

  /// No description provided for @vpnStartupMethod.
  ///
  /// In en, this message translates to:
  /// **'VPN startup method'**
  String get vpnStartupMethod;

  /// No description provided for @vpnStartupClient.
  ///
  /// In en, this message translates to:
  /// **'Through the VPN app'**
  String get vpnStartupClient;

  /// No description provided for @vpnStartupAlwaysOn.
  ///
  /// In en, this message translates to:
  /// **'Android always-on VPN'**
  String get vpnStartupAlwaysOn;

  /// No description provided for @vpnAlwaysOnManaged.
  ///
  /// In en, this message translates to:
  /// **'Android always-on mode manages this VPN. Disable that mode in startup or Android settings.'**
  String get vpnAlwaysOnManaged;

  /// No description provided for @vpnRestartRequired.
  ///
  /// In en, this message translates to:
  /// **'Restart the device to apply the system mode.'**
  String get vpnRestartRequired;

  /// No description provided for @vpnAlwaysOnHelp.
  ///
  /// In en, this message translates to:
  /// **'Assigns a configured client as always-on VPN through local TCP ADB. Android applies the selection after restarting the device. Blocking connections without VPN is neither enabled nor changed. Leaving this mode restores the previous system selection.'**
  String get vpnAlwaysOnHelp;

  /// No description provided for @vpnClientConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Confirm the command in the MantaRay window.'**
  String get vpnClientConfirmation;

  /// No description provided for @informationTapAction.
  ///
  /// In en, this message translates to:
  /// **'On block press'**
  String get informationTapAction;

  /// No description provided for @informationShowBoth.
  ///
  /// In en, this message translates to:
  /// **'Weather and calendar'**
  String get informationShowBoth;

  /// No description provided for @weatherTextFormat.
  ///
  /// In en, this message translates to:
  /// **'Weather text format'**
  String get weatherTextFormat;

  /// No description provided for @weatherTextTemperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get weatherTextTemperature;

  /// No description provided for @weatherTextApparent.
  ///
  /// In en, this message translates to:
  /// **'Feels like'**
  String get weatherTextApparent;

  /// No description provided for @weatherTextConditions.
  ///
  /// In en, this message translates to:
  /// **'Conditions'**
  String get weatherTextConditions;

  /// No description provided for @weatherTextHumidity.
  ///
  /// In en, this message translates to:
  /// **'Humidity'**
  String get weatherTextHumidity;

  /// No description provided for @weatherTextLow.
  ///
  /// In en, this message translates to:
  /// **'Today’s low'**
  String get weatherTextLow;

  /// No description provided for @weatherTextHigh.
  ///
  /// In en, this message translates to:
  /// **'Today’s high'**
  String get weatherTextHigh;

  /// No description provided for @weatherTextLiteral.
  ///
  /// In en, this message translates to:
  /// **'Custom text'**
  String get weatherTextLiteral;

  /// No description provided for @weatherTextNewline.
  ///
  /// In en, this message translates to:
  /// **'Line break'**
  String get weatherTextNewline;

  /// No description provided for @weatherTextBefore.
  ///
  /// In en, this message translates to:
  /// **'Before the block'**
  String get weatherTextBefore;

  /// No description provided for @weatherTextAfter.
  ///
  /// In en, this message translates to:
  /// **'After the block'**
  String get weatherTextAfter;

  /// No description provided for @weatherTextYourFormat.
  ///
  /// In en, this message translates to:
  /// **'Your format'**
  String get weatherTextYourFormat;

  /// No description provided for @weatherTextAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a block'**
  String get weatherTextAdd;

  /// No description provided for @weatherTextMoveEarlier.
  ///
  /// In en, this message translates to:
  /// **'Move earlier'**
  String get weatherTextMoveEarlier;

  /// No description provided for @weatherTextMoveLater.
  ///
  /// In en, this message translates to:
  /// **'Move later'**
  String get weatherTextMoveLater;

  /// No description provided for @weatherTextHelp.
  ///
  /// In en, this message translates to:
  /// **'Enter text and tokens in curly braces, or insert them at the cursor with the buttons. Tokens are case-insensitive. Parentheses around a single value disappear when its data is unavailable. Double literal curly braces. One line break is allowed. You can type letters, numbers, spaces and any printable symbols, for example: () [] / : ; + − ° % ·.'**
  String get weatherTextHelp;

  /// No description provided for @weatherTextSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save the weather text format.'**
  String get weatherTextSaveError;

  /// No description provided for @weatherTextSampleCity.
  ///
  /// In en, this message translates to:
  /// **'London'**
  String get weatherTextSampleCity;

  /// No description provided for @weatherTextMetersPerSecond.
  ///
  /// In en, this message translates to:
  /// **'{speed} m/s'**
  String weatherTextMetersPerSecond(String speed);

  /// Current apparent temperature in the weather forecast menu
  ///
  /// In en, this message translates to:
  /// **'Feels like {temperature}'**
  String weatherFeelsLike(String temperature);

  /// No description provided for @weatherForecastTitle.
  ///
  /// In en, this message translates to:
  /// **'Weather forecast'**
  String get weatherForecastTitle;

  /// No description provided for @weatherForecastPeriod.
  ///
  /// In en, this message translates to:
  /// **'Forecast period'**
  String get weatherForecastPeriod;

  /// No description provided for @weatherForecastDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String weatherForecastDays(int days);

  /// No description provided for @weatherForecastView.
  ///
  /// In en, this message translates to:
  /// **'Forecast view'**
  String get weatherForecastView;

  /// No description provided for @weatherForecastCards.
  ///
  /// In en, this message translates to:
  /// **'Compact cards'**
  String get weatherForecastCards;

  /// No description provided for @weatherForecastList.
  ///
  /// In en, this message translates to:
  /// **'Detailed list'**
  String get weatherForecastList;

  /// No description provided for @weatherForecastAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available days: {available} of {requested}'**
  String weatherForecastAvailable(int available, int requested);

  /// No description provided for @weatherForecastTvTime.
  ///
  /// In en, this message translates to:
  /// **'Forecast dates use device time'**
  String get weatherForecastTvTime;

  /// No description provided for @weatherClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get weatherClear;

  /// No description provided for @weatherCloudy.
  ///
  /// In en, this message translates to:
  /// **'Cloudy'**
  String get weatherCloudy;

  /// No description provided for @weatherFog.
  ///
  /// In en, this message translates to:
  /// **'Fog'**
  String get weatherFog;

  /// No description provided for @weatherWind.
  ///
  /// In en, this message translates to:
  /// **'Wind'**
  String get weatherWind;

  /// No description provided for @weatherPrecipitation.
  ///
  /// In en, this message translates to:
  /// **'Precipitation'**
  String get weatherPrecipitation;

  /// No description provided for @showVolume.
  ///
  /// In en, this message translates to:
  /// **'Show volume'**
  String get showVolume;

  /// No description provided for @remoteBatteryTitle.
  ///
  /// In en, this message translates to:
  /// **'Remote battery'**
  String get remoteBatteryTitle;

  /// No description provided for @remoteBatteryCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current charge: {value}%'**
  String remoteBatteryCurrent(int value);

  /// No description provided for @remoteBatteryToday.
  ///
  /// In en, this message translates to:
  /// **'Tracking this level since today'**
  String get remoteBatteryToday;

  /// No description provided for @remoteBatteryHeld.
  ///
  /// In en, this message translates to:
  /// **'This level has held for {duration}'**
  String remoteBatteryHeld(String duration);

  /// No description provided for @remoteBatteryDropToday.
  ///
  /// In en, this message translates to:
  /// **'Down {value}% today'**
  String remoteBatteryDropToday(int value);

  /// No description provided for @remoteBatteryDrop.
  ///
  /// In en, this message translates to:
  /// **'Down {value}% over the last {days, plural, one{{days} day} other{{days} days}}'**
  String remoteBatteryDrop(int value, int days);

  /// No description provided for @remoteBatteryWeekly.
  ///
  /// In en, this message translates to:
  /// **'Average drain: {rate}% per week'**
  String remoteBatteryWeekly(String rate);

  /// No description provided for @remoteBatteryEstimate.
  ///
  /// In en, this message translates to:
  /// **'About {duration} until empty'**
  String remoteBatteryEstimate(String duration);

  /// No description provided for @remoteBatteryLast.
  ///
  /// In en, this message translates to:
  /// **'Last reading: {value}% · {date}'**
  String remoteBatteryLast(int value, String date);

  /// No description provided for @remoteBatteryHistory.
  ///
  /// In en, this message translates to:
  /// **'Charge history'**
  String get remoteBatteryHistory;

  /// No description provided for @remoteBatteryDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} day} other{{n} days}}'**
  String remoteBatteryDays(int n);

  /// No description provided for @remoteBatteryWeeks.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} week} other{{n} weeks}}'**
  String remoteBatteryWeeks(int n);

  /// No description provided for @remoteBatteryMonths.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} month} other{{n} months}}'**
  String remoteBatteryMonths(int n);

  /// No description provided for @remoteBatteryBluetoothPermission.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth access'**
  String get remoteBatteryBluetoothPermission;

  /// No description provided for @remoteBatteryDevice.
  ///
  /// In en, this message translates to:
  /// **'Device to display'**
  String get remoteBatteryDevice;

  /// No description provided for @remoteBatteryBluetoothAddress.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth address'**
  String get remoteBatteryBluetoothAddress;

  /// No description provided for @remoteBatterySelectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not select the device'**
  String get remoteBatterySelectionFailed;

  /// No description provided for @remoteBatteryShowPercent.
  ///
  /// In en, this message translates to:
  /// **'Show battery percentage'**
  String get remoteBatteryShowPercent;

  /// No description provided for @remoteBatteryColorLowCharge.
  ///
  /// In en, this message translates to:
  /// **'Color widget when battery is low'**
  String get remoteBatteryColorLowCharge;

  /// No description provided for @remoteBatteryLowThreshold.
  ///
  /// In en, this message translates to:
  /// **'Low battery threshold'**
  String get remoteBatteryLowThreshold;

  /// No description provided for @audioStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Volume and audio output'**
  String get audioStatusTitle;

  /// No description provided for @audioOutputTv.
  ///
  /// In en, this message translates to:
  /// **'Speakers'**
  String get audioOutputTv;

  /// No description provided for @audioOutputHeadphones.
  ///
  /// In en, this message translates to:
  /// **'Headphones'**
  String get audioOutputHeadphones;

  /// No description provided for @audioOutputMultiple.
  ///
  /// In en, this message translates to:
  /// **'Multiple'**
  String get audioOutputMultiple;

  /// No description provided for @audioMuted.
  ///
  /// In en, this message translates to:
  /// **'Muted'**
  String get audioMuted;

  /// No description provided for @backgroundStartupTitle.
  ///
  /// In en, this message translates to:
  /// **'Background apps'**
  String get backgroundStartupTitle;

  /// No description provided for @backgroundStartupFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load or save settings'**
  String get backgroundStartupFailed;

  /// No description provided for @backgroundStartupRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get backgroundStartupRetry;

  /// No description provided for @backgroundStartupEmpty.
  ///
  /// In en, this message translates to:
  /// **'No user apps'**
  String get backgroundStartupEmpty;

  /// No description provided for @backgroundStartupUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Background launch unavailable'**
  String get backgroundStartupUnavailable;

  /// No description provided for @backgroundStartupRequested.
  ///
  /// In en, this message translates to:
  /// **'Launch requested'**
  String get backgroundStartupRequested;

  /// No description provided for @backgroundStartupHelp.
  ///
  /// In en, this message translates to:
  /// **'Select apps to launch once in the background after device boot. CuteLauncher must open within one minute of boot: set it as Home or enable launcher startup on boot. Apps start one by one behind Home; selecting a checkbox does not start them immediately. Remote input or leaving the launcher cancels remaining launches. Waking from sleep does not launch them again. Some apps do not support this mode and cannot be selected. Launching does not enable features inside an app or guarantee continuous operation: grant permissions and configure background operation in the app itself. Android and the device firmware may stop it. Selections stay on this device only.'**
  String get backgroundStartupHelp;

  /// No description provided for @backgroundStartupToggle.
  ///
  /// In en, this message translates to:
  /// **'Background autostart'**
  String get backgroundStartupToggle;

  /// No description provided for @systemWidgetSettings.
  ///
  /// In en, this message translates to:
  /// **'System widget settings'**
  String get systemWidgetSettings;

  /// No description provided for @systemShowCpu.
  ///
  /// In en, this message translates to:
  /// **'Show CPU in panel'**
  String get systemShowCpu;

  /// No description provided for @systemShowRam.
  ///
  /// In en, this message translates to:
  /// **'Show RAM in panel'**
  String get systemShowRam;

  /// No description provided for @systemStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage: free / total'**
  String get systemStorage;

  /// No description provided for @systemUptime.
  ///
  /// In en, this message translates to:
  /// **'Uptime (hours:minutes)'**
  String get systemUptime;

  /// No description provided for @systemShowTemperature.
  ///
  /// In en, this message translates to:
  /// **'Show CPU temperature in panel'**
  String get systemShowTemperature;

  /// No description provided for @systemTemperature.
  ///
  /// In en, this message translates to:
  /// **'CPU temperature'**
  String get systemTemperature;

  /// No description provided for @systemAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available RAM'**
  String get systemAvailable;

  /// No description provided for @systemHistory.
  ///
  /// In en, this message translates to:
  /// **'Last hour · average and peaks'**
  String get systemHistory;

  /// No description provided for @systemNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get systemNow;

  /// No description provided for @systemHourAgo.
  ///
  /// In en, this message translates to:
  /// **'−60 min'**
  String get systemHourAgo;

  /// No description provided for @systemUpdateInterval.
  ///
  /// In en, this message translates to:
  /// **'Update interval'**
  String get systemUpdateInterval;

  /// No description provided for @systemWidgetHelp.
  ///
  /// In en, this message translates to:
  /// **'Readings update at the selected interval of 1–10 seconds (5 by default) while the panel is visible. Graphs show minute averages and peaks. Other apps, sleep and read failures leave gaps. History stays in memory and resets when the launcher process restarts. CPU and temperature depend on the firmware. Turn off all panel readings to show only the icon.'**
  String get systemWidgetHelp;

  /// No description provided for @slideshowBrowseFolders.
  ///
  /// In en, this message translates to:
  /// **'Browse folders'**
  String get slideshowBrowseFolders;

  /// No description provided for @slideshowEnterFolderPath.
  ///
  /// In en, this message translates to:
  /// **'Enter folder path'**
  String get slideshowEnterFolderPath;

  /// No description provided for @slideshowSystemPicker.
  ///
  /// In en, this message translates to:
  /// **'Choose in external file browser'**
  String get slideshowSystemPicker;

  /// No description provided for @slideshowFolderPath.
  ///
  /// In en, this message translates to:
  /// **'Folder path'**
  String get slideshowFolderPath;

  /// No description provided for @slideshowUseFolder.
  ///
  /// In en, this message translates to:
  /// **'Use this folder'**
  String get slideshowUseFolder;

  /// No description provided for @slideshowParentFolder.
  ///
  /// In en, this message translates to:
  /// **'Parent folder'**
  String get slideshowParentFolder;

  /// No description provided for @slideshowStoragePermission.
  ///
  /// In en, this message translates to:
  /// **'Allow file access in Android settings to use the built-in file browser.'**
  String get slideshowStoragePermission;

  /// No description provided for @slideshowPickerUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This device has no folder picker. Use the built-in browser or enter a path manually.'**
  String get slideshowPickerUnavailable;

  /// No description provided for @slideshowFolderUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Folder unavailable. Check the path, storage connection and file access permission.'**
  String get slideshowFolderUnavailable;

  /// No description provided for @slideshowStorageHelp.
  ///
  /// In en, this message translates to:
  /// **'The built-in browser reads folders on the device and connected storage. On Android 11 or newer, allow all files access; on Android 9–10, allow storage access. You can enter a path manually, such as /storage/emulated/0/Pictures. Files are not modified.'**
  String get slideshowStorageHelp;

  /// No description provided for @fileBrowserTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a file'**
  String get fileBrowserTitle;

  /// No description provided for @filePickerChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a file browser'**
  String get filePickerChoose;

  /// No description provided for @filePickerSystem.
  ///
  /// In en, this message translates to:
  /// **'External file browser'**
  String get filePickerSystem;

  /// No description provided for @filePickerBuiltIn.
  ///
  /// In en, this message translates to:
  /// **'Built-in file browser'**
  String get filePickerBuiltIn;

  /// No description provided for @fileBrowserEmpty.
  ///
  /// In en, this message translates to:
  /// **'No items to display'**
  String get fileBrowserEmpty;

  /// No description provided for @fileBrowserUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unable to open this location. Check access and try again.'**
  String get fileBrowserUnavailable;

  /// No description provided for @networkAndVpnGroup.
  ///
  /// In en, this message translates to:
  /// **'Network and VPN'**
  String get networkAndVpnGroup;

  /// No description provided for @soundAndInputsGroup.
  ///
  /// In en, this message translates to:
  /// **'Sound and inputs'**
  String get soundAndInputsGroup;

  /// No description provided for @timerAndNightModeGroup.
  ///
  /// In en, this message translates to:
  /// **'Timer and night mode'**
  String get timerAndNightModeGroup;

  /// No description provided for @systemSettingsGroup.
  ///
  /// In en, this message translates to:
  /// **'System settings'**
  String get systemSettingsGroup;

  /// No description provided for @appChannelsTitle.
  ///
  /// In en, this message translates to:
  /// **'App feeds'**
  String get appChannelsTitle;

  /// No description provided for @appChannelsHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose up to 16 feeds. Availability depends on channels published by apps and the device firmware. Empty feeds are hidden. Selection stays on this device.'**
  String get appChannelsHelp;

  /// No description provided for @appChannelsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unable to read feeds. Check TV listings access.'**
  String get appChannelsUnavailable;

  /// No description provided for @appChannelsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No app feeds available.'**
  String get appChannelsEmpty;

  /// No description provided for @appChannelsLaunchFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to open this content.'**
  String get appChannelsLaunchFailed;

  /// No description provided for @appChannelsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to save selection. Select up to 16 feeds.'**
  String get appChannelsSaveFailed;

  /// No description provided for @sectionDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this section? Installed applications will remain.'**
  String get sectionDeleteConfirm;

  /// No description provided for @sectionDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the section. Try again.'**
  String get sectionDeleteFailed;

  /// No description provided for @appChannelsAccess.
  ///
  /// In en, this message translates to:
  /// **'App feeds access'**
  String get appChannelsAccess;

  /// No description provided for @appChannelsMissing.
  ///
  /// In en, this message translates to:
  /// **'Unavailable feed'**
  String get appChannelsMissing;

  /// No description provided for @wallpaperRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh wallpaper'**
  String get wallpaperRefresh;

  /// No description provided for @quickActionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get quickActionsTitle;

  /// No description provided for @quickActionsSettings.
  ///
  /// In en, this message translates to:
  /// **'Quick action settings'**
  String get quickActionsSettings;

  /// No description provided for @quickActionsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Choose commands in the menu settings.'**
  String get quickActionsEmpty;

  /// No description provided for @quickActionsWallpaperUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This background does not support manual changes.'**
  String get quickActionsWallpaperUnavailable;

  /// No description provided for @quickActionsWallpaperFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh the wallpaper.'**
  String get quickActionsWallpaperFailed;

  /// No description provided for @quickActionsSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get quickActionsSleep;

  /// No description provided for @quickActionsShutdownConfirm.
  ///
  /// In en, this message translates to:
  /// **'Shut down the device completely?'**
  String get quickActionsShutdownConfirm;

  /// No description provided for @quickActionsScreensaverUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The screensaver cannot be started.'**
  String get quickActionsScreensaverUnavailable;

  /// No description provided for @quickActionsPowerHelp.
  ///
  /// In en, this message translates to:
  /// **'Sleep requires CuteLauncher’s accessibility service or local ADB. Shutdown and restart require local ADB.'**
  String get quickActionsPowerHelp;

  /// No description provided for @wallpaperDimmingHelp.
  ///
  /// In en, this message translates to:
  /// **'100% preserves the background’s original dimming; 200% doubles it. This is not the opacity of a black overlay.'**
  String get wallpaperDimmingHelp;

  /// No description provided for @resetLauncherSettings.
  ///
  /// In en, this message translates to:
  /// **'Reset all settings'**
  String get resetLauncherSettings;

  /// No description provided for @resetLauncherSettingsConfirmation.
  ///
  /// In en, this message translates to:
  /// **'All CuteLauncher settings and local data will be deleted, including sections, Favorites, remote mappings, connections and files in app storage. CuteLauncher will close; the next launch will be like a fresh installation. Access must be granted again. Files outside CuteLauncher storage and other apps will be kept.'**
  String get resetLauncherSettingsConfirmation;

  /// No description provided for @resetLauncherSettingsError.
  ///
  /// In en, this message translates to:
  /// **'Could not complete the settings reset. Try again.'**
  String get resetLauncherSettingsError;

  /// No description provided for @fileBrowserCurrentFolder.
  ///
  /// In en, this message translates to:
  /// **'Current folder'**
  String get fileBrowserCurrentFolder;

  /// No description provided for @fileBrowserFileName.
  ///
  /// In en, this message translates to:
  /// **'File name'**
  String get fileBrowserFileName;

  /// No description provided for @fileBrowserNoFolders.
  ///
  /// In en, this message translates to:
  /// **'No subfolders'**
  String get fileBrowserNoFolders;

  /// No description provided for @fileBrowserNoFiles.
  ///
  /// In en, this message translates to:
  /// **'No matching files'**
  String get fileBrowserNoFiles;

  /// No description provided for @fileBrowserPartial.
  ///
  /// In en, this message translates to:
  /// **'Only part of this folder is shown'**
  String get fileBrowserPartial;

  /// No description provided for @fileBrowserReadNameHint.
  ///
  /// In en, this message translates to:
  /// **'← Parent folder · → Full name'**
  String get fileBrowserReadNameHint;

  /// No description provided for @fileBrowserSavedTo.
  ///
  /// In en, this message translates to:
  /// **'Saved: {path}'**
  String fileBrowserSavedTo(String path);

  /// No description provided for @backupDriveConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect Google Drive'**
  String get backupDriveConnect;

  /// No description provided for @discardChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get discardChangesTitle;

  /// No description provided for @discardChangesMessage.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes will be lost.'**
  String get discardChangesMessage;

  /// No description provided for @backgroundFileUnavailable.
  ///
  /// In en, this message translates to:
  /// **'File unavailable'**
  String get backgroundFileUnavailable;

  /// No description provided for @backupLastSuccess.
  ///
  /// In en, this message translates to:
  /// **'Last successful action:'**
  String get backupLastSuccess;

  /// No description provided for @informationObjectPlacement.
  ///
  /// In en, this message translates to:
  /// **'Placement'**
  String get informationObjectPlacement;

  /// No description provided for @informationPlacement.
  ///
  /// In en, this message translates to:
  /// **'Block placement'**
  String get informationPlacement;

  /// No description provided for @informationOnBackground.
  ///
  /// In en, this message translates to:
  /// **'On wallpaper'**
  String get informationOnBackground;

  /// No description provided for @informationBackgroundPosition.
  ///
  /// In en, this message translates to:
  /// **'Block position'**
  String get informationBackgroundPosition;

  /// No description provided for @informationBackgroundOffset.
  ///
  /// In en, this message translates to:
  /// **'Horizontal offset'**
  String get informationBackgroundOffset;

  /// No description provided for @informationBackgroundResetOffset.
  ///
  /// In en, this message translates to:
  /// **'Reset offset'**
  String get informationBackgroundResetOffset;

  /// No description provided for @informationBackgroundContentAlignment.
  ///
  /// In en, this message translates to:
  /// **'Alignment within block'**
  String get informationBackgroundContentAlignment;

  /// No description provided for @informationBackgroundHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose top panel, wallpaper or hidden separately for the clock, date and weather. Wallpaper elements do not respond to input or move tiles. Quick settings remain independent. Both switches apply to the entire background block: time, date and weather. The first removes mountain overlap; the second places the block above clouds, precipitation and fog.'**
  String get informationBackgroundHelp;

  /// No description provided for @informationAboveLandscape.
  ///
  /// In en, this message translates to:
  /// **'Above landscape'**
  String get informationAboveLandscape;

  /// No description provided for @informationAboveWeather.
  ///
  /// In en, this message translates to:
  /// **'Above weather effects'**
  String get informationAboveWeather;

  /// No description provided for @informationTime.
  ///
  /// In en, this message translates to:
  /// **'Clock'**
  String get informationTime;

  /// No description provided for @informationDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get informationDate;

  /// No description provided for @backgroundInformationAppearance.
  ///
  /// In en, this message translates to:
  /// **'Wallpaper appearance'**
  String get backgroundInformationAppearance;

  /// No description provided for @onlineWallpaperFailureStage.
  ///
  /// In en, this message translates to:
  /// **'{stage, select, initialize{Storage initialization} metadata{Source request} download{Image download} validation{Image validation} save{Wallpaper saving} other{Wallpaper saving}}'**
  String onlineWallpaperFailureStage(String stage);

  /// No description provided for @onlineWallpaperFailureReason.
  ///
  /// In en, this message translates to:
  /// **'{reason, select, dns{Could not resolve the server address (DNS).} connection{Could not establish or maintain a connection to the server.} tls{Secure connection or certificate error (TLS).} timeout{The request timed out.} http{The server returned an error.} redirect{Invalid redirect or too many redirects.} insecureUrl{Unsafe URL: HTTPS without login details is required.} tooLarge{The response exceeds the size limit.} dimensions{Image dimensions exceed the limit.} invalidResponse{The source returned invalid data.} noImage{The source returned no new matching images.} invalidImage{The file is corrupt or the image format is unsupported.} storage{Could not read or write wallpaper files.} unknown{Unknown error.} other{Unknown error.}}'**
  String onlineWallpaperFailureReason(String reason);

  /// No description provided for @informationPanelAppearance.
  ///
  /// In en, this message translates to:
  /// **'Panel appearance'**
  String get informationPanelAppearance;

  /// No description provided for @informationData.
  ///
  /// In en, this message translates to:
  /// **'Formats and data'**
  String get informationData;

  /// No description provided for @informationGroupingMinimum.
  ///
  /// In en, this message translates to:
  /// **'At least two elements are required'**
  String get informationGroupingMinimum;

  /// No description provided for @screenshotSceneMode.
  ///
  /// In en, this message translates to:
  /// **'Screenshot mode'**
  String get screenshotSceneMode;

  /// No description provided for @screenshotSceneHour.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get screenshotSceneHour;

  /// No description provided for @screenshotSceneMinute.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get screenshotSceneMinute;

  /// No description provided for @screenshotSceneHelp.
  ///
  /// In en, this message translates to:
  /// **'Sets the landscape and wallpaper clock time, and the landscape weather. Remains active after closing settings. System time, weather data and saved settings are unchanged. This build restarts at 16:00 with cloudy weather.'**
  String get screenshotSceneHelp;

  /// No description provided for @autoLaunchWaitForInternet.
  ///
  /// In en, this message translates to:
  /// **'Wait for internet'**
  String get autoLaunchWaitForInternet;

  /// No description provided for @autoLaunchWaitForInternetHelp.
  ///
  /// In en, this message translates to:
  /// **'After the delay, wait up to 60 seconds for validated internet access, then launch the app. Remote input or leaving Home cancels the launch.'**
  String get autoLaunchWaitForInternetHelp;

  /// No description provided for @remoteMappingIgnore.
  ///
  /// In en, this message translates to:
  /// **'Ignore button'**
  String get remoteMappingIgnore;

  /// No description provided for @remoteMappingBlackScreen.
  ///
  /// In en, this message translates to:
  /// **'Toggle Black Screen'**
  String get remoteMappingBlackScreen;

  /// No description provided for @remoteMappingToggleNightMode.
  ///
  /// In en, this message translates to:
  /// **'Toggle night mode'**
  String get remoteMappingToggleNightMode;

  /// No description provided for @remoteMappingToggleDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Extended diagnostics (start/stop)'**
  String get remoteMappingToggleDiagnostics;

  /// No description provided for @remoteMappingUpdateLauncher.
  ///
  /// In en, this message translates to:
  /// **'Update launcher'**
  String get remoteMappingUpdateLauncher;

  /// No description provided for @remoteMappingUpdateFound.
  ///
  /// In en, this message translates to:
  /// **'Update {version} is available. Press again to install.'**
  String remoteMappingUpdateFound(String version);

  /// No description provided for @remoteMappingScreenshot.
  ///
  /// In en, this message translates to:
  /// **'Take screenshot'**
  String get remoteMappingScreenshot;

  /// No description provided for @remoteMappingBlackOverlay.
  ///
  /// In en, this message translates to:
  /// **'Black screen'**
  String get remoteMappingBlackOverlay;

  /// No description provided for @remoteMappingBlackOverlayHelp.
  ///
  /// In en, this message translates to:
  /// **'Press once to hide the picture. Press again or press Back to show it. The device stays on.'**
  String get remoteMappingBlackOverlayHelp;

  /// No description provided for @remoteMappingTclScreenOff.
  ///
  /// In en, this message translates to:
  /// **'Turn off TCL screen'**
  String get remoteMappingTclScreenOff;

  /// No description provided for @remoteMappingTclScreenOffHelp.
  ///
  /// In en, this message translates to:
  /// **'Activates the TV’s Audio Only mode on compatible TCL models. If Android blocks the request, a local ADB connection is required.'**
  String get remoteMappingTclScreenOffHelp;

  /// No description provided for @remoteMappingBlackScreenHelp.
  ///
  /// In en, this message translates to:
  /// **'Press once to show the black overlay and again to hide it. Requires the paid version of Black Screen by jApp and permission to display over other apps.'**
  String get remoteMappingBlackScreenHelp;

  /// No description provided for @adbHomeDependencyProtected.
  ///
  /// In en, this message translates to:
  /// **'Disabling is blocked: a system-function dependency was found or could not be checked. See diagnostics for details.'**
  String get adbHomeDependencyProtected;

  /// No description provided for @cleanerOperationResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Last operation result'**
  String get cleanerOperationResultTitle;

  /// No description provided for @cleanerUnchanged.
  ///
  /// In en, this message translates to:
  /// **'Unchanged'**
  String get cleanerUnchanged;

  /// No description provided for @cleanerNotAttempted.
  ///
  /// In en, this message translates to:
  /// **'Not attempted'**
  String get cleanerNotAttempted;

  /// No description provided for @cleanerPackageMissing.
  ///
  /// In en, this message translates to:
  /// **'Application is missing'**
  String get cleanerPackageMissing;

  /// No description provided for @cleanerReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read the state'**
  String get cleanerReadFailed;

  /// No description provided for @cleanerJournalFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the recovery journal'**
  String get cleanerJournalFailed;

  /// No description provided for @cleanerCommandFailed.
  ///
  /// In en, this message translates to:
  /// **'The command failed'**
  String get cleanerCommandFailed;

  /// No description provided for @cleanerVerificationFailed.
  ///
  /// In en, this message translates to:
  /// **'The new state was not confirmed'**
  String get cleanerVerificationFailed;

  /// No description provided for @inputsCecStateOnly.
  ///
  /// In en, this message translates to:
  /// **'Use only CEC for HDMI state'**
  String get inputsCecStateOnly;

  /// No description provided for @inputsCecStateOnlyHelp.
  ///
  /// In en, this message translates to:
  /// **'Enable if firmware reports incorrect port states. Only CEC data is used; without it, the state is unknown. All inputs remain listed.'**
  String get inputsCecStateOnlyHelp;

  /// No description provided for @backgroundInformationOrderHint.
  ///
  /// In en, this message translates to:
  /// **'OK or ◄ / ► — start or finish moving; ▲ / ▼ — change the order from top to bottom; Back — finish.'**
  String get backgroundInformationOrderHint;

  /// No description provided for @homeStyleNeedsSectionBackground.
  ///
  /// In en, this message translates to:
  /// **'Choose a section background color.'**
  String get homeStyleNeedsSectionBackground;

  /// No description provided for @updateWrongPackage.
  ///
  /// In en, this message translates to:
  /// **'This APK is for another app. Download a CuteLauncher update from the official source.'**
  String get updateWrongPackage;

  /// No description provided for @updateNotNewer.
  ///
  /// In en, this message translates to:
  /// **'The downloaded APK has the same or an older build. Only a newer build can be installed.'**
  String get updateNotNewer;

  /// No description provided for @updateSignersUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Android did not provide the certificates for the installed app or APK. The signature could not be checked; installation is blocked.'**
  String get updateSignersUnavailable;

  /// No description provided for @updateSignatureMismatch.
  ///
  /// In en, this message translates to:
  /// **'The APK signature differs from the installed CuteLauncher signature. Update blocked. Tell the author where you obtained the installed version.'**
  String get updateSignatureMismatch;

  /// No description provided for @updateInvalidFile.
  ///
  /// In en, this message translates to:
  /// **'Android could not read the APK: the file is missing, empty, too large or unrecognized. Download the update again.'**
  String get updateInvalidFile;

  /// No description provided for @updateWhatsNew.
  ///
  /// In en, this message translates to:
  /// **'What’s new'**
  String get updateWhatsNew;

  /// No description provided for @updateNotesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Update notes are unavailable.'**
  String get updateNotesUnavailable;

  /// No description provided for @updateVerificationFailed.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while checking the APK. Installation blocked. Try again; if it happens again, send the author a diagnostic report.'**
  String get updateVerificationFailed;

  /// No description provided for @updateChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking for updates…'**
  String get updateChecking;

  /// No description provided for @updateDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading update… {percent}%'**
  String updateDownloading(int percent);

  /// No description provided for @updateVerifying.
  ///
  /// In en, this message translates to:
  /// **'Verifying update file…'**
  String get updateVerifying;

  /// No description provided for @updateReady.
  ///
  /// In en, this message translates to:
  /// **'Update ready to install'**
  String get updateReady;

  /// No description provided for @feedFormat.
  ///
  /// In en, this message translates to:
  /// **'Artwork format'**
  String get feedFormat;

  /// No description provided for @feedFormatAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get feedFormatAuto;

  /// No description provided for @feedFormatLandscape.
  ///
  /// In en, this message translates to:
  /// **'Landscape'**
  String get feedFormatLandscape;

  /// No description provided for @feedFormatPortrait.
  ///
  /// In en, this message translates to:
  /// **'Portrait'**
  String get feedFormatPortrait;

  /// No description provided for @feedFormatHelp.
  ///
  /// In en, this message translates to:
  /// **'Auto chooses one format per feed from app metadata or the first three loaded covers and remembers it on this device. Ties use landscape. Other proportions are shown in full on a background. You can choose the format manually.'**
  String get feedFormatHelp;

  /// No description provided for @networkSpeedTitle.
  ///
  /// In en, this message translates to:
  /// **'Network speed'**
  String get networkSpeedTitle;

  /// No description provided for @networkSpeedSettings.
  ///
  /// In en, this message translates to:
  /// **'Network speed settings'**
  String get networkSpeedSettings;

  /// No description provided for @networkSpeedInterval.
  ///
  /// In en, this message translates to:
  /// **'Update interval'**
  String get networkSpeedInterval;

  /// No description provided for @networkSpeedHelp.
  ///
  /// In en, this message translates to:
  /// **'Average receive and send rates across the device’s network interfaces. This is current traffic, not a connection speed test. Readings pause when hidden, in the background or while the screen is off. When sampling resumes, the last reading stays visible until a new one is available.'**
  String get networkSpeedHelp;

  /// No description provided for @networkSpeedUnit.
  ///
  /// In en, this message translates to:
  /// **'{unit}/s'**
  String networkSpeedUnit(String unit);

  /// No description provided for @customDateFormat.
  ///
  /// In en, this message translates to:
  /// **'Custom format'**
  String get customDateFormat;

  /// No description provided for @customDateFormatError.
  ///
  /// In en, this message translates to:
  /// **'Use date symbols from the guide. Quote literal text and close all quotes.'**
  String get customDateFormatError;

  /// No description provided for @customDateFormatHelp.
  ///
  /// In en, this message translates to:
  /// **'d / dd — day\nM / MM — month number\nMMM / MMMM — short / full month name\nEEE / EEEE — short / full weekday\nyy / yyyy — year\nL…LLLL — standalone month\nD…DDD — day of year; G — era\nSeparators: spaces, . / - ,\nLiteral text: \'Date:\'; one apostrophe: \'\'\nCase matters. Time symbols are not supported.\nExample: EEEE, d. MMMM yyyy'**
  String get customDateFormatHelp;

  /// No description provided for @apodWallpaper.
  ///
  /// In en, this message translates to:
  /// **'NASA APOD — astronomy picture of the day'**
  String get apodWallpaper;

  /// No description provided for @apodWallpaperHint.
  ///
  /// In en, this message translates to:
  /// **'A daily image from NASA APOD. Video days use a recent image. Image sizes and aspect ratios vary. Author credits and the publication link appear here. Images belong to their respective owners.'**
  String get apodWallpaperHint;

  /// No description provided for @backupDriveClientImport.
  ///
  /// In en, this message translates to:
  /// **'Import Client ID and Secret from JSON'**
  String get backupDriveClientImport;

  /// No description provided for @backupDriveClientImported.
  ///
  /// In en, this message translates to:
  /// **'Client details imported. Connect Google Drive.'**
  String get backupDriveClientImported;

  /// No description provided for @backupDriveClientImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not import client details. Select a Google Cloud JSON for TVs and Limited Input devices, up to 64 KiB.'**
  String get backupDriveClientImportFailed;

  /// No description provided for @dateFormatPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get dateFormatPreview;

  /// No description provided for @backupDriveConnectionStatus.
  ///
  /// In en, this message translates to:
  /// **'Google Drive connection status'**
  String get backupDriveConnectionStatus;

  /// No description provided for @backupDriveReconnect.
  ///
  /// In en, this message translates to:
  /// **'Reconnect Google Drive'**
  String get backupDriveReconnect;

  /// No description provided for @syncFilesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No sync files yet'**
  String get syncFilesEmpty;

  /// No description provided for @syncFilesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load sync files. Check storage access.'**
  String get syncFilesLoadFailed;

  /// No description provided for @backupSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get backupSyncNow;

  /// No description provided for @backupSyncAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic sync'**
  String get backupSyncAutomatic;

  /// No description provided for @backupLastSync.
  ///
  /// In en, this message translates to:
  /// **'Last sync'**
  String get backupLastSync;

  /// No description provided for @backupNotSynced.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet'**
  String get backupNotSynced;

  /// No description provided for @backupFileTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup file'**
  String get backupFileTitle;

  /// No description provided for @backupSyncRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get backupSyncRefresh;

  /// No description provided for @backupSyncRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not synchronize settings. Check storage access and try again.'**
  String get backupSyncRefreshFailed;

  /// No description provided for @backupThisTv.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get backupThisTv;

  /// No description provided for @backupOtherTv.
  ///
  /// In en, this message translates to:
  /// **'Another device'**
  String get backupOtherTv;

  /// No description provided for @backupTvUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown device'**
  String get backupTvUnknown;

  /// No description provided for @panelTooltips.
  ///
  /// In en, this message translates to:
  /// **'Show tooltips in all panels'**
  String get panelTooltips;

  /// No description provided for @networkStorageTitle.
  ///
  /// In en, this message translates to:
  /// **'Network storage'**
  String get networkStorageTitle;

  /// No description provided for @usbStorageTitle.
  ///
  /// In en, this message translates to:
  /// **'USB drives'**
  String get usbStorageTitle;

  /// No description provided for @storageScreenUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Storage settings are unavailable.'**
  String get storageScreenUnavailable;

  /// No description provided for @appSections.
  ///
  /// In en, this message translates to:
  /// **'App sections'**
  String get appSections;

  /// No description provided for @noAppSections.
  ///
  /// In en, this message translates to:
  /// **'This app is not in any section.'**
  String get noAppSections;

  /// No description provided for @volumeWidgetSettings.
  ///
  /// In en, this message translates to:
  /// **'Volume settings'**
  String get volumeWidgetSettings;

  /// No description provided for @volumeWidgetContent.
  ///
  /// In en, this message translates to:
  /// **'Widget content'**
  String get volumeWidgetContent;

  /// No description provided for @volumeWidgetContentBoth.
  ///
  /// In en, this message translates to:
  /// **'Volume and output'**
  String get volumeWidgetContentBoth;

  /// No description provided for @volumeWidgetContentVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume only'**
  String get volumeWidgetContentVolume;

  /// No description provided for @volumeWidgetContentOutput.
  ///
  /// In en, this message translates to:
  /// **'Output only'**
  String get volumeWidgetContentOutput;

  /// No description provided for @volumeUpdateInterval.
  ///
  /// In en, this message translates to:
  /// **'Update interval'**
  String get volumeUpdateInterval;

  /// No description provided for @showVolumeOverlay.
  ///
  /// In en, this message translates to:
  /// **'Show volume over apps'**
  String get showVolumeOverlay;

  /// No description provided for @volumeOverlayHelp.
  ///
  /// In en, this message translates to:
  /// **'The CuteLauncher accessibility service must be enabled.'**
  String get volumeOverlayHelp;

  /// No description provided for @clockHoursColor.
  ///
  /// In en, this message translates to:
  /// **'Hours color'**
  String get clockHoursColor;

  /// No description provided for @clockMinutesColor.
  ///
  /// In en, this message translates to:
  /// **'Minutes color'**
  String get clockMinutesColor;

  /// No description provided for @clockColorMode.
  ///
  /// In en, this message translates to:
  /// **'Clock color mode'**
  String get clockColorMode;

  /// No description provided for @clockSingleColor.
  ///
  /// In en, this message translates to:
  /// **'One clock color'**
  String get clockSingleColor;

  /// No description provided for @clockSplitColors.
  ///
  /// In en, this message translates to:
  /// **'Separate clock colors'**
  String get clockSplitColors;

  /// No description provided for @clockShowColon.
  ///
  /// In en, this message translates to:
  /// **'Show colon'**
  String get clockShowColon;

  /// No description provided for @appLaunchGroup.
  ///
  /// In en, this message translates to:
  /// **'Launch'**
  String get appLaunchGroup;

  /// No description provided for @applicationInfoSettings.
  ///
  /// In en, this message translates to:
  /// **'App info settings'**
  String get applicationInfoSettings;

  /// No description provided for @applicationInfoCheckOnOpen.
  ///
  /// In en, this message translates to:
  /// **'Check status on opening'**
  String get applicationInfoCheckOnOpen;

  /// No description provided for @applicationInfoButtonsHint.
  ///
  /// In en, this message translates to:
  /// **'OK — show or hide · ◄ / ► — move'**
  String get applicationInfoButtonsHint;

  /// No description provided for @applicationInfoMovingHint.
  ///
  /// In en, this message translates to:
  /// **'▲ / ▼ — move · OK or Back — finish'**
  String get applicationInfoMovingHint;

  /// No description provided for @applicationInfoProcessHelp.
  ///
  /// In en, this message translates to:
  /// **'The launcher can check once at opening. Stop and Restart only appear when the app is found running. If the manual check is hidden and the automatic check is off, these actions cannot appear.'**
  String get applicationInfoProcessHelp;

  /// No description provided for @applicationInfoNoActions.
  ///
  /// In en, this message translates to:
  /// **'No actions to show'**
  String get applicationInfoNoActions;

  /// No description provided for @appManagementGroup.
  ///
  /// In en, this message translates to:
  /// **'Manage app'**
  String get appManagementGroup;

  /// No description provided for @appCheckProcess.
  ///
  /// In en, this message translates to:
  /// **'Check status'**
  String get appCheckProcess;

  /// No description provided for @appProcessNotChecked.
  ///
  /// In en, this message translates to:
  /// **'Status not checked'**
  String get appProcessNotChecked;

  /// No description provided for @appProcessRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get appProcessRunning;

  /// No description provided for @appProcessStopped.
  ///
  /// In en, this message translates to:
  /// **'Not running'**
  String get appProcessStopped;

  /// No description provided for @weatherCustomServer.
  ///
  /// In en, this message translates to:
  /// **'Custom server (Open-Meteo)'**
  String get weatherCustomServer;

  /// No description provided for @widgetsSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Widget settings'**
  String get widgetsSettingsTitle;

  /// No description provided for @widgetSettings.
  ///
  /// In en, this message translates to:
  /// **'Widget settings'**
  String get widgetSettings;

  /// No description provided for @weatherServerUrlImport.
  ///
  /// In en, this message translates to:
  /// **'Import address from file'**
  String get weatherServerUrlImport;

  /// No description provided for @weatherServerUrlImportError.
  ///
  /// In en, this message translates to:
  /// **'Import failed: Choose a UTF-8 text file up to 4 KB containing only the base HTTPS server address.'**
  String get weatherServerUrlImportError;

  /// No description provided for @weatherImportReadError.
  ///
  /// In en, this message translates to:
  /// **'Could not read the import file. Check file access.'**
  String get weatherImportReadError;

  /// No description provided for @weatherImportEncodingError.
  ///
  /// In en, this message translates to:
  /// **'Import failed: the file is not UTF-8.'**
  String get weatherImportEncodingError;

  /// No description provided for @weatherImportTooLargeError.
  ///
  /// In en, this message translates to:
  /// **'Import failed: the file exceeds 4 KB.'**
  String get weatherImportTooLargeError;

  /// No description provided for @weatherImportSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save the value. Try entering or importing it again.'**
  String get weatherImportSaveError;

  /// No description provided for @weatherTokenInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid token format.'**
  String get weatherTokenInvalid;

  /// No description provided for @weatherServerUrl.
  ///
  /// In en, this message translates to:
  /// **'Server HTTPS address'**
  String get weatherServerUrl;

  /// No description provided for @weatherServerUrlHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a base HTTPS URL without /v1/forecast, credentials, a query or a fragment.'**
  String get weatherServerUrlHint;

  /// No description provided for @weatherServerCoordinates.
  ///
  /// In en, this message translates to:
  /// **'Enter coordinates'**
  String get weatherServerCoordinates;

  /// No description provided for @weatherServerCoordinatesHint.
  ///
  /// In en, this message translates to:
  /// **'Enter latitude and longitude separated by a comma, using decimal points. Example: 50.0, 30.0.'**
  String get weatherServerCoordinatesHint;

  /// No description provided for @weatherIconPack.
  ///
  /// In en, this message translates to:
  /// **'Weather icon set'**
  String get weatherIconPack;

  /// No description provided for @weatherIconSize.
  ///
  /// In en, this message translates to:
  /// **'Weather icon size'**
  String get weatherIconSize;

  /// No description provided for @weatherIconsStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get weatherIconsStandard;

  /// No description provided for @weatherIconsOutline.
  ///
  /// In en, this message translates to:
  /// **'Outline'**
  String get weatherIconsOutline;

  /// No description provided for @weatherIconsSolid.
  ///
  /// In en, this message translates to:
  /// **'Filled'**
  String get weatherIconsSolid;

  /// No description provided for @weatherIconsDuotone.
  ///
  /// In en, this message translates to:
  /// **'Two-tone'**
  String get weatherIconsDuotone;

  /// No description provided for @weatherIconsPixel.
  ///
  /// In en, this message translates to:
  /// **'Pixel'**
  String get weatherIconsPixel;

  /// No description provided for @weatherTextColor.
  ///
  /// In en, this message translates to:
  /// **'Weather text color'**
  String get weatherTextColor;

  /// No description provided for @weatherIconColor.
  ///
  /// In en, this message translates to:
  /// **'Weather icon color'**
  String get weatherIconColor;

  /// No description provided for @weatherIconFollowsText.
  ///
  /// In en, this message translates to:
  /// **'Match weather text'**
  String get weatherIconFollowsText;

  /// No description provided for @informationDateColor.
  ///
  /// In en, this message translates to:
  /// **'Date color'**
  String get informationDateColor;

  /// No description provided for @clockTextColor.
  ///
  /// In en, this message translates to:
  /// **'Clock color'**
  String get clockTextColor;

  /// No description provided for @weatherServerToken.
  ///
  /// In en, this message translates to:
  /// **'Bearer token (optional)'**
  String get weatherServerToken;

  /// No description provided for @weatherServerTokenImport.
  ///
  /// In en, this message translates to:
  /// **'Import token from file'**
  String get weatherServerTokenImport;

  /// No description provided for @weatherServerTokenImportError.
  ///
  /// In en, this message translates to:
  /// **'Import failed: Choose a UTF-8 text file up to 4 KB containing only the token.'**
  String get weatherServerTokenImportError;

  /// No description provided for @weatherCheckConnection.
  ///
  /// In en, this message translates to:
  /// **'Check connection'**
  String get weatherCheckConnection;

  /// No description provided for @weatherServerAccessError.
  ///
  /// In en, this message translates to:
  /// **'The server denied access. Check the token and server permissions.'**
  String get weatherServerAccessError;

  /// No description provided for @weatherServerParametersError.
  ///
  /// In en, this message translates to:
  /// **'The server rejected the request parameters or coordinates.'**
  String get weatherServerParametersError;

  /// No description provided for @informationComposition.
  ///
  /// In en, this message translates to:
  /// **'Object formats'**
  String get informationComposition;

  /// No description provided for @informationLayout.
  ///
  /// In en, this message translates to:
  /// **'Block layout'**
  String get informationLayout;

  /// No description provided for @informationPositionSize.
  ///
  /// In en, this message translates to:
  /// **'Position and size'**
  String get informationPositionSize;

  /// No description provided for @informationTypography.
  ///
  /// In en, this message translates to:
  /// **'Font and digits'**
  String get informationTypography;

  /// No description provided for @informationColors.
  ///
  /// In en, this message translates to:
  /// **'Colors and effects'**
  String get informationColors;

  /// No description provided for @informationLayers.
  ///
  /// In en, this message translates to:
  /// **'Background layers'**
  String get informationLayers;

  /// No description provided for @informationAvoidOverlap.
  ///
  /// In en, this message translates to:
  /// **'Keep settings clear of the block'**
  String get informationAvoidOverlap;

  /// No description provided for @weatherPresetBrief.
  ///
  /// In en, this message translates to:
  /// **'Brief'**
  String get weatherPresetBrief;

  /// No description provided for @weatherPresetFeels.
  ///
  /// In en, this message translates to:
  /// **'Feels like'**
  String get weatherPresetFeels;

  /// No description provided for @weatherPresetDetails.
  ///
  /// In en, this message translates to:
  /// **'Detailed'**
  String get weatherPresetDetails;

  /// No description provided for @informationAvoidOverlapHelp.
  ///
  /// In en, this message translates to:
  /// **'While editing the background, settings temporarily use the side that overlaps the block least. A separate preview appears if neither side is clear. The usual menu side returns on exit.'**
  String get informationAvoidOverlapHelp;

  /// No description provided for @informationProfileHelp.
  ///
  /// In en, this message translates to:
  /// **'Panel and background formats and colors are independent. The weather source is shared. Quick settings and the forecast use the top panel appearance; quick settings keep their own visibility and grouping.'**
  String get informationProfileHelp;

  /// No description provided for @weatherCompactLayout.
  ///
  /// In en, this message translates to:
  /// **'When weather shares a combined block with the date, its line break is displayed as a space. The saved format is unchanged.'**
  String get weatherCompactLayout;

  /// No description provided for @weatherFormatInvalid.
  ///
  /// In en, this message translates to:
  /// **'Add a weather field. Up to 12 blocks, one line break and 60 characters per text field are allowed.'**
  String get weatherFormatInvalid;

  /// No description provided for @fileManagerPreference.
  ///
  /// In en, this message translates to:
  /// **'How to choose files'**
  String get fileManagerPreference;

  /// No description provided for @fileManagerAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask every time'**
  String get fileManagerAsk;

  /// No description provided for @fileManagerBuiltIn.
  ///
  /// In en, this message translates to:
  /// **'Built-in'**
  String get fileManagerBuiltIn;

  /// No description provided for @fileManagerExternal.
  ///
  /// In en, this message translates to:
  /// **'External'**
  String get fileManagerExternal;

  /// No description provided for @fileBrowserStartFolder.
  ///
  /// In en, this message translates to:
  /// **'Starting folder'**
  String get fileBrowserStartFolder;

  /// No description provided for @fileBrowserStorage.
  ///
  /// In en, this message translates to:
  /// **'Device storage'**
  String get fileBrowserStorage;

  /// No description provided for @fileBrowserDownloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get fileBrowserDownloads;

  /// No description provided for @fileBrowserLastFolder.
  ///
  /// In en, this message translates to:
  /// **'Last opened folder'**
  String get fileBrowserLastFolder;

  /// No description provided for @fileBrowserSort.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get fileBrowserSort;

  /// No description provided for @fileBrowserSortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get fileBrowserSortName;

  /// No description provided for @fileBrowserSortDate.
  ///
  /// In en, this message translates to:
  /// **'Date modified'**
  String get fileBrowserSortDate;

  /// No description provided for @fileBrowserSortSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get fileBrowserSortSize;

  /// No description provided for @fileBrowserOrder.
  ///
  /// In en, this message translates to:
  /// **'Sort order'**
  String get fileBrowserOrder;

  /// No description provided for @fileBrowserAscending.
  ///
  /// In en, this message translates to:
  /// **'Ascending'**
  String get fileBrowserAscending;

  /// No description provided for @fileBrowserDescending.
  ///
  /// In en, this message translates to:
  /// **'Descending'**
  String get fileBrowserDescending;

  /// No description provided for @fileBrowserFoldersFirst.
  ///
  /// In en, this message translates to:
  /// **'Folders always first'**
  String get fileBrowserFoldersFirst;

  /// No description provided for @fileBrowserShowHidden.
  ///
  /// In en, this message translates to:
  /// **'Show hidden files and folders'**
  String get fileBrowserShowHidden;

  /// No description provided for @fileBrowserShowDetails.
  ///
  /// In en, this message translates to:
  /// **'Show size and date'**
  String get fileBrowserShowDetails;

  /// No description provided for @fileBrowserOptionsHelp.
  ///
  /// In en, this message translates to:
  /// **'The selected folder or the original folder of the selected image opens first. The last opened folder is remembered separately for each action, including after cancellation. If a folder is unavailable, device storage or Downloads opens. Folder history stays on this device.'**
  String get fileBrowserOptionsHelp;

  /// No description provided for @fileBrowserSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save file browser settings.'**
  String get fileBrowserSaveFailed;

  /// No description provided for @settingsSectionStyle.
  ///
  /// In en, this message translates to:
  /// **'Group appearance'**
  String get settingsSectionStyle;

  /// No description provided for @settingsSectionAccentBand.
  ///
  /// In en, this message translates to:
  /// **'Accent strip'**
  String get settingsSectionAccentBand;

  /// No description provided for @settingsSectionSurface.
  ///
  /// In en, this message translates to:
  /// **'Shared surface'**
  String get settingsSectionSurface;

  /// No description provided for @panelTextAndButtonsGroup.
  ///
  /// In en, this message translates to:
  /// **'Text and buttons'**
  String get panelTextAndButtonsGroup;

  /// No description provided for @settingsGroupScene.
  ///
  /// In en, this message translates to:
  /// **'Scene'**
  String get settingsGroupScene;

  /// No description provided for @settingsGroupSky.
  ///
  /// In en, this message translates to:
  /// **'Sky and weather'**
  String get settingsGroupSky;

  /// No description provided for @settingsGroupAnimation.
  ///
  /// In en, this message translates to:
  /// **'Animation and preview'**
  String get settingsGroupAnimation;

  /// No description provided for @settingsGroupSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get settingsGroupSource;

  /// No description provided for @settingsGroupImageChange.
  ///
  /// In en, this message translates to:
  /// **'Image changes'**
  String get settingsGroupImageChange;

  /// No description provided for @settingsGroupBrightness.
  ///
  /// In en, this message translates to:
  /// **'Brightness levels'**
  String get settingsGroupBrightness;

  /// No description provided for @settingsGroupDisplay.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get settingsGroupDisplay;

  /// No description provided for @settingsGroupCredentials.
  ///
  /// In en, this message translates to:
  /// **'Connection details'**
  String get settingsGroupCredentials;

  /// No description provided for @settingsGroupClient.
  ///
  /// In en, this message translates to:
  /// **'Client parameters'**
  String get settingsGroupClient;

  /// No description provided for @settingsGroupAccount.
  ///
  /// In en, this message translates to:
  /// **'Account connection'**
  String get settingsGroupAccount;

  /// No description provided for @settingsGroupIndicators.
  ///
  /// In en, this message translates to:
  /// **'Indicators and messages'**
  String get settingsGroupIndicators;

  /// No description provided for @nightModePanelFill.
  ///
  /// In en, this message translates to:
  /// **'Accent color for the moon'**
  String get nightModePanelFill;

  /// No description provided for @settingsGroupFocusShape.
  ///
  /// In en, this message translates to:
  /// **'Focus appearance'**
  String get settingsGroupFocusShape;

  /// No description provided for @settingsGroupBorder.
  ///
  /// In en, this message translates to:
  /// **'Border'**
  String get settingsGroupBorder;

  /// No description provided for @settingsGroupMotion.
  ///
  /// In en, this message translates to:
  /// **'Motion'**
  String get settingsGroupMotion;

  /// No description provided for @settingsGroupControl.
  ///
  /// In en, this message translates to:
  /// **'Controls'**
  String get settingsGroupControl;

  /// No description provided for @settingsGroupPositionSize.
  ///
  /// In en, this message translates to:
  /// **'Position and size'**
  String get settingsGroupPositionSize;

  /// No description provided for @settingsGroupGroupsBackground.
  ///
  /// In en, this message translates to:
  /// **'Groups and background'**
  String get settingsGroupGroupsBackground;

  /// No description provided for @settingsGroupText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get settingsGroupText;

  /// No description provided for @settingsGroupLayout.
  ///
  /// In en, this message translates to:
  /// **'Layout'**
  String get settingsGroupLayout;

  /// No description provided for @settingsGroupHeadings.
  ///
  /// In en, this message translates to:
  /// **'Headings'**
  String get settingsGroupHeadings;

  /// No description provided for @settingsGroupLaunchTarget.
  ///
  /// In en, this message translates to:
  /// **'What to launch'**
  String get settingsGroupLaunchTarget;

  /// No description provided for @settingsGroupLaunchTiming.
  ///
  /// In en, this message translates to:
  /// **'When to launch'**
  String get settingsGroupLaunchTiming;

  /// No description provided for @settingsGroupBlockPosition.
  ///
  /// In en, this message translates to:
  /// **'Block position'**
  String get settingsGroupBlockPosition;

  /// No description provided for @settingsGroupBlockContent.
  ///
  /// In en, this message translates to:
  /// **'Block content'**
  String get settingsGroupBlockContent;

  /// No description provided for @settingsGroupLayers.
  ///
  /// In en, this message translates to:
  /// **'Display layers'**
  String get settingsGroupLayers;

  /// No description provided for @settingsGroupAccess.
  ///
  /// In en, this message translates to:
  /// **'Access'**
  String get settingsGroupAccess;

  /// No description provided for @settingsGroupContent.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get settingsGroupContent;

  /// No description provided for @settingsGroupSourcesLimits.
  ///
  /// In en, this message translates to:
  /// **'Sources and limits'**
  String get settingsGroupSourcesLimits;

  /// No description provided for @settingsGroupCards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get settingsGroupCards;

  /// No description provided for @settingsGroupStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get settingsGroupStorage;

  /// No description provided for @settingsGroupMode.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get settingsGroupMode;

  /// No description provided for @settingsGroupExceptions.
  ///
  /// In en, this message translates to:
  /// **'Exceptions'**
  String get settingsGroupExceptions;

  /// No description provided for @settingsGroupCurrentAction.
  ///
  /// In en, this message translates to:
  /// **'Current action'**
  String get settingsGroupCurrentAction;

  /// No description provided for @settingsGroupHours.
  ///
  /// In en, this message translates to:
  /// **'Operating hours'**
  String get settingsGroupHours;

  /// No description provided for @settingsGroupSourceAccess.
  ///
  /// In en, this message translates to:
  /// **'Source and access'**
  String get settingsGroupSourceAccess;

  /// No description provided for @settingsGroupUpdate.
  ///
  /// In en, this message translates to:
  /// **'Updates'**
  String get settingsGroupUpdate;

  /// No description provided for @settingsGroupSystemCommands.
  ///
  /// In en, this message translates to:
  /// **'System and commands'**
  String get settingsGroupSystemCommands;

  /// No description provided for @weatherTemplateWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get weatherTemplateWarning;

  /// No description provided for @weatherTemplateDescription.
  ///
  /// In en, this message translates to:
  /// **'Description without icon'**
  String get weatherTemplateDescription;

  /// No description provided for @weatherTemplateIcon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get weatherTemplateIcon;

  /// No description provided for @weatherTemplateBracesError.
  ///
  /// In en, this message translates to:
  /// **'Check matching curly braces. Double a brace to display it literally.'**
  String get weatherTemplateBracesError;

  /// No description provided for @weatherTemplateUnknownError.
  ///
  /// In en, this message translates to:
  /// **'Unknown token:'**
  String get weatherTemplateUnknownError;

  /// No description provided for @weatherTemplateBreakError.
  ///
  /// In en, this message translates to:
  /// **'Only one line break is allowed.'**
  String get weatherTemplateBreakError;

  /// No description provided for @weatherTemplateValueError.
  ///
  /// In en, this message translates to:
  /// **'Add at least one weather token.'**
  String get weatherTemplateValueError;

  /// No description provided for @weatherTemplateLengthError.
  ///
  /// In en, this message translates to:
  /// **'The format is too long: up to 2048 characters and 64 elements.'**
  String get weatherTemplateLengthError;

  /// No description provided for @sectionTitleSize.
  ///
  /// In en, this message translates to:
  /// **'Section title size'**
  String get sectionTitleSize;

  /// No description provided for @sectionTitleGap.
  ///
  /// In en, this message translates to:
  /// **'Space below title'**
  String get sectionTitleGap;

  /// No description provided for @backupSyncResume.
  ///
  /// In en, this message translates to:
  /// **'Resume synchronization'**
  String get backupSyncResume;

  /// No description provided for @backupSyncUseLocal.
  ///
  /// In en, this message translates to:
  /// **'Use settings from this device'**
  String get backupSyncUseLocal;

  /// No description provided for @backupSyncUseRemote.
  ///
  /// In en, this message translates to:
  /// **'Use settings from storage'**
  String get backupSyncUseRemote;

  /// No description provided for @backupSyncMergeLocal.
  ///
  /// In en, this message translates to:
  /// **'Merge and prefer this device'**
  String get backupSyncMergeLocal;

  /// No description provided for @backupSyncMergeRemote.
  ///
  /// In en, this message translates to:
  /// **'Merge and prefer storage'**
  String get backupSyncMergeRemote;

  /// No description provided for @backupSyncPreviousDate.
  ///
  /// In en, this message translates to:
  /// **'This device last synchronized: {date}'**
  String backupSyncPreviousDate(String date);

  /// No description provided for @backupSyncRemoteDate.
  ///
  /// In en, this message translates to:
  /// **'Copy in storage: {date}'**
  String backupSyncRemoteDate(String date);

  /// No description provided for @appPermissionsTitle.
  ///
  /// In en, this message translates to:
  /// **'App permissions'**
  String get appPermissionsTitle;

  /// No description provided for @appPermissionsGrant.
  ///
  /// In en, this message translates to:
  /// **'Grant permissions and enable'**
  String get appPermissionsGrant;

  /// No description provided for @appPermissionsRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore when disabled'**
  String get appPermissionsRestore;

  /// No description provided for @appPermissionsReconnect.
  ///
  /// In en, this message translates to:
  /// **'Reconnect service'**
  String get appPermissionsReconnect;

  /// No description provided for @appPermissionsDisable.
  ///
  /// In en, this message translates to:
  /// **'Disable service and recovery'**
  String get appPermissionsDisable;

  /// No description provided for @appPermissionsAutoStart.
  ///
  /// In en, this message translates to:
  /// **'Autostart'**
  String get appPermissionsAutoStart;

  /// No description provided for @appPermissionsBackground.
  ///
  /// In en, this message translates to:
  /// **'Background activity'**
  String get appPermissionsBackground;

  /// No description provided for @appPermissionsPending.
  ///
  /// In en, this message translates to:
  /// **'Recovery starts after granting access here.'**
  String get appPermissionsPending;

  /// No description provided for @appPermissionsRetry.
  ///
  /// In en, this message translates to:
  /// **'Recovery is pending. Check ADB; retries are automatic.'**
  String get appPermissionsRetry;

  /// No description provided for @appPermissionsIdentity.
  ///
  /// In en, this message translates to:
  /// **'App identity changed. Grant access again.'**
  String get appPermissionsIdentity;

  /// No description provided for @appPermissionsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No other apps with accessibility services.'**
  String get appPermissionsEmpty;

  /// No description provided for @appPermissionsError.
  ///
  /// In en, this message translates to:
  /// **'Could not complete the operation. Check ADB and refresh the status. Some changes may have been applied.'**
  String get appPermissionsError;

  /// No description provided for @appPermissionsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Allow this app to use accessibility, autostart and background activity, then enable its service? Only operations supported by the firmware are applied. Accessibility can read interface events and act on your behalf.'**
  String get appPermissionsConfirm;

  /// No description provided for @appPermissionsHelp.
  ///
  /// In en, this message translates to:
  /// **'Recovery is on by default for services you authorize here. It restores permissions and service activation, including after disabling them in Android settings. Turning recovery off keeps current access. Disabling the service also stops recovery; autostart and background permissions remain. Reconnecting only restarts this service, without fixing app bugs. ADB is required and Android may delay checks. Autostart does not open the app screen. Statuses reflect the latest check; unsupported operations are not granted.'**
  String get appPermissionsHelp;

  /// No description provided for @weatherFieldUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Not supported by this source'**
  String get weatherFieldUnsupported;

  /// No description provided for @weatherFieldMissing.
  ///
  /// In en, this message translates to:
  /// **'No data in the current response'**
  String get weatherFieldMissing;

  /// No description provided for @weatherCityOnly.
  ///
  /// In en, this message translates to:
  /// **'City only'**
  String get weatherCityOnly;

  /// No description provided for @weatherMissingAsDash.
  ///
  /// In en, this message translates to:
  /// **'Dashes for missing data'**
  String get weatherMissingAsDash;

  /// No description provided for @weatherPanelAlignment.
  ///
  /// In en, this message translates to:
  /// **'Top panel weather line alignment'**
  String get weatherPanelAlignment;

  /// No description provided for @syncProtection.
  ///
  /// In en, this message translates to:
  /// **'Tokens and protection'**
  String get syncProtection;

  /// No description provided for @syncKey.
  ///
  /// In en, this message translates to:
  /// **'Shared synchronization key'**
  String get syncKey;

  /// No description provided for @syncKeyShow.
  ///
  /// In en, this message translates to:
  /// **'Show key'**
  String get syncKeyShow;

  /// No description provided for @syncKeyCreate.
  ///
  /// In en, this message translates to:
  /// **'Create key'**
  String get syncKeyCreate;

  /// No description provided for @syncKeyInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a 64-character hexadecimal key.'**
  String get syncKeyInvalid;

  /// No description provided for @syncKeyHelp.
  ///
  /// In en, this message translates to:
  /// **'Use the same key on all devices to synchronize tokens and accounts. Create it on one device and transfer it to the others. Keep it safe: protected data cannot be read without it. When changing the key, update every device. Android permissions and hardware keys remain local.'**
  String get syncKeyHelp;

  /// No description provided for @syncFiles.
  ///
  /// In en, this message translates to:
  /// **'Synchronization files'**
  String get syncFiles;

  /// No description provided for @syncCleanup.
  ///
  /// In en, this message translates to:
  /// **'Clean up old files'**
  String get syncCleanup;

  /// No description provided for @syncCleanupFailed.
  ///
  /// In en, this message translates to:
  /// **'Some old files could not be removed. Try cleaning up again.'**
  String get syncCleanupFailed;

  /// No description provided for @syncDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete the selected synchronization file?'**
  String get syncDeleteConfirm;

  /// No description provided for @syncDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the synchronization file. Check delete permissions and try again.'**
  String get syncDeleteFailed;

  /// No description provided for @backupAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get backupAccount;

  /// No description provided for @backupNewAccount.
  ///
  /// In en, this message translates to:
  /// **'Connect another account'**
  String get backupNewAccount;

  /// No description provided for @backupSetupWizard.
  ///
  /// In en, this message translates to:
  /// **'Setup wizard'**
  String get backupSetupWizard;

  /// No description provided for @backupSetupSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get backupSetupSummary;

  /// No description provided for @backupSetupNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get backupSetupNext;

  /// No description provided for @backupSetupBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backupSetupBack;

  /// No description provided for @backupFirstCopy.
  ///
  /// In en, this message translates to:
  /// **'Create the first backup now'**
  String get backupFirstCopy;

  /// No description provided for @backupSyncAll.
  ///
  /// In en, this message translates to:
  /// **'Synchronize everything'**
  String get backupSyncAll;

  /// No description provided for @backupFirstExchange.
  ///
  /// In en, this message translates to:
  /// **'First exchange'**
  String get backupFirstExchange;

  /// No description provided for @backupNoRemote.
  ///
  /// In en, this message translates to:
  /// **'No settings in storage. This device will upload its settings.'**
  String get backupNoRemote;

  /// No description provided for @backupSetupStart.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get backupSetupStart;

  /// No description provided for @backupPassword.
  ///
  /// In en, this message translates to:
  /// **'Data encryption password'**
  String get backupPassword;

  /// No description provided for @backupPasswordRepeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat password'**
  String get backupPasswordRepeat;

  /// No description provided for @backupPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get backupPasswordMismatch;

  /// No description provided for @backupAccountLocalHelp.
  ///
  /// In en, this message translates to:
  /// **'Use a connected account or another account of the same type. Storage credentials stay on this device. Backup and synchronization manage their files separately.'**
  String get backupAccountLocalHelp;

  /// No description provided for @backupPasswordOptionalHelp.
  ///
  /// In en, this message translates to:
  /// **'Optional. Encrypts the entire file, including transferable tokens. Without a password, the file is unencrypted. An empty value disables encryption. Other devices need the same password to read encrypted files.'**
  String get backupPasswordOptionalHelp;

  /// No description provided for @backupYandexDisk.
  ///
  /// In en, this message translates to:
  /// **'Yandex Disk'**
  String get backupYandexDisk;

  /// No description provided for @backupYandexHelp.
  ///
  /// In en, this message translates to:
  /// **'Enter the Client ID and Client Secret of a Yandex OAuth app with access to its Disk app folder. Connect and confirm the code on your phone. Use the same OAuth client and account on all devices to share backups.'**
  String get backupYandexHelp;

  /// No description provided for @backupYandexConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect Yandex Disk'**
  String get backupYandexConnect;

  /// No description provided for @backupYandexReconnect.
  ///
  /// In en, this message translates to:
  /// **'Reconnect Yandex Disk'**
  String get backupYandexReconnect;

  /// No description provided for @backupYandexConnectionStatus.
  ///
  /// In en, this message translates to:
  /// **'Yandex Disk connection status'**
  String get backupYandexConnectionStatus;

  /// No description provided for @yandexCodeExpired.
  ///
  /// In en, this message translates to:
  /// **'Yandex Disk sign-in timed out. Select Connect Yandex Disk to get a new code.'**
  String get yandexCodeExpired;

  /// No description provided for @yandexConfigurationError.
  ///
  /// In en, this message translates to:
  /// **'Client ID / Client Secret — Yandex OAuth'**
  String get yandexConfigurationError;

  /// No description provided for @backupSmb.
  ///
  /// In en, this message translates to:
  /// **'Samba / SMB 2–3'**
  String get backupSmb;

  /// No description provided for @smbUrl.
  ///
  /// In en, this message translates to:
  /// **'Folder SMB address'**
  String get smbUrl;

  /// No description provided for @smbUrlExample.
  ///
  /// In en, this message translates to:
  /// **'Example: smb://192.168.1.10/Backups/CuteLauncher'**
  String get smbUrlExample;

  /// No description provided for @smbAddressImport.
  ///
  /// In en, this message translates to:
  /// **'Import SMB address from file'**
  String get smbAddressImport;

  /// No description provided for @smbAddressImportError.
  ///
  /// In en, this message translates to:
  /// **'Could not import the SMB address. Choose a UTF-8 text file containing one smb:// address.'**
  String get smbAddressImportError;

  /// No description provided for @smbPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get smbPassword;

  /// No description provided for @smbAnonymousAccess.
  ///
  /// In en, this message translates to:
  /// **'Anonymous access'**
  String get smbAnonymousAccess;

  /// No description provided for @smbHelp.
  ///
  /// In en, this message translates to:
  /// **'Enter an existing network folder: smb://server/share/CuteLauncher. Enter a username and password with access to the folder; use DOMAIN\\user for a domain account. Enable anonymous access if the server allows connections without credentials. SMB 2 and 3 are negotiated automatically. Backups and synchronization require read, write and delete permissions.'**
  String get smbHelp;

  /// No description provided for @recentRamTitle.
  ///
  /// In en, this message translates to:
  /// **'RAM'**
  String get recentRamTitle;

  /// No description provided for @recentRamUsed.
  ///
  /// In en, this message translates to:
  /// **'Used {used} of {total} · {percent}%'**
  String recentRamUsed(String used, String total, String percent);

  /// No description provided for @recentRamAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available {value}'**
  String recentRamAvailable(String value);

  /// No description provided for @recentRamUnloaded.
  ///
  /// In en, this message translates to:
  /// **'Unloaded'**
  String get recentRamUnloaded;

  /// No description provided for @recentRamUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get recentRamUnavailable;

  /// No description provided for @recentRamMiB.
  ///
  /// In en, this message translates to:
  /// **'{value} MiB'**
  String recentRamMiB(String value);

  /// No description provided for @recentRamGiB.
  ///
  /// In en, this message translates to:
  /// **'{value} GiB'**
  String recentRamGiB(String value);

  /// No description provided for @recentRamApp.
  ///
  /// In en, this message translates to:
  /// **'≈ {value}'**
  String recentRamApp(String value);

  /// No description provided for @backupExistingSettingsHelp.
  ///
  /// In en, this message translates to:
  /// **'The selected storage already contains synchronization settings. Choose what to do with them: apply them to this device, replace them with this device’s settings, or merge them. If settings differ during merging, your selected priority will be used. The exchange starts after confirmation on the final wizard step.'**
  String get backupExistingSettingsHelp;

  /// No description provided for @launcherSettings.
  ///
  /// In en, this message translates to:
  /// **'Launcher settings'**
  String get launcherSettings;

  /// No description provided for @launcherFunctions.
  ///
  /// In en, this message translates to:
  /// **'Launcher features'**
  String get launcherFunctions;

  /// No description provided for @widgetsAndPanels.
  ///
  /// In en, this message translates to:
  /// **'Widgets and panels'**
  String get widgetsAndPanels;

  /// No description provided for @launcherDefaultAndAdb.
  ///
  /// In en, this message translates to:
  /// **'Default launcher and ADB'**
  String get launcherDefaultAndAdb;

  /// No description provided for @defaultLauncherViaAdb.
  ///
  /// In en, this message translates to:
  /// **'Set via ADB'**
  String get defaultLauncherViaAdb;

  /// No description provided for @defaultLauncherViaAccessibility.
  ///
  /// In en, this message translates to:
  /// **'Set default launcher via accessibility'**
  String get defaultLauncherViaAccessibility;

  /// No description provided for @automationAndComfort.
  ///
  /// In en, this message translates to:
  /// **'Automation and comfort'**
  String get automationAndComfort;

  /// No description provided for @maintenanceAndBackup.
  ///
  /// In en, this message translates to:
  /// **'Maintenance and backups'**
  String get maintenanceAndBackup;

  /// No description provided for @performanceAndDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Performance and diagnostics'**
  String get performanceAndDiagnostics;

  /// No description provided for @nightModeAndBrightness.
  ///
  /// In en, this message translates to:
  /// **'Night mode and brightness'**
  String get nightModeAndBrightness;

  /// No description provided for @systemAndNotifications.
  ///
  /// In en, this message translates to:
  /// **'System and notifications'**
  String get systemAndNotifications;

  /// No description provided for @settingsGeneralGroup.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settingsGeneralGroup;

  /// No description provided for @settingsManagementGroup.
  ///
  /// In en, this message translates to:
  /// **'Backups and sync'**
  String get settingsManagementGroup;

  /// No description provided for @settingsMaintenanceGroup.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get settingsMaintenanceGroup;

  /// No description provided for @supportDeveloper.
  ///
  /// In en, this message translates to:
  /// **'Support the developer'**
  String get supportDeveloper;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @mediaFolderSource.
  ///
  /// In en, this message translates to:
  /// **'Photos or videos from a folder'**
  String get mediaFolderSource;

  /// No description provided for @mediaFolderHelp.
  ///
  /// In en, this message translates to:
  /// **'Photos change after the selected interval. Turn on Video rotation to loop each video until the same interval expires. When it’s off, videos change at the end of playback.'**
  String get mediaFolderHelp;

  /// No description provided for @mediaFolderTimedVideo.
  ///
  /// In en, this message translates to:
  /// **'Video rotation'**
  String get mediaFolderTimedVideo;

  /// No description provided for @mediaFolderNext.
  ///
  /// In en, this message translates to:
  /// **'Next file'**
  String get mediaFolderNext;

  /// No description provided for @mediaFolderError.
  ///
  /// In en, this message translates to:
  /// **'Unable to open folder files. Check access and file formats.'**
  String get mediaFolderError;

  /// No description provided for @settingsScreensaverGroup.
  ///
  /// In en, this message translates to:
  /// **'Screensaver'**
  String get settingsScreensaverGroup;

  /// No description provided for @homeSectionsGroup.
  ///
  /// In en, this message translates to:
  /// **'Sections and apps'**
  String get homeSectionsGroup;

  /// No description provided for @homeVisualGroup.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get homeVisualGroup;

  /// No description provided for @feedsAndOrder.
  ///
  /// In en, this message translates to:
  /// **'Feeds and order'**
  String get feedsAndOrder;

  /// No description provided for @visibleFeeds.
  ///
  /// In en, this message translates to:
  /// **'Visible feeds'**
  String get visibleFeeds;

  /// No description provided for @hiddenFeeds.
  ///
  /// In en, this message translates to:
  /// **'Hidden feeds'**
  String get hiddenFeeds;

  /// No description provided for @appChannelsOrderHint.
  ///
  /// In en, this message translates to:
  /// **'◄ / ► starts moving. ▲ / ▼ reorders feeds and moves them between lists. OK or Back finishes.'**
  String get appChannelsOrderHint;

  /// No description provided for @controlAndAccessGroup.
  ///
  /// In en, this message translates to:
  /// **'Controls and access'**
  String get controlAndAccessGroup;

  /// No description provided for @repairsAndDiagnosticsGroup.
  ///
  /// In en, this message translates to:
  /// **'Fixes and diagnostics'**
  String get repairsAndDiagnosticsGroup;

  /// No description provided for @appsAndServicesGroup.
  ///
  /// In en, this message translates to:
  /// **'Apps and services'**
  String get appsAndServicesGroup;

  /// No description provided for @deviceAndStatusGroup.
  ///
  /// In en, this message translates to:
  /// **'Device and status'**
  String get deviceAndStatusGroup;

  /// No description provided for @supportProjectGroup.
  ///
  /// In en, this message translates to:
  /// **'Project support'**
  String get supportProjectGroup;

  /// No description provided for @deletionGroup.
  ///
  /// In en, this message translates to:
  /// **'Deletion'**
  String get deletionGroup;

  /// No description provided for @memoryOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get memoryOff;

  /// No description provided for @memoryArtworkDisk.
  ///
  /// In en, this message translates to:
  /// **'Icons and banners on disk'**
  String get memoryArtworkDisk;

  /// No description provided for @memoryDiskCaches.
  ///
  /// In en, this message translates to:
  /// **'Disk caches'**
  String get memoryDiskCaches;

  /// No description provided for @memoryClearOne.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get memoryClearOne;

  /// No description provided for @memoryCacheHelp.
  ///
  /// In en, this message translates to:
  /// **'How caches work'**
  String get memoryCacheHelp;

  /// No description provided for @memoryCacheExplanation.
  ///
  /// In en, this message translates to:
  /// **'RAM keeps images ready for faster access. Higher limits can use more RAM. Decoded images are ready to display.\n\nDisk copies survive restarts. On slow storage, try turning a cache off. This removes its copies and may increase network traffic as posters reload. Custom banners are kept.\n\nPreloading prepares nearby cards. If scrolling stutters, reduce the number of cards or turn preloading off.'**
  String get memoryCacheExplanation;

  /// No description provided for @memoryLimitsLocked.
  ///
  /// In en, this message translates to:
  /// **'Memory saving limits RAM and preloading. Disk limits remain editable.'**
  String get memoryLimitsLocked;

  /// No description provided for @memoryOccupied.
  ///
  /// In en, this message translates to:
  /// **'Memory in use'**
  String get memoryOccupied;

  /// No description provided for @memorySettings.
  ///
  /// In en, this message translates to:
  /// **'Limits and caches'**
  String get memorySettings;

  /// No description provided for @memoryDecodedApps.
  ///
  /// In en, this message translates to:
  /// **'Decoded app and interface images'**
  String get memoryDecodedApps;

  /// No description provided for @memoryDecodedPosters.
  ///
  /// In en, this message translates to:
  /// **'Decoded posters'**
  String get memoryDecodedPosters;

  /// No description provided for @memoryPreload.
  ///
  /// In en, this message translates to:
  /// **'Poster preload (cards)'**
  String get memoryPreload;

  /// No description provided for @memoryBackgroundClear.
  ///
  /// In en, this message translates to:
  /// **'Clear RAM caches when leaving the launcher'**
  String get memoryBackgroundClear;

  /// No description provided for @memoryResetLimits.
  ///
  /// In en, this message translates to:
  /// **'Restore default memory limits'**
  String get memoryResetLimits;

  /// No description provided for @memoryClearDisk.
  ///
  /// In en, this message translates to:
  /// **'Clear all image caches on disk'**
  String get memoryClearDisk;

  /// No description provided for @memoryFreed.
  ///
  /// In en, this message translates to:
  /// **'Space freed'**
  String get memoryFreed;

  /// No description provided for @memoryDiskFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not clear the disk cache. Try again.'**
  String get memoryDiskFailed;

  /// No description provided for @memoryLimitsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save memory settings. Try again.'**
  String get memoryLimitsFailed;

  /// No description provided for @memoryClearRam.
  ///
  /// In en, this message translates to:
  /// **'Clear RAM caches'**
  String get memoryClearRam;

  /// No description provided for @posterCacheRam.
  ///
  /// In en, this message translates to:
  /// **'Poster cache in RAM'**
  String get posterCacheRam;

  /// No description provided for @posterCacheDisk.
  ///
  /// In en, this message translates to:
  /// **'Poster cache on disk'**
  String get posterCacheDisk;

  /// No description provided for @memoryAppChannelPosters.
  ///
  /// In en, this message translates to:
  /// **'App feed posters'**
  String get memoryAppChannelPosters;

  /// No description provided for @posterCacheSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t save the poster cache limit.'**
  String get posterCacheSaveFailed;

  /// No description provided for @appChannelsSectionSettings.
  ///
  /// In en, this message translates to:
  /// **'Section settings'**
  String get appChannelsSectionSettings;

  /// Short badge over app feed artwork for a live broadcast.
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get appFeedLiveBadge;

  /// No description provided for @appFeedShowGenre.
  ///
  /// In en, this message translates to:
  /// **'Show genre'**
  String get appFeedShowGenre;

  /// No description provided for @appFeedRatingFormat.
  ///
  /// In en, this message translates to:
  /// **'Rating format'**
  String get appFeedRatingFormat;

  /// No description provided for @settingsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load settings.'**
  String get settingsLoadFailed;

  /// No description provided for @diagnosticsReportsAndRecording.
  ///
  /// In en, this message translates to:
  /// **'Reports and recording'**
  String get diagnosticsReportsAndRecording;

  /// No description provided for @diagnosticsClearRecordingConfirm.
  ///
  /// In en, this message translates to:
  /// **'Stop recording and delete the data collected this session?'**
  String get diagnosticsClearRecordingConfirm;

  /// No description provided for @appChannelVisible.
  ///
  /// In en, this message translates to:
  /// **'Show feed'**
  String get appChannelVisible;

  /// No description provided for @renameAppChannel.
  ///
  /// In en, this message translates to:
  /// **'Rename feed'**
  String get renameAppChannel;

  /// No description provided for @feedAppNameInTitle.
  ///
  /// In en, this message translates to:
  /// **'App name in feed title'**
  String get feedAppNameInTitle;

  /// No description provided for @movingSectionsHint.
  ///
  /// In en, this message translates to:
  /// **'▲ / ▼ — move · OK or Back — finish. Cross the list boundary to hide or show the section.'**
  String get movingSectionsHint;

  /// No description provided for @cuteLauncherSettings.
  ///
  /// In en, this message translates to:
  /// **'CuteLauncher settings'**
  String get cuteLauncherSettings;

  /// No description provided for @hiddenSectionBadge.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get hiddenSectionBadge;

  /// No description provided for @buttonsAndFocus.
  ///
  /// In en, this message translates to:
  /// **'Buttons and focus'**
  String get buttonsAndFocus;

  /// No description provided for @systemTiles.
  ///
  /// In en, this message translates to:
  /// **'System tiles'**
  String get systemTiles;

  /// No description provided for @compatibilityGroup.
  ///
  /// In en, this message translates to:
  /// **'Compatibility'**
  String get compatibilityGroup;

  /// No description provided for @storageDevicesGroup.
  ///
  /// In en, this message translates to:
  /// **'Storage devices'**
  String get storageDevicesGroup;

  /// No description provided for @overAppsGroup.
  ///
  /// In en, this message translates to:
  /// **'Over other apps'**
  String get overAppsGroup;

  /// No description provided for @remotePanelAssignButton.
  ///
  /// In en, this message translates to:
  /// **'Assign a button to open the panel'**
  String get remotePanelAssignButton;

  /// No description provided for @launcherChooseInAndroid.
  ///
  /// In en, this message translates to:
  /// **'Choose launcher in Android'**
  String get launcherChooseInAndroid;

  /// No description provided for @openAndroidSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Android settings'**
  String get openAndroidSettings;

  /// No description provided for @applicationsTabAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get applicationsTabAll;

  /// No description provided for @applicationsTabSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get applicationsTabSystem;

  /// No description provided for @applicationsTabHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get applicationsTabHidden;

  /// No description provided for @fileSettingsGroup.
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get fileSettingsGroup;

  /// No description provided for @builtInBrowserOptions.
  ///
  /// In en, this message translates to:
  /// **'Built-in file browser options'**
  String get builtInBrowserOptions;

  /// No description provided for @remoteMappingsLimit.
  ///
  /// In en, this message translates to:
  /// **'There are already 64 button mappings. Remove one to add another.'**
  String get remoteMappingsLimit;

  /// No description provided for @groupTimerChoice.
  ///
  /// In en, this message translates to:
  /// **'Timer selection'**
  String get groupTimerChoice;

  /// No description provided for @groupTimerDisplay.
  ///
  /// In en, this message translates to:
  /// **'Timer display'**
  String get groupTimerDisplay;

  /// No description provided for @groupServiceStatus.
  ///
  /// In en, this message translates to:
  /// **'Service status'**
  String get groupServiceStatus;

  /// No description provided for @groupServiceControl.
  ///
  /// In en, this message translates to:
  /// **'Service controls'**
  String get groupServiceControl;

  /// No description provided for @groupFeedPosters.
  ///
  /// In en, this message translates to:
  /// **'Feed posters'**
  String get groupFeedPosters;

  /// No description provided for @groupAppImages.
  ///
  /// In en, this message translates to:
  /// **'App tiles'**
  String get groupAppImages;

  /// No description provided for @groupDecodedImages.
  ///
  /// In en, this message translates to:
  /// **'Decoded images (RAM)'**
  String get groupDecodedImages;

  /// No description provided for @groupLandscapeSeasons.
  ///
  /// In en, this message translates to:
  /// **'Landscape and seasons'**
  String get groupLandscapeSeasons;

  /// No description provided for @groupAllFeedScrolling.
  ///
  /// In en, this message translates to:
  /// **'Label scrolling in all feeds'**
  String get groupAllFeedScrolling;

  /// No description provided for @groupVpnConnection.
  ///
  /// In en, this message translates to:
  /// **'VPN connection'**
  String get groupVpnConnection;

  /// No description provided for @groupVpnTiming.
  ///
  /// In en, this message translates to:
  /// **'When to start the VPN'**
  String get groupVpnTiming;

  /// No description provided for @groupLowBattery.
  ///
  /// In en, this message translates to:
  /// **'Low battery'**
  String get groupLowBattery;

  /// No description provided for @groupCollectData.
  ///
  /// In en, this message translates to:
  /// **'Data collection'**
  String get groupCollectData;

  /// No description provided for @groupResultsExport.
  ///
  /// In en, this message translates to:
  /// **'Results and export'**
  String get groupResultsExport;

  /// No description provided for @groupStorageProtection.
  ///
  /// In en, this message translates to:
  /// **'Storage and security'**
  String get groupStorageProtection;

  /// No description provided for @groupAutomation.
  ///
  /// In en, this message translates to:
  /// **'Automation'**
  String get groupAutomation;

  /// No description provided for @groupOnDevice.
  ///
  /// In en, this message translates to:
  /// **'On this device'**
  String get groupOnDevice;

  /// No description provided for @groupFromList.
  ///
  /// In en, this message translates to:
  /// **'From a list'**
  String get groupFromList;

  /// No description provided for @wallpaperFreeze.
  ///
  /// In en, this message translates to:
  /// **'Freeze wallpaper'**
  String get wallpaperFreeze;

  /// No description provided for @wallpaperUnfreeze.
  ///
  /// In en, this message translates to:
  /// **'Unfreeze wallpaper'**
  String get wallpaperUnfreeze;

  /// No description provided for @wallpaperDownload.
  ///
  /// In en, this message translates to:
  /// **'Download wallpaper'**
  String get wallpaperDownload;

  /// No description provided for @wallpaperDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Wallpaper saved to Downloads.'**
  String get wallpaperDownloaded;

  /// No description provided for @wallpaperDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the wallpaper to Downloads.'**
  String get wallpaperDownloadFailed;

  /// No description provided for @wallpaperFreezeFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not change the wallpaper rotation.'**
  String get wallpaperFreezeFailed;

  /// No description provided for @newYearTitle.
  ///
  /// In en, this message translates to:
  /// **'New Year decorations'**
  String get newYearTitle;

  /// No description provided for @disableNewYearWallpaper.
  ///
  /// In en, this message translates to:
  /// **'Turn off New Year wallpapers'**
  String get disableNewYearWallpaper;

  /// No description provided for @enableNewYearWallpaper.
  ///
  /// In en, this message translates to:
  /// **'Enable New Year wallpapers'**
  String get enableNewYearWallpaper;

  /// No description provided for @newYearWallpaperSettings.
  ///
  /// In en, this message translates to:
  /// **'New Year wallpaper settings'**
  String get newYearWallpaperSettings;

  /// No description provided for @newYearYear.
  ///
  /// In en, this message translates to:
  /// **'New Year'**
  String get newYearYear;

  /// No description provided for @newYearUpcomingWish.
  ///
  /// In en, this message translates to:
  /// **'Wishing you a happy New Year!'**
  String get newYearUpcomingWish;

  /// No description provided for @newYearWish.
  ///
  /// In en, this message translates to:
  /// **'Happy New Year!'**
  String get newYearWish;

  /// No description provided for @newYearIntro.
  ///
  /// In en, this message translates to:
  /// **'May your mandarins be sweet, your remote easy to find, and your favourite films as much fun on the hundredth viewing with the people you love. May your only argument be what to watch, and may CuteLauncher open it on the first press.'**
  String get newYearIntro;

  /// No description provided for @newYearAppearance.
  ///
  /// In en, this message translates to:
  /// **'Decoration settings'**
  String get newYearAppearance;

  /// No description provided for @newYearCountdownTitle.
  ///
  /// In en, this message translates to:
  /// **'Time until the New Year…'**
  String get newYearCountdownTitle;

  /// No description provided for @newYearMidnightPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview New Year’s midnight'**
  String get newYearMidnightPreview;

  /// No description provided for @newYearWhen.
  ///
  /// In en, this message translates to:
  /// **'When to enable'**
  String get newYearWhen;

  /// No description provided for @newYearDates.
  ///
  /// In en, this message translates to:
  /// **'December 1 through January 10'**
  String get newYearDates;

  /// No description provided for @newYearAlways.
  ///
  /// In en, this message translates to:
  /// **'Always on'**
  String get newYearAlways;

  /// No description provided for @newYearOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get newYearOff;

  /// No description provided for @newYearMotion.
  ///
  /// In en, this message translates to:
  /// **'Animate decorations'**
  String get newYearMotion;

  /// No description provided for @newYearWidgetsAndGarland.
  ///
  /// In en, this message translates to:
  /// **'Widgets and string lights'**
  String get newYearWidgetsAndGarland;

  /// No description provided for @newYearTilesAndSections.
  ///
  /// In en, this message translates to:
  /// **'Tiles and sections'**
  String get newYearTilesAndSections;

  /// No description provided for @newYearDesktop.
  ///
  /// In en, this message translates to:
  /// **'Home screen'**
  String get newYearDesktop;

  /// No description provided for @newYearWidgetColor.
  ///
  /// In en, this message translates to:
  /// **'Widget colour'**
  String get newYearWidgetColor;

  /// No description provided for @newYearWidgets.
  ///
  /// In en, this message translates to:
  /// **'Decorate widgets'**
  String get newYearWidgets;

  /// No description provided for @newYearGarland.
  ///
  /// In en, this message translates to:
  /// **'String lights'**
  String get newYearGarland;

  /// No description provided for @newYearPath.
  ///
  /// In en, this message translates to:
  /// **'Light arrangement'**
  String get newYearPath;

  /// No description provided for @newYearTop.
  ///
  /// In en, this message translates to:
  /// **'Across the top'**
  String get newYearTop;

  /// No description provided for @newYearFrames.
  ///
  /// In en, this message translates to:
  /// **'Two outlines'**
  String get newYearFrames;

  /// No description provided for @newYearToys.
  ///
  /// In en, this message translates to:
  /// **'Tree ornaments'**
  String get newYearToys;

  /// No description provided for @newYearLeft.
  ///
  /// In en, this message translates to:
  /// **'Left set'**
  String get newYearLeft;

  /// No description provided for @newYearRight.
  ///
  /// In en, this message translates to:
  /// **'Right set'**
  String get newYearRight;

  /// No description provided for @newYearGlass.
  ///
  /// In en, this message translates to:
  /// **'Vintage glass'**
  String get newYearGlass;

  /// No description provided for @newYearCrystal.
  ///
  /// In en, this message translates to:
  /// **'Ice crystals'**
  String get newYearCrystal;

  /// No description provided for @newYearForest.
  ///
  /// In en, this message translates to:
  /// **'Woodland ornaments'**
  String get newYearForest;

  /// No description provided for @newYearSweets.
  ///
  /// In en, this message translates to:
  /// **'Gingerbread and candy'**
  String get newYearSweets;

  /// No description provided for @newYearSky.
  ///
  /// In en, this message translates to:
  /// **'Starry sky'**
  String get newYearSky;

  /// No description provided for @newYearWood.
  ///
  /// In en, this message translates to:
  /// **'Painted wood'**
  String get newYearWood;

  /// No description provided for @newYearCycle.
  ///
  /// In en, this message translates to:
  /// **'Alternate'**
  String get newYearCycle;

  /// No description provided for @newYearSpruce.
  ///
  /// In en, this message translates to:
  /// **'Fir branches'**
  String get newYearSpruce;

  /// No description provided for @newYearGifts.
  ///
  /// In en, this message translates to:
  /// **'Presents on the home screen'**
  String get newYearGifts;

  /// No description provided for @newYearSnow.
  ///
  /// In en, this message translates to:
  /// **'Snow on non-adaptive wallpapers'**
  String get newYearSnow;

  /// No description provided for @newYearTinsel.
  ///
  /// In en, this message translates to:
  /// **'Decorate tiles'**
  String get newYearTinsel;

  /// No description provided for @newYearAppTiles.
  ///
  /// In en, this message translates to:
  /// **'App tiles'**
  String get newYearAppTiles;

  /// No description provided for @newYearTileTinsel.
  ///
  /// In en, this message translates to:
  /// **'Tinsel'**
  String get newYearTileTinsel;

  /// No description provided for @newYearVelvet.
  ///
  /// In en, this message translates to:
  /// **'Velvet bow'**
  String get newYearVelvet;

  /// No description provided for @newYearOpenedGift.
  ///
  /// In en, this message translates to:
  /// **'Partly unwrapped gift'**
  String get newYearOpenedGift;

  /// No description provided for @newYearFrostedGlass.
  ///
  /// In en, this message translates to:
  /// **'Frosted glass'**
  String get newYearFrostedGlass;

  /// No description provided for @newYearTreePendant.
  ///
  /// In en, this message translates to:
  /// **'Hanging ornaments'**
  String get newYearTreePendant;

  /// No description provided for @newYearRibbonColor.
  ///
  /// In en, this message translates to:
  /// **'Ribbon color'**
  String get newYearRibbonColor;

  /// No description provided for @newYearRibbon.
  ///
  /// In en, this message translates to:
  /// **'Section title ribbons'**
  String get newYearRibbon;

  /// No description provided for @newYearPanels.
  ///
  /// In en, this message translates to:
  /// **'Settings panels'**
  String get newYearPanels;

  /// No description provided for @newYearBeads.
  ///
  /// In en, this message translates to:
  /// **'Glass beads around the edge'**
  String get newYearBeads;

  /// No description provided for @newYearDivider.
  ///
  /// In en, this message translates to:
  /// **'Fir branch under the header'**
  String get newYearDivider;

  /// No description provided for @newYearCorner.
  ///
  /// In en, this message translates to:
  /// **'Baubles in the corner'**
  String get newYearCorner;

  /// No description provided for @newYearAccents.
  ///
  /// In en, this message translates to:
  /// **'Lights beside headings'**
  String get newYearAccents;

  /// No description provided for @backupCopiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Backups'**
  String get backupCopiesTitle;

  /// No description provided for @backupSetupCopy.
  ///
  /// In en, this message translates to:
  /// **'Set up backups'**
  String get backupSetupCopy;

  /// No description provided for @backupSetupSync.
  ///
  /// In en, this message translates to:
  /// **'Set up synchronization'**
  String get backupSetupSync;

  /// No description provided for @backupCreating.
  ///
  /// In en, this message translates to:
  /// **'Creating a backup'**
  String get backupCreating;

  /// No description provided for @backupExchanging.
  ///
  /// In en, this message translates to:
  /// **'Synchronizing'**
  String get backupExchanging;

  /// No description provided for @backupChooseAccount.
  ///
  /// In en, this message translates to:
  /// **'Choose an account'**
  String get backupChooseAccount;

  /// No description provided for @backupCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create new'**
  String get backupCreateAccount;

  /// No description provided for @backupSelectThis.
  ///
  /// In en, this message translates to:
  /// **'Use this account'**
  String get backupSelectThis;

  /// No description provided for @backupAccountName.
  ///
  /// In en, this message translates to:
  /// **'Account name'**
  String get backupAccountName;

  /// No description provided for @backupDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get backupDeleteAccount;

  /// No description provided for @backupLocalSettings.
  ///
  /// In en, this message translates to:
  /// **'Local backup settings'**
  String get backupLocalSettings;

  /// No description provided for @backupSetPassword.
  ///
  /// In en, this message translates to:
  /// **'Set password'**
  String get backupSetPassword;

  /// No description provided for @backupChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get backupChangePassword;

  /// No description provided for @backupRemovePassword.
  ///
  /// In en, this message translates to:
  /// **'Remove password'**
  String get backupRemovePassword;

  /// No description provided for @backupStay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get backupStay;

  /// No description provided for @backupDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard changes'**
  String get backupDiscard;

  /// No description provided for @backupPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup password'**
  String get backupPasswordTitle;

  /// No description provided for @backupExchangeHint.
  ///
  /// In en, this message translates to:
  /// **'Comparing TV settings with stored settings.'**
  String get backupExchangeHint;

  /// No description provided for @backupCreatingHint.
  ///
  /// In en, this message translates to:
  /// **'Saving TV settings to the selected storage.'**
  String get backupCreatingHint;

  /// No description provided for @backupCopyOptions.
  ///
  /// In en, this message translates to:
  /// **'Backup settings'**
  String get backupCopyOptions;

  /// No description provided for @backupStorageMissing.
  ///
  /// In en, this message translates to:
  /// **'Storage is not configured'**
  String get backupStorageMissing;

  /// No description provided for @backupSetupHint.
  ///
  /// In en, this message translates to:
  /// **'Choose storage for this TV’s settings.'**
  String get backupSetupHint;

  /// No description provided for @backupAfterSetup.
  ///
  /// In en, this message translates to:
  /// **'After setup'**
  String get backupAfterSetup;

  /// No description provided for @backupPasswordSet.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get backupPasswordSet;

  /// No description provided for @backupPasswordUnset.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get backupPasswordUnset;

  /// No description provided for @backupCopyFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup failed'**
  String get backupCopyFailedTitle;

  /// No description provided for @backupSyncFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Synchronization failed'**
  String get backupSyncFailedTitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'it',
    'ja',
    'ko',
    'pt',
    'ru',
    'tr',
    'uk',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
