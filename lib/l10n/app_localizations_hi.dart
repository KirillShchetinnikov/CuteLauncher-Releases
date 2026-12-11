// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get aerialCollection => 'संग्रह';

  @override
  String get aerialShuffle => 'सभी संग्रह मिलाएँ';

  @override
  String get aerialHint =>
      'वीडियो बिना आवाज़ के बार-बार चलता है। मौजूदा वीडियो ऑफ़लाइन उपलब्ध रहता है। हर डाउनलोड की सीमा 256 MiB है।';

  @override
  String get aerialUnavailable => 'नया वीडियो लोड नहीं हो सका।';

  @override
  String get aerialDownload => 'वीडियो डाउनलोड';

  @override
  String get aerialValidation => 'प्लेबैक की जाँच';

  @override
  String get weatherWindDirection => 'हवा की दिशा';

  @override
  String get weatherPrecipitationProbability => 'वर्षा की संभावना';

  @override
  String get smoothRowScroll => 'पंक्तियों में सहज स्क्रॉलिंग';

  @override
  String get rowScrollSpeed => 'पंक्तियों की स्क्रॉल गति';

  @override
  String get smoothSectionScroll => 'सेक्शन के बीच सहज स्क्रॉलिंग';

  @override
  String get sectionScrollSpeed => 'सेक्शन के बीच स्क्रॉल गति';

  @override
  String get replaceAppLayoutPending =>
      'ऐप इंस्टॉल हो गया है। अगली बार ऐप सूची रीफ़्रेश होने पर सेक्शन में उसकी जगह बहाल हो जाएगी।';

  @override
  String get replaceApp => 'APK से बदलें';

  @override
  String get replaceInSection => 'सेक्शन में बदलें';

  @override
  String replaceAppConfirm(String oldApp, String newApp) {
    return 'ADB पहले $oldApp और उसका डेटा हटाएगा, फिर $newApp इंस्टॉल करेगा। नया ऐप आपके सेक्शन में उसकी जगह लेगा।';
  }

  @override
  String get replaceAppInvalid =>
      'ऐसा APK चुनें जो इस टीवी पर अकेले इंस्टॉल हो सके।';

  @override
  String get replaceAppInstalled =>
      'चुना हुआ ऐप पहले से इंस्टॉल है। कोई दूसरा APK चुनें।';

  @override
  String get replaceAppPartial =>
      'पुराना ऐप हटा दिया गया है। इंस्टॉल होने की पुष्टि नहीं हो सकी। इंस्टॉल किए गए ऐप देखें और ज़रूरत होने पर चुना हुआ APK इंस्टॉल करें।';

  @override
  String remoteMappingActionsRequired(String addAction) {
    return 'कार्रवाई सूची खाली है। “$addAction” चुनें।';
  }

  @override
  String get remoteDpadUp => 'ऊपर';

  @override
  String get remoteDpadDown => 'नीचे';

  @override
  String get remoteDpadLeft => 'बाएँ';

  @override
  String get remoteDpadRight => 'दाएँ';

  @override
  String get remoteAddAction => 'कार्रवाई जोड़ें';

  @override
  String get remoteRemoveAction => 'चुनी गई कार्रवाई हटाएँ';

  @override
  String get remoteActionDelay => 'कार्रवाई से पहले विराम (सेकंड)';

  @override
  String get screenshotSaveFolder => 'सहेजने का फ़ोल्डर';

  @override
  String get screenshotDelay => 'स्क्रीनशॉट की देरी';

  @override
  String get screenshotSettingsSaveFailed =>
      'स्क्रीनशॉट की सेटिंग सहेजी नहीं जा सकीं।';

  @override
  String get screenshotCaptureFailed =>
      'स्क्रीनशॉट सहेजा नहीं जा सका। स्थानीय ADB कनेक्शन और फ़ोल्डर की जाँच करें।';

  @override
  String get screenshotSettingsHelp =>
      'यहाँ स्क्रीनशॉट लें या रिमोट के किसी बटन को यह काम सौंपें। दोनों के लिए स्थानीय ADB कनेक्शन चाहिए।';

  @override
  String get appIconPack => 'ऐप आइकन पैक';

  @override
  String get appIconPackHint =>
      'टीवी पर ADW, Apex या Nova के लिए कोई आइकन पैक इंस्टॉल करें और यह सूची फिर से खोलें।';

  @override
  String get videoFolderSource => 'फ़ोल्डर से वीडियो';

  @override
  String get videoFolderPlayback => 'प्लेबैक';

  @override
  String get videoFolderNext => 'अगला वीडियो';

  @override
  String get videoFolderError =>
      'चलाने योग्य वीडियो नहीं हैं। फ़ोल्डर, फ़ाइल की अनुमति और वीडियो फ़ॉर्मैट जाँचें।';

  @override
  String get videoFolderHelp =>
      'वीडियो बिना आवाज़ के बार-बार चलते हैं। तारीख के क्रम में सबसे हाल में बदली गई फ़ाइल पहले चलती है। सबफ़ोल्डर शामिल नहीं हैं। फ़ॉर्मैट: MP4/M4V, WebM और MKV। सीमाएँ: ज्ञात आकार के लिए 256 MiB और 3840×2160।';

  @override
  String get scrollContentLabels => 'पंक्तियों में लंबे लेबल स्क्रॉल करें';

  @override
  String get contentLabelScrollMode => 'स्क्रॉल करने का तरीका';

  @override
  String get contentLabelScrollRestart => 'शुरू से';

  @override
  String get contentLabelScrollLoop => 'लगातार';

  @override
  String get contentAppTileStyle => 'दिखावट का स्रोत';

  @override
  String get contentTileOwnAppearance => 'कस्टम दिखावट';

  @override
  String get contentTileCommonAppearance => 'साझा दिखावट';

  @override
  String get contentUseSourceLabels => 'चुने गए रूप के लेबल इस्तेमाल करें';

  @override
  String get contentLabelSelected => 'केवल चुना गया कार्ड';

  @override
  String get contentLabelAll => 'सभी कार्ड';

  @override
  String get weatherTextResetFormat => 'प्रारूप रीसेट करें';

  @override
  String get settingsReportFile => 'रिपोर्ट फ़ाइल';

  @override
  String get homeVisibleRowsLabel => 'पूरी तरह दिखाई देने वाली पंक्तियाँ';

  @override
  String get watchNextEmpty => 'देखना जारी रखने के लिए अभी कोई कार्ड नहीं है';

  @override
  String get inputsUnavailableStatus => 'कोई इनपुट उपलब्ध नहीं है';

  @override
  String get remoteButtonsNoEvents => 'अभी कोई इवेंट नहीं है';

  @override
  String get informationBackgroundVerticalOffset => 'लंबवत खिसकाव';

  @override
  String get informationResetPositionSize =>
      'इस स्क्रीन की सभी सेटिंग रीसेट करें';

  @override
  String get weatherIconsGeometric => 'ज्यामितीय';

  @override
  String get weatherIconsCircled => 'वृत्त में';

  @override
  String get informationCommonAppearance => 'साझा सेटिंग';

  @override
  String get informationTimeFormat => 'समय का प्रारूप';

  @override
  String get informationDateFormat => 'तारीख का प्रारूप';

  @override
  String get informationInheritPanelTypography => 'ऊपरी पैनल की शैली अपनाएँ';

  @override
  String get informationResetTypography => 'सेटिंग रीसेट करें';

  @override
  String get alignSectionTitles =>
      'सेक्शन के शीर्षक टाइलों के साथ संरेखित करें';

  @override
  String get homeAppName => 'होम स्क्रीन पर ऐप का नाम';

  @override
  String get restoreSystemAppName => 'सिस्टम का नाम वापस लाएँ';

  @override
  String get settingsScrollbar => 'स्क्रॉलबार';

  @override
  String get settingsScrollbarHidden => 'पूरी तरह छिपाएँ';

  @override
  String get settingsScrollbarOnScroll => 'स्क्रॉल करते समय दिखाएँ';

  @override
  String get settingsScrollbarAlways => 'हमेशा दिखाएँ';

  @override
  String get volumeKeysTitle => 'वॉल्यूम बटन दबाकर रखना';

  @override
  String get volumeKeysMode => 'समाधान का तरीका';

  @override
  String get volumeKeysAuto => 'अपने आप: पैनल दिखने तक';

  @override
  String get volumeKeysTimed => 'तय समय के लिए विराम';

  @override
  String get volumeKeysRepeat => 'खुद दोहराना';

  @override
  String get volumeKeysDuration => 'विराम की अवधि';

  @override
  String get volumeKeysHelp =>
      'कुछ Android TV और Google TV पर सुलभता से बटन इंटरसेप्ट करने पर सिस्टम का वॉल्यूम दोहराना रुक जाता है। सेवा चालू रहने तक सभी ऐप प्रभावित हो सकते हैं।\n\n‘अपने आप: पैनल दिखने तक’ बटन मैपिंग चालू करने पर सुझाया गया डिफ़ॉल्ट मोड है। वॉल्यूम संकेतक दिखने पर बटन फ़िल्टर रुकता है। चुने हुए विराम के बाद विंडो जाँची जाती है: दिखती रहने पर विराम बढ़ता है, अधिकतम एक मिनट तक। विंडो न मिले तो टाइमर इस्तेमाल होता है।\n\n‘तय समय के लिए विराम’ आखिरी पहचाने गए पैनल के दिखने के 3, 5, 10, 15 या 30 सेकंड बाद फ़िल्टर लौटाता है। अपने आप वाला मोड अस्थिर हो तो इसे आज़माएँ; विराम छोटा हो तो समय बढ़ाएँ।\n\n‘खुद दोहराना’ बटन छोड़ने तक वॉल्यूम बदलता है। सेवा को दबाने और छोड़ने के दोनों इवेंट मिलने चाहिए। इवेंट न मिलें तो यह मदद नहीं करेगा; दोहरे कदम भी हो सकते हैं। गलत काम करे तो दूसरा मोड चुनें।\n\nविराम के दौरान मैपिंग और Home इंटरसेप्ट काम नहीं करते। पहली बार एक कदम बदले तो बटन छोड़कर संकेतक दिखने के दौरान फिर दबाकर रखें। ‘बंद’ मैपिंग को बचाते हुए सिस्टम का वॉल्यूम नियंत्रण लौटाता है। मैपिंग बंद करके फिर चालू करने पर चुना मोड बना रहता है।';

  @override
  String get fileStorageSettingsUnavailable =>
      'इस फ़र्मवेयर में सभी फ़ाइलों तक पहुँच की स्क्रीन उपलब्ध नहीं है। बाहरी फ़ाइल ब्राउज़र का उपयोग करें या संगत फ़ाइल प्रबंधक इंस्टॉल करें।';

  @override
  String get tileImageMode => 'टाइल की छवि';

  @override
  String get tileBannerImageMode => 'बैनर वाले ऐप';

  @override
  String get tileIconImageMode => 'बिना बैनर वाले ऐप';

  @override
  String get tileImageContain => 'पूरी छवि दिखाएँ';

  @override
  String get tileImageCover => 'काटकर भरें';

  @override
  String get tileImageEdgeColor => 'किनारे के रंग के साथ फ़िट';

  @override
  String get tileImageIcon => 'किनारे के रंग वाला आइकन';

  @override
  String get tileImageModeHelp =>
      'बैनर वाले और बिना बैनर वाले ऐप के लिए मोड अलग चुनें। टाइल के आकार से छवि कटने या खाली किनारे रहने पर लागू होता है। पूरी छवि दिखाएँ, अनुपात बनाए रखते हुए बड़ा करके काटें या खाली जगह निकटतम किनारे के रंग से भरें। बैनर को आइकन और उसके किनारे के रंगों से बदलना केवल बैनर वाले ऐप में उपलब्ध है। आइकन के आकार की सेटिंग बनी रहती है।';

  @override
  String get wallhavenWallpaperHint =>
      'चुनी गई थीम के Wallhaven वॉलपेपर: SFW, 16:9, Full HD या अधिक। खाते या API कुंजी की ज़रूरत नहीं। लॉन्चर खुला होने पर अपडेट होते हैं; त्रुटि पर पुराना वॉलपेपर रहता है।';

  @override
  String get renderCompatibilityTitle => 'संगत ग्राफ़िक्स आउटपुट';

  @override
  String get renderCompatibilityAutomatic => 'इस डिवाइस के लिए अपने आप चालू';

  @override
  String get renderCompatibilityApply => 'लागू करें और लॉन्चर फिर शुरू करें';

  @override
  String get renderCompatibilityFailed => 'सेटिंग पढ़ी या लागू नहीं की जा सकी';

  @override
  String get renderCompatibilityHelp =>
      'रात में स्क्रीन धुंधली करने पर इंटरफ़ेस झिलमिलाए तो यह मोड आज़माएँ। जाँचे गए मॉडलों पर यह अपने आप चालू होता है। अन्य डिवाइस पर चुनाव केवल इसी डिवाइस पर सहेजा जाता है और लॉन्चर फिर शुरू करने के बाद लागू होता है। इससे ग्राफ़िक्स का भार बढ़ सकता है।';

  @override
  String get diagnosticsHubTitle => 'Diagnostics';

  @override
  String get tvCompatibilityTitle => 'डिवाइस की संगतता जाँचें';

  @override
  String get tvCompatibilityRun => 'Run check';

  @override
  String get tvCompatibilityResults => 'संगतता जाँच के नतीजे';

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
  String get adbWifiOwnedTitle => 'Wi-Fi सेटअप विज़ार्ड का है';

  @override
  String get adbWifiOwned =>
      'कोई बदलाव नहीं हुआ: सहेजा गया Wi-Fi नेटवर्क Google सेटअप विज़ार्ड ने बनाया है। उसे बंद करने से नेटवर्क मिट सकता है और डिवाइस का इंटरनेट कट सकता है।\n\n1. सुनिश्चित करें कि आपको Wi-Fi पासवर्ड पता है।\n2. Android नेटवर्क सेटिंग खोलें, नेटवर्क चुनें और नेटवर्क भूलें दबाएँ।\n3. सामान्य Android नेटवर्क सेटिंग से फिर जुड़ें।\n4. CuteLauncher पर लौटें, ADB जाँचें और बिल्ट-इन लॉन्चर बंद करने का फिर प्रयास करें।\n\nसंदेश दोबारा आए तो बिल्ट-इन लॉन्चर चालू रखें: फ़र्मवेयर फिर नेटवर्क का मालिक सेटअप विज़ार्ड को बना सकता है।';

  @override
  String get adbWifiUnknown =>
      'Not changed: the owners of saved Wi-Fi networks could not be verified. Disabling the setup wizard is blocked to protect your connection. Check ADB and try again; some firmware does not provide this information.';

  @override
  String get backgroundSource => 'पृष्ठभूमि स्रोत';

  @override
  String get noAvailableCategories =>
      'इस ऐप को जोड़ने के लिए कोई अनुभाग उपलब्ध नहीं है।';

  @override
  String get redditWallpaperTheme => 'वॉलपेपर थीम';

  @override
  String get redditThemeAll => 'मिश्रित';

  @override
  String get redditThemeNature => 'प्रकृति';

  @override
  String get redditThemeSpace => 'अंतरिक्ष';

  @override
  String get redditThemeCity => 'शहर';

  @override
  String get redditThemeMinimal => 'अतिसूक्ष्मवाद';

  @override
  String get redditWallpaperResolution => 'न्यूनतम संकल्प';

  @override
  String get redditWallpaperHint =>
      'प्रत्येक सफल रिफ्रेश चयनित Reddit समुदाय से एक अलग लैंडस्केप छवि डाउनलोड करता है। रिज़ॉल्यूशन न्यूनतम मूल आकार है; छवियाँ उन्नत नहीं हैं. लॉन्चर खुला होने पर रिफ्रेश चलता है और जब आप वापस आते हैं तो फिर से शुरू हो जाता है। वयस्क सामग्री, वीडियो और गैलरी छोड़ दी जाती हैं। यदि Reddit पहुंच को अवरुद्ध करता है या कोई मेल खाती छवि नहीं मिलती है, तो पिछला वॉलपेपर बना रहता है।';

  @override
  String get dialogCommandDetails => 'ADB कमांड दिखाएँ';

  @override
  String get dialogAssign => 'नियुक्‍त करें';

  @override
  String get dialogApply => 'आवेदन करें';

  @override
  String get settingsValueNotSet => 'सेट नहीं';

  @override
  String get settingsMenuPosition => 'सेटिंग्स मेनू स्थिति';

  @override
  String get settingsMenuLeft => 'वाम';

  @override
  String get settingsMenuRight => 'ठीक है';

  @override
  String get actionCompleted => 'कार्रवाई पूरी हुई';

  @override
  String get showRepositoryQrCode => 'रिपॉज़िटरी का QR कोड';

  @override
  String get discussionQrCode => '4PDA चर्चा का QR कोड';

  @override
  String get resetSections => 'अनुभाग सेटिंग रीसेट करें';

  @override
  String get resetSectionsConfirmation =>
      'डिफ़ॉल्ट अनुभाग पुनर्स्थापित करें? कस्टम अनुभाग, स्पेसर और पसंदीदा सामग्री हटा दी जाएंगी।';

  @override
  String get cardFocusMode => 'घर वापसी पर ध्यान दें';

  @override
  String get cardFocusRemember => 'चयनित कार्ड रखें';

  @override
  String get cardFocusFirst => 'पहला कार्ड';

  @override
  String get cardFocusSettings => 'सेटिंग्स बटन';

  @override
  String get aboutFlauncher => 'CuteLauncher के बारे में';

  @override
  String get addCategory => 'श्रेणी जोड़ें';

  @override
  String get addSection => 'अनुभाग जोड़ें';

  @override
  String get alphabetical => 'वर्णानुक्रम';

  @override
  String get appCardHighlightAnimation => 'ऐप कार्ड हाइलाइट एनिमेशन';

  @override
  String get appInfo => 'ऐप जानकारी';

  @override
  String get appKeyClick => 'कुंजी दबाने पर क्लिक ध्वनि';

  @override
  String get applications => 'एप्लिकेशन';

  @override
  String get autoHideAppBar => 'स्टेटस बार को स्वचालित रूप से छिपाएं';

  @override
  String get backButtonAction => 'बैक बटन एक्शन';

  @override
  String get category => 'श्रेणी';

  @override
  String get categories => 'श्रेणियाँ';

  @override
  String get columnCount => 'कॉलम संख्या';

  @override
  String get date => 'दिनांक';

  @override
  String get dateAndTimeFormat => 'दिनांक और समय प्रारूप';

  @override
  String get delete => 'हटाएं';

  @override
  String get dialogOptionBackButtonActionFirstFeedCard =>
      'मौजूदा सेक्शन के पहले कार्ड पर जाएँ';

  @override
  String get dialogOptionBackButtonActionSectionStartThenUp =>
      'पहला कार्ड, फिर एक-एक सेक्शन ऊपर जाएँ';

  @override
  String get dialogOptionBackButtonActionDoNothing => 'कुछ न करें';

  @override
  String get dialogOptionBackButtonActionShowScreensaver =>
      'स्क्रीनसेवर दिखाएं';

  @override
  String get dialogOptionBackButtonActionShowClock => 'घड़ी दिखाएं';

  @override
  String get dialogTextNoFileExplorer =>
      'कृपया चित्र चुनने के लिए फ़ाइल एक्सप्लोरर इंस्टॉल करें।';

  @override
  String get dialogTitleBackButtonAction => 'बैक बटन एक्शन चुनें';

  @override
  String disambiguateCategoryTitle(String title) {
    return '$title (श्रेणी)';
  }

  @override
  String formattedDate(String dateString) {
    return 'फ़ॉर्मेट किया गया दिनांक: $dateString';
  }

  @override
  String formattedTime(String timeString) {
    return 'फ़ॉर्मेट किया गया समय: $timeString';
  }

  @override
  String get gradient => 'ग्रेडिएंट';

  @override
  String get favoriteApps => 'पसंदीदा ऐप्स';

  @override
  String get grid => 'ग्रिड';

  @override
  String get height => 'ऊंचाई';

  @override
  String get hide => 'छिपाएं';

  @override
  String get hiddenApplications => 'छिपे हुए ऐप्स';

  @override
  String get launcherSections => 'अनुभाग';

  @override
  String get layout => 'लेआउट';

  @override
  String get loading => 'लोड हो रहा है';

  @override
  String get manual => 'मैनुअल';

  @override
  String get modifySection => 'अनुभाग संशोधित करें';

  @override
  String get mustNotBeEmpty => 'खाली नहीं होना चाहिए';

  @override
  String get name => 'नाम';

  @override
  String get newSection => 'नया अनुभाग';

  @override
  String get noDateFormatSpecified => 'कोई दिनांक प्रारूप निर्दिष्ट नहीं';

  @override
  String get noTimeFormatSpecified => 'कोई समय प्रारूप निर्दिष्ट नहीं';

  @override
  String get nonTvApplications => 'गैर-टीवी ऐप्स';

  @override
  String get open => 'खोलें';

  @override
  String get orSelectFormatSpecifiers => 'या प्रारूप निर्दिष्टकर्ता चुनें';

  @override
  String get openImage => 'फ़ाइल चुनें';

  @override
  String get picture => 'स्थानीय चित्र या वीडियो';

  @override
  String removeFrom(String name) {
    return '$name से हटाएं';
  }

  @override
  String get renameCategory => 'श्रेणी का नाम बदलें';

  @override
  String get reorder => 'पुन: व्यवस्थित करें';

  @override
  String get row => 'पंक्ति';

  @override
  String get rowHeight => 'पंक्ति की ऊंचाई';

  @override
  String get save => 'सहेजें';

  @override
  String get spacer => 'स्पेसर';

  @override
  String get spacerMaxHeightRequirement =>
      '0 से अधिक और 500 से कम या बराबर होना चाहिए';

  @override
  String get statusBar => 'स्टेटस बार';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get show => 'दिखाएं';

  @override
  String get showCategoryTitles => 'श्रेणी शीर्षक दिखाएं';

  @override
  String get themes => 'थीम';

  @override
  String get hideHighlightOutlineOnHomescreen =>
      'होम स्क्रीन पर हाइलाइट आउटलाइन छिपाएं';

  @override
  String get appSelectorTransitionAnimation => 'ऐप सेलेक्टर ट्रांज़िशन एनिमेशन';

  @override
  String get sort => 'क्रमबद्ध करें';

  @override
  String get systemSettings => 'सिस्टम सेटिंग्स';

  @override
  String textAboutDialog(String repoUrl) {
    return 'CuteLauncher — Kirill Shchetinnikov. Based on LTvLauncher (LeanBitLab) and FLauncher (Étienne Fesser). GNU GPLv3. $repoUrl';
  }

  @override
  String get textEmptyCategory =>
      'यह अनुभाग खाली है। अनुभाग प्रबंधित करने के लिए OK दबाएँ।';

  @override
  String get time => 'समय';

  @override
  String get titleStatusBarSettingsPage =>
      'चुनें कि स्टेटस बार में क्या दिखाना है';

  @override
  String get tvApplications => 'टीवी ऐप्स';

  @override
  String get type => 'प्रकार';

  @override
  String get typeInTheDateFormat => 'दिनांक प्रारूप टाइप करें';

  @override
  String get typeInTheHourFormat => 'समय प्रारूप टाइप करें';

  @override
  String get uninstall => 'अनइंस्टॉल करें';

  @override
  String get wallpaper => 'वॉलपेपर';

  @override
  String get withEllipsisAddTo => 'इसमें जोड़ें...';

  @override
  String get timeBasedWallpaper => 'दिन/रात का चित्र';

  @override
  String get pickDayWallpaper => 'दिन का चित्र चुनें';

  @override
  String get pickNightWallpaper => 'रात का चित्र चुनें';

  @override
  String get accessibility => 'पहुंच (एक्सेसिबिलिटी)';

  @override
  String get defaultLauncherIsDefault => 'CuteLauncher डिफ़ॉल्ट लॉन्चर है';

  @override
  String get defaultLauncherNotDefault =>
      'CuteLauncher डिफ़ॉल्ट लॉन्चर नहीं है';

  @override
  String get setAsDefaultLauncher => 'डिफ़ॉल्ट लॉन्चर के रूप में सेट करें';

  @override
  String get defaultLauncherDescription =>
      'डिफ़ॉल्ट लॉन्चर के रूप में सेट होने पर, होम बटन हमेशा CuteLauncher पर वापस आएगा। डिवाइस भी सीधे CuteLauncher में बूट होगा।';

  @override
  String get inputs => 'इनपुट';

  @override
  String get inputsUnavailableHint =>
      'यह डिवाइस कोई उपलब्ध इनपुट प्रदान नहीं करता है. स्विच अक्षम है और आइकन छिपा हुआ है. टीवी बॉक्स पर, यह विकल्प कनेक्टेड टीवी के HDMI इनपुट को नियंत्रित नहीं करता है।';

  @override
  String get inputSources => 'इनपुट स्रोत';

  @override
  String get backupAndRestore => 'बैकअप और पुनर्स्थापना';

  @override
  String get exportBackup => 'फ़ाइल में निर्यात करें';

  @override
  String get importBackup => 'फ़ाइल से आयात करें';

  @override
  String exportSuccess(String path) {
    return 'बैकअप सफलतापूर्वक $path में निर्यात किया गया';
  }

  @override
  String get importSuccess => 'बैकअप सफलतापूर्वक आयात किया गया';

  @override
  String get importConfirm =>
      'यह बैकअप बहाल करें? इसका लेआउट मौजूदा लेआउट की जगह लेगा। बैकअप में जो सेटिंग मौजूद नहीं हैं या जिनके मान अमान्य हैं, वे डिफ़ॉल्ट मानों पर लौट सकती हैं।';

  @override
  String get importError =>
      'बैकअप से सेटिंग्स पुनर्स्थापित नहीं की जा सकीं. फ़ाइल की जाँच करें और पुनः प्रयास करें।';

  @override
  String exportError(String error) {
    return 'बैकअप निर्यात करने में विफल: $error';
  }

  @override
  String get shareBackup => 'बैकअप साझा करें';

  @override
  String get shareBackupDescription =>
      'स्थानीय नेटवर्क पर अन्य डिवाइसों के साथ बैकअप साझा करें';

  @override
  String get stopSharing => 'साझा करना बंद करें';

  @override
  String get localNetworkSharingActive => 'स्थानीय नेटवर्क साझाकरण सक्रिय है!';

  @override
  String get localNetworkSharingInstructions =>
      'किसी अन्य डिवाइस को उसी Wi-Fi नेटवर्क से कनेक्ट करें और वेब ब्राउज़र में निम्न URL खोलें:';

  @override
  String get localNetworkSharingDetails =>
      'यहां आप अपने डिवाइस की सेटिंग्स/लेआउट डाउनलोड कर सकते हैं या बैकअप फ़ाइल को इस डिवाइस पर वापस अपलोड कर सकते हैं।';

  @override
  String failedToStartServer(String error) {
    return 'साझाकरण सर्वर प्रारंभ करने में विफल: $error';
  }

  @override
  String get notificationBell => 'सूचना घंटी';

  @override
  String get autoHideNotificationBell => 'सूचना घंटी को स्वचालित रूप से छिपाएं';

  @override
  String get continueWatching => 'देखना जारी रखें';

  @override
  String get showContinueWatchingOnHome => 'होम पर \'देखना जारी रखें\' दिखाएं';

  @override
  String get permissionDeniedContinueWatching =>
      '\'देखना जारी रखें\' दिखाने के लिए अनुमति आवश्यक है';

  @override
  String get interface => 'इंटरफ़ेस';

  @override
  String get system => 'सिस्टम';

  @override
  String get accentColor => 'एक्सेंट रंग';

  @override
  String get miscellaneous => 'विविध';

  @override
  String get brightnessScheduler => 'चमक शेड्यूलर';

  @override
  String get screensaverSettings => 'स्क्रीनसेवर सेटिंग्स';

  @override
  String get screensaverClockStyle => 'स्क्रीनसेवर घड़ी शैली';

  @override
  String get dataUsagePeriod => 'डेटा उपयोग अवधि';

  @override
  String get notificationAccess => 'सूचना पहुंच';

  @override
  String get granted => 'प्रदान किया गया';

  @override
  String get permissionRequired => 'अनुमति आवश्यक है';

  @override
  String get systemWidePopupAlert => 'सिस्टम-वाइड पॉपअप अलर्ट';

  @override
  String get overlayPermissionRequired => 'ओवरले अनुमति आवश्यक है';

  @override
  String get enabled => 'सक्षम';

  @override
  String get disabled => 'अक्षम';

  @override
  String get showAppNamesBelowIcons => 'आइकन के नीचे ऐप नाम दिखाएं';

  @override
  String get dataUsage => 'डेटा उपयोग';

  @override
  String get networkIndicator => 'नेटवर्क संकेतक';

  @override
  String get homeButtonFix => 'होम बटन फिक्स (Google TV)';

  @override
  String get startOnBoot => 'डिवाइस चालू होने पर शुरू करें';

  @override
  String get appLanguage => 'भाषा';

  @override
  String get systemDefault => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get english => 'अंग्रेज़ी';

  @override
  String get spanish => 'स्पेनिश';

  @override
  String get ukrainian => 'यूक्रेनियन';

  @override
  String get chinese => 'चीनी';

  @override
  String get french => 'फ्रेंच';

  @override
  String get german => 'जर्मन';

  @override
  String get japanese => 'जापानी';

  @override
  String get portuguese => 'पुर्तगाली';

  @override
  String get russian => 'रूसी';

  @override
  String get italian => 'इतालवी';

  @override
  String get hindi => 'हिन्दी';

  @override
  String get korean => 'कोरियाई';

  @override
  String get arabic => 'अरबी';

  @override
  String get turkish => 'तुर्की';

  @override
  String get hidePersistentNotifications => 'स्थायी सूचनाएं छिपाएं';

  @override
  String get hidePersistentNotificationsDesc =>
      'पृष्ठभूमि सेवा और सिस्टम सूचनाएं छिपाएं';

  @override
  String get blockedNotificationApps => 'अवरुद्ध ऐप्स';

  @override
  String get blockAppNotifications => 'सूचनाएं अवरुद्ध करें';

  @override
  String get unblockAppNotifications => 'सूचनाएं अनब्लॉक करें';

  @override
  String get noBlockedApps => 'कोई अवरुद्ध ऐप नहीं';

  @override
  String get persistentNotification => 'स्थायी';

  @override
  String get unblockAll => 'सभी अनब्लॉक करें';

  @override
  String get weather => 'मौसम';

  @override
  String get showWeatherWarnings => 'मौसम और बारिश की चेतावनी दिखाएं';

  @override
  String get temperatureUnit => 'तापमान इकाई';

  @override
  String get celsius => 'सेल्सियस (°C)';

  @override
  String get fahrenheit => 'फ़ारेनहाइट (°F)';

  @override
  String get breezyWeatherSetupHint =>
      'मौसम और बारिश की चेतावनी देखने के लिए Breezy Weather इंस्टॉल करें और उसकी सेटिंग्स में \'स्थानीय डेटा साझाकरण\' सक्षम करें।';

  @override
  String get displayAndScreensaver => 'डिस्प्ले और स्क्रीनसेवर';

  @override
  String get notifications => 'सूचनाएं';

  @override
  String get continueWatchingDescription =>
      'होम स्क्रीन पर हाल ही में देखी गई फिल्में और टीवी शो दिखाएं';

  @override
  String get continueWatchingPermissionDesc =>
      'टीवी ऐप्स से देखने का इतिहास पढ़ने के लिए विशेष अनुमति की आवश्यकता है:';

  @override
  String get requestPermission => 'अनुमति का अनुरोध करें';

  @override
  String get dismiss => 'हटाएं';

  @override
  String get openApp => 'खोलें';

  @override
  String get notificationOptions => 'सूचना विकल्प';

  @override
  String get noBlockedAppsDesc =>
      'सभी ऐप्स को वर्तमान में सूचनाएं दिखाने की अनुमति है';

  @override
  String get notificationsAllowed => 'सूचनाएं चालू हैं';

  @override
  String get notificationsBlocked => 'सूचनाएं अवरुद्ध हैं';

  @override
  String get dpadDismissHint => 'बायां: हटाएं • ठीक है: विकल्प';

  @override
  String get watchNextDeleteError =>
      'आइटम को देखना जारी रखें से हटाया नहीं जा सका. पुनः प्रयास करें।';

  @override
  String get hideLauncherTile => 'ऐप ग्रिड में CuteLauncher छुपाएं';

  @override
  String get hideAndroidSettingsTile => 'ऐप टाइल्स में Android सेटिंग्स छुपाएं';

  @override
  String get animateTileReordering => 'चेतन टाइल को पुनः व्यवस्थित करना';

  @override
  String get imageInputRejected =>
      'यह छवि क्षतिग्रस्त है या बहुत बड़ी है (अधिकतम 8 MiB और 48 मेगापिक्सेल)। कोई अन्य छवि चुनें.';

  @override
  String get memoryAdvanced => 'उन्नत निदान';

  @override
  String get memoryLauncherTitle => 'CuteLauncher की मेमोरी';

  @override
  String get memoryUsage => 'मेमोरी का उपयोग';

  @override
  String memoryChange(String delta) {
    return 'पिछले माप से $delta';
  }

  @override
  String get memoryCacheFiles => 'मेमोरी में चित्र फ़ाइलें';

  @override
  String memoryCacheEntries(int count) {
    return 'आइटम: $count';
  }

  @override
  String memoryCacheResult(String before, String after) {
    return 'चित्र कैश: $before → $after';
  }

  @override
  String get memoryStale => 'अपडेट नहीं हो सका। पिछला माप दिखाया जा रहा है।';

  @override
  String get memoryTechnical => 'तकनीकी विवरण';

  @override
  String get memoryObserve => 'मेमोरी की निगरानी';

  @override
  String get memoryObserveStart => '1 मिनट निगरानी करें';

  @override
  String get memoryObserveStop => 'निगरानी रोकें';

  @override
  String get memoryObserveRunning => 'रिकॉर्डिंग जारी · अधिकतम 1 मिनट';

  @override
  String get memoryObserveFinished => 'रिकॉर्डिंग रुक गई';

  @override
  String get memoryObserveEmpty => 'अभी कोई माप नहीं है';

  @override
  String memorySeconds(num seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return '$secondsString सेकंड';
  }

  @override
  String get memoryReadingHelp => 'माप कैसे समझें';

  @override
  String get memorySaverHelp => 'मेमोरी बचत का प्रभाव';

  @override
  String get memorySaveFailed =>
      'मेमोरी बचत मोड सहेजा नहीं जा सका। फिर प्रयास करें।';

  @override
  String get memoryTitle => 'स्मृति';

  @override
  String get memoryRefresh => 'स्मृति को मापें';

  @override
  String get memoryMeasuring => 'माप रहा हूँ...';

  @override
  String get memoryClear => 'छवि कैश साफ़ करें';

  @override
  String get memorySaver => 'मेमोरी सेविंग';

  @override
  String get memorySaverDescription =>
      'मेमोरी सेविंग मोड:\n\n• छवि कैश और पोस्टर प्रीलोड विंडो को कम करता है।\n• टाइल, पैनल और वॉलपेपर पृष्ठभूमि को धुंधला करने और रूपरेखा स्पंदन को अक्षम करता है।\n• अनफोकस्ड टाइल्स पर छाया को सीमित करता है।\n• ऐप के बैकग्राउंड में जाने पर कैश साफ़ हो जाता है।\n• बैकग्राउंड में 6 सेकंड रहने के बाद होम स्क्रीन मेमोरी से हटा दी जाती है। वापस आने पर टाइलें फिर से लोड होती हैं।\n\nमेमोरी सेविंग सक्षम होने पर ये प्रभाव सेटिंग्स में अनुपलब्ध हैं। मोड अक्षम होने पर उनके सहेजे गए मान वापस आ जाते हैं। छवियां अधिक बार पुनः लोड हो सकती हैं.';

  @override
  String get memoryPss => 'प्रक्रिया शेयर (PSS)';

  @override
  String get memoryRss => 'रेजिडेंट प्रोसेस मेमोरी (RSS)';

  @override
  String get memoryEncodedCache => 'कैश्ड छवि फ़ाइलें';

  @override
  String get memoryDecodedCache => 'कैश्ड डिकोड की गई छवियाँ';

  @override
  String get memoryUnavailable => 'अनुपलब्ध';

  @override
  String get memoryUnit => 'MiB';

  @override
  String get memoryMeasuredAt => 'पर मापा गया';

  @override
  String get memoryExplanation =>
      'PSS और RSS ओवरलैप: उन्हें एक साथ न जोड़ें। कैश आकार ऐप मेमोरी का हिस्सा हैं और सक्रिय छवियों द्वारा रखी गई सभी मेमोरी का वर्णन नहीं करते हैं। कैश साफ़ करने से आपकी सेटिंग्स और फ़ाइलें सुरक्षित रहती हैं; आवश्यकता पड़ने पर छवियाँ पुनः लोड होती हैं। Android बाद में मेमोरी लौटा सकता है। यहां RSS कर्नेल से आता है और PSS Android से आता है; वे ग्राफ़िक्स मेमोरी का अलग-अलग हिसाब लगा सकते हैं।';

  @override
  String get memoryRecommendations =>
      'कम मेमोरी के लिए, सेविंग सक्षम करें, कम दिखाएं, वॉचिंग कार्ड जारी रखें और छोटे वॉलपेपर या ग्रेडिएंट का उपयोग करें।';

  @override
  String get memoryMeasurementFailed =>
      'प्रक्रिया माप उपलब्ध नहीं है. कैश जानकारी अभी भी दिखाई जाती है.';

  @override
  String get addToCategory => 'श्रेणी में जोड़ें';

  @override
  String get addToFavorites => 'पसंदीदा में जोड़ें';

  @override
  String get removeFromFavorites => 'पसंदीदा से हटाएँ';

  @override
  String get setCustomBanner => 'कस्टम बैनर सेट करें';

  @override
  String get clearCustomBanner => 'कस्टम बैनर साफ़ करें';

  @override
  String get bannerSetFailed =>
      'बैनर सेट नहीं किया जा सका. छवि तक पहुंच की जांच करें और फ़ाइल को फिर से चुनें।';

  @override
  String get bannerClearFailed =>
      'कस्टम बैनर नहीं हटाया जा सका. पुनः प्रयास करें।';

  @override
  String get grantUsagePermission => 'उपयोग की अनुमति प्रदान करें';

  @override
  String get removeFromContinueWatching => 'देखना जारी रखें से हटाएँ';

  @override
  String hideAllFromApp(String appName) {
    return '$appName से सभी छिपाएँ';
  }

  @override
  String get playResume => 'चलाएँ/फिर से शुरू करें';

  @override
  String openNamedApp(String appName) {
    return '$appName खोलें';
  }

  @override
  String get selectedAccent => 'चयनित एक्सेंट';

  @override
  String get homeButtonFixHint =>
      'यदि आप Google TV का उपयोग कर रहे हैं, तो होम बटन को इस लॉन्चर को खोलने के लिए एक्सेसिबिलिटी सेटिंग्स के तहत \"होम बटन फिक्स\" सक्षम करें।';

  @override
  String get accessibilityPermission => 'अभिगम्यता अनुमति';

  @override
  String get shareFailed => 'साझा करना विफल';

  @override
  String shareBackupError(String error) {
    return 'बैकअप साझा करने में विफल: $error';
  }

  @override
  String get exportComplete => 'निर्यात सफलता';

  @override
  String get exportFailed =>
      'बैकअप सहेजा नहीं जा सका. फ़ोल्डर पहुंच और उपलब्ध संग्रहण की जांच करें.';

  @override
  String backupLoadError(String error) {
    return 'बैकअप लोड करने में त्रुटि: $error';
  }

  @override
  String get noBackupFiles => 'कोई बैकअप फ़ाइल नहीं मिली.';

  @override
  String get importComplete => 'आयात सफलता';

  @override
  String get importFailed => 'आयात विफल';

  @override
  String get importAction => 'आयात करें';

  @override
  String get continueWatchingApps => 'ऐप्स देखना जारी रखें';

  @override
  String get blockedContinueWatching => 'देखना जारी रखने से अवरोधित किया गया';

  @override
  String get allAppsCanContinueWatching =>
      'सभी समर्थित ऐप्स कंटिन्यू वॉचिंग में आइटम दिखा सकते हैं।';

  @override
  String get unblockApp => 'अनब्लॉक करें';

  @override
  String get unblockAllApps => 'सभी ऐप्स अनब्लॉक करें';

  @override
  String get appsWithContinueWatching => 'देखना जारी रखें वाले ऐप्स';

  @override
  String get watchNextAppsHint =>
      'ऐप्स वर्तमान में आपके होम स्क्रीन पर वॉच नेक्स्ट आइटम उपलब्ध करा रहे हैं';

  @override
  String get noWatchNextApps =>
      'वर्तमान में कोई भी ऐप कंटिन्यू वॉचिंग आइटम उपलब्ध नहीं करा रहा है।\nजब समर्थित ऐप्स (जैसे स्मार्टट्यूब या स्ट्रीमिंग सेवाएं) आइटम जोड़ते हैं, तो वे यहां दिखाई देंगे।';

  @override
  String get allInstalledApps => 'सभी इंस्टॉल किए गए ऐप्स';

  @override
  String get blockWatchNextHint =>
      'किसी भी ऐप को देखना जारी रखें में आइटम जोड़ने से रोकने के लिए टॉगल बंद करें';

  @override
  String get cardSize => 'कार्ड का आकार';

  @override
  String get maximumItems => 'अधिकतम आइटम';

  @override
  String get playbackProgressBar => 'प्लेबैक प्रगति बार';

  @override
  String get playbackPercentage => 'प्लेबैक प्रतिशत';

  @override
  String get episodeVideoDetails => 'एपिसोड और वीडियो विवरण';

  @override
  String get restoreHiddenPrograms => 'छिपे हुए प्रोग्राम पुनर्स्थापित करें';

  @override
  String get allHiddenProgramsRestored => 'सभी छिपे हुए प्रोग्राम बहाल हो गए';

  @override
  String get watchNextAccessAdb => 'अगला एक्सेस देखें (ADB आवश्यक)';

  @override
  String get supportLtvLauncher => 'समर्थन LTvLauncher';

  @override
  String get scanToDonate => 'दान करने के लिए अपने फ़ोन कैमरे से स्कैन करें:';

  @override
  String get openInBrowser => 'ब्राउज़र में खोलें';

  @override
  String get close => 'बंद करें';

  @override
  String get launcherAuthor => 'CuteLauncher Kirill Shchetinnikov द्वारा';

  @override
  String get launcherCredits =>
      'LeanBitLab द्वारा LTvLauncher और Étienne Fesser द्वारा FLauncher पर आधारित Android TV लॉन्चर। GNU GPLv3 के अंतर्गत लाइसेंस प्राप्त।';

  @override
  String get projectCredits => 'प्रोजेक्ट एवं क्रेडिट';

  @override
  String get launcherRepository => 'CuteLauncher रिपॉजिटरी';

  @override
  String get originalProject => 'मूल परियोजना: LTvLauncher';

  @override
  String get noInputsDetected => 'कोई इनपुट नहीं मिला';

  @override
  String get reorderSectionsHint =>
      '▲ / ▼ — अनुभाग चुनें · OK — खोलें · ◄ / ► — स्थान बदलना शुरू करें';

  @override
  String get customName => 'कस्टम नाम';

  @override
  String get mostUsed => 'प्रक्षेपण आवृत्ति';

  @override
  String get lastUsed => 'अंतिम बार उपयोग किया गया';

  @override
  String get clearAll => 'सभी साफ़ करें';

  @override
  String get allCaughtUp => 'सब पकड़ लिया गया!';

  @override
  String get notificationAccessAdb => 'अधिसूचना पहुंच (ADB आवश्यक)';

  @override
  String get openAppInfo => 'ऐप की जानकारी खोलें';

  @override
  String get overlayPermission => 'ओवरले अनुमति';

  @override
  String get clockMinimal => 'न्यूनतम';

  @override
  String get clockMinimalDescription => 'पतला, सुंदर फ़ॉन्ट (डिफ़ॉल्ट)';

  @override
  String get clockBold => 'साहसी';

  @override
  String get clockBoldDescription => 'मोटा, अत्यधिक दृश्यमान फ़ॉन्ट';

  @override
  String get clockRetro => 'रेट्रो';

  @override
  String get clockRetroDescription => 'मोनोस्पेस्ड, रेट्रो टर्मिनल शैली';

  @override
  String get clockElegant => 'सुरुचिपूर्ण';

  @override
  String get clockElegantDescription => 'क्लासिक सेरिफ़ टाइपफेस';

  @override
  String get clockNeon => 'नियॉन';

  @override
  String get clockNeonDescription => 'अति पतली, चमकदार शैली';

  @override
  String get clockPixel => 'पिक्सेल';

  @override
  String get clockPixelDescription => 'बोल्ड मोनोस्पेस्ड, आर्केड फील';

  @override
  String get clockDigital => 'डिजिटल';

  @override
  String get clockDigitalDescription => 'स्वच्छ मोनोस्पेस्ड डिस्प्ले';

  @override
  String get themeDefault => 'डिफ़ॉल्ट';

  @override
  String get themePremium => 'प्रीमियम';

  @override
  String get themeClassic => 'क्लासिक';

  @override
  String get themeCapsule => 'कैप्सूल';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get actionCancelled => 'कार्रवाई रद्द कर दी गई';

  @override
  String get ok => 'ठीक है';

  @override
  String get accessibilityGuide =>
      'डिवाइस सेटिंग्स को मैन्युअल रूप से खोलें, फिर एक्सेसिबिलिटी → CuteLauncher होम बटन फिक्स, और सेवा को सक्षम करें। इस मेनू का स्थान और नाम आपके डिवाइस निर्माता पर निर्भर करता है।';

  @override
  String get notificationPermissionGuide =>
      'इस डिवाइस पर नोटिफिकेशन एक्सेस सेटिंग्स नहीं खोली जा सकीं। ऐप इन्फो में आउटगोइंग नोटिफिकेशन की अनुमति देने से अन्य ऐप्स से नोटिफिकेशन तक पहुंच नहीं मिलती है।\n\nअपने डिवाइस को ADB के माध्यम से कनेक्ट करें और चलाएं:';

  @override
  String get overlayPermissionGuide =>
      'ओवरले अनुमति सेटिंग्स स्वचालित रूप से नहीं खोली जा सकीं.\n\nअन्य ऐप्स पर पॉपअप सक्षम करने के लिए, अपने डिवाइस को ADB के माध्यम से कनेक्ट करें और चलाएं:';

  @override
  String get watchNextPermissionGuide =>
      'अन्य ऐप्स से कंटिन्यू वॉचिंग कार्ड पढ़ने के लिए, Android TV को READ_WRITE_WATCH_NEXT_PROGRAMS की आवश्यकता होती है।\n\nअपने डिवाइस को ADB के माध्यम से कनेक्ट करें और चलाएं:';

  @override
  String get watchNextAccess => 'देखने की पहुंच जारी रखें';

  @override
  String itemsCount(int count) {
    return '$count आइटम';
  }

  @override
  String displayUpToItems(int count) {
    return '$count तक नवीनतम आइटम प्रदर्शित करें';
  }

  @override
  String get unlimitedItems => 'असीमित';

  @override
  String get allAvailableItems => 'सभी उपलब्ध आइटम प्रदर्शित करें';

  @override
  String get defaultOption => 'डिफ़ॉल्ट';

  @override
  String get manage => 'प्रबंधित करें';

  @override
  String blockedCount(int count) {
    return '$count अवरुद्ध';
  }

  @override
  String hiddenCount(int count) {
    return '$count छिपा हुआ';
  }

  @override
  String blockedWatchNextCount(int count) {
    return 'देखना जारी रखने से अवरोधित ($count)';
  }

  @override
  String get sizeExtraSmall => 'अतिरिक्त छोटा';

  @override
  String get sizeVerySmall => 'बहुत छोटा';

  @override
  String get sizeSmall => 'छोटा';

  @override
  String get sizeCompact => 'सघन';

  @override
  String get sizeMediumSmall => 'मध्यम छोटा';

  @override
  String get sizeMedium => 'मध्यम';

  @override
  String get sizeStandardDefault => 'मानक (डिफ़ॉल्ट)';

  @override
  String get sizeMediumLarge => 'मध्यम बड़ा';

  @override
  String get sizeLarge => 'बड़ा';

  @override
  String get sizeVeryLarge => 'बहुत बड़ा';

  @override
  String get sizeExtraLarge => 'अतिरिक्त बड़ा';

  @override
  String get sizeHuge => 'विशाल';

  @override
  String get tvApps => 'टीवी ऐप्स';

  @override
  String get nonTvApps => 'गैर-टीवी ऐप्स';

  @override
  String get moviesShows => 'फ़िल्में और शो';

  @override
  String get music => 'संगीत';

  @override
  String get games => 'खेल';

  @override
  String get entertainment => 'मनोरंजन';

  @override
  String get liveTv => 'लाइव टीवी';

  @override
  String get sports => 'खेल';

  @override
  String get news => 'समाचार';

  @override
  String get tools => 'उपकरण';

  @override
  String get favorites => 'पसंदीदा';

  @override
  String get customSectionName => 'कस्टम...';

  @override
  String get selectSectionName => 'एक नाम चुनें';

  @override
  String get weeklyUsage => 'साप्ताहिक:';

  @override
  String get monthlyUsage => 'मासिक:';

  @override
  String get dailyUsage => 'दैनिक:';

  @override
  String get appError => 'कुछ ग़लत हो गया';

  @override
  String get weatherRain => 'वर्षा';

  @override
  String get weatherSnow => 'हिमपात';

  @override
  String get weatherStorm => 'तूफ़ान';

  @override
  String get weatherToday => 'आज';

  @override
  String get weatherTomorrow => 'कल';

  @override
  String weatherOnDay(String day) {
    return '$day पर';
  }

  @override
  String weatherWarning(String probability, String condition, String day) {
    return '$probability$condition $day';
  }

  @override
  String get backupShareTitle => 'CuteLauncher बैकअप';

  @override
  String get noApplicationsFound => 'कोई एप्लिकेशन नहीं मिला';

  @override
  String get invalidDateFormat => 'अमान्य प्रारूप';

  @override
  String get selectDateFormats => 'नीचे प्रारूप चुनें';

  @override
  String activeItemsCount(int count) {
    return '$count सक्रिय आइटम';
  }

  @override
  String get colorPurple => 'बैंगनी';

  @override
  String get colorTeal => 'चैती';

  @override
  String get colorBlue => 'नीला';

  @override
  String get colorOrange => 'नारंगी';

  @override
  String get colorPink => 'गुलाबी';

  @override
  String get colorGreen => 'हरा';

  @override
  String get colorWhite => 'सफ़ेद';

  @override
  String get colorYellow => 'पीला';

  @override
  String get colorRed => 'लाल';

  @override
  String get colorCyan => 'सियान';

  @override
  String get colorIndigo => 'इंडिगो';

  @override
  String get colorLime => 'नीबू';

  @override
  String get colorAmber => 'अंबर';

  @override
  String get colorRose => 'गुलाब';

  @override
  String get colorIceBlue => 'बर्फीला नीला';

  @override
  String get memoryFeatures => 'फ़ीचर द्वारा मेमोरी (कैश)';

  @override
  String get memoryAppIcons => 'ऐप आइकन (RAM)';

  @override
  String get memoryAppBanners => 'ऐप बैनर (RAM)';

  @override
  String get memoryWatchNextPosters => 'पोस्टर देखना जारी रखें';

  @override
  String get memoryOtherCaches => 'अन्य एन्कोडेड छवि कैश';

  @override
  String get memoryFeaturesExplanation =>
      'ये बरकरार छवि बाइट्स हैं, जो पहले से ही एन्कोडेड कैश कुल में शामिल हैं। शून्य का मतलब उस कैश में कोई बरकरार बाइट्स नहीं है, ऐसा नहीं है कि सुविधा कोई मेमोरी का उपयोग नहीं करती है। वॉलपेपर और प्रदर्शित छवियां ऊपर डिकोड किए गए कैश को साझा करती हैं; सक्रिय छवियाँ इसके बाहर हो सकती हैं। मौसम, सूचनाएं, डार्ट ऑब्जेक्ट और इंजन को यहां फीचर द्वारा विभाजित नहीं किया जा सकता है। साझा इंटरफ़ेस ग्राफ़िक्स ऊपर Android द्वारा रिपोर्ट किए गए हैं और पहले से ही PSS में शामिल हैं। उनकी स्मृति कुल प्रक्रिया का हिस्सा है। इन अतिव्यापी मानों को न जोड़ें.';

  @override
  String get memoryGraphics => 'इंटरफ़ेस ग्राफ़िक्स (PSS में शामिल)';

  @override
  String get categoryVisible => 'श्रेणी दिखाएँ';

  @override
  String get hiddenCategories => 'छुपी हुई श्रेणियां';

  @override
  String get visibleCategories => 'दर्शनीय श्रेणियां';

  @override
  String get backupSavedToSelectedLocation => 'बैकअप चयनित स्थान पर सहेजा गया';

  @override
  String get tileHorizontalGap => 'क्षैतिज दूरी';

  @override
  String get tileVerticalGap => 'लंबवत रिक्ति';

  @override
  String get tileShadow => 'छाया';

  @override
  String get tileCornerRadius => 'कोने की गोलाई';

  @override
  String get tileIconScale => 'चिह्न का आकार';

  @override
  String get tileBackgroundColor => 'टाइल पृष्ठभूमि';

  @override
  String get tileLabelSize => 'लेबल का आकार';

  @override
  String get resetAppearance => 'उपस्थिति रीसेट करें';

  @override
  String get tileAppearance => 'टाइल उपस्थिति';

  @override
  String get tileLabelColor => 'लेबल का रंग';

  @override
  String get tilePreviewName => 'नमूना आवेदन';

  @override
  String get tileProportions => 'टाइल अनुपात';

  @override
  String get tileLarge => 'बड़ा';

  @override
  String get tileLabelBelow => 'टाइल के नीचे';

  @override
  String get tileLabelInside => 'टाइल के अंदर';

  @override
  String get tileFocusScale => 'बड़ा करना';

  @override
  String get tileMedium => 'मध्यम';

  @override
  String get tileFocusBorder => 'कोई हलचल नहीं';

  @override
  String get tileSize => 'टाइल का आकार';

  @override
  String get tileCompact => 'सघन';

  @override
  String get tileLabelPosition => 'लेबल स्थिति';

  @override
  String get tileFocusEffect => 'फोकस प्रभाव';

  @override
  String get tileFocusStrength => 'तीव्रता को हाइलाइट करें';

  @override
  String get panelIndependent => 'कस्टम सेटिंग्स';

  @override
  String get panelAppearance => 'शीर्ष पैनल शैली';

  @override
  String get panelBackground => 'पैनल पृष्ठभूमि';

  @override
  String get blurPerformanceHint =>
      'धुंधलापन चिकनाई को कम कर सकता है। मेमोरी सेविंग चालू होने पर यह अक्षम है।';

  @override
  String get tileBlur => 'टाइल्स के पीछे धुंधलापन';

  @override
  String get panelBlur => 'शीर्ष पैनल के पीछे धुंधला करें';

  @override
  String get panelShared => 'पैनलों की तरह';

  @override
  String get weatherMinutes => 'मि';

  @override
  String get weatherOpenMeteoCredit =>
      'मौसम: Open-Meteo (open-meteo.com), CC BY 4.0। गैर-व्यावसायिक उपयोग के लिए निःशुल्क API।';

  @override
  String get weatherRateLimit => 'अनुरोध सीमा पूरी हो गई. बाद में प्रयास करें।';

  @override
  String get weatherYandexCredit =>
      'मौसम: यांडेक्स मौसम (yandex.ru/pogoda)। एक्सेस आपके API प्लान पर निर्भर करता है।';

  @override
  String get yandexWeather => 'यांडेक्स मौसम (बाकी)';

  @override
  String get weatherAuthorizationError =>
      'मौसम प्रदाता ने अनुरोध अस्वीकार कर दिया। API कुंजी की जाँच करें और चयनित सेवा तक पहुँच प्राप्त करें।';

  @override
  String get weatherYandexHint =>
      'REST पूर्वानुमान पहुंच के साथ एक कुंजी की आवश्यकता है। किसी अन्य यांडेक्स योजना की कुंजी काम नहीं कर सकती है।';

  @override
  String get weatherSource => 'मौसम स्रोत';

  @override
  String get weatherInterval => 'अद्यतन अंतराल';

  @override
  String get weatherLongitude => 'देशांतर (-180 से 180)';

  @override
  String get weatherKeyRequired => 'Yandex API कुंजी जोड़ें।';

  @override
  String get weatherLocationName => 'शहर का नाम (वैकल्पिक)';

  @override
  String get weatherLocation => 'स्थान';

  @override
  String get weatherApiKey => 'यांडेक्स API कुंजी';

  @override
  String get weatherInvalidResponse => 'मौसम स्रोत ने अमान्य डेटा लौटाया।';

  @override
  String get weatherUnavailable =>
      'मौसम अनुपलब्ध है. यदि उपलब्ध हो तो पहले प्राप्त डेटा को बरकरार रखा जाता है। पुनर्प्रयास हर 5 मिनट में एक बार तक सीमित है।';

  @override
  String get weatherStale => 'पिछला मौसम';

  @override
  String get weatherLatitude => 'अक्षांश (-90 से 90)';

  @override
  String get weatherCoordinatesError =>
      'शहर चुनें, निर्देशांक दर्ज करें या स्थान अपने आप पता करें।';

  @override
  String get weatherRefresh => 'मौसम अपडेट करें';

  @override
  String get weatherKeyPrivate =>
      'केवल इस डिवाइस पर संग्रहीत, बैकअप से बाहर रखा गया। खाली इनपुट कुंजी को हटा देता है.';

  @override
  String get weatherUpdated => 'अद्यतन किया गया';

  @override
  String get onlineWallpaperError =>
      'इस छवि को लोड करने में असमर्थ. पिछला वॉलपेपर बरकरार रखा गया है. डाउनलोड का पुनः प्रयास करने के लिए \"वॉलपेपर अपडेट करें\" चुनें।';

  @override
  String get onlineWallpaperHint =>
      'आखिरी चित्र ऑफ़लाइन उपयोग के लिए सुरक्षित रहता है (अधिकतम 8 MiB)।';

  @override
  String get onlineWallpaperHours => 'ज';

  @override
  String get onlineWallpaperInterval => 'अंतराल डाउनलोड करें';

  @override
  String get onlineWallpaper => 'ऑनलाइन वॉलपेपर';

  @override
  String get onlineWallpaperUrlError =>
      'लॉगिन विवरण के बिना सीधी HTTPS छवि URL दर्ज करें।';

  @override
  String get onlineWallpaperEnabled => 'ऑनलाइन वॉलपेपर का प्रयोग करें';

  @override
  String get onlineWallpaperSource => 'छवि स्रोत';

  @override
  String get bingWallpaper => 'दिन की Bing छवि';

  @override
  String get onlineWallpaperUrlSource => 'डायरेक्ट HTTPS URL';

  @override
  String get updatePlayOnly =>
      'यह इंस्टॉलेशन Google Play के माध्यम से अपडेट प्राप्त करता है।';

  @override
  String get updateCheck => 'अभी जांचें';

  @override
  String get updateInstalled => 'स्थापित';

  @override
  String get updateDownloadInstall => 'डाउनलोड करें और इंस्टॉल करें';

  @override
  String get updateNoRelease => 'कोई नई संगत रिलीज़ उपलब्ध नहीं है।';

  @override
  String get updateIncompatible =>
      'APK इस एप्लिकेशन, प्रमाणपत्र या नए संस्करण से मेल नहीं खाता है। स्थापना अवरुद्ध थी.';

  @override
  String get updateError =>
      'इंस्टॉलर को जांचने, डाउनलोड करने या खोलने में असमर्थ. बाद में पुन: प्रयास।';

  @override
  String get updateAvailable => 'अपडेट उपलब्ध है';

  @override
  String get appUpdates => 'एप्लिकेशन अपडेट';

  @override
  String get updatePermission =>
      'Android सेटिंग्स में इस एप्लिकेशन से इंस्टॉलेशन की अनुमति दें, यहां वापस आएं और फिर से इंस्टॉल दबाएं।';

  @override
  String get updateInstall => 'डाउनलोड किया गया अपडेट इंस्टॉल करें';

  @override
  String get updateHint =>
      'स्रोत: GitHub / KirillShchetinnikov/CuteLauncher-रिलीज़। लॉन्चर खुला होने पर स्वचालित जाँच चलती है। जब आप इसे चुनते हैं तो डाउनलोड प्रारंभ हो जाता है; Android आपसे इंस्टॉलेशन की पुष्टि करने के लिए कहता है। आपका डेटा रखा जाता है.';

  @override
  String get updateAutomatic => 'दिन में एक बार स्वचालित रूप से जांचें';

  @override
  String get allApplications => 'सभी अनुप्रयोग';

  @override
  String get adbAccessibility => 'होम बटन फिक्स सक्षम करें';

  @override
  String get adbAuthorization =>
      'डिवाइस पर ADB प्राधिकरण को स्वीकृत करें, फिर पुनः प्रयास करें।';

  @override
  String get adbChangeConfirm =>
      'इस सिस्टम सेटिंग को ADB के माध्यम से लागू करें? पिछला होम ऐप बदलने से पहले सहेजा गया है; अन्य पहुंच-योग्यता सेवाएँ संरक्षित हैं।';

  @override
  String get adbCheck => 'कनेक्शन की जाँच करें';

  @override
  String get adbDenied => 'सिस्टम ने इस परिवर्तन की अनुमति या पुष्टि नहीं की.';

  @override
  String get adbDisable => 'पिछले लॉन्चर को अक्षम करें';

  @override
  String get adbDisableConfirm =>
      'सहेजे गए पिछले लॉन्चर को अक्षम करें? इसके लिए CuteLauncher का वर्तमान होम ऐप होना आवश्यक है। इस सेटअप में पुनर्प्राप्ति क्रिया के साथ इसे पुनर्स्थापित करें।';

  @override
  String get adbHint =>
      'केवल इस डिवाइस के लिए प्रोटोटाइप (127.0.0.1)। डेवलपर विकल्पों में TCP ADB सक्षम करें, इसका पोर्ट दर्ज करें और डिवाइस पर प्राधिकरण संकेत को मंजूरी दें। पेयरिंग कोड के साथ वायरलेस डिबगिंग अभी समर्थित नहीं है। निजी कुंजी बैकअप के बाहर, इस डिवाइस पर रहती है।';

  @override
  String get adbHome => 'CuteLauncher को होम ऐप बनाएं';

  @override
  String get adbInvalid => '1024 और 65535 के बीच एक पोर्ट दर्ज करें।';

  @override
  String get adbNoRecovery =>
      'पुनर्स्थापना अनुपलब्ध है: कोई अन्य लॉन्चर या सहेजी गई सेवा स्थिति नहीं मिली।';

  @override
  String get remoteSeparateAdbSession => 'हर कार्रवाई के लिए अलग ADB सत्र';

  @override
  String get adbPersistentBackgroundSession =>
      'बैकग्राउंड कमांड के लिए स्थायी सत्र';

  @override
  String get adbPersistentManualSession =>
      'मैन्युअल कार्रवाइयों के लिए स्थायी सत्र';

  @override
  String get adbGeneralSessionHelp =>
      'बैकग्राउंड कमांड और मैन्युअल कार्रवाइयों के ADB कनेक्शन अलग-अलग हैं। पहले सफल अनुरोध के बाद कनेक्शन खुला रखने के लिए उसका स्विच चालू करें। हर कार्रवाई के लिए नया कनेक्शन खोलने के लिए वह स्विच बंद करें।';

  @override
  String get adbPort => 'टीसीपी ADB पोर्ट';

  @override
  String get adbReady => 'ADB पहुंच की पुष्टि की गई।';

  @override
  String get adbRootWarning =>
      'CuteLauncher रूट अधिकारों के साथ ADB से जुड़ा है। रूट ADB डीबगिंग चालू छोड़ना असुरक्षित है।';

  @override
  String get adbRestore => 'पिछले लॉन्चर को पुनर्स्थापित करें';

  @override
  String get adbSuccess => 'परिवर्तन लागू किया गया और सत्यापित किया गया.';

  @override
  String get adbTitle => 'ADB सेटअप';

  @override
  String get adbUnavailable =>
      'कनेक्ट करने में असमर्थ. TCP ADB, पोर्ट और प्राधिकरण प्रॉम्प्ट की जाँच करें।';

  @override
  String get nightModeScheduled => 'शेड्यूल का उपयोग करें';

  @override
  String get nightModeTitle => 'रात्रि मोड';

  @override
  String get nightModeScope =>
      'अन्य ऐप्स को मंद करने के लिए ओवरले अनुमति की आवश्यकता है। इसके बिना, डिमिंग CuteLauncher के अंदर काम करता है। TCL फ़िल्टर को किसी ओवरले अनुमति की आवश्यकता नहीं है। 80% से ऊपर अपारदर्शिता Android अन्य ऐप्स में टच इनपुट को ब्लॉक कर सकती है; डिवाइस रिमोट की चाबियाँ अभी भी काम करती हैं।';

  @override
  String get nightModeEnd => 'ख़त्म';

  @override
  String get nightModeStart => 'प्रारंभ करें';

  @override
  String get nightModeDim => 'मंद करना';

  @override
  String get nightModeWarmth => 'गर्म फिल्टर';

  @override
  String get nightModeScheduleHint =>
      'स्थानीय डिवाइस समय का उपयोग करता है. रात्रिकालीन अवधि समर्थित हैं. समान प्रारंभ और समाप्ति समय निर्धारित फ़िल्टर को अक्षम कर देते हैं।';

  @override
  String get nightModeEnabled => 'रात्रि मोड सक्षम करें';

  @override
  String get nightModePermission => 'अन्य ऐप्स पर प्रदर्शन की अनुमति दें';

  @override
  String get nightModePermissionGranted => 'अन्य ऐप्स पर प्रदर्शन की अनुमति है';

  @override
  String get backupDownloadsFailed => 'बैकअप को डाउनलोड में सहेजा नहीं जा सका.';

  @override
  String get backupSaveDownloads => 'डाउनलोड में बैकअप सहेजें';

  @override
  String get adbRestoreAccessibility => 'सुगम्यता पहुंच बहाल करें';

  @override
  String get nightModeAdbConfirm =>
      'स्थानीय ADB का उपयोग करके CuteLauncher को अन्य ऐप्स पर प्रदर्शित करने की अनुमति दें? पहले टीसीपी डिबगिंग सक्षम करें और कनेक्शन अधिकृत करें। ADB विज़ार्ड या 5555 में सहेजे गए पोर्ट का उपयोग करता है।';

  @override
  String get nightModeAdbPermission => 'ADB के माध्यम से अनुमति प्रदान करें';

  @override
  String get nightModeNotificationsHint =>
      'अधिसूचना आपको CuteLauncher के बाहर फ़िल्टर बंद करने देती है। इसके बिना, इस मेनू का उपयोग करें.';

  @override
  String get nightModeNotificationsAllowed =>
      'रात्रि मोड अधिसूचना की अनुमति है';

  @override
  String get nightModeNotifications => 'रात्रि मोड अधिसूचना की अनुमति दें';

  @override
  String get categoryLastVisibleHint =>
      'कम से कम एक श्रेणी दृश्यमान रहनी चाहिए.';

  @override
  String get diagnosticsClear => 'स्पष्ट सत्र निदान';

  @override
  String get diagnosticsReady => 'रिपोर्ट तैयार';

  @override
  String get diagnosticsCreate => 'रिपोर्ट बनाएं';

  @override
  String get diagnosticsOperations => 'रिकॉर्ड किए गए ऑपरेशन';

  @override
  String get diagnosticsCopied => 'रिपोर्ट कॉपी की गई';

  @override
  String get diagnosticsSharingNotice =>
      'निदान फ़ाइल केवल CuteLauncher के लेखक को निजी संदेश में भेजें। फ़ाइल में डिवाइस, सिस्टम और CuteLauncher के संचालन की जानकारी होती है।\n\nविस्तृत रिपोर्ट में इंस्टॉल किए गए ऐप्लिकेशन की सूची, उनके वर्शन और स्थिति, साथ ही अनुभागों के नाम, सामग्री और क्रम भी शामिल होते हैं।';

  @override
  String get diagnosticsStartRecording => 'विस्तृत निदान शुरू करें';

  @override
  String get diagnosticsFinishRecording => 'रिकॉर्डिंग समाप्त कर रिपोर्ट बनाएँ';

  @override
  String get diagnosticsStopRecording => 'रिकॉर्डिंग रोकें';

  @override
  String get diagnosticsCreateExtended => 'विस्तृत रिपोर्ट बनाएँ';

  @override
  String get diagnosticsRecordingActive => 'विस्तृत रिकॉर्डिंग चल रही है';

  @override
  String get diagnosticsRecordingStopped => 'रिकॉर्डिंग समाप्त';

  @override
  String get diagnosticsExtendedReady => 'विस्तृत रिपोर्ट तैयार है';

  @override
  String get diagnosticsRecordingFailed =>
      'विस्तृत रिकॉर्डिंग शुरू नहीं हो सकी।';

  @override
  String get diagnosticsHint =>
      'सामान्य रिपोर्ट में डिवाइस की जानकारी, अनुमतियाँ, सेटिंग और पिछली 20 तक कार्रवाइयाँ होती हैं। विस्तृत रिपोर्ट के लिए विस्तृत निदान शुरू करें, समस्या दोहराएँ और यहाँ लौटें। रिकॉर्डिंग अधिकतम 10 मिनट चलती है। विस्तृत रिपोर्ट में विस्तृत लॉग, संगतता परिणाम, ऐप और अनुभाग होते हैं। कुछ भी अपने आप नहीं भेजा जाता।';

  @override
  String get diagnosticsTitle => 'त्रुटि निदान';

  @override
  String get diagnosticsCopyFailed => 'रिपोर्ट की प्रतिलिपि नहीं बनाई जा सकी.';

  @override
  String get diagnosticsCopy => 'रिपोर्ट कॉपी करें';

  @override
  String get diagnosticsCreating => 'रिपोर्ट बनाई जा रही है...';

  @override
  String get tclBlueLightTitle => 'TCL नीला प्रकाश फ़िल्टर';

  @override
  String get tclBlueLightError =>
      'TCL फ़िल्टर सेटिंग को पढ़ या सत्यापित नहीं कर सका। इसकी स्थिति ताज़ा करें और पुनः प्रयास करें।';

  @override
  String get tclBlueLightUnsupported =>
      'इस डिवाइस पर TCL फ़िल्टर इंटरफ़ेस उपलब्ध नहीं है।';

  @override
  String get tclBlueLightRefresh => 'TCL फ़िल्टर स्थिति ताज़ा करें';

  @override
  String get tclBlueLightHint =>
      'टीवी के अंतर्निर्मित नेत्र स्वास्थ्य सुरक्षा फ़िल्टर को नियंत्रित करता है। यह नाइट मोड शेड्यूल को भी फॉलो कर सकता है।';

  @override
  String get nightSolarSchedule => 'सूर्यास्त और सूर्योदय';

  @override
  String get nightNextStart => 'अगली शुरुआत';

  @override
  String get nightScheduleTimeHint =>
      'टाइम्स डिवाइस समय क्षेत्र का उपयोग करते हैं। नकारात्मक ऑफसेट पहले हैं; सकारात्मक ऑफसेट बाद में हैं।';

  @override
  String get nightTemperature => 'रंग तापमान फ़िल्टर करें';

  @override
  String get nightScheduleSettings => 'शेड्यूल सेटिंग';

  @override
  String get nightCityName => 'शहर का नाम';

  @override
  String get nightSkipUntilNext => 'अगले सूर्यास्त तक रात्रि मोड अक्षम करें';

  @override
  String get nightSunriseOffset => 'सूर्योदय के सापेक्ष समाप्त';

  @override
  String get nightEnableUntilMorning =>
      'अगले सूर्योदय तक रात्रि मोड सक्षम करें';

  @override
  String get nightPermissions => 'अनुमतियाँ';

  @override
  String get nightTclSchedule => 'शेड्यूल में TCL फ़िल्टर शामिल करें';

  @override
  String get nightSearchCity => 'खोजें';

  @override
  String get nightRefreshSun => 'सूर्योदय और सूर्यास्त को ताज़ा करें';

  @override
  String get nightSolarUnavailable =>
      'एक शहर चुनें और धूप के समय को ताज़ा करें। यदि सूर्योदय या सूर्यास्त अनुपलब्ध है, तो सौर कार्यक्रम रुक जाता है।';

  @override
  String get nightSunsetOffset => 'सूर्यास्त के सापेक्ष प्रारंभ करें';

  @override
  String get nightCityHint =>
      'स्थान पहुंच प्रदान करने के बजाय अपना शहर चुनें। सूर्य के समय को पुनः प्राप्त करने के लिए चयनित निर्देशांक को फ़ॉलबैक के रूप में Sunrise-Sunset.org, या GeoNames पर भेजा जाता है।';

  @override
  String get nightResumeSchedule => 'शेड्यूल पर लौटें';

  @override
  String get nightScheduleSource => 'अनुसूची प्रकार';

  @override
  String get nightSolarCached =>
      'कैश्ड सन टाइम का उपयोग करना; इंटरनेट रिफ्रेश स्वचालित रूप से पुनः प्रयास करेगा।';

  @override
  String get nightTclScheduleHint =>
      'रात्रि मोड सक्षम होने पर समान शेड्यूल का उपयोग करता है। TCL फ़िल्टर में मैन्युअल परिवर्तन अगले निर्धारित संक्रमण तक चलते हैं। किसी ओवरले अनुमति की आवश्यकता नहीं है.';

  @override
  String get nightRefreshPermission => 'ताज़ा अनुमति स्थिति';

  @override
  String get nightCityNotFound => 'कोई शहर नहीं मिला. कोई दूसरा नाम आज़माएं.';

  @override
  String get nightNoOffset => 'कोई ऑफसेट नहीं';

  @override
  String get nightManualSchedule => 'कस्टम शेड्यूल';

  @override
  String get nightChooseCity => 'शहर चुनें';

  @override
  String get nightPermissionUnknown => 'ओवरले अनुमति स्थिति अज्ञात है';

  @override
  String get nightNextEnd => 'अगला अंत';

  @override
  String get nightTemporaryOff =>
      'जब तक डिमिंग अस्थायी रूप से बंद नहीं हो जाती';

  @override
  String get nightCitySearchFailed =>
      'शहरों की खोज नहीं की जा सकी. अपना इंटरनेट कनेक्शन जांचें.';

  @override
  String get nightSolarAttribution =>
      'सूर्योदय और सूर्यास्त के समय Sunrise-Sunset.org से मिलते हैं। उसके उपलब्ध न होने पर GeoNames का उपयोग होता है। इंटरनेट न होने पर डिवाइस बाकी समय की गणना करता है।';

  @override
  String get nightTemporaryOn => 'जब तक अस्थायी रूप से मंदता जारी रहेगी';

  @override
  String get homeScreen => 'होम स्क्रीन';

  @override
  String get appearanceSettings => 'दिखावट';

  @override
  String get generalSettings => 'उन्नत';

  @override
  String get advancedSettings => 'उन्नत';

  @override
  String get controlAndStartup => 'लॉन्चर और डिवाइस नियंत्रण';

  @override
  String get sectionsAndOrder => 'अनुभाग और आदेश';

  @override
  String get topPanel => 'शीर्ष पैनल';

  @override
  String get tileStyle => 'टाइल शैली';

  @override
  String get tilesAndLabels => 'टाइल्स और लेबल';

  @override
  String get highlightAndAnimation => 'हाइलाइट और एनिमेशन';

  @override
  String get androidTvSettings => 'Android TV सेटिंग्स';

  @override
  String get weatherSettings => 'मौसम सेटिंग';

  @override
  String get showHighlightOutline => 'हाइलाइट रूपरेखा दिखाएँ';

  @override
  String get resetTilesAndPanel => 'टाइल और पैनल सेटिंग्स रीसेट करें';

  @override
  String get resetTilesAndPanelHint =>
      'अतिरिक्त टाइल, लेबल, हाइलाइट और शीर्ष पैनल पैरामीटर रीसेट करें? वॉलपेपर, उच्चारण रंग, टाइल शैली और लेबल दृश्यता संरक्षित हैं।';

  @override
  String get panelAppearanceSettings => 'शीर्ष पैनल उपस्थिति';

  @override
  String get panelSharedHint => 'टाइल सेटिंग में स्वरूप बदलें.';

  @override
  String get effectsCompatibilityHint =>
      'अतिरिक्त उपस्थिति: रूपरेखा हमेशा दृश्यमान होती है और स्पंदित नहीं होती है। आयामी शैली की कोई विरासती रूपरेखा नहीं होती; क्लासिक स्पंदित नहीं होता. तीव्रता पैमाने और छाया को प्रभावित करती है; स्केलिंग स्थान-सीमित है।';

  @override
  String get sizeAndLayout => 'आकार और लेआउट';

  @override
  String get labelsGroup => 'लेबल';

  @override
  String get surfaceGroup => 'सतह';

  @override
  String get clockAndDateGroup => 'घड़ी और तारीख';

  @override
  String get networkAndTrafficGroup => 'नेटवर्क और यातायात';

  @override
  String get buttonsGroup => 'बटन';

  @override
  String get notificationAppsHint =>
      'वे ऐप चुनें जिनकी सूचनाएँ रोकनी हैं। चालू स्विच का मतलब है कि सूचनाएँ रोकी गई हैं। सूची वर्णानुक्रम में रहती है।';

  @override
  String get notificationPanelLink => 'शीर्ष पैनल उपस्थिति';

  @override
  String get overlayAccessAdb => 'अन्य ऐप्स पर प्रदर्शन (ADB)';

  @override
  String get tileStyleModern => 'आधुनिक';

  @override
  String get tileStyleVolume => 'आयामी';

  @override
  String get showTime => 'समय दिखाओ';

  @override
  String get showDate => 'दिनांक दिखाएँ';

  @override
  String get showWeather => 'मौसम दिखाओ';

  @override
  String get showNetwork => 'नेटवर्क स्थिति दिखाएँ';

  @override
  String get showTraffic => 'ट्रैफ़िक दिखाएँ';

  @override
  String get scheduledBrightness => 'अनुसूचित चमक';

  @override
  String get followTileStyle => 'शैली का पालन करें';

  @override
  String get androidTvSettingsHint => 'डिवाइस सिस्टम सेटिंग्स खोलें';

  @override
  String get autoHideTopPanel => 'पैनल को स्वचालित रूप से छुपाएं';

  @override
  String get showSectionTitles => 'अनुभाग शीर्षक दिखाएँ';

  @override
  String get usageDaily => 'दैनिक';

  @override
  String get usageWeekly => 'साप्ताहिक';

  @override
  String get usageMonthly => 'मासिक';

  @override
  String get onlineWallpaperAddress => 'छवि पता (HTTPS)';

  @override
  String get watchNextAppLimits => 'प्रति ऐप सीमाएँ';

  @override
  String get watchNextAppLimitsHint =>
      'स्रोत सीमाएँ समग्र सीमा से पहले लागू होती हैं। असीमित केवल समग्र सीमा रखता है; छिपी हुई सामग्री छिपी रहती है.';

  @override
  String get rememberCategoryFocus => 'अंतिम फोकस्ड कार्ड याद रखें';

  @override
  String get automaticBackups => 'सेटिंग का बैकअप और सिंक';

  @override
  String get automaticBackupsHint =>
      'लॉन्चर सक्रिय होने पर सेटिंग्स, वॉलपेपर और बैनर की दैनिक प्रतियां। एक छूटी हुई प्रति लॉन्चर पर लौटने के बाद चलती है। इस डिवाइस पर निजी तौर पर संग्रहीत, कुल 256 MiB तक; ऐप या उसके डेटा को हटाने से वे हट जाते हैं। एक बाहरी बैकअप भी रखें.';

  @override
  String get automaticBackupsEnabled => 'दैनिक स्वचालित बैकअप';

  @override
  String get automaticBackupsKeep => 'रखने के लिए प्रतिलिपियाँ';

  @override
  String get automaticBackupCreateNow => 'अभी एक पुनर्स्थापना बिंदु बनाएं';

  @override
  String get automaticBackupFailed =>
      'बैकअप कार्रवाई विफल रही. खाली स्थान की जाँच करें और पुनः प्रयास करें।';

  @override
  String get restorePoints => 'अंक पुनर्स्थापित करें';

  @override
  String get noRestorePoints => 'अभी तक कोई पुनर्स्थापना बिंदु नहीं';

  @override
  String get updatePrereleases => 'पूर्व-रिलीज़ संस्करणों में अपडेट करें';

  @override
  String get topPanelObjectsTitle => 'ऊपरी पैनल के आइटम';

  @override
  String get quickPanelObjectsTitle => 'त्वरित सेटिंग के आइटम';

  @override
  String get topPanelObjects => 'आइटम और क्रम';

  @override
  String get panelTextBackground => 'पाठ और बटन पृष्ठभूमि';

  @override
  String get panelTextBackgroundColor => 'पाठ और बटन पृष्ठभूमि रंग';

  @override
  String get panelTextColor => 'पाठ और बटन का रंग';

  @override
  String get panelTextSize => 'पाठ और बटन का आकार';

  @override
  String get panelHeight => 'पैनल की ऊँचाई';

  @override
  String get panelFont => 'पाठ फ़ॉन्ट';

  @override
  String get fontSans => 'संस सेरिफ़';

  @override
  String get fontSerif => 'सेरिफ़';

  @override
  String get fontMono => 'मोनोस्पेस';

  @override
  String get fontCondensed => 'संघनित';

  @override
  String get trafficPermissionGranted => 'यातायात सांख्यिकी पहुंच प्रदान की गई';

  @override
  String get background => 'पृष्ठभूमि';

  @override
  String get backgroundParameters => 'स्रोत सेटिंग';

  @override
  String get resetAppearanceHint =>
      'पृष्ठभूमि, उच्चारण, टाइल्स, लेबल, हाइलाइटिंग और एनीमेशन रीसेट करें?';

  @override
  String get wallpaperDimming => 'अँधेरा करने की तीव्रता';

  @override
  String get wallpaperPlacement => 'प्लेसमेंट';

  @override
  String get wallpaperVideoPlayer => 'वीडियो प्लेयर';

  @override
  String get wallpaperDisplay => 'वॉलपेपर प्रदर्शन';

  @override
  String get wallpaperContain => 'संपूर्ण छवि दिखाएँ';

  @override
  String get wallpaperBlurred => 'अधिक धुंधली प्रतिलिपि';

  @override
  String get wallpaperCover => 'स्क्रीन भरें';

  @override
  String get wallpaperBrightness => 'वॉलपेपर की चमक';

  @override
  String get wallpaperSaturation => 'संतृप्ति';

  @override
  String get categoryPadding => 'श्रेणी गद्दी';

  @override
  String get categoryLight => 'रोशनी';

  @override
  String get categoryBlue => 'नीला';

  @override
  String get categoryPurple => 'बैंगनी';

  @override
  String get categoryAllRows => 'सब';

  @override
  String get categoryTeal => 'चैती';

  @override
  String get categoryMaxRows => 'दृश्यमान ग्रिड पंक्तियाँ';

  @override
  String get categoryDark => 'अंधेरा';

  @override
  String get categoryAppearance => 'श्रेणी उपस्थिति';

  @override
  String get categoryBackground => 'श्रेणी पृष्ठभूमि';

  @override
  String get categoryTransparent => 'पारदर्शी';

  @override
  String get slideshowInterval => 'अंतराल बदलें';

  @override
  String get slideshowFolderSelected =>
      'इस डिवाइस पर फ़ोल्डर एक्सेस सहेजा गया।';

  @override
  String get slideshowRandom => 'यादृच्छिक क्रम';

  @override
  String get wallpaperSlideshow => 'फ़ोल्डर स्लाइड शो';

  @override
  String get slideshowNext => 'अगली छवि';

  @override
  String get slideshowFolderRequired =>
      'स्लाइड शो प्रारंभ करने के लिए एक फ़ोल्डर चुनें.';

  @override
  String get slideshowHint =>
      '1,000 छवियाँ और 4,000 फ़ोल्डर प्रविष्टियाँ तक; 8 MiB तक फ़ाइलें। दूषित फ़ाइलें छोड़ दी जाती हैं और अंतिम अच्छी छवि बरकरार रखी जाती है। परिवर्तन पृष्ठभूमि में रुक जाते हैं. किसी अन्य डिवाइस पर रीस्टोर करने के बाद फिर से फोल्डर चुनें।';

  @override
  String get slideshowSeconds => 'एस';

  @override
  String get slideshowError =>
      'छवियाँ पढ़ने में असमर्थ. वैध छवियों वाला एक सुलभ फ़ोल्डर चुनें।';

  @override
  String get slideshowFolder => 'फ़ोल्डर चुनें';

  @override
  String get slideshowRecursive => 'सबफ़ोल्डर शामिल करें';

  @override
  String get weatherSourceKeyRequired =>
      'इस मौसम स्रोत के लिए एक API कुंजी जोड़ें।';

  @override
  String get weatherOpenWeatherCredit =>
      'मौसम: OpenWeather (openweathermap.org)। दैनिक मान उपलब्ध तीन घंटे की पूर्वानुमान अवधि का सारांश प्रस्तुत करते हैं।';

  @override
  String get weatherOpenWeatherHint =>
      'वर्तमान मौसम और 5 दिन/3 घंटे के पूर्वानुमान के लिए अपनी कुंजी का उपयोग करें। प्रत्येक अद्यतन दो अनुरोध करता है; पहुंच और सीमाएं आपकी योजना पर निर्भर करती हैं।';

  @override
  String get weatherOpenWeatherKey => 'OpenWeather API कुंजी';

  @override
  String get mediaPause => 'विराम';

  @override
  String get showNowPlaying => 'शो नाउ होम पर चल रहा है';

  @override
  String get nowPlayingAccessHint =>
      'मीडिया नियंत्रणों को CuteLauncher के लिए अधिसूचना पहुंच की आवश्यकता होती है। केवल खिलाड़ी द्वारा प्रदान की गई गतिविधियाँ दिखाई जाती हैं।';

  @override
  String get nowPlaying => 'अभी खेल रहे हैं';

  @override
  String get mediaNext => 'अगला ट्रैक';

  @override
  String get mediaPlay => 'बायोडाटा';

  @override
  String get mediaControlError =>
      'खिलाड़ी अनुपलब्ध है या उसने इस कार्रवाई को स्वीकार नहीं किया है.';

  @override
  String get nightUsageAccess => 'उपयोग की अनुमति दें';

  @override
  String get nightExcludedAppsHint =>
      'चयनित ऐप्स में ओवरले और शेड्यूल किया गया TCL फ़िल्टर रुका हुआ है। उपयोग पहुंच आवश्यक है; इसके बिना, बहिष्करण लागू नहीं किया जा सकता.';

  @override
  String get nightExcludedApps => 'बहिष्कृत ऐप्स';

  @override
  String get adbPairPort => 'युग्मन पोर्ट';

  @override
  String get adbPairOverlayHint =>
      'वायरलेस डिबगिंग खोलें और पेयरिंग कोड के साथ पेयर करें। सिस्टम कोड संवाद खुला रखें. यह फॉर्म 30 सेकंड के बाद सक्रिय हो जाता है। दोनों पोर्ट और Android द्वारा दिखाया गया कोड दर्ज करें।';

  @override
  String get adbOverlaySettings =>
      '30 सेकंड के लिए सेटिंग्स पर नियंत्रण लौटाएँ';

  @override
  String get adbTlsHint =>
      'डेवलपर विकल्पों में वायरलेस डिबगिंग का उपयोग करें। पेयरिंग और कनेक्शन के अलग-अलग पोर्ट होते हैं। यदि आपके फर्मवेयर में कोई पेयरिंग-कोड स्क्रीन नहीं है या ओवरले विंडो को ब्लॉक करता है, तो इसके बजाय टीसीपी/आरएसए का उपयोग करें। इस डिवाइस के सभी कनेक्शन स्थानीय रहेंगे।';

  @override
  String get adbPaired =>
      'युग्मित। वायरलेस डिबगिंग कनेक्शन पोर्ट का उपयोग करके कनेक्शन की जाँच करें।';

  @override
  String get adbTransport => 'कनेक्शन विधि';

  @override
  String get adbPairCode => 'छह अंकों का कोड';

  @override
  String get adbOverlayRequired =>
      'सेटिंग्स पर कोड प्रविष्टि को अन्य ऐप्स पर प्रदर्शित करने के लिए अनुमति की आवश्यकता होती है।';

  @override
  String get adbOverlayPermission => 'अन्य ऐप्स पर प्रदर्शन की अनुमति दें';

  @override
  String get adbTlsUnsupported =>
      'यह फर्मवेयर आवश्यक सेटिंग्स स्क्रीन या पेयरिंग ओवरले को नहीं खोल सकता है। टीसीपी/आरएसए का प्रयोग करें.';

  @override
  String get adbConnectPort => 'कनेक्शन पोर्ट';

  @override
  String get adbTls => 'टीएलएस / पेयरिंग कोड';

  @override
  String get adbTcp => 'टीसीपी/आरएसए';

  @override
  String get adbPairingFailed =>
      'युग्मन विफल. कोड और पेयरिंग पोर्ट की जाँच करें, Android कोड डायलॉग खुला रखें और पुनः प्रयास करें।';

  @override
  String get adbTlsDisabled =>
      'वायरलेस डिबगिंग अक्षम है या इसकी स्थिति अनुपलब्ध है। इसे डेवलपर विकल्पों में सक्षम करें।';

  @override
  String get adbPairOverlay => 'सेटिंग्स पर पेयरिंग कोड दर्ज करें';

  @override
  String get adbPair => 'जोड़ी';

  @override
  String get adbDeveloperSettings => 'डेवलपर विकल्प खोलें';

  @override
  String get adbTwoWindowsHint =>
      'यदि यह फर्मवेयर दो विंडो को सपोर्ट करता है, तो सिस्टम पेयरिंग डायलॉग को CuteLauncher के बगल में खुला रखें और इसका कोड यहां दर्ज करें। डायरेक्ट पेयरिंग केवल तभी उपलब्ध है जब दोनों विंडो खुली हों।';

  @override
  String get adbTwoWindows => 'दूसरी विंडो में सेटिंग्स खोलें';

  @override
  String get autoLaunchBoot => 'डिवाइस बूट के बाद';

  @override
  String get autoLaunchOff => 'विकलांग';

  @override
  String get autoLaunchTitle => 'स्वतः प्रारंभ';

  @override
  String get autoLaunchDelay => 'लॉन्च में देरी';

  @override
  String get autoLaunchHdmi => 'चयनित HDMI इनपुट पर स्विच करें';

  @override
  String get autoLaunchWake => 'जागने के बाद';

  @override
  String get autoLaunchHint =>
      'डिवाइस स्टार्टअप या वेक के बाद खोलने के लिए कोई ऐप या HDMI इनपुट चुनें। नीचे इवेंट और विलंब सेट करें. जब Android CuteLauncher दिखाता है तो कार्रवाई एक बार चलती है। कोई भी दूरस्थ इनपुट या होम स्क्रीन छोड़ने से प्रतीक्षा रद्द हो जाती है। आप बाद में HDMI इनपुट को स्वतंत्र रूप से बदल सकते हैं। CuteLauncher को डिफ़ॉल्ट लॉन्चर के रूप में सेट करें या यदि आवश्यक हो तो बूट पर स्टार्ट सक्षम करें। वेक डिटेक्शन को चालू रहने के लिए CuteLauncher की आवश्यकता होती है।';

  @override
  String autoLaunchSeconds(int seconds) {
    return '$seconds सेकंड';
  }

  @override
  String get autoLaunchApp => 'एक चयनित ऐप खोलें';

  @override
  String get autoLaunchTarget => 'लक्ष्य लॉन्च करें';

  @override
  String get autoLaunchUnavailable =>
      'लक्ष्य अनुपलब्ध है या फ़र्मवेयर इस क्रिया की अनुमति नहीं देता है.';

  @override
  String get autoLaunchCancelled => 'विलंबित लॉन्च रद्द कर दिया गया.';

  @override
  String get syncTitle => 'विनिमय सेटिंग्स';

  @override
  String get syncHint =>
      'एक सेटिंग फ़ाइल सहेजें, इसे किसी अन्य डिवाइस पर स्थानांतरित करें और वहां खोलें। दोनों डिवाइसों को अद्यतित करने के लिए फ़ाइल को वापस एक्सचेंज करें। इंटरफ़ेस, टाइल शैली और प्रदर्शन प्राथमिकताएँ साझा की जाती हैं। ऐप्स, अनुभाग, वॉलपेपर फ़ाइलें, अनुमतियां, HOME, लॉन्च नियम और रहस्य इस डिवाइस पर रहते हैं। यह मैन्युअल विनिमय है; किसी खाते या पृष्ठभूमि नेटवर्क कनेक्शन का उपयोग नहीं किया जाता है.';

  @override
  String get syncExport => 'किसी फ़ाइल में परिवर्तन सहेजें';

  @override
  String get syncImport => 'किसी अन्य डिवाइस से परिवर्तन खोलें';

  @override
  String get syncSaved => 'सेटिंग्स एक्सचेंज फ़ाइल सहेजी गई।';

  @override
  String get syncFailed =>
      'सेटिंग्स का आदान-प्रदान करने में असमर्थ. कोई आंशिक आयात नहीं रखा गया है. यदि समीक्षा के दौरान सेटिंग्स बदल गई हैं तो फ़ाइल की जाँच करें या इसे दोबारा खोलें।';

  @override
  String get syncPreviewHint =>
      'आवेदन करने से पहले परिवर्तनों की समीक्षा करें. विरोधों के लिए, इस डिवाइस या फ़ाइल को चुनने के लिए प्रत्येक पंक्ति का चयन करें। इस डिवाइस को रखना प्रारंभ में चुना गया है। रद्द करें सेटिंग्स को अपरिवर्तित छोड़ देता है।';

  @override
  String get syncNoChanges =>
      'कोई नई सेटिंग नहीं. साझा इतिहास को स्वीकार करने के लिए आवेदन करें।';

  @override
  String syncLocalValue(String value) {
    return 'यह डिवाइस: $value';
  }

  @override
  String syncFileValue(String value) {
    return 'फ़ाइल से: $value';
  }

  @override
  String get syncKeepLocal => 'संघर्ष: इस उपकरण को रखें';

  @override
  String get syncUseFile => 'संघर्ष: फ़ाइल का उपयोग करें';

  @override
  String get syncApply => 'समीक्षा किए गए परिवर्तन लागू करें';

  @override
  String get syncApplied =>
      'सेटिंग्स का आदान-प्रदान हुआ। परिणाम वापस भेजने के लिए एक नई फ़ाइल सहेजें।';

  @override
  String syncStyleParameters(int count) {
    return 'कस्टम शैली: $count सेटिंग (अंतर नीचे दिए गए हैं)';
  }

  @override
  String get cloudBackups => 'क्लाउड बैकअप';

  @override
  String get cloudHelp =>
      'WebDAV / Nextcloud। किसी मौजूदा फ़ोल्डर का HTTPS पता और एक ऐप पासवर्ड दर्ज करें। स्थानान्तरण मैनुअल हैं; यह फ़ोल्डर नवीनतम प्रति संग्रहीत करता है.';

  @override
  String get cloudUrl => 'फ़ोल्डर HTTPS पता';

  @override
  String get cloudUser => 'उपयोगकर्ता नाम';

  @override
  String get cloudPassword => 'ऐप पासवर्ड';

  @override
  String get cloudConnect => 'खाता जांचें और सहेजें';

  @override
  String get cloudCheck => 'कनेक्शन की जाँच करें';

  @override
  String get cloudDisconnect => 'खाता डिस्कनेक्ट करें';

  @override
  String get cloudDisconnectConfirm =>
      'इस खाते को डिवाइस से हटाएं? क्लाउड में प्रतियां बनी रहेंगी.';

  @override
  String get cloudUpload => 'एक प्रति क्लाउड पर सहेजें';

  @override
  String get cloudDownload => 'बादल से पुनर्स्थापित करें';

  @override
  String get cloudUploadConfirm =>
      'इस फ़ोल्डर में Cutelauncher_backup.json को वर्तमान सेटिंग्स और डेटा से बदलें?';

  @override
  String get cloudSuccess => 'हो गया';

  @override
  String get cloudConfigurationError =>
      'HTTPS फ़ोल्डर पता, उपयोगकर्ता नाम और ऐप पासवर्ड जांचें।';

  @override
  String get cloudAuthorizationError =>
      'प्रवेश निषेध. अपने खाते और फ़ोल्डर अनुमतियों की जाँच करें.';

  @override
  String get cloudMissingError => 'फ़ोल्डर या बैकअप नहीं मिला.';

  @override
  String get cloudUnsupportedError =>
      'यह पता आवश्यक WebDAV संचालन का समर्थन नहीं करता है। रीडायरेक्ट का पालन नहीं किया जाता; अंतिम फ़ोल्डर पता दर्ज करें.';

  @override
  String get cloudNetworkError =>
      'कनेक्शन विफल या समयबाह्य. नेटवर्क उपलब्ध होने पर पुनः प्रयास करें.';

  @override
  String get cloudFailed =>
      'बैकअप क्रिया पूर्ण नहीं हो सकी. भंडारण पहुंच की जाँच करें और पुनः प्रयास करें।';

  @override
  String get cloudStorageError =>
      'खाता संग्रहण अनुपलब्ध है. खाते को फिर से डिस्कनेक्ट और कॉन्फ़िगर करें।';

  @override
  String get adbPermissionChecking => 'पहुंच की जाँच की जा रही है...';

  @override
  String get adbPermissionConnected => 'ADB कनेक्ट · अनुमति प्रदान करें';

  @override
  String get adbPermissionDisconnected =>
      'ADB डिस्कनेक्ट हो गया · कनेक्शन सेट करें';

  @override
  String get adbSetupIntro =>
      'डिवाइस डेवलपर सेटिंग्स में डिबगिंग और नेटवर्क ADB सक्षम करें, फिर CuteLauncher पर भरोसा करें। सभी ADB कार्रवाइयां आपके अपने जोखिम पर हैं।';

  @override
  String get adbOpenConnectionSettings => 'ADB कनेक्शन सेटिंग खोलें';

  @override
  String get adbConnectionBlock => 'ADB कनेक्शन';

  @override
  String get adbNotChecked => 'कनेक्शन की जाँच नहीं की गई';

  @override
  String get adbApplied => 'पहले ही आवेदन कर दिया गया है';

  @override
  String get adbNotApplied => 'अभी तक आवेदन नहीं किया गया है';

  @override
  String get adbDefaultBlock => 'डिफ़ॉल्ट लॉन्चर';

  @override
  String get adbSystemDefault => 'सिस्टम डिफॉल्ट लॉन्चर सेटिंग खोलें';

  @override
  String get adbAssignDefault =>
      'ADB के माध्यम से CuteLauncher को डिफ़ॉल्ट लॉन्चर के रूप में सेट करें';

  @override
  String get adbRestoreDefault =>
      'ADB के माध्यम से पिछले डिफ़ॉल्ट लॉन्चर को पुनर्स्थापित करें';

  @override
  String get adbDefaultHint =>
      'यदि सिस्टम मेनू डिफ़ॉल्ट लॉन्चर सेट नहीं कर सकता है तो ADB का उपयोग करें।';

  @override
  String get adbBuiltinHint =>
      'बिल्ट-इन लॉन्चर बंद करने पर रिमोट के कुछ बटन और निर्माता के डिवाइस मेनू काम करना बंद कर सकते हैं। इस बदलाव को वापस लेने के लिए बिल्ट-इन लॉन्चर फिर से चालू करें।';

  @override
  String get adbHomeBlock => 'होम बटन और स्टार्टअप';

  @override
  String get adbEnableService =>
      'ADB के माध्यम से CuteLauncher पहुंच सेवा सक्षम करें';

  @override
  String get adbHomeOverride => 'होम बटन को ओवरराइड करें';

  @override
  String get adbHomeOptional =>
      'यदि अंतर्निहित लॉन्चर अक्षम है, तो होम को ओवरराइड करना और डिवाइस स्टार्टअप पर लॉन्च करना वैकल्पिक है।';

  @override
  String get adbEnableBuiltin =>
      'ADB के माध्यम से अंतर्निहित लॉन्चर सक्षम करें';

  @override
  String get adbDisableBuiltin =>
      'ADB के माध्यम से अंतर्निहित लॉन्चर को अक्षम करें';

  @override
  String get adbNoBuiltin =>
      'कोई अंतर्निहित Google TV / Android TV लॉन्चर नहीं मिला।';

  @override
  String get adbChanged =>
      'राज्य बदल गया. कनेक्शन की जाँच करें और कार्रवाई की दोबारा पुष्टि करें।';

  @override
  String get adbEffectHome =>
      'CuteLauncher, Android से उसे डिफ़ॉल्ट लॉन्चर बनाने के लिए कहेगा और फिर नतीजे की जाँच करेगा। मौजूदा लॉन्चर को वापस लाने के लिए सहेजा जाएगा।';

  @override
  String get adbEffectRestore =>
      'पिछला लॉन्चर सक्षम किया जाएगा और डिफ़ॉल्ट बना दिया जाएगा. यदि अनुपलब्ध है या सहेजा नहीं गया है, तो पहले उपलब्ध अन्य लॉन्चर का चयन किया जाता है। यह होम बटन फिक्स को अक्षम नहीं करता है।';

  @override
  String get adbEffectDisable =>
      'डिवाइस उपयोगकर्ता के लिए अंतर्निहित लॉन्चर ऐप अक्षम कर दिया जाएगा। डिवाइस मेनू और बटन काम करना बंद कर सकते हैं। ऐप अनइंस्टॉल नहीं हुआ है.';

  @override
  String get adbRecoveryHomeDisable =>
      'इसकी पुनर्प्राप्ति होम स्क्रीन सहित संपूर्ण Google TV सेटअप विज़ार्ड भी अक्षम कर दिया जाएगा ताकि CuteLauncher डिफ़ॉल्ट लॉन्चर बन सके। पुनर्स्थापना तक सेटअप विज़ार्ड सुविधाएँ अनुपलब्ध रहेंगी। दोनों पैकेजों की मूल स्थिति पुनर्स्थापना के लिए सहेजी जाएगी।';

  @override
  String get adbRecoveryHomeRestore =>
      'Google TV सेटअप विज़ार्ड भी अपनी सहेजी गई स्थिति में वापस आ जाएगा।';

  @override
  String get adbDisableHomeUnavailable =>
      'अन्य होम स्क्रीन की प्राथमिकता अधिक है। इसे इस लॉन्चर द्वारा सुरक्षित रूप से अक्षम नहीं किया जा सकता है.';

  @override
  String get adbEffectEnable =>
      'अंतर्निहित लॉन्चर को उसकी सहेजी गई स्थिति में पुनर्स्थापित किया जाएगा, या यदि कोई स्थिति सहेजी नहीं गई थी तो सक्षम किया जाएगा। सिस्टम इसे फिर से डिफ़ॉल्ट लॉन्चर के रूप में चुन सकता है।';

  @override
  String get adbEffectAccessibility =>
      'CuteLauncher एक्सेसिबिलिटी सेवा सक्षम की जाएगी। यह होम इवेंट प्राप्त कर सकता है; अवरोधन को एक अलग स्विच द्वारा नियंत्रित किया जाता है। अन्य सेवाएँ संरक्षित हैं.';

  @override
  String get adbEffectAccessibilityRestore =>
      'ADB पहुंच प्रदान किए जाने से पहले CuteLauncher सेवा अपनी स्थिति में वापस आ जाएगी। अन्य पहुंच-योग्यता सेवाएँ संरक्षित हैं।';

  @override
  String get adbEffectOverlay =>
      'CuteLauncher को रात्रि फ़िल्टर सहित अन्य ऐप्स पर विंडो प्रदर्शित करने की अनुमति दी जाएगी।';

  @override
  String get adbEffectNotifications =>
      'CuteLauncher को अपनी श्रोता सेवा के माध्यम से अधिसूचना पहुंच प्राप्त होगी।';

  @override
  String get adbEffectWatchNext =>
      'CuteLauncher को डेटा देखना जारी रखने तक पहुंच प्राप्त होगी।';

  @override
  String get adbEffectUsage =>
      'CuteLauncher को ट्रैफ़िक और फ़ोरग्राउंड ऐप डिटेक्शन के लिए उपयोग सांख्यिकी एक्सेस प्राप्त होगा।';

  @override
  String get adbEffectWriteSettings =>
      'CuteLauncher को सिस्टम ब्राइटनेस सेटिंग्स बदलने की अनुमति दी जाएगी।';

  @override
  String get adbNoAvailableLauncher =>
      'कोई अन्य स्थापित लॉन्चर नहीं मिला. पुनर्स्थापना अनुपलब्ध है.';

  @override
  String get adbUnsupported =>
      'इस डिवाइस पर अनुपलब्ध: कोई समर्थित ADB कमांड नहीं।';

  @override
  String get adbHomeUnchanged =>
      'Android ने मौजूदा लॉन्चर को बनाए रखा। होम बटन से CuteLauncher खोलने के लिए Home Button Fix सेट करें।';

  @override
  String get nightBatteryExempt => 'CuteLauncher अनुकूलन से मुक्त है';

  @override
  String get nightBatteryHint =>
      'शेड्यूल को पृष्ठभूमि में चलाने में सहायता मिल सकती है. यह गारंटी नहीं देता कि प्रक्रिया स्टैंडबाय बनी रहेगी।';

  @override
  String get nightBatteryOptimized => 'CuteLauncher अनुकूलन के अधीन है';

  @override
  String get nightBatteryTitle => 'बैटरी अनुकूलन';

  @override
  String get nightBatteryUnavailable =>
      'इस फ़र्मवेयर पर सिस्टम सेटिंग्स अनुपलब्ध हैं या एक्सेस अस्वीकृत कर दिया गया है।';

  @override
  String get nightBatteryUnknown => 'छूट की स्थिति अज्ञात';

  @override
  String get nightBatteryOpenApps => 'ऐप्स सेटिंग खोलें';

  @override
  String get nightBatteryGuide =>
      '1. ऐप्स सेटिंग में, स्पेशल ऐप एक्सेस खोलें।\n2. बैटरी अनुकूलन (कभी-कभी ऊर्जा बचतकर्ता) का चयन करें।\n3. CuteLauncher खोजें; यदि आवश्यक हो तो सभी ऐप्स का चयन करें।\n4. अनुकूलन अक्षम करें या अप्रतिबंधित का चयन करें।\nमेनू के नाम और उपलब्धता डिवाइस फ़र्मवेयर पर निर्भर करते हैं।';

  @override
  String get updateNotifications => 'अद्यतन सूचनाएं दिखाएँ';

  @override
  String get diagnosticsSave => 'फ़ाइल में रिपोर्ट सहेजें';

  @override
  String get diagnosticsSaved => 'रिपोर्ट सहेजी गई';

  @override
  String get diagnosticsSaveFailed =>
      'रिपोर्ट सहेजी नहीं जा सकी. फ़ाइल प्रबंधक और गंतव्य फ़ोल्डर की जाँच करें.';

  @override
  String get memoryCacheSize => 'छवि कैश आकार';

  @override
  String get memoryProcess => 'ऐप मेमोरी';

  @override
  String get memoryImages => 'छवि कैश';

  @override
  String get diagnosticsExportOpened =>
      'फ़ाइल प्रबंधक में एक फ़ोल्डर चुनें और रिपोर्ट सहेजें।';

  @override
  String get adbDisableService =>
      'ADB के माध्यम से CuteLauncher पहुंच सेवा को अक्षम करें';

  @override
  String get adbDefaultSettings => 'डिफ़ॉल्ट लॉन्चर सेटिंग्स';

  @override
  String get adbHomeSettings => 'होम बटन सेटिंग्स';

  @override
  String get adbAccessibilitySettings => 'अभिगम्यता सेटिंग खोलें';

  @override
  String get adbAccessibilityGuide =>
      'Android की सेटिंग में CuteLauncher सेवा चालू करें, फिर लॉन्चर पर लौटें।';

  @override
  String get adbEffectAccessibilityDisable =>
      'CuteLauncher सेवा अक्षम कर दी जाएगी। घर में दखलअंदाज़ी बंद हो जाएगी. अन्य पहुंच-योग्यता सेवाएँ संरक्षित हैं।';

  @override
  String get backupAutoEnabled => 'स्वचालित बैकअप';

  @override
  String get backupClientId => 'ग्राहक आईडी';

  @override
  String get backupClientSecret => 'ग्राहक रहस्य';

  @override
  String get backupCloudImportConfirm =>
      'सभी स्थानीय सेटिंग्स, श्रेणियां और छवियां क्लाउड डेटा से बदल दी जाएंगी। जारी रखना?';

  @override
  String get backupConfigured => 'विन्यस्त';

  @override
  String get backupConfigureConnection => 'कनेक्शन सेट अप करें';

  @override
  String get backupCheckingConnection => 'कनेक्शन की जाँच हो रही है…';

  @override
  String get backupConnectionVerified => 'कनेक्शन की जाँच सफल रही';

  @override
  String get backupConnectionCheckFailed => 'कनेक्शन की जाँच नहीं हो सकी।';

  @override
  String get backupConnection => 'कनेक्शन सेटिंग्स';

  @override
  String get backupCreated => 'बनाया गया';

  @override
  String get backupDaily => 'दैनिक';

  @override
  String get backupDriveHelp =>
      'Google Drive कनेक्ट करें चुनें और अपने फ़ोन पर कोड की पुष्टि करें। बैकअप Google Drive में CuteLauncher फ़ोल्डर में दिखाई देते हैं, जहां आप उन्हें डाउनलोड या हटा सकते हैं। इन-ऐप पुनर्स्थापना के लिए फ़ाइल नाम अपरिवर्तित रखें। छिपे हुए बैकअप से अपग्रेड करने के बाद पुनः कनेक्ट करें; पुराने बैकअप स्वचालित रूप से माइग्रेट नहीं होते हैं.';

  @override
  String get backupFrequency => 'बैकअप आवृत्ति';

  @override
  String get backupHourly => 'प्रति घंटा';

  @override
  String get backupLocal => 'स्थानीय प्रतिलिपियाँ';

  @override
  String get backupMinutes => 'मि';

  @override
  String get backupMode => 'मोड';

  @override
  String get backupNever => 'अभी तक कोई बैकअप नहीं है';

  @override
  String get backupNotConfigured => 'कॉन्फ़िगर नहीं किया गया';

  @override
  String get backupOptions => 'बैकअप विकल्प';

  @override
  String get backupSaveMode => 'अपने आप बैकअप';

  @override
  String get backupScope => 'सभी डिवाइस पर बैकअप';

  @override
  String get backupSyncScope => 'सभी डिवाइस पर सिंक्रोनाइज़ेशन';

  @override
  String get backupSeparate => 'प्रत्येक डिवाइस के लिए अलग';

  @override
  String get backupShared => 'सभी डिवाइस के लिए समान सेटिंग्स';

  @override
  String get backupStorage => 'भंडारण';

  @override
  String get backupSyncHelp =>
      'डेटा डाउनलोड करें और परिवर्तन अपलोड करें. नवीनतम परिवर्तन से संघर्षों में जीत मिलती है। डिवाइस की घड़ियां सही होनी चाहिए. लॉन्चर खुला होने पर सिंक्रोनाइज़ेशन चलता है।';

  @override
  String get backupSyncLimit => 'से अधिक बार जाँच न करें';

  @override
  String get backupSyncMode => 'सेटिंग सिंक';

  @override
  String get backupSyncOptions => 'तुल्यकालन विकल्प';

  @override
  String get backupTime => 'बैकअप समय';

  @override
  String get backupWeekday => 'सप्ताह का दिन';

  @override
  String get backupWeekly => 'साप्ताहिक';

  @override
  String get backupGoogleDrive => 'Google Drive';

  @override
  String get backupLocalHelp =>
      'स्थानीय प्रतियां ऐप या उसके डेटा के साथ हटा दी जाती हैं। एक प्रति डिवाइस के बाहर भी रखें।';

  @override
  String get panelObjectOrder => 'वस्तु क्रम';

  @override
  String get panelInformationGroup => 'सूचना';

  @override
  String get panelOrderHint =>
      '◄ / ► से स्थान बदलना शुरू या समाप्त करें; ▲ / ▼ से क्रम बदलें और समूह की सीमा पर दूसरी ओर ले जाएँ; OK / Back से समाप्त करें।';

  @override
  String get panelTextBackgroundTransparency =>
      'पाठ और बटन पृष्ठभूमि पारदर्शिता';

  @override
  String get weatherCityHint =>
      'शहर का नाम अंग्रेजी में दर्ज करें, उदाहरण के लिए मॉस्को।';

  @override
  String get weatherCityNotFound =>
      'शहर की पहचान नहीं हो सकी। स्थान सेटिंग में शहर चुनें।';

  @override
  String get weatherLocationAutomatic => 'स्वचालित रूप से प्राप्त करें';

  @override
  String get weatherLocationAutomaticHint =>
      'डिवाइस निर्देशांक प्राप्त करें. स्थान की अनुमति आवश्यक है.';

  @override
  String get weatherLocationManual => 'मैन्युअल रूप से दर्ज करें';

  @override
  String get manualLocationInput => 'इनपुट का तरीका';

  @override
  String get manualLocationCity => 'शहर';

  @override
  String get manualLocationCoordinates => 'निर्देशांक';

  @override
  String get weatherLocationPermissionDenied =>
      'Android सेटिंग्स में स्थान पहुंच की अनुमति दें और पुनः प्रयास करें।';

  @override
  String get weatherLocationUnavailable =>
      'निर्देशांक प्राप्त नहीं हो सके. Android स्थान सेटिंग जांचें या मैन्युअल रूप से शहर दर्ज करें।';

  @override
  String get nightFilterSettings => 'फ़िल्टर सेटिंग्स';

  @override
  String get nightScheduleMenu => 'अनुसूची';

  @override
  String get nightScheduleInactive => 'शेड्यूल बंद है';

  @override
  String get nightLocation => 'स्थान';

  @override
  String get nightLocationAutomatic => 'स्वचालित रूप से प्राप्त करें';

  @override
  String get nightLocationManual => 'मैन्युअल रूप से दर्ज करें';

  @override
  String get nightLocationFailed =>
      'स्थान अनुपलब्ध. अनुमति और सिस्टम स्थान सेटिंग जांचें.';

  @override
  String get nightCitySearchHint =>
      'शहर का नाम डालें। अल्पविराम के बाद आप क्षेत्र या देश जोड़ सकते हैं।';

  @override
  String get nightOverlayBrief =>
      'फ़िल्टर को अन्य ऐप्स पर प्रदर्शित होने की अनुमति देता है।';

  @override
  String get weatherGetLocation => 'स्थान प्राप्त करें';

  @override
  String get backupLastCreated => 'अंतिम बैकअप बनाया गया था:';

  @override
  String get backupManagement => 'बैकअप प्रबंधित करें';

  @override
  String get backupCopyList => 'बैकअप सूची';

  @override
  String get backupRefreshCopyList => 'बैकअप सूची ताज़ा करें';

  @override
  String get backupCreateNow => 'अब एक नया बैकअप बनाएं';

  @override
  String get backupFolderPath => 'बैकअप फ़ोल्डर';

  @override
  String get backupPrivateFolder => 'निजी एप्लिकेशन फ़ोल्डर';

  @override
  String get backupRestoreCopy => 'इस बैकअप को पुनर्स्थापित करें';

  @override
  String get backupDeleteConfirm => 'चयनित बैकअप हटाएँ?';

  @override
  String get blockedAppsGroup => 'अवरुद्ध ऐप्स';

  @override
  String get notificationSettingsButton => 'अधिसूचना सेटिंग्स';

  @override
  String get hidePersistentNotificationsHint =>
      'सूची में और अन्य ऐप्स पर लगातार सूचनाएं छुपाएं।';

  @override
  String get nightTransitionTime => 'संक्रमण काल';

  @override
  String get brightnessSolar => 'रात्रि मोड शेड्यूल का उपयोग करें';

  @override
  String get brightnessAfterSunrise => 'सूर्योदय के बाद';

  @override
  String get brightnessAfterSunset => 'सूर्यास्त के बाद';

  @override
  String get brightnessTransitionTime => 'चमक संक्रमण का समय';

  @override
  String get brightnessSolarUnavailable =>
      'रात्रि मोड शेड्यूल अनुपलब्ध है. इसका समय और स्थान जांचें.';

  @override
  String get persistentNotificationCannotDelete =>
      'इस सतत अधिसूचना को हटाया नहीं जा सकता. आप इसे केवल ब्लॉक कर सकते हैं.';

  @override
  String get diagnosticsCreateFailed =>
      'डायग्नोस्टिक रिपोर्ट नहीं बनाई जा सकी. पुनः प्रयास करें।';

  @override
  String get backupListFailed =>
      'बैकअप सूची लोड नहीं हो सकी. चयनित भंडारण तक पहुंच की जाँच करें।';

  @override
  String get updateInstallerFailed =>
      'अद्यतन इंस्टॉलर नहीं खुल सका. पुनः प्रयास करें और जांचें कि Android इंस्टॉलर उपलब्ध है।';

  @override
  String get backupFolderFailed =>
      'बैकअप फ़ोल्डर का चयन या सहेजा नहीं जा सका. एक सुलभ फ़ोल्डर चुनें और पुनः प्रयास करें।';

  @override
  String get updateDownloadFailed =>
      'अपडेट डाउनलोड नहीं हो सका. अपने इंटरनेट कनेक्शन और उपलब्ध संग्रहण की जाँच करें।';

  @override
  String get backupDeleteFailed =>
      'बैकअप हटाया नहीं जा सका. हटाएँ अनुमतियाँ जाँचें और पुनः प्रयास करें।';

  @override
  String get updateCheckFailed =>
      'अद्यतनों की जाँच नहीं की जा सकी. अपना इंटरनेट कनेक्शन जांचें और पुनः प्रयास करें।';

  @override
  String get backupCreateFailed =>
      'बैकअप नहीं बनाया जा सका. भंडारण पहुंच और उपलब्ध स्थान की जाँच करें।';

  @override
  String get wallpaperChangeFailed =>
      'वॉलपेपर नहीं बदला जा सका. फ़ाइल पहुंच की जाँच करें और पुनः प्रयास करें।';

  @override
  String get backupDownloadsFolder => 'डाउनलोड / CuteLauncher';

  @override
  String get backupChooseFolder => 'फ़ाइल प्रबंधक में एक फ़ोल्डर चुनें';

  @override
  String get backupFolderPickerUnavailable =>
      'इस डिवाइस पर कोई फ़ोल्डर पिकर उपलब्ध नहीं है। डाउनलोड / CuteLauncher या आंतरिक ऐप फ़ोल्डर चुनें।';

  @override
  String get driveConfigurationError =>
      'Google Drive क्रेडेंशियल गुम या अमान्य हैं। अपने टीवी OAuth क्लाइंट की क्लाइंट आईडी और क्लाइंट सीक्रेट दर्ज करें।';

  @override
  String get driveCodeExpired =>
      'Google Drive साइन-इन का समय समाप्त हो गया। नया कोड प्राप्त करने के लिए खाता जांचें और सहेजें का चयन करें.';

  @override
  String get brightnessAfterNightStart => 'रात का समय';

  @override
  String get brightnessAfterNightEnd => 'दिन का समय';

  @override
  String get backupSyncSettings => 'सिंक्रनाइज़ करने के लिए सेटिंग्स';

  @override
  String get backupSyncHomeGroup => 'होम स्क्रीन, अनुभाग और ऐप्स';

  @override
  String get backupSyncAppearanceGroup => 'उपस्थिति, वॉलपेपर और बैनर';

  @override
  String get backupSyncDisplayGroup => 'रात्रि मोड, चमक और स्क्रीनसेवर';

  @override
  String get backupSyncControlsGroup => 'लॉन्चर और डिवाइस नियंत्रण';

  @override
  String get backupSyncGeneralGroup => 'भाषा, अपडेट और अन्य सेटिंग्स';

  @override
  String get backupSyncGroupsHelp =>
      'बंद किए गए भाग इस डिवाइस पर रहते हैं। हर डिवाइस पर सिंक के भाग अलग से चुनें।';

  @override
  String get backupSyncGroupsFailed =>
      'सिंक्रनाइज़ेशन के लिए सेटिंग चयन सहेजा नहीं जा सका. पुनः प्रयास करें।';

  @override
  String get tileLayoutMode => 'टाइल लेआउट';

  @override
  String get tileLayoutAuto => 'टाइल आकार के अनुसार स्वचालित';

  @override
  String get tileLayoutColumns => 'निश्चित स्तंभ गिनती';

  @override
  String get tileLayoutRows => 'निश्चित पंक्ति गिनती';

  @override
  String get tileRowCount => 'पंक्ति गिनती';

  @override
  String get useGlobalTileSettings => 'वैश्विक सेटिंग्स का प्रयोग करें';

  @override
  String get centerSelection => 'चयन स्थिति';

  @override
  String get selectionBottom => 'तल';

  @override
  String get selectionLower => 'निचला मध्य';

  @override
  String get selectionCenter => 'केंद्र';

  @override
  String get selectionUpper => 'ऊपरी मध्य';

  @override
  String get selectionTop => 'शीर्ष';

  @override
  String get settingsStyle => 'सेटिंग्स शैली';

  @override
  String get tileFocusEnlargement => 'फोकस इज़ाफ़ा';

  @override
  String get tileFocusShadowStrength => 'छाया शक्ति';

  @override
  String get tileFocusLift => 'लिफ्ट';

  @override
  String get tileFocusLiftHeight => 'ऊँचाई उठाएँ';

  @override
  String get tileFocusBorderColor => 'फोकस बॉर्डर रंग';

  @override
  String get tileFocusAccentColor => 'उच्चारण रंग';

  @override
  String get tileFocusDynamicColor => 'गतिशील रंग';

  @override
  String get tileSizeFromColumns =>
      'टाइल का आकार कॉलम संख्या और अनुभाग की चौड़ाई से निर्धारित होता है।';

  @override
  String get resetSectionToGlobal => 'साझा मूल्यों पर सेटिंग्स रीसेट करें';

  @override
  String get resetSectionToGlobalHint =>
      'साझा अनुभाग शीर्षक, आइकन और पृष्ठभूमि पुनर्स्थापित करें, और पैडिंग रीसेट करें?';

  @override
  String get resetStyleSection => 'इस अनुभाग को रीसेट करें';

  @override
  String get resetStyleSectionHint =>
      'केवल इस अनुभाग के लिए डिफ़ॉल्ट पुनर्स्थापित करें?';

  @override
  String get notificationStyle => 'अधिसूचना शैली';

  @override
  String get styleBackgroundColor => 'पृष्ठभूमि का रंग';

  @override
  String get styleTransparency => 'पृष्ठभूमि पारदर्शिता';

  @override
  String get styleTextSize => 'पाठ का आकार';

  @override
  String get styleTextColor => 'पाठ का रंग';

  @override
  String get noticeSize => 'अधिसूचना का आकार';

  @override
  String get noticeStylePreview => 'अधिसूचना पूर्वावलोकन';

  @override
  String get backupSyncHomeOptions => 'व्यवहार और सामान्य विकल्प';

  @override
  String get backupSyncBackground => 'पृष्ठभूमि और कस्टम बैनर';

  @override
  String get backupSyncTiles => 'टाइल, मेनू और अधिसूचना शैली';

  @override
  String get backupSyncWeatherSource => 'स्रोत एवं स्थान';

  @override
  String get backupSyncWeatherDisplay => 'मौसम प्रदर्शन और तापमान इकाइयाँ';

  @override
  String get backupSyncNotificationSettings => 'अधिसूचना प्रदर्शन और फ़िल्टर';

  @override
  String get backupSyncOther => 'अन्य सेटिंग्स';

  @override
  String get tileFocusBorderStyle => 'सीमा शैली';

  @override
  String get tileFocusOutline => 'रूपरेखा';

  @override
  String get tileFocusGlow => 'चमक';

  @override
  String get tileFocusNoBorder => 'कोई सीमा नहीं';

  @override
  String get tileShowFocusShadow => 'छाया दिखाओ';

  @override
  String get homeLayoutRow => 'क्षैतिज पंक्ति';

  @override
  String get homeLayoutRows => 'एकाधिक पंक्तियाँ';

  @override
  String get homeLayoutGrid => 'ग्रिड';

  @override
  String get homeCardCount => 'चारों ओर दिखाई देने वाले कार्ड';

  @override
  String get homeAuto => 'ऑटो';

  @override
  String get homeFree => 'मुफ़्त स्क्रॉलिंग';

  @override
  String get homeAnchored => 'लंगर डाला हुआ अनुभाग';

  @override
  String get homeScrollMode => 'अनुभाग स्क्रॉलिंग';

  @override
  String get homeSectionPosition => 'सक्रिय अनुभाग स्थिति';

  @override
  String get homeLabelMode => 'अनुप्रयोग लेबल';

  @override
  String get homeLabelNone => 'कोई लेबल नहीं';

  @override
  String get homeLabelSelected => 'केवल चयनित आवेदन';

  @override
  String get homeLabelAll => 'सभी अनुप्रयोग';

  @override
  String get homeInherited => 'विरासत में मिला मूल्य';

  @override
  String get homeOwnReset => 'साझा सेटिंग बहाल करें';

  @override
  String get homeParameters => 'होम स्क्रीन का व्यवहार';

  @override
  String get homeSectionStyle => 'अनुभाग उपस्थिति';

  @override
  String get homeSectionGap => 'अनुभागों के बीच का स्थान';

  @override
  String get homeSectionIcons => 'अनुभाग चिह्न';

  @override
  String get sectionTitleIcon => 'अनुभाग शीर्षक का चिह्न';

  @override
  String get sectionIconPhotos => 'फ़ोटो';

  @override
  String get sectionIconFolder => 'फ़ोल्डर';

  @override
  String get sectionIconReading => 'पढ़ना';

  @override
  String get sectionIconKids => 'बच्चों के लिए';

  @override
  String get sectionIconSmartHome => 'स्मार्ट होम';

  @override
  String get sectionIconTravel => 'यात्रा';

  @override
  String get sectionIconPodcasts => 'पॉडकास्ट';

  @override
  String get homeInactiveTransparency => 'निष्क्रिय अनुभागों की पारदर्शिता';

  @override
  String get homeFadeInactiveFeeds =>
      'निष्क्रिय फ़ीड पर भी पारदर्शिता लागू करें';

  @override
  String get homeResetSection =>
      'विरासत में मिले अनुभाग स्वरूप को पुनर्स्थापित करें';

  @override
  String get homeCalculatedSize => 'आकार की गणना कार्ड की गिनती से की जाती है';

  @override
  String homeGapLimited(int gap) {
    return 'चयनित कार्ड संख्या को बनाए रखने के लिए रिक्ति $gap तक सीमित है।';
  }

  @override
  String get homeResetLayout => 'अनुभाग लेआउट रीसेट करें';

  @override
  String homeVisibleRows(int count) {
    return 'पूरी तरह से दृश्यमान पंक्तियाँ: $count';
  }

  @override
  String get homeStylePartial =>
      'केवल उन अनुभागों पर लागू होता है जो इस मान को प्राप्त करते हैं और अपने वर्तमान लेआउट में इसका समर्थन करते हैं।';

  @override
  String get homeStyleUnavailable =>
      'वर्तमान अनुभाग सेटिंग में अनुपलब्ध है. लेआउट और स्थानीय ओवरराइड की जाँच करें।';

  @override
  String get homeStyleNeedsRows =>
      'एकाधिक पंक्तियों या ग्रिड के लिए उपलब्ध है।';

  @override
  String get homeStyleNeedsLabels =>
      'लेबल को उनका आकार और रंग बदलने के लिए सक्षम करें।';

  @override
  String get homeStyleNeedsAllLabels =>
      'स्थिति केवल सभी कार्डों पर लेबल पर लागू होती है। चयनित शीर्षक अनुभाग के नीचे रहता है.';

  @override
  String get homeStyleNeedsScale => 'इज़ाफ़ा फ़ोकस प्रभाव का चयन करें.';

  @override
  String get homeStyleNeedsLift => 'लिफ्ट फोकस प्रभाव का चयन करें.';

  @override
  String get homeStyleNeedsBorder => 'पहले एक रूपरेखा या चमक सक्षम करें।';

  @override
  String get homeStyleNeedsTitle =>
      'अनुभाग शीर्षक को उसका आइकन दिखाने के लिए सक्षम करें.';

  @override
  String get homeStyleEconomy =>
      'स्मृति बचत के कारण अक्षम किया गया. सहेजा गया मान बरकरार रखा जाता है.';

  @override
  String get homeStyleOpaque =>
      'धुंधलापन देखने के लिए टाइल की पृष्ठभूमि की पारदर्शिता बढ़ाएँ।';

  @override
  String get homeStyleOverridden =>
      'दृश्यमान अनुभाग अपने स्वयं के मूल्यों का उपयोग करते हैं। इस सेटिंग को लागू करने के लिए किसी अनुभाग में \"वैश्विक उपयोग करें\" चुनें।';

  @override
  String get homeStyleIconHint =>
      'आइकन का आकार ऐप आइकन वाले कार्ड को प्रभावित करता है। टीवी बैनर स्वतंत्र रूप से कार्ड भरते हैं।';

  @override
  String get homeStyleShadowHint =>
      'मेमोरी सेविंग निष्क्रिय कार्डों की छाया को 4 तक सीमित करती है। फोकस छाया को अलग से कॉन्फ़िगर किया गया है।';

  @override
  String get homeStyleTransparent =>
      '100% पारदर्शिता पर टाइल की पृष्ठभूमि का रंग दिखाई नहीं देता। रंग देखने के लिए पृष्ठभूमि की पारदर्शिता कम करें।';

  @override
  String get homeStyleSingleColumn =>
      'एकल-स्तंभ ग्रिड में कोई क्षैतिज अंतराल नहीं होता है।';

  @override
  String get homeStyleAutoOnly =>
      'आकार केवल ऑटो कार्ड गणना वाले अनुभागों में बदलता है जो वैश्विक आकार को प्राप्त करते हैं।';

  @override
  String get sleepTimerThirtySeconds => '30 सेकंड (परीक्षण)';

  @override
  String get sleepTimer => 'नींद का टाइमर';

  @override
  String sleepTimerMinutes(int minutes) {
    return '$minutes मि';
  }

  @override
  String sleepTimerHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours घंटे',
      one: '1 घंटा',
    );
    return '$_temp0';
  }

  @override
  String get sleepTimerHourAndHalf => '1.5 घंटे';

  @override
  String get sleepTimerAllowExact => 'सटीक टाइमर की अनुमति दें';

  @override
  String get sleepTimerExactRequired =>
      'Android सेटिंग्स में सटीक टाइमर की अनुमति दें, फिर एक अवधि फिर से चुनें।';

  @override
  String get sleepTimerAccessRequired =>
      'CuteLauncher पहुंच सक्षम करें या सेटिंग्स → अन्य → ADB में स्थानीय ADB कनेक्ट करें।';

  @override
  String get sleepTimerFailed =>
      'स्लीप टाइमर सेट या पूरा नहीं किया जा सका. पहुंच और स्थानीय ADB की जाँच करें।';

  @override
  String get nightIgnoreHdmiInputs => 'HDMI इनपुट पर ध्यान न दें';

  @override
  String get nightIgnoreHdmiInputsHint =>
      'HDMI देखते समय रात्रि फ़िल्टर रोकें। उपयोग पहुंच आवश्यक है; इनपुट डिटेक्शन डिवाइस फर्मवेयर पर निर्भर करता है।';

  @override
  String get inputsSettings => 'इनपुट सेटिंग्स';

  @override
  String get inputsUseCecNames => 'CEC से डिवाइस नामों का उपयोग करें';

  @override
  String get inputsNamesHint =>
      'नाम प्राथमिकता: CuteLauncher में आपका नाम → CEC (यदि सक्षम है) → Android सेटिंग्स से नाम → मानक इनपुट नाम।';

  @override
  String get inputNameHint => 'स्वचालित नाम के लिए खाली छोड़ें';

  @override
  String get inputsSaveFailed => 'इनपुट सेटिंग्स सहेजी नहीं जा सकीं';

  @override
  String get inputIcon => 'इनपुट आइकन';

  @override
  String get inputIconTv => 'टी.वी';

  @override
  String get inputIconGame => 'गेम कंसोल';

  @override
  String get inputIconComputer => 'कंप्यूटर';

  @override
  String get inputIconReceiver => 'रिसीवर';

  @override
  String get inputIconDisc => 'डिस्क प्लेयर';

  @override
  String get inputIconStream => 'स्ट्रीमिंग डिवाइस';

  @override
  String get nightInputExclusions => 'इनपुट बहिष्करण';

  @override
  String get nightSelectInputs => 'अनदेखा करने के लिए इनपुट का चयन करें';

  @override
  String get nightNoInputsSelected =>
      'कोई इनपुट चयनित नहीं. फ़िल्टर हर इनपुट पर लागू होगा.';

  @override
  String get nightPictureExclusions => 'चित्र मोड बहिष्करण';

  @override
  String get nightPictureExclusionsHint =>
      'ऐसे मोड चुनें जो डिमिंग, वार्म ओवरले और लिंक किए गए TCL फ़िल्टर को रोकते हैं। शेड्यूल सुरक्षित रखा गया है. TCL पर जांच सत्यापित की गई है; उपयोग पहुंच की आवश्यकता नहीं है.';

  @override
  String get nightPictureUnavailable =>
      'इस फ़र्मवेयर पर वर्तमान चित्र मोड उपलब्ध नहीं है। आपका चयन सहेजा गया है; बहिष्करण तभी लागू होते हैं जब पता लगाना सफल हो जाता है।';

  @override
  String get nightPictureCurrent => 'वर्तमान मोड';

  @override
  String get nightPictureRefresh => 'वर्तमान मोड ताज़ा करें';

  @override
  String get nightPictureCode => 'मोड कोड';

  @override
  String get nightPictureStandard => 'मानक';

  @override
  String get nightPictureDynamic => 'गतिशील';

  @override
  String get nightPictureMovie => 'चलचित्र';

  @override
  String get nightPictureSport => 'खेल';

  @override
  String get nightPictureIntelligent => 'बुद्धिमान';

  @override
  String get nightPictureBright => 'उज्ज्वल (Dolby Vision)';

  @override
  String get nightPictureOrdinary => 'मानक';

  @override
  String get systemApplications => 'सिस्टम ऐप्स';

  @override
  String get removeFromCategory => 'श्रेणी से हटाएँ';

  @override
  String get noRemovableCategories =>
      'यह ऐप किसी अनुभाग में मैन्युअल रूप से नहीं जोड़ा गया है। मानक स्वचालित अनुभागों (सभी ऐप, टीवी ऐप, गैर-टीवी ऐप) से इसे हटाया नहीं जा सकता; छिपाएँ का उपयोग करें। पसंदीदा को मैन्युअल रूप से बदल सकते हैं।';

  @override
  String get remoteButtonsTitle => 'रिमोट बटन रीमैपर';

  @override
  String get remoteButtonsStart => 'बटन जाँचें (120 सेकंड)';

  @override
  String get remoteButtonsStop => 'जाँच रोकें';

  @override
  String get remoteButtonsControlsHint =>
      'जाँच शुरू करें, फिर किसी भी मेन्यू या खुले ऐप में बटन दबाएँ। इसे यहाँ रोकें या 120 सेकंड प्रतीक्षा करें।';

  @override
  String get remoteButtonsHint =>
      'जाँच के बाद रिपोर्ट दिखाए गए पथ पर सहेजी जाती है और पिछली रिपोर्ट बदल देती है। इसे ADB से कॉपी करें: adb pull <path>। सिस्टम और निर्माता के कुछ बटन सेवा को उपलब्ध नहीं हो सकते।';

  @override
  String get remoteButtonsEmpty =>
      'अभी कोई ईवेंट नहीं है। यदि कोई बटन ऐप खोलता है, तो परिणाम देखने के लिए यहाँ लौटें।';

  @override
  String get remoteButtonsService => 'सेवा जुड़ी हुई है';

  @override
  String get remoteButtonsRefresh => 'रीफ़्रेश करें';

  @override
  String get remoteBindings => 'बटन के कार्य';

  @override
  String get remoteMappingsEnabled => 'रीमैपिंग चालू करें';

  @override
  String get remoteMappingsAdd => 'कार्य जोड़ें';

  @override
  String get remoteMappingKey => 'बटन';

  @override
  String get remoteMappingAction => 'कार्य';

  @override
  String get remoteMappingChooseAction => 'कार्रवाई चुनें';

  @override
  String get remoteMappingNavigationGroup => 'रिमोट बटन (keycode)';

  @override
  String get remoteMappingPowerTimerGroup => 'पावर और टाइमर';

  @override
  String get remotePickerNavigate => 'नेविगेट करें';

  @override
  String get remotePickerSelect => 'चुनें';

  @override
  String get remoteMappingScreenSoundGroup => 'स्क्रीन और आवाज़';

  @override
  String get remoteMappingAutomationGroup => 'स्वचालन';

  @override
  String get remoteMappingLiveTv => 'लाइव टीवी खोलें';

  @override
  String get remoteMappingTclEpg => 'TCL टीवी कार्यक्रम गाइड';

  @override
  String get remoteMappingAdbCommand => 'ADB कमांड';

  @override
  String get remoteMappingAdbImport => 'फ़ाइल से कमांड आयात करें';

  @override
  String get remoteMappingAdbHelp =>
      'ADB shell कमांड लिखें या UTF-8 वाली TXT या SH फ़ाइल चुनें। तय बटन दबाने पर कमांड इसी डिवाइस पर चलेगी।';

  @override
  String get remoteMappingAdbInvalid => '4096 वर्णों तक की ADB कमांड लिखें।';

  @override
  String get remoteMappingDisplaySettings => 'डिस्प्ले सेटिंग';

  @override
  String get remoteMappingMenu => 'मेनू';

  @override
  String get remoteMappingPageUp => 'पेज ऊपर';

  @override
  String get remoteMappingPageDown => 'पेज नीचे';

  @override
  String get remoteMappingCopy => 'कॉपी करें';

  @override
  String get remoteMappingPaste => 'पेस्ट करें';

  @override
  String get remoteMappingChannelUp => 'चैनल +';

  @override
  String get remoteMappingChannelDown => 'चैनल −';

  @override
  String get remoteMappingLastChannel => 'पिछली बार देखा गया चैनल';

  @override
  String get remoteMappingMediaPlayPause => 'चलाएँ / रोकें';

  @override
  String get remoteMappingMediaPlay => 'चलाएँ';

  @override
  String get remoteMappingMediaStop => 'बंद करें';

  @override
  String get remoteMappingMediaPrevious => 'पिछला ट्रैक';

  @override
  String get remoteMappingMediaRewind => 'पीछे करें';

  @override
  String get remoteMappingMediaFastForward => 'तेज़ी से आगे करें';

  @override
  String get remoteMappingMediaRecord => 'रिकॉर्ड करें';

  @override
  String get remoteMappingMediaAudioTrack => 'ऑडियो ट्रैक';

  @override
  String get remoteMappingCaptions => 'सबटाइटल';

  @override
  String get remoteMappingSoundSettings => 'ध्वनि सेटिंग';

  @override
  String get remoteMappingManageAppsSettings => 'ऐप प्रबंधित करें';

  @override
  String get remoteMappingStorageSettings => 'स्टोरेज';

  @override
  String get remoteMappingCaptioningSettings => 'सबटाइटल सेटिंग';

  @override
  String get remoteMappingBluetoothSettings => 'ब्लूटूथ सेटिंग';

  @override
  String get remoteMappingMute => 'आवाज़ बंद या चालू करें';

  @override
  String get remoteMappingNeedsAdb => 'ADB आवश्यक';

  @override
  String get remoteMappingLearn => 'रिमोट बटन पहचानें';

  @override
  String get remoteMappingLearnHint =>
      '30 सेकंड के भीतर अतिरिक्त बटन दबाएँ। नेविगेशन, Power, वॉइस सर्च और वॉल्यूम सुरक्षित हैं।';

  @override
  String get remoteMappingsHint =>
      'बटन के कार्यों के लिए सुलभता सेवा चाहिए। संपादक और जाँच में वे रुके रहते हैं। Home, Back, तीर और OK से सामान्य नेविगेशन होता है।';

  @override
  String get remoteMappingsReset => 'बटन के कार्य रीसेट करें';

  @override
  String get remoteMappingsResetConfirm =>
      'सभी बटन के कार्य मिटाकर रीमैपिंग बंद करें?';

  @override
  String get remoteMappingInvalid =>
      'सहेजा नहीं जा सका। बटन और लक्ष्य जाँचें। Webhook के लिए HTTPS या स्थानीय नेटवर्क पर HTTP चाहिए।';

  @override
  String get remoteMappingBack => 'वापस';

  @override
  String get remoteMappingProfile => 'प्रोफ़ाइल';

  @override
  String get remoteMappingChannels => 'चैनल';

  @override
  String get remoteMappingQuickSettings => 'TCL त्वरित सेटिंग';

  @override
  String get remoteMappingTrigger => 'दबाने का प्रकार';

  @override
  String get remoteMappingPress => 'थोड़ी देर दबाएँ';

  @override
  String get remoteMappingHold => 'दबाकर रखें';

  @override
  String get remoteMappingHoldHint =>
      '650 मिलीसेकंड दबाएँ: केवल एक बार कार्य होगा, छोटा दबाव नहीं। केवल होल्ड तय होने पर छोटा दबाव कुछ नहीं करता।';

  @override
  String get remotePanelDescription =>
      'त्वरित सेटिंग पैनल दूसरे ऐप्स के ऊपर आपके विजेट दिखाता है। इसे रिमोट से खोलने के लिए अपनी पसंद के किसी बटन पर त्वरित सेटिंग पैनल कार्रवाई असाइन करें।';

  @override
  String get remotePanel => 'त्वरित सेटिंग पैनल';

  @override
  String get remotePanelSettingsBackground =>
      'सेटिंग के पृष्ठभूमि रंग का उपयोग करें';

  @override
  String get remotePanelPreview => 'पैनल खोलें';

  @override
  String get settingsHelp => 'अधिक जानकारी';

  @override
  String get settingsHelpScroll => '▲ / ▼ — पाठ स्क्रॉल करें';

  @override
  String get panelClockStyle => 'घड़ी का रूप';

  @override
  String get clockPreset => 'फ़ॉन्ट शैली';

  @override
  String get clockCustom => 'कस्टम';

  @override
  String get clockWeight => 'फ़ॉन्ट की मोटाई';

  @override
  String get clockGlow => 'टेक्स्ट की चमक';

  @override
  String get clockAnimate => 'अंकों का ऐनिमेशन';

  @override
  String get clockBackground => 'घड़ी की पृष्ठभूमि';

  @override
  String get clockRadius => 'पृष्ठभूमि के कोनों का घुमाव';

  @override
  String get dateCalendarEnabled => 'तारीख दबाने पर कैलेंडर खोलें';

  @override
  String get calendarTitle => 'कैलेंडर';

  @override
  String get dateSettings => 'तारीख की सेटिंग';

  @override
  String get clockSharedBackground => 'अन्य वस्तुओं जैसी पृष्ठभूमि';

  @override
  String get clockDefaultBackground => 'डिफ़ॉल्ट पृष्ठभूमि';

  @override
  String get remotePanelInheritAppearance => 'ऊपरी पैनल का रूप इस्तेमाल करें';

  @override
  String get remotePanelDisabledInLauncher =>
      'CuteLauncher स्क्रीन पर खुला होने पर त्वरित सेटिंग पैनल बंद है।';

  @override
  String get remoteAccessSettings => 'ऐक्सेस सेटिंग';

  @override
  String get remoteButtonsTest => 'बटन की जाँच';

  @override
  String remoteMappingDeleteConfirm(String name) {
    return 'क्या “$name” असाइनमेंट हटाएं?';
  }

  @override
  String get remoteMappingConflict =>
      'यह बटन और दबाने का प्रकार पहले से असाइन है। दूसरा बटन या दबाने का प्रकार चुनें।';

  @override
  String get cleanerTitle => 'ऐप बंद करने का प्रबंधक';

  @override
  String get cleanerRefresh => 'Refresh applications';

  @override
  String get cleanerSnapshot => 'Save original state';

  @override
  String get cleanerRestore => 'मूल आधार स्थिति पुनर्स्थापित करें';

  @override
  String get cleanerSnapshotSaved => 'Original state saved';

  @override
  String get cleanerExportSnapshot => 'Export original state';

  @override
  String get cleanerSafe => 'Disable verified applications';

  @override
  String get cleanerNoSafe =>
      'इस मॉडल और फ़र्मवेयर के लिए कोई मिलती सिस्टम ऐप सूची नहीं है।';

  @override
  String get cleanerLocal => 'Disable using a local list';

  @override
  String get cleanerProject => 'Project catalog lists';

  @override
  String get cleanerRemoteProject => 'Refresh catalog from GitHub';

  @override
  String get cleanerExternal => 'CleanYourTV examples';

  @override
  String get cleanerDisabledExport =>
      'अक्षम ऐप की रिपोर्ट फ़ाइल में निर्यात करें';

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
      'पहली सफल सूची रीफ़्रेश पर आधार स्थिति केवल एक बार बनती है और लॉन्चर इसे मिटा या बदल नहीं सकता। यह फ़र्मवेयर से जुड़ी है। मैन्युअल स्थितियाँ ऐप के मोड नाम और तारीख के साथ सहेजती हैं; उन्हें बहाल, हटाया या निर्यात किया जा सकता है। इनमें APK या ऐप डेटा नहीं होते। बहाली के लिए स्थानीय ADB चाहिए। क्रैश सुरक्षा सक्रिय होने पर आधार स्थिति की स्वचालित बहाली का प्रयास होता है। लॉन्चर डेटा मिटाने या उसे हटाने पर प्रतियाँ भी मिटती हैं; root पहुँच रोकी नहीं जा सकती।';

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
  String get interfaceCalm => 'शांत';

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
  String get landscapeDemoDrizzle => 'फुहार';

  @override
  String get landscapeDemoDownpour => 'मूसलाधार बारिश';

  @override
  String get landscapeDemoSleet => 'बारिश के साथ बर्फ़';

  @override
  String get landscapeDemoLightSnow => 'हल्की बर्फ़बारी';

  @override
  String get landscapeDemoBlizzard => 'बर्फ़ीला तूफ़ान';

  @override
  String get landscapeDemoScattered => 'छिटपुट बादल';

  @override
  String get landscapeDemoOvercast => 'घने बादल';

  @override
  String get landscapeDemoThunderstorm => 'बिजली के साथ तूफ़ान';

  @override
  String get landscapeDemoRainbow => 'बारिश के बाद इंद्रधनुष';

  @override
  String get landscapeDemoStart => 'Demonstrate changes';

  @override
  String get landscapeDemoStop => 'रोकें';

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
  String get landscapeMotion => 'मौसम का ऐनिमेशन';

  @override
  String get wallpaperPrecipitationHelp =>
      'मौजूदा मौसम के अनुसार बारिश और बर्फ़ दिखाएँ। वीडियो के दौरान ऐनिमेशन रुक जाता है। गरज के साथ बारिश में बिजली चमकती है और साफ़ रातों में टूटते तारे दिखते हैं।';

  @override
  String get landscapeSunrise => 'सूर्योदय';

  @override
  String get landscapeSunset => 'सूर्यास्त';

  @override
  String get landscapeScheduleCurrent => 'मौजूदा समय-सारणी';

  @override
  String get landscapeHelp =>
      'ऑटो मोड सहेजे गए स्थान से डिवाइस पर सूर्योदय और सूर्यास्त का समय निकालता है। समय उपलब्ध न होने पर अपनी समय-सारणी लागू होती है। Seasons follow the local month and hemisphere; automatic hemisphere uses weather coordinates, then Night mode coordinates, then the Northern Hemisphere. With time of day off, the scene stays in daylight; with seasons off, it stays in summer. Weather uses current data from the selected weather source, without extra requests. Missing or stale weather shows clear skies. Clouds, precipitation and fog can be disabled independently. Motion is off by default, stops when Home is hidden, and is disabled in memory saving mode or when reduced motion is requested.';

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
  String get informationGroup => 'घड़ी, तारीख और मौसम';

  @override
  String get informationSettings => 'ब्लॉक सेटिंग';

  @override
  String get informationAppearance => 'ब्लॉक का स्वरूप';

  @override
  String get informationSize => 'ब्लॉक का आकार';

  @override
  String get informationPosition => 'घड़ी और पाठ की स्थिति';

  @override
  String get informationClockLeft => 'घड़ी बाईं ओर, पाठ दाईं ओर';

  @override
  String get informationClockRight => 'पाठ बाईं ओर, घड़ी दाईं ओर';

  @override
  String get informationSpacing => 'घड़ी और पाठ के बीच दूरी';

  @override
  String get informationBackground => 'ब्लॉक की पृष्ठभूमि';

  @override
  String get homeResetTilesHint =>
      'इस स्क्रीन की सभी टाइल और लेबल के साझा मान बहाल करें?';

  @override
  String get homeResetLayoutHint =>
      'इस अनुभाग का लेआउट रीसेट करें, साझा रूप बहाल करें और अंदर की जगह शून्य करें? ऐप और उनका क्रम बना रहेगा।';

  @override
  String get networkSummary => 'नेटवर्क';

  @override
  String get networkConnected => 'इंटरनेट उपलब्ध है';

  @override
  String get networkOffline => 'इंटरनेट उपलब्ध नहीं है';

  @override
  String get networkDisconnected => 'कनेक्ट नहीं है';

  @override
  String get networkConnection => 'कनेक्शन';

  @override
  String get networkSignal => 'सिग्नल';

  @override
  String get networkLinkSpeed => 'Wi-Fi लिंक की गति';

  @override
  String get networkTrafficRate => 'डिवाइस ट्रैफ़िक · प्राप्त / भेजा गया';

  @override
  String get networkSystemSettings => 'सिस्टम नेटवर्क सेटिंग';

  @override
  String get networkUnavailable => 'उपलब्ध नहीं';

  @override
  String get networkMobile => 'मोबाइल नेटवर्क';

  @override
  String get networkFrequency => 'फ़्रीक्वेंसी';

  @override
  String get networkWifiChannel => 'चैनल';

  @override
  String get networkMbps => 'Mbps';

  @override
  String get networkKbps => 'KB/सेकंड';

  @override
  String get networkReadFailed => 'नेटवर्क की स्थिति नहीं पढ़ी जा सकी';

  @override
  String get clockItalic => 'तिरछा';

  @override
  String get settingsWrapNavigation => 'सेटिंग में चक्रीय नेविगेशन';

  @override
  String get panelWrapNavigation => 'पैनल में चक्रीय नेविगेशन';

  @override
  String get panelWrapNavigationHelp =>
      'किनारे पर तीर दबाने से दूसरी ओर जाएँ। दोनों ओर लगातार जाने के लिए तीर दबाए रखें।';

  @override
  String get networkReceive => 'प्राप्त';

  @override
  String get networkSend => 'भेजा गया';

  @override
  String get landscapeCelestialBodies => 'सूर्य और चंद्रमा';

  @override
  String get landscapeStarRotation => 'तारों का घूर्णन';

  @override
  String get tvPowerTitle => 'पावर प्रबंधन';

  @override
  String remotePowerWithConfirmation(String action) {
    return '$action (पुष्टि के साथ)';
  }

  @override
  String remotePowerWithoutConfirmation(String action) {
    return '$action (बिना पुष्टि के)';
  }

  @override
  String get tvPowerOff => 'डिवाइस बंद करें';

  @override
  String get tvPowerReboot => 'डिवाइस रीस्टार्ट करें';

  @override
  String get tvPowerOffConfirm => 'डिवाइस को स्टैंडबाय में रखें?';

  @override
  String get tvPowerRebootConfirm =>
      'डिवाइस रीस्टार्ट करें? खुले ऐप बंद हो जाएंगे।';

  @override
  String get tvPowerSent => 'कमांड भेजी गई';

  @override
  String get tvPowerFailed => 'भेज नहीं सके। ADB या सुलभता जाँचें।';

  @override
  String get tvPowerHelp =>
      'स्लीप में CuteLauncher सुलभता सेवा या स्थानीय ADB से स्टैंडबाय होता है। डिवाइस बंद या रीस्टार्ट करने के लिए लोकल ADB चाहिए। टीवी बॉक्स पर बॉक्स नियंत्रित होता है; टीवी का व्यवहार HDMI-CEC और फ़र्मवेयर पर निर्भर है।';

  @override
  String get cleanerLists => 'अक्षम करने की सूचियाँ';

  @override
  String get cleanerRecovery => 'ऐप्लिकेशन की स्थिति के बैकअप';

  @override
  String get cleanerExports => 'रिपोर्ट';

  @override
  String get cleanerUpdating => 'ऐप सूची अपडेट हो रही है…';

  @override
  String get cleanerRefreshRequired => 'पहले ऐप सूची रीफ़्रेश करें।';

  @override
  String get cleanerPreinstalled => 'पहले से इंस्टॉल किया गया ऐप';

  @override
  String get cleanerNotSystem => 'यह सिस्टम ऐप नहीं है।';

  @override
  String get cleanerMinimalRisk => 'न्यूनतम';

  @override
  String get cleanerCacheFailure => 'अगली बार के लिए सूची सहेजी नहीं जा सकी।';

  @override
  String get cleanerUserApps => 'उपयोगकर्ता ऐप';

  @override
  String get cleanerPreinstalledApps => 'पहले से इंस्टॉल किए गए ऐप';

  @override
  String get cleanerSystemApps => 'सिस्टम ऐप';

  @override
  String get cleanerBaseline => 'मूल आधार स्थिति';

  @override
  String get cleanerManualStates => 'मैन्युअल स्थितियाँ प्रबंधित करें';

  @override
  String get cleanerManualSave => 'वर्तमान स्थिति सहेजें';

  @override
  String get cleanerDateName => 'तारीख और समय इस्तेमाल करें';

  @override
  String get cleanerCustomName => 'नाम दर्ज करें';

  @override
  String get cleanerStateExport => 'सहेजी गई स्थिति फ़ाइल में निर्यात करें';

  @override
  String get cleanerStateRestoreHelp =>
      'इस फ़र्मवेयर के लिए सहेजी गई ऐप की सक्षम और अक्षम स्थितियाँ बहाल होंगी। बाद में इंस्टॉल किए ऐप नहीं बदलेंगे। अनुपस्थित ऐप और सुरक्षित घटकों को अक्षम करना छोड़ दिया जाएगा। ऐप डेटा बहाल नहीं होगा।';

  @override
  String get cleanerCopiesHelp =>
      'पहली सफल सूची रीफ़्रेश पर आधार स्थिति केवल एक बार बनती है और लॉन्चर इसे मिटा या बदल नहीं सकता। यह फ़र्मवेयर से जुड़ी है। मैन्युअल स्थितियाँ ऐप के मोड नाम और तारीख के साथ सहेजती हैं; उन्हें बहाल, हटाया या निर्यात किया जा सकता है। इनमें APK या ऐप डेटा नहीं होते। बहाली के लिए स्थानीय ADB चाहिए। क्रैश सुरक्षा सक्रिय होने पर आधार स्थिति की स्वचालित बहाली का प्रयास होता है। लॉन्चर डेटा मिटाने या उसे हटाने पर प्रतियाँ भी मिटती हैं; root पहुँच रोकी नहीं जा सकती।';

  @override
  String get cleanerSearch => 'नाम से खोजें';

  @override
  String get cleanerCatalogUpdateRequired =>
      'पहले GitHub से कैटलॉग अपडेट करें।';

  @override
  String get cleanerNoSearchResults => 'कोई मिलती प्रविष्टि नहीं।';

  @override
  String get cleanerAlreadyDisabled =>
      'इस सूची के इस डिवाइस पर मौजूद सभी ऐप पहले से अक्षम हैं।';

  @override
  String get cleanerAlreadyEnabled =>
      'इस सूची के इस डिवाइस पर मौजूद सभी ऐप पहले से सक्षम हैं।';

  @override
  String get cleanerNoInstalled =>
      'इस सूची से कोई मेल खाता ऐप इस डिवाइस पर इंस्टॉल नहीं है।';

  @override
  String get cleanerListProtected => 'बाकी ऐप अक्षम किए जाने से सुरक्षित हैं।';

  @override
  String get cleanerSnapshotFailed =>
      'स्थिति सहेजी नहीं जा सकी। कोई ऐप अक्षम नहीं किया गया।';

  @override
  String get cleanerDisableAllPreinstalled =>
      'सभी पहले से इंस्टॉल ऐप अक्षम करें';

  @override
  String get cleanerEnableAllPreinstalled =>
      'सभी पहले से इंस्टॉल ऐप सक्षम करें';

  @override
  String get cleanerPreinstalledList => 'पहले से इंस्टॉल ऐप की सूची';

  @override
  String cleanerBeforeList(String listName) {
    return 'सूची लागू करने से पहले: $listName';
  }

  @override
  String get sleepTimerSettings => 'स्लीप टाइमर सेटिंग';

  @override
  String get sleepTimerPresets => 'टाइमर की अवधियाँ';

  @override
  String get sleepTimerDisplay => 'टाइमर चलते समय दिखाएँ';

  @override
  String get sleepTimerRemaining => 'शेष समय';

  @override
  String get sleepTimerEndTime => 'बंद होने का समय';

  @override
  String get sleepTimerBoth => 'शेष समय और बंद होने का समय';

  @override
  String get sleepTimerShowSeconds => 'सेकंड दिखाएँ';

  @override
  String get sleepTimerShowOverApps => 'ऐप्लिकेशन के ऊपर टाइमर दिखाएँ';

  @override
  String get sleepTimerOverlayHelp =>
      'इसे ऐप्लिकेशन के ऊपर दिखाने के लिए CuteLauncher की सुलभता सेवा चालू करें।';

  @override
  String get sleepTimerCloseAfterSelection =>
      'टाइमर चुनने के बाद विजेट बंद करें';

  @override
  String get sleepTimerAdd => 'टाइमर जोड़ें';

  @override
  String get sleepTimerEdit => 'टाइमर बदलें';

  @override
  String get sleepTimerHoursLabel => 'घंटे';

  @override
  String get sleepTimerMinutesLabel => 'मिनट';

  @override
  String get sleepTimerSecondsLabel => 'सेकंड';

  @override
  String get sleepTimerInvalidDuration =>
      'शून्य से अधिक अवधि डालें: घंटे 0–999999, मिनट और सेकंड 0–59।';

  @override
  String get sleepTimerDeleteConfirmation =>
      'यह टाइमर मिटाएँ? चालू उलटी गिनती जारी रहेगी।';

  @override
  String get sleepTimerResetConfirmation =>
      'डिफ़ॉल्ट टाइमर और उनका क्रम वापस लाएँ? अपने टाइमर मिट जाएँगे। चालू उलटी गिनती जारी रहेगी।';

  @override
  String get sleepTimerReorderHint =>
      '◄ / ► या OK दबाकर रखें। ▲ / ▼ से क्रम बदलें और दिखने वाली व छिपी सूचियों के बीच ले जाएँ। OK से पूरा करें।';

  @override
  String get sleepTimerSaveFailed => 'टाइमर सेटिंग सहेजी नहीं जा सकीं।';

  @override
  String get sleepTimerVisible => 'दिखाए गए';

  @override
  String get sleepTimerHidden => 'छिपे हुए';

  @override
  String get sleepTimerReset => 'टाइमर रीसेट करें';

  @override
  String get cleanerListSnapshotHelp =>
      'सूची अक्षम करने से पहले केवल चुने ऐप की स्थिति सहेजी जाती है। बहाली दूसरे ऐप नहीं बदलती। मैन्युअल और स्वचालित स्थितियों की सीमा कुल 100 है। सहेजना विफल हो तो अक्षम करना शुरू नहीं होता।';

  @override
  String get trafficSettings => 'डेटा उपयोग सेटिंग';

  @override
  String get trafficTitle => 'डेटा उपयोग';

  @override
  String get trafficReceived => 'प्राप्त';

  @override
  String get trafficSent => 'भेजा गया';

  @override
  String get trafficTotal => 'कुल';

  @override
  String get stopApp => 'रोकें';

  @override
  String get restartApp => 'फिर से शुरू करें';

  @override
  String get appRestartLaunchFailed =>
      'ऐप रोक दिया गया, लेकिन उसे खोला नहीं जा सका।';

  @override
  String get backgroundImageFormats =>
      'चित्र: JPEG, PNG, WebP, GIF, BMP — अधिकतम 8 MiB, 48 मेगापिक्सल और हर तरफ 16,384 पिक्सल।';

  @override
  String get backgroundMediaFormats =>
      'चित्र: JPEG, PNG, WebP, GIF, BMP — अधिकतम 8 MiB, 48 मेगापिक्सल और हर तरफ 16,384 पिक्सल।\nवीडियो: MP4/M4V, WebM, MKV — अधिकतम 256 MiB और 3840×2160। कोडेक समर्थन डिवाइस पर निर्भर है; H.264 वाला MP4 बेहतर है। बिना ध्वनि दोहराता है और होम से बाहर रुक जाता है। वीडियो बैकअप में शामिल नहीं हैं।';

  @override
  String get backgroundFormatError =>
      'फ़ॉर्मैट समर्थित नहीं है या फ़ाइल खराब है। सूची में दिए फ़ॉर्मैट की सही फ़ाइल चुनें।';

  @override
  String backgroundFileTooLarge(String maxMiB) {
    return 'फ़ाइल बहुत बड़ी है। अधिकतम: $maxMiB MiB। छोटी फ़ाइल चुनें।';
  }

  @override
  String get backgroundImageResolutionError =>
      'चित्र बहुत बड़ा है: अधिकतम 48 मेगापिक्सल और हर तरफ 16,384 पिक्सल।';

  @override
  String get backgroundVideoResolutionError =>
      'वीडियो रिज़ॉल्यूशन बहुत अधिक है। अधिकतम 3840×2160 या 2160×3840 चुनें।';

  @override
  String get backgroundVideoCodecError =>
      'डिवाइस वीडियो नहीं चला सका: कोडेक समर्थित नहीं है या फ़ाइल खराब है। H.264 वाला MP4 आज़माएँ।';

  @override
  String get backgroundFileApplied => 'फ़ाइल चुनी गई। पृष्ठभूमि अपडेट हो गई।';

  @override
  String get noticePosition => 'सूचनाओं का स्थान';

  @override
  String get noticeBottomRight => 'नीचे दाईं ओर';

  @override
  String get noticeBottomLeft => 'नीचे बाईं ओर';

  @override
  String get noticeTopRight => 'ऊपर दाईं ओर';

  @override
  String get noticeTopLeft => 'ऊपर बाईं ओर';

  @override
  String get overlayAppearance => 'ऐप्स के ऊपर का रूप';

  @override
  String get overlayAppearanceTopPanel => 'ऊपरी पैनल जैसा';

  @override
  String get overlayAppearanceDark => 'गहरा';

  @override
  String get overlayWhereToShow => 'कहाँ दिखाएँ';

  @override
  String get overlayAtPanelWidget => 'ऊपरी पैनल में विजेट की जगह पर';

  @override
  String get notificationOpenFailed =>
      'सूचना की कार्रवाई नहीं खोली जा सकी। शायद अब यह उपलब्ध नहीं है।';

  @override
  String get adbWifiOverride => 'फिर भी बंद करें…';

  @override
  String get adbWifiRiskTitle => 'जोखिम के बावजूद बंद करें?';

  @override
  String get adbWifiRiskEffect =>
      'बिल्ट-इन लॉन्चर और Google सेटअप विज़ार्ड बंद हो जाएंगे।';

  @override
  String get adbWifiRiskLoss =>
      'Android सेव किए गए Wi-Fi नेटवर्क मिटा सकता है। Wi-Fi कनेक्शन और वायरलेस ADB अनुपलब्ध हो सकते हैं।';

  @override
  String get adbWifiRiskRecovery =>
      'विज़ार्ड फिर चालू करने से मिटाए गए नेटवर्क अपने आप वापस नहीं आएंगे। Wi-Fi से दोबारा जुड़कर पासवर्ड दर्ज करना होगा।';

  @override
  String get adbWifiRiskConsent =>
      'केवल तभी जारी रखें जब आपको Wi-Fi पासवर्ड पता हो।';

  @override
  String get adbWifiDisable => 'बंद करें';

  @override
  String get recentAppsTitle => 'खुले ऐप';

  @override
  String get recentAppsPanelType => 'पैनल';

  @override
  String get recentAppsAutomatic => 'स्वचालित';

  @override
  String get recentAppsCustom => 'CuteLauncher पैनल';

  @override
  String get recentAppsSystem => 'अंतर्निहित पैनल';

  @override
  String get recentAppsOpen => 'पैनल खोलें';

  @override
  String get recentAppsRefresh => 'रीफ़्रेश करें';

  @override
  String get recentAppsCloseAll => 'सभी बंद करें';

  @override
  String get recentAppsEmpty => 'खुले टास्क वाले कोई टीवी ऐप नहीं';

  @override
  String get recentAppsUnavailable => 'खुले ऐप उपलब्ध नहीं हैं।';

  @override
  String get recentAppsAdbRequired =>
      'खुले ऐप का पैनल खोलने के लिए स्थानीय ADB कनेक्ट करें।';

  @override
  String get recentAppsAccessibilityRequired =>
      'सुलभता सेटिंग में CuteLauncher सेवा चालू करें।';

  @override
  String get recentAppsHelp =>
      'केवल खुले टास्क वाले टीवी ऐप दिखते हैं। सभी बंद करें इस सूची के उपयोगकर्ता ऐप रोकता है। CuteLauncher खुला रहता है। रीमैपर में बटन असाइन करें। CuteLauncher पैनल को ADB और सुलभता अनुमति चाहिए।';

  @override
  String get recentAppsHomeHint =>
      'Home पर केवल लंबा दबाना असाइन कर सकते हैं। छोटा दबाव CuteLauncher पर लौटता है। असाइनमेंट लॉन्चर के बाहर भी काम करता है।';

  @override
  String get sectionRulesHelp =>
      'मानक अनुभागों का नाम बदल सकते हैं, खिसका या छिपा सकते हैं, पर हटा नहीं सकते; कम से कम एक दिखना चाहिए। सभी ऐप, टीवी ऐप और गैर-टीवी ऐप नाम के बजाय लॉन्च प्रकार से स्वतः भरते हैं; छिपाने पर ऐप तीनों से हटता है। पसंदीदा और निजी अनुभाग मैन्युअल रूप से भरते हैं। क्रम: मैन्युअल, नाम, उपयोग आवृत्ति या पिछला लॉन्च; रूप हर अनुभाग के लिए अलग है। देखना जारी रखें में ऐप सुझाव आते हैं; इसे छिपा या खिसका सकते हैं।';

  @override
  String get remoteMappingNamePlaceholder => 'बटन का नाम';

  @override
  String get remoteMappingAssign => 'बटन असाइन करें';

  @override
  String get remoteMappingCapture => 'कैप्चर करें';

  @override
  String remoteMappingCaptured(String key) {
    return 'कैप्चर किया गया बटन: $key';
  }

  @override
  String get remoteMappingCaptureHint =>
      'कैप्चर चुनें, फिर रिमोट का बटन दबाएँ। दोबारा कैप्चर कर सकते हैं। स्वीकार करने के लिए ठीक चुनें।';

  @override
  String get remoteMappingCaptureTimeout =>
      'कोई बटन कैप्चर नहीं हुआ। फिर कोशिश करें।';

  @override
  String get remoteMappingCaptureFailed =>
      'कैप्चर नहीं हो सका। सुलभता सेवा की अनुमति जाँचें।';

  @override
  String get remoteMappingServiceRequired =>
      'एक्सेस सेटिंग में सुलभता सेवा कनेक्ट करें।';

  @override
  String get remoteMappingKeyRequired =>
      'बटन असाइन नहीं है। बटन असाइन करें चुनकर कैप्चर करें।';

  @override
  String get remoteMappingHomeHoldRequired => 'Home के लिए देर तक दबाना चुनें।';

  @override
  String get remoteMappingAppRequired => 'खोलने के लिए ऐप चुनें।';

  @override
  String get remoteMappingUrlRequired => 'Webhook URL दर्ज करें या आयात करें।';

  @override
  String get remoteMappingUrlInvalid =>
      'अमान्य URL। पाथ के साथ HTTPS या स्थानीय HTTP उपयोग करें; स्पेस, लॉगिन जानकारी और # खंड न रखें।';

  @override
  String get remoteMappingSaveFailed =>
      'सहेजा नहीं जा सका। फिर कोशिश करें; संपादक के मान सुरक्षित हैं।';

  @override
  String get remoteMappingDeleteFailed => 'हटाया नहीं जा सका। फिर कोशिश करें।';

  @override
  String get remoteMappingRecents => 'खुले ऐप्स का पैनल';

  @override
  String get remoteMappingImport => 'फ़ाइल से URL आयात करें';

  @override
  String get remoteMappingImportHint =>
      'केवल Webhook URL वाली UTF-8 टेक्स्ट फ़ाइल चुनें, बिना कमांड या विवरण के। नई पंक्तियाँ हटा दी जाएँगी।';

  @override
  String get remoteMappingImportInvalid =>
      'फ़ाइल में केवल मान्य Webhook URL होना चाहिए: HTTPS या स्थानीय HTTP, बिना कमांड या विवरण के।';

  @override
  String get remoteMappingImportFailed =>
      'पढ़ी नहीं जा सकी। 64 KB तक की उपलब्ध UTF-8 टेक्स्ट फ़ाइल चुनें।';

  @override
  String get vpnTitle => 'VPN';

  @override
  String get vpnSettings => 'VPN सेटिंग';

  @override
  String get vpnApp => 'VPN ऐप';

  @override
  String get vpnAutomatic => 'अपने आप';

  @override
  String get vpnNone => 'चुना नहीं गया';

  @override
  String get vpnProfile => 'VPN प्रोफ़ाइल';

  @override
  String get vpnOnlyActive => 'केवल कनेक्ट होने पर दिखाएँ';

  @override
  String get vpnShowName => 'ऐप का नाम दिखाएँ';

  @override
  String get vpnColor => 'कनेक्शन को रंग से दिखाएँ';

  @override
  String get vpnNotify => 'कमांड के नतीजे की सूचना दें';

  @override
  String get vpnConnected => 'VPN कनेक्ट है';

  @override
  String get vpnDisconnected => 'VPN डिस्कनेक्ट है';

  @override
  String get vpnUnknown => 'VPN की स्थिति उपलब्ध नहीं है';

  @override
  String get vpnConnect => 'कनेक्ट करें';

  @override
  String get vpnDisconnect => 'डिस्कनेक्ट करें';

  @override
  String get vpnOpenApp => 'VPN ऐप खोलें';

  @override
  String get vpnAndroidSettings => 'Android VPN सेटिंग';

  @override
  String get vpnAllowControl => 'VPN नियंत्रण की अनुमति दें';

  @override
  String get vpnFailed => 'VPN कार्रवाई विफल';

  @override
  String get vpnUnsupported =>
      'यह क्लाइंट सीधे नियंत्रण का समर्थन नहीं करता। आप ऐप खोल सकते हैं।';

  @override
  String get vpnOther =>
      'कोई दूसरा या अज्ञात VPN कनेक्ट है। नियंत्रण उपलब्ध नहीं है।';

  @override
  String get vpnStartup => 'डिवाइस शुरू होने पर VPN';

  @override
  String get vpnPending => 'VPN कनेक्शन की प्रतीक्षा है';

  @override
  String get vpnHelp =>
      'अपने आप चुनने पर सक्रिय VPN पहचाना जाता है और दोबारा कनेक्ट करने के लिए याद रखा जाता है। ऐप और प्रोफ़ाइल की पहचान के लिए स्थानीय ADB कनेक्शन चाहिए। AmneziaWG और WireGuard में सीधे नियंत्रण के लिए अनुमति और क्लाइंट में रिमोट कंट्रोल चालू होना चाहिए। Happ और MantaRay क्लाइंट में चुनी गई प्रोफ़ाइल का उपयोग करते हैं।';

  @override
  String get vpnProfileHelp =>
      'VPN ऐप का सटीक प्रोफ़ाइल नाम लिखें: अधिकतम 15 लैटिन अक्षर, अंक और _ = + . - चिह्न। मैन्युअल कनेक्शन पर उपलब्ध होने पर नाम अपने आप पहचाना जाता है।';

  @override
  String get vpnStartupHelp =>
      'VPN सामान्य स्टार्टअप कार्रवाइयों के अतिरिक्त शुरू होता है। पहले प्रोफ़ाइल और अनुमतियाँ सेट करें। नेटवर्क की प्रतीक्षा सीमित है और सक्रिय VPN बदला नहीं जाता। जागने की पहचान केवल लॉन्चर की प्रक्रिया चलने पर होती है।';

  @override
  String get vpnStartupMethod => 'VPN शुरू करने का तरीका';

  @override
  String get vpnStartupClient => 'VPN ऐप के ज़रिए';

  @override
  String get vpnStartupAlwaysOn => 'Android हमेशा चालू VPN';

  @override
  String get vpnAlwaysOnManaged =>
      'यह VPN Android के हमेशा चालू मोड से नियंत्रित है। इसे स्टार्टअप या Android सेटिंग में बंद करें।';

  @override
  String get vpnRestartRequired =>
      'सिस्टम मोड लागू करने के लिए डिवाइस रीस्टार्ट करें।';

  @override
  String get vpnAlwaysOnHelp =>
      'स्थानीय TCP ADB से कॉन्फ़िगर किए गए क्लाइंट को हमेशा चालू VPN बनाता है। डिवाइस रीस्टार्ट होने पर Android चयन लागू करता है। VPN के बिना कनेक्शन रोकने की सेटिंग न चालू होती है न बदलती है। मोड छोड़ने पर सिस्टम का पिछला चयन बहाल होता है।';

  @override
  String get vpnClientConfirmation =>
      'MantaRay विंडो में कमांड की पुष्टि करें।';

  @override
  String get informationTapAction => 'ब्लॉक दबाने पर';

  @override
  String get informationShowBoth => 'मौसम और कैलेंडर';

  @override
  String get weatherTextFormat => 'मौसम के टेक्स्ट का फ़ॉर्मैट';

  @override
  String get weatherTextTemperature => 'तापमान';

  @override
  String get weatherTextApparent => 'महसूस होने वाला तापमान';

  @override
  String get weatherTextConditions => 'मौसम की स्थिति';

  @override
  String get weatherTextHumidity => 'नमी';

  @override
  String get weatherTextLow => 'आज का न्यूनतम';

  @override
  String get weatherTextHigh => 'आज का अधिकतम';

  @override
  String get weatherTextLiteral => 'अपना टेक्स्ट';

  @override
  String get weatherTextNewline => 'नई पंक्ति';

  @override
  String get weatherTextBefore => 'ब्लॉक से पहले';

  @override
  String get weatherTextAfter => 'ब्लॉक के बाद';

  @override
  String get weatherTextYourFormat => 'आपका फ़ॉर्मैट';

  @override
  String get weatherTextAdd => 'ब्लॉक जोड़ें';

  @override
  String get weatherTextMoveEarlier => 'पहले ले जाएँ';

  @override
  String get weatherTextMoveLater => 'बाद में ले जाएँ';

  @override
  String get weatherTextHelp =>
      'पाठ और घुंघराले कोष्ठकों में संकेत लिखें या बटनों से कर्सर पर जोड़ें। बड़े और छोटे अक्षर समान हैं। डेटा न होने पर मान के आसपास के साधारण कोष्ठक भी छिप जाते हैं। साधारण घुंघराले कोष्ठक दो बार लिखें। एक पंक्ति विराम की अनुमति है। आप अक्षर, अंक, स्पेस और कोई भी मुद्रण योग्य चिह्न लिख सकते हैं, जैसे: () [] / : ; + − ° % ·.';

  @override
  String get weatherTextSaveError =>
      'मौसम के टेक्स्ट का फ़ॉर्मैट सहेजा नहीं जा सका।';

  @override
  String get weatherTextSampleCity => 'नई दिल्ली';

  @override
  String weatherTextMetersPerSecond(String speed) {
    return '$speed मी/से';
  }

  @override
  String weatherFeelsLike(String temperature) {
    return '$temperature जैसा महसूस होता है';
  }

  @override
  String get weatherForecastTitle => 'मौसम पूर्वानुमान';

  @override
  String get weatherForecastPeriod => 'पूर्वानुमान अवधि';

  @override
  String weatherForecastDays(int days) {
    return '$days दिन';
  }

  @override
  String get weatherForecastView => 'पूर्वानुमान दृश्य';

  @override
  String get weatherForecastCards => 'छोटे कार्ड';

  @override
  String get weatherForecastList => 'विस्तृत सूची';

  @override
  String weatherForecastAvailable(int available, int requested) {
    return 'उपलब्ध दिन: $requested में से $available';
  }

  @override
  String get weatherForecastTvTime =>
      'पूर्वानुमान की तारीखें डिवाइस के समय के अनुसार';

  @override
  String get weatherClear => 'साफ़';

  @override
  String get weatherCloudy => 'बादल';

  @override
  String get weatherFog => 'कोहरा';

  @override
  String get weatherWind => 'हवा';

  @override
  String get weatherPrecipitation => 'वर्षा';

  @override
  String get showVolume => 'वॉल्यूम दिखाएँ';

  @override
  String get remoteBatteryTitle => 'रिमोट की बैटरी';

  @override
  String remoteBatteryCurrent(int value) {
    return 'मौजूदा चार्ज: $value%';
  }

  @override
  String get remoteBatteryToday => 'आज से यह स्तर दर्ज हो रहा है';

  @override
  String remoteBatteryHeld(String duration) {
    return '$duration से चार्ज स्थिर है';
  }

  @override
  String remoteBatteryDropToday(int value) {
    return 'आज चार्ज $value% घटा';
  }

  @override
  String remoteBatteryDrop(int value, int days) {
    return 'पिछले $days दिनों में चार्ज $value% घटा';
  }

  @override
  String remoteBatteryWeekly(String rate) {
    return 'औसत खपत: प्रति सप्ताह $rate%';
  }

  @override
  String remoteBatteryEstimate(String duration) {
    return 'चार्ज समाप्त होने में लगभग $duration';
  }

  @override
  String remoteBatteryLast(int value, String date) {
    return 'पिछला माप: $value% · $date';
  }

  @override
  String get remoteBatteryHistory => 'चार्ज का इतिहास';

  @override
  String remoteBatteryDays(int n) {
    return '$n दिन';
  }

  @override
  String remoteBatteryWeeks(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n सप्ताह',
      one: '$n सप्ताह',
    );
    return '$_temp0';
  }

  @override
  String remoteBatteryMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n महीने',
      one: '$n महीना',
    );
    return '$_temp0';
  }

  @override
  String get remoteBatteryBluetoothPermission => 'ब्लूटूथ की अनुमति';

  @override
  String get remoteBatteryDevice => 'दिखाने के लिए डिवाइस';

  @override
  String get remoteBatteryBluetoothAddress => 'Bluetooth पता';

  @override
  String get remoteBatterySelectionFailed => 'डिवाइस नहीं चुना जा सका';

  @override
  String get remoteBatteryShowPercent => 'बैटरी प्रतिशत दिखाएँ';

  @override
  String get remoteBatteryColorLowCharge => 'कम बैटरी पर विजेट का रंग बदलें';

  @override
  String get remoteBatteryLowThreshold => 'कम बैटरी की सीमा';

  @override
  String get audioStatusTitle => 'वॉल्यूम और ऑडियो आउटपुट';

  @override
  String get audioOutputTv => 'स्पीकर';

  @override
  String get audioOutputHeadphones => 'हेडफ़ोन';

  @override
  String get audioOutputMultiple => 'एकाधिक';

  @override
  String get audioMuted => 'म्यूट';

  @override
  String get backgroundStartupTitle => 'बैकग्राउंड ऐप्स';

  @override
  String get backgroundStartupFailed => 'सेटिंग लोड या सेव नहीं हो सकीं';

  @override
  String get backgroundStartupRetry => 'फिर कोशिश करें';

  @override
  String get backgroundStartupEmpty => 'कोई उपयोगकर्ता ऐप नहीं';

  @override
  String get backgroundStartupUnavailable =>
      'बैकग्राउंड में शुरू करना उपलब्ध नहीं';

  @override
  String get backgroundStartupRequested => 'शुरू करने का अनुरोध किया गया';

  @override
  String get backgroundStartupHelp =>
      'डिवाइस बूट होने पर बैकग्राउंड में एक बार शुरू करने के लिए ऐप चुनें। CuteLauncher एक मिनट के अंदर खुलना चाहिए: इसे होम स्क्रीन बनाएँ या बूट पर शुरू करना चालू करें। ऐप होम के पीछे बारी-बारी शुरू होते हैं; चुनने से तुरंत शुरू नहीं होते। रिमोट का इस्तेमाल या लॉन्चर से बाहर जाना बाकी शुरुआत रद्द करता है। स्लीप से जागने पर दोबारा शुरू नहीं होते। असंगत ऐप नहीं चुने जा सकते। शुरू करने से ऐप की अंदरूनी सुविधाएँ चालू नहीं होतीं और लगातार चलने की गारंटी नहीं है। ऐप में अनुमतियाँ दें और बैकग्राउंड संचालन सेट करें। Android या डिवाइस फ़र्मवेयर इसे रोक सकता है। चयन केवल इस डिवाइस पर रहता है।';

  @override
  String get backgroundStartupToggle => 'बैकग्राउंड में अपने आप शुरू करें';

  @override
  String get systemWidgetSettings => 'सिस्टम विजेट सेटिंग';

  @override
  String get systemShowCpu => 'पैनल में CPU दिखाएँ';

  @override
  String get systemShowRam => 'पैनल में RAM दिखाएँ';

  @override
  String get systemStorage => 'स्टोरेज: उपलब्ध / कुल';

  @override
  String get systemUptime => 'चालू रहने का समय (घंटे:मिनट)';

  @override
  String get systemShowTemperature => 'पैनल में CPU का तापमान दिखाएँ';

  @override
  String get systemTemperature => 'CPU का तापमान';

  @override
  String get systemAvailable => 'उपलब्ध RAM';

  @override
  String get systemHistory => 'पिछला घंटा · औसत और अधिकतम';

  @override
  String get systemNow => 'अभी';

  @override
  String get systemHourAgo => '−60 मिनट';

  @override
  String get systemUpdateInterval => 'अपडेट अंतराल';

  @override
  String get systemWidgetHelp =>
      'पैनल दिखाई देने पर रीडिंग चुने गए 1–10 सेकंड के अंतराल पर अपडेट होती हैं (डिफ़ॉल्ट 5)। ग्राफ़ हर मिनट का औसत और अधिकतम दिखाते हैं। अन्य ऐप, स्लीप और रीडिंग की त्रुटियों के समय अंतराल रहता है। इतिहास मेमोरी में रहता है और लॉन्चर प्रक्रिया फिर शुरू होने पर मिट जाता है। CPU और तापमान फ़र्मवेयर पर निर्भर हैं। केवल आइकन दिखाने के लिए पैनल के सभी मान बंद करें।';

  @override
  String get slideshowBrowseFolders => 'फ़ोल्डर ब्राउज़ करें';

  @override
  String get slideshowEnterFolderPath => 'फ़ोल्डर पथ दर्ज करें';

  @override
  String get slideshowSystemPicker => 'बाहरी फ़ाइल ब्राउज़र में चुनें';

  @override
  String get slideshowFolderPath => 'फ़ोल्डर पथ';

  @override
  String get slideshowUseFolder => 'इस फ़ोल्डर का उपयोग करें';

  @override
  String get slideshowParentFolder => 'ऊपरी फ़ोल्डर';

  @override
  String get slideshowStoragePermission =>
      'अंतर्निहित फ़ाइल ब्राउज़र का उपयोग करने के लिए Android सेटिंग में फ़ाइलों की पहुँच की अनुमति दें।';

  @override
  String get slideshowPickerUnavailable =>
      'इस डिवाइस पर फ़ोल्डर चयनकर्ता नहीं है। अंतर्निहित ब्राउज़र इस्तेमाल करें या पथ दर्ज करें।';

  @override
  String get slideshowFolderUnavailable =>
      'फ़ोल्डर उपलब्ध नहीं है। पथ, स्टोरेज कनेक्शन और फ़ाइल ऐक्सेस अनुमति जाँचें।';

  @override
  String get slideshowStorageHelp =>
      'अंतर्निहित ब्राउज़र डिवाइस और जुड़े स्टोरेज के फ़ोल्डर पढ़ता है। Android 11 या नए पर सभी फ़ाइलों का ऐक्सेस और Android 9–10 पर स्टोरेज ऐक्सेस दें। /storage/emulated/0/Pictures जैसा पथ भी दर्ज कर सकते हैं। फ़ाइलें बदली नहीं जातीं।';

  @override
  String get fileBrowserTitle => 'फ़ाइल चुनें';

  @override
  String get filePickerChoose => 'फ़ाइल ब्राउज़र चुनें';

  @override
  String get filePickerSystem => 'बाहरी फ़ाइल ब्राउज़र';

  @override
  String get filePickerBuiltIn => 'अंतर्निहित फ़ाइल ब्राउज़र';

  @override
  String get fileBrowserEmpty => 'दिखाने के लिए कोई आइटम नहीं';

  @override
  String get fileBrowserUnavailable =>
      'यह स्थान नहीं खोला जा सका। पहुँच जाँचें और फिर से प्रयास करें।';

  @override
  String get networkAndVpnGroup => 'नेटवर्क और VPN';

  @override
  String get soundAndInputsGroup => 'ध्वनि और इनपुट';

  @override
  String get timerAndNightModeGroup => 'टाइमर और नाइट मोड';

  @override
  String get systemSettingsGroup => 'सिस्टम सेटिंग';

  @override
  String get appChannelsTitle => 'ऐप फ़ीड';

  @override
  String get appChannelsHelp =>
      'अधिकतम 16 फ़ीड चुनें। उपलब्धता ऐप द्वारा प्रकाशित चैनलों और डिवाइस फ़र्मवेयर पर निर्भर है। खाली फ़ीड छिपी रहती हैं। चयन इसी डिवाइस पर सहेजा जाता है।';

  @override
  String get appChannelsUnavailable =>
      'फ़ीड नहीं पढ़ी जा सकीं। टीवी कार्यक्रमों की अनुमति जाँचें।';

  @override
  String get appChannelsEmpty => 'कोई ऐप फ़ीड उपलब्ध नहीं है।';

  @override
  String get appChannelsLaunchFailed => 'यह सामग्री नहीं खोली जा सकी।';

  @override
  String get appChannelsSaveFailed =>
      'चयन सहेजा नहीं जा सका। अधिकतम 16 फ़ीड चुनें।';

  @override
  String get sectionDeleteConfirm =>
      'यह अनुभाग हटाएँ? इंस्टॉल किए गए ऐप बने रहेंगे।';

  @override
  String get sectionDeleteFailed =>
      'अनुभाग हटाया नहीं जा सका। फिर से कोशिश करें।';

  @override
  String get appChannelsAccess => 'ऐप फ़ीड की अनुमति';

  @override
  String get appChannelsMissing => 'फ़ीड उपलब्ध नहीं है';

  @override
  String get wallpaperRefresh => 'वॉलपेपर अपडेट करें';

  @override
  String get quickActionsTitle => 'त्वरित कार्रवाइयाँ';

  @override
  String get quickActionsSettings => 'त्वरित कार्रवाई की सेटिंग';

  @override
  String get quickActionsEmpty => 'मेनू की सेटिंग में कमांड चुनें।';

  @override
  String get quickActionsWallpaperUnavailable =>
      'इस पृष्ठभूमि को मैन्युअल रूप से नहीं बदला जा सकता।';

  @override
  String get quickActionsWallpaperFailed => 'वॉलपेपर अपडेट नहीं हो सका।';

  @override
  String get quickActionsSleep => 'स्लीप';

  @override
  String get quickActionsShutdownConfirm => 'डिवाइस को पूरी तरह बंद करें?';

  @override
  String get quickActionsScreensaverUnavailable =>
      'स्क्रीनसेवर शुरू नहीं किया जा सकता।';

  @override
  String get quickActionsPowerHelp =>
      'स्लीप के लिए CuteLauncher की सुलभता सेवा या लोकल ADB चाहिए। डिवाइस बंद या रीस्टार्ट करने के लिए लोकल ADB चाहिए।';

  @override
  String get wallpaperDimmingHelp =>
      '100% मूल अँधेरेपन को बनाए रखता है; 200% उसे दोगुना करता है। यह काली परत की अपारदर्शिता नहीं है।';

  @override
  String get resetLauncherSettings => 'सभी सेटिंग रीसेट करें';

  @override
  String get resetLauncherSettingsConfirmation =>
      'CuteLauncher की सभी सेटिंग और स्थानीय डेटा मिट जाएँगे: अनुभाग, पसंदीदा, रिमोट मैपिंग, कनेक्शन और ऐप के संग्रहण की फ़ाइलें। CuteLauncher बंद हो जाएगा और अगली बार नई स्थापना की तरह खुलेगा। पहुँच की अनुमति फिर देनी होगी। CuteLauncher के संग्रहण से बाहर की फ़ाइलें और दूसरे ऐप रखे जाएँगे।';

  @override
  String get resetLauncherSettingsError =>
      'सेटिंग रीसेट पूरी नहीं हो सकी। फिर से कोशिश करें।';

  @override
  String get fileBrowserCurrentFolder => 'वर्तमान फ़ोल्डर';

  @override
  String get fileBrowserFileName => 'फ़ाइल का नाम';

  @override
  String get fileBrowserNoFolders => 'कोई सबफ़ोल्डर नहीं';

  @override
  String get fileBrowserNoFiles => 'कोई उपयुक्त फ़ाइल नहीं';

  @override
  String get fileBrowserPartial => 'फ़ोल्डर का केवल कुछ हिस्सा दिखाया गया है';

  @override
  String get fileBrowserReadNameHint => '← ऊपर का फ़ोल्डर · → पूरा नाम';

  @override
  String fileBrowserSavedTo(String path) {
    return 'सहेजा गया: $path';
  }

  @override
  String get backupDriveConnect => 'Google Drive कनेक्ट करें';

  @override
  String get discardChangesTitle => 'बदलाव छोड़ें?';

  @override
  String get discardChangesMessage => 'सहेजे नहीं गए बदलाव खो जाएँगे।';

  @override
  String get backgroundFileUnavailable => 'फ़ाइल उपलब्ध नहीं है';

  @override
  String get backupLastSuccess => 'अंतिम सफल कार्रवाई:';

  @override
  String get informationObjectPlacement => 'स्थान';

  @override
  String get informationPlacement => 'ब्लॉक का स्थान';

  @override
  String get informationOnBackground => 'वॉलपेपर पर';

  @override
  String get informationBackgroundPosition => 'ब्लॉक की स्थिति';

  @override
  String get informationBackgroundOffset => 'क्षैतिज खिसकाव';

  @override
  String get informationBackgroundResetOffset => 'खिसकाव रीसेट करें';

  @override
  String get informationBackgroundContentAlignment => 'ब्लॉक के भीतर संरेखण';

  @override
  String get informationBackgroundHelp =>
      'घड़ी, तारीख और मौसम के लिए अलग-अलग ऊपरी पैनल, वॉलपेपर या छिपा हुआ चुनें। वॉलपेपर के तत्व दबाने पर प्रतिक्रिया नहीं देते और टाइलों को नहीं खिसकाते। त्वरित सेटिंग्स स्वतंत्र रहती हैं। दोनों विकल्प पूरे पृष्ठभूमि खंड पर लागू होते हैं: समय, तारीख और मौसम। पहला पहाड़ों से ढकना हटाता है; दूसरा खंड को बादलों, वर्षा और कोहरे के आगे रखता है।';

  @override
  String get informationAboveLandscape => 'परिदृश्य के आगे';

  @override
  String get informationAboveWeather => 'मौसम प्रभावों के आगे';

  @override
  String get informationTime => 'घड़ी';

  @override
  String get informationDate => 'तारीख';

  @override
  String get backgroundInformationAppearance => 'वॉलपेपर पर रूप';

  @override
  String onlineWallpaperFailureStage(String stage) {
    String _temp0 = intl.Intl.selectLogic(stage, {
      'initialize': 'स्टोरेज तैयार करना',
      'metadata': 'स्रोत से अनुरोध',
      'download': 'चित्र डाउनलोड',
      'validation': 'चित्र जाँच',
      'save': 'वॉलपेपर सहेजना',
      'other': 'वॉलपेपर सहेजना',
    });
    return '$_temp0';
  }

  @override
  String onlineWallpaperFailureReason(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'dns': 'सर्वर का पता नहीं मिल सका (DNS)।',
      'connection': 'सर्वर से कनेक्शन स्थापित या बनाए नहीं रखा जा सका।',
      'tls': 'सुरक्षित कनेक्शन या प्रमाणपत्र में त्रुटि (TLS)।',
      'timeout': 'अनुरोध का समय समाप्त हो गया।',
      'http': 'सर्वर ने त्रुटि लौटाई।',
      'redirect': 'अमान्य रीडायरेक्ट या बहुत अधिक रीडायरेक्ट।',
      'insecureUrl': 'असुरक्षित URL: बिना लॉगिन विवरण वाला HTTPS आवश्यक है।',
      'tooLarge': 'प्रतिक्रिया आकार सीमा से अधिक है।',
      'dimensions': 'चित्र के आयाम सीमा से अधिक हैं।',
      'invalidResponse': 'स्रोत ने अमान्य डेटा लौटाया।',
      'noImage': 'स्रोत ने कोई नया उपयुक्त चित्र नहीं लौटाया।',
      'invalidImage': 'फ़ाइल खराब है या चित्र प्रारूप समर्थित नहीं है।',
      'storage': 'वॉलपेपर फ़ाइलें पढ़ी या लिखी नहीं जा सकीं।',
      'unknown': 'अज्ञात त्रुटि।',
      'other': 'अज्ञात त्रुटि।',
    });
    return '$_temp0';
  }

  @override
  String get informationPanelAppearance => 'पैनल का रूप';

  @override
  String get informationData => 'प्रारूप और डेटा';

  @override
  String get informationGroupingMinimum => 'कम से कम दो तत्व आवश्यक हैं';

  @override
  String get screenshotSceneMode => 'स्क्रीनशॉट मोड';

  @override
  String get screenshotSceneHour => 'घंटे';

  @override
  String get screenshotSceneMinute => 'मिनट';

  @override
  String get screenshotSceneHelp =>
      'दृश्य और पृष्ठभूमि की घड़ी का समय तथा दृश्य का मौसम सेट करता है। सेटिंग बंद करने के बाद भी सक्रिय रहता है। सिस्टम समय, मौसम डेटा और सहेजी गई सेटिंग नहीं बदलतीं। इस बिल्ड को पुनः शुरू करने पर: 16:00, बादल।';

  @override
  String get autoLaunchWaitForInternet => 'इंटरनेट की प्रतीक्षा करें';

  @override
  String get autoLaunchWaitForInternetHelp =>
      'विलंब के बाद, इंटरनेट पहुँच की पुष्टि के लिए 60 सेकंड तक प्रतीक्षा करें, फिर ऐप खोलें। रिमोट का उपयोग करने या होम छोड़ने पर लॉन्च रद्द हो जाता है।';

  @override
  String get remoteMappingIgnore => 'बटन को अनदेखा करें';

  @override
  String get remoteMappingBlackScreen => 'Black Screen टॉगल करें';

  @override
  String get remoteMappingToggleNightMode => 'नाइट मोड चालू या बंद करें';

  @override
  String get remoteMappingToggleDiagnostics => 'विस्तृत निदान (शुरू/बंद करें)';

  @override
  String get remoteMappingUpdateLauncher => 'लॉन्चर अपडेट करें';

  @override
  String remoteMappingUpdateFound(String version) {
    return 'अपडेट $version उपलब्ध है। इंस्टॉल करने के लिए फिर से दबाएँ।';
  }

  @override
  String get remoteMappingScreenshot => 'स्क्रीनशॉट लें';

  @override
  String get remoteMappingBlackOverlay => 'काली स्क्रीन';

  @override
  String get remoteMappingBlackOverlayHelp =>
      'तस्वीर छिपाने के लिए एक बार दबाएँ। उसे वापस लाने के लिए फिर से दबाएँ या वापस बटन दबाएँ। डिवाइस चालू रहता है।';

  @override
  String get remoteMappingTclScreenOff => 'TCL स्क्रीन बंद करें';

  @override
  String get remoteMappingTclScreenOffHelp =>
      'संगत TCL टीवी पर सिर्फ़ ऑडियो मोड चालू करता है। अगर Android इसे चालू करने से रोके, तो स्थानीय ADB कनेक्शन चाहिए।';

  @override
  String get remoteMappingBlackScreenHelp =>
      'काली स्क्रीन दिखाने के लिए एक बार और छिपाने के लिए दोबारा दबाएँ। इसके लिए jApp के Black Screen का सशुल्क संस्करण और अन्य ऐप्लिकेशन के ऊपर दिखाने की अनुमति चाहिए।';

  @override
  String get adbHomeDependencyProtected =>
      'बंद करना अवरुद्ध है: सिस्टम फ़ंक्शन की निर्भरता मिली या उसकी जाँच नहीं हो सकी। विवरण के लिए निदान देखें।';

  @override
  String get cleanerOperationResultTitle => 'पिछली कार्रवाई का परिणाम';

  @override
  String get cleanerUnchanged => 'कोई बदलाव नहीं';

  @override
  String get cleanerNotAttempted => 'प्रयास नहीं किया गया';

  @override
  String get cleanerPackageMissing => 'ऐप मौजूद नहीं है';

  @override
  String get cleanerReadFailed => 'स्थिति पढ़ी नहीं जा सकी';

  @override
  String get cleanerJournalFailed => 'पुनर्प्राप्ति लॉग सहेजा नहीं जा सका';

  @override
  String get cleanerCommandFailed => 'कमांड विफल हुई';

  @override
  String get cleanerVerificationFailed => 'नई स्थिति की पुष्टि नहीं हुई';

  @override
  String get inputsCecStateOnly => 'HDMI स्थिति केवल CEC से';

  @override
  String get inputsCecStateOnlyHelp =>
      'फ़र्मवेयर पोर्ट की गलत स्थिति बताए तो सक्षम करें। केवल CEC डेटा इस्तेमाल होगा; इसके बिना स्थिति अज्ञात रहेगी। सभी इनपुट सूची में बने रहेंगे।';

  @override
  String get backgroundInformationOrderHint =>
      'OK या ◄ / ► — स्थान बदलना शुरू या समाप्त करें; ▲ / ▼ — ऊपर से नीचे का क्रम बदलें; वापस — समाप्त करें।';

  @override
  String get homeStyleNeedsSectionBackground =>
      'अनुभाग की पृष्ठभूमि का रंग चुनें।';

  @override
  String get updateWrongPackage =>
      'यह APK किसी अन्य ऐप के लिए है। आधिकारिक स्रोत से CuteLauncher अपडेट डाउनलोड करें।';

  @override
  String get updateNotNewer =>
      'डाउनलोड किए गए APK का बिल्ड समान या पुराना है। केवल नया बिल्ड इंस्टॉल किया जा सकता है।';

  @override
  String get updateSignersUnavailable =>
      'Android ने इंस्टॉल किए गए ऐप या APK के प्रमाणपत्र नहीं दिए। हस्ताक्षर की जाँच नहीं हो सकी; इंस्टॉलेशन रोक दिया गया है।';

  @override
  String get updateSignatureMismatch =>
      'APK का हस्ताक्षर इंस्टॉल किए गए CuteLauncher से अलग है। अपडेट रोक दिया गया है। डेवलपर को बताएँ कि वर्तमान संस्करण कहाँ से लिया था।';

  @override
  String get updateInvalidFile =>
      'Android APK नहीं पढ़ सका: फ़ाइल गायब है, खाली है, बहुत बड़ी है या पहचानी नहीं गई। अपडेट फिर से डाउनलोड करें।';

  @override
  String get updateWhatsNew => 'नया क्या है';

  @override
  String get updateNotesUnavailable => 'अपडेट की जानकारी उपलब्ध नहीं है।';

  @override
  String get updateVerificationFailed =>
      'APK की जाँच में त्रुटि हुई। इंस्टॉलेशन रोक दिया गया है। फिर कोशिश करें; त्रुटि दोहराने पर डेवलपर को निदान रिपोर्ट भेजें।';

  @override
  String get updateChecking => 'अपडेट की जाँच हो रही है…';

  @override
  String updateDownloading(int percent) {
    return 'अपडेट डाउनलोड हो रहा है… $percent%';
  }

  @override
  String get updateVerifying => 'अपडेट फ़ाइल की जाँच हो रही है…';

  @override
  String get updateReady => 'अपडेट इंस्टॉल करने के लिए तैयार है';

  @override
  String get feedFormat => 'कवर का प्रारूप';

  @override
  String get feedFormatAuto => 'स्वचालित';

  @override
  String get feedFormatLandscape => 'क्षैतिज';

  @override
  String get feedFormatPortrait => 'लंबवत';

  @override
  String get feedFormatHelp =>
      'स्वचालित मोड ऐप के डेटा या पहले तीन लोड किए गए कवर से हर फ़ीड का एक प्रारूप चुनकर इस डिवाइस पर याद रखता है। बराबरी पर क्षैतिज चुना जाता है। अन्य अनुपात पृष्ठभूमि पर पूरे दिखते हैं। आप प्रारूप मैन्युअल रूप से चुन सकते हैं।';

  @override
  String get networkSpeedTitle => 'नेटवर्क गति';

  @override
  String get networkSpeedSettings => 'नेटवर्क गति सेटिंग';

  @override
  String get networkSpeedInterval => 'अपडेट अंतराल';

  @override
  String get networkSpeedHelp =>
      'डिवाइस के नेटवर्क इंटरफ़ेस पर औसत प्राप्ति और प्रेषण दर। यह वर्तमान ट्रैफ़िक है, कनेक्शन गति परीक्षण नहीं। विजेट छिपने पर, पृष्ठभूमि में या स्क्रीन बंद होने पर रीडिंग रुक जाती हैं। माप फिर शुरू होने पर नई रीडिंग मिलने तक पिछली रीडिंग दिखती रहती है।';

  @override
  String networkSpeedUnit(String unit) {
    return '$unit/से';
  }

  @override
  String get customDateFormat => 'कस्टम प्रारूप';

  @override
  String get customDateFormatError =>
      'सहायता में दिए दिनांक चिह्नों का उपयोग करें। पाठ को एकल उद्धरण चिह्नों में रखें और उन्हें बंद करें।';

  @override
  String get customDateFormatHelp =>
      'd / dd — दिन\nM / MM — महीने की संख्या\nMMM / MMMM — महीने का छोटा / पूरा नाम\nEEE / EEEE — सप्ताह के दिन का छोटा / पूरा नाम\nyy / yyyy — वर्ष\nL…LLLL — स्वतंत्र महीने का नाम\nD…DDD — वर्ष का दिन; G — युग\nविभाजक: रिक्त स्थान, . / - ,\nपाठ: \'दिनांक:\'; एक उद्धरण: \'\'\nबड़े और छोटे अक्षर अलग हैं। समय चिह्न समर्थित नहीं हैं।\nउदाहरण: EEEE, d. MMMM yyyy';

  @override
  String get apodWallpaper => 'NASA APOD — दिन की खगोलीय तस्वीर';

  @override
  String get apodWallpaperHint =>
      'NASA APOD की दैनिक तस्वीर। वीडियो वाले दिन हाल की तस्वीर उपयोग होती है। आकार और अनुपात अलग-अलग होते हैं। लेखक और प्रकाशन का लिंक यहाँ दिखते हैं। तस्वीरें संबंधित अधिकार धारकों की हैं।';

  @override
  String get backupDriveClientImport => 'JSON से Client ID और Secret आयात करें';

  @override
  String get backupDriveClientImported =>
      'क्लाइंट विवरण आयात हो गए। Google Drive कनेक्ट करें।';

  @override
  String get backupDriveClientImportFailed =>
      'क्लाइंट विवरण आयात नहीं हुए। TVs and Limited Input devices के लिए 64 KiB तक की Google Cloud JSON फ़ाइल चुनें।';

  @override
  String get dateFormatPreview => 'पूर्वावलोकन';

  @override
  String get backupDriveConnectionStatus => 'Google Drive कनेक्शन की स्थिति';

  @override
  String get backupDriveReconnect => 'Google Drive फिर से कनेक्ट करें';

  @override
  String get syncFilesEmpty => 'अभी कोई सिंक फ़ाइल नहीं है';

  @override
  String get syncFilesLoadFailed =>
      'सिंक फ़ाइलें लोड नहीं हो सकीं। स्टोरेज की अनुमति जाँचें।';

  @override
  String get backupSyncNow => 'अभी सिंक करें';

  @override
  String get backupSyncAutomatic => 'अपने आप सिंक करें';

  @override
  String get backupLastSync => 'पिछला सिंक';

  @override
  String get backupNotSynced => 'अभी तक सिंक नहीं हुआ';

  @override
  String get backupFileTitle => 'बैकअप फ़ाइल';

  @override
  String get backupSyncRefresh => 'रीफ़्रेश करें';

  @override
  String get backupSyncRefreshFailed =>
      'सेटिंग सिंक नहीं हो सकीं। स्टोरेज का ऐक्सेस जाँचें और फिर कोशिश करें।';

  @override
  String get backupThisTv => 'यह डिवाइस';

  @override
  String get backupOtherTv => 'दूसरा डिवाइस';

  @override
  String get backupTvUnknown => 'अज्ञात डिवाइस';

  @override
  String get panelTooltips => 'सभी पैनल में टूलटिप दिखाएँ';

  @override
  String get networkStorageTitle => 'नेटवर्क स्टोरेज';

  @override
  String get usbStorageTitle => 'USB ड्राइव';

  @override
  String get storageScreenUnavailable => 'स्टोरेज सेटिंग उपलब्ध नहीं हैं।';

  @override
  String get appSections => 'ऐप के अनुभाग';

  @override
  String get noAppSections => 'यह ऐप किसी अनुभाग में नहीं है।';

  @override
  String get volumeWidgetSettings => 'वॉल्यूम सेटिंग';

  @override
  String get volumeWidgetContent => 'विजेट की सामग्री';

  @override
  String get volumeWidgetContentBoth => 'वॉल्यूम और ऑडियो आउटपुट';

  @override
  String get volumeWidgetContentVolume => 'केवल वॉल्यूम';

  @override
  String get volumeWidgetContentOutput => 'केवल ऑडियो आउटपुट';

  @override
  String get volumeUpdateInterval => 'अपडेट अंतराल';

  @override
  String get showVolumeOverlay => 'ऐप्लिकेशन के ऊपर वॉल्यूम दिखाएँ';

  @override
  String get volumeOverlayHelp =>
      'इसके लिए CuteLauncher की सुलभता सेवा चालू होनी चाहिए।';

  @override
  String get clockHoursColor => 'घंटों का रंग';

  @override
  String get clockMinutesColor => 'मिनटों का रंग';

  @override
  String get clockColorMode => 'घड़ी का रंग मोड';

  @override
  String get clockSingleColor => 'घड़ी का एक रंग';

  @override
  String get clockSplitColors => 'घड़ी के अलग-अलग रंग';

  @override
  String get clockShowColon => 'कोलन दिखाएँ';

  @override
  String get appLaunchGroup => 'लॉन्च';

  @override
  String get applicationInfoSettings => 'ऐप जानकारी की सेटिंग';

  @override
  String get applicationInfoCheckOnOpen => 'खोलने पर स्थिति जाँचें';

  @override
  String get applicationInfoButtonsHint =>
      'OK — दिखाएँ या छिपाएँ · ◄ / ► — जगह बदलें';

  @override
  String get applicationInfoMovingHint =>
      '▲ / ▼ — जगह बदलें · OK या वापस — पूरा करें';

  @override
  String get applicationInfoProcessHelp =>
      'लॉन्चर खोलने पर एक बार स्थिति जाँच सकता है। रोकें और फिर से शुरू करें तभी दिखते हैं जब ऐप चल रहा हो। इन कार्रवाइयों के लिए मैन्युअल जाँच दिखाएँ या खोलने पर जाँच चालू करें।';

  @override
  String get applicationInfoNoActions => 'दिखाने के लिए कोई कार्रवाई नहीं है';

  @override
  String get appManagementGroup => 'ऐप प्रबंधित करें';

  @override
  String get appCheckProcess => 'स्थिति जाँचें';

  @override
  String get appProcessNotChecked => 'स्थिति की जाँच नहीं हुई';

  @override
  String get appProcessRunning => 'चल रहा है';

  @override
  String get appProcessStopped => 'नहीं चल रहा है';

  @override
  String get weatherCustomServer => 'अपना सर्वर (Open-Meteo)';

  @override
  String get widgetsSettingsTitle => 'विजेट की सेटिंग';

  @override
  String get widgetSettings => 'विजेट सेटिंग';

  @override
  String get weatherServerUrlImport => 'फ़ाइल से पता आयात करें';

  @override
  String get weatherServerUrlImportError =>
      'आयात विफल: अधिकतम 4 KB की UTF-8 टेक्स्ट फ़ाइल चुनें जिसमें केवल सर्वर का मूल HTTPS पता हो।';

  @override
  String get weatherImportReadError =>
      'आयात फ़ाइल पढ़ी नहीं जा सकी। फ़ाइल की पहुँच जाँचें।';

  @override
  String get weatherImportEncodingError =>
      'आयात विफल: फ़ाइल UTF-8 में नहीं है।';

  @override
  String get weatherImportTooLargeError => 'आयात विफल: फ़ाइल 4 KB से बड़ी है।';

  @override
  String get weatherImportSaveError =>
      'मान सहेजा नहीं जा सका। इसे फिर से दर्ज करें या आयात करें।';

  @override
  String get weatherTokenInvalid => 'टोकन का फ़ॉर्मैट अमान्य है।';

  @override
  String get weatherServerUrl => 'सर्वर का HTTPS पता';

  @override
  String get weatherServerUrlHint =>
      'बिना /v1/forecast, लॉगिन जानकारी, क्वेरी या फ़्रैगमेंट के मूल HTTPS पता डालें।';

  @override
  String get weatherServerCoordinates => 'निर्देशांक डालें';

  @override
  String get weatherServerCoordinatesHint =>
      'अक्षांश और देशांतर को अल्पविराम से अलग करें और दशमलव बिंदु का उपयोग करें। उदाहरण: 50.0, 30.0।';

  @override
  String get weatherIconPack => 'मौसम आइकन सेट';

  @override
  String get weatherIconSize => 'मौसम के आइकन का आकार';

  @override
  String get weatherIconsStandard => 'मानक';

  @override
  String get weatherIconsOutline => 'रूपरेखा';

  @override
  String get weatherIconsSolid => 'भरे हुए';

  @override
  String get weatherIconsDuotone => 'दो रंगों वाले';

  @override
  String get weatherIconsPixel => 'पिक्सेल';

  @override
  String get weatherTextColor => 'मौसम के टेक्स्ट का रंग';

  @override
  String get weatherIconColor => 'मौसम आइकन का रंग';

  @override
  String get weatherIconFollowsText => 'मौसम के टेक्स्ट जैसा';

  @override
  String get informationDateColor => 'तारीख का रंग';

  @override
  String get clockTextColor => 'घड़ी का रंग';

  @override
  String get weatherServerToken => 'Bearer टोकन (वैकल्पिक)';

  @override
  String get weatherServerTokenImport => 'फ़ाइल से टोकन आयात करें';

  @override
  String get weatherServerTokenImportError =>
      'आयात विफल: अधिकतम 4 केबी की UTF-8 टेक्स्ट फ़ाइल चुनें जिसमें केवल टोकन हो।';

  @override
  String get weatherCheckConnection => 'कनेक्शन जाँचें';

  @override
  String get weatherServerAccessError =>
      'सर्वर ने पहुँच अस्वीकार की। टोकन और सर्वर की अनुमतियाँ जाँचें।';

  @override
  String get weatherServerParametersError =>
      'सर्वर ने अनुरोध के पैरामीटर या निर्देशांक अस्वीकार किए।';

  @override
  String get informationComposition => 'ऑब्जेक्ट का प्रारूप';

  @override
  String get informationLayout => 'ब्लॉक लेआउट';

  @override
  String get informationPositionSize => 'स्थान और आकार';

  @override
  String get informationTypography => 'फ़ॉन्ट और अंक';

  @override
  String get informationColors => 'रंग और प्रभाव';

  @override
  String get informationLayers => 'पृष्ठभूमि की परतें';

  @override
  String get informationAvoidOverlap => 'सेटिंग से ब्लॉक न ढकें';

  @override
  String get weatherPresetBrief => 'संक्षिप्त';

  @override
  String get weatherPresetFeels => 'महसूस होने वाला';

  @override
  String get weatherPresetDetails => 'विस्तृत';

  @override
  String get informationAvoidOverlapHelp =>
      'पृष्ठभूमि संपादित करते समय सेटिंग अस्थायी रूप से उस ओर जाती है जहाँ ब्लॉक कम ढकता है। दोनों ओर जगह न होने पर अलग पूर्वावलोकन दिखता है। बाहर निकलने पर मेनू की सामान्य दिशा लौटती है।';

  @override
  String get informationProfileHelp =>
      'पैनल और पृष्ठभूमि के प्रारूप और रंग स्वतंत्र हैं। मौसम का स्रोत साझा है। त्वरित सेटिंग और पूर्वानुमान ऊपरी पैनल का रूप लेते हैं; त्वरित सेटिंग की दृश्यता और समूहन अलग रहते हैं।';

  @override
  String get weatherCompactLayout =>
      'तारीख के साथ एक ब्लॉक में मौसम का पंक्ति विराम रिक्त स्थान बन जाता है। सहेजा गया प्रारूप नहीं बदलता।';

  @override
  String get weatherFormatInvalid =>
      'मौसम का फ़ील्ड जोड़ें। अधिकतम 12 ब्लॉक, एक नई पंक्ति और हर टेक्स्ट फ़ील्ड में 60 अक्षर हो सकते हैं।';

  @override
  String get fileManagerPreference => 'फ़ाइलें चुनने का तरीका';

  @override
  String get fileManagerAsk => 'हर बार पूछें';

  @override
  String get fileManagerBuiltIn => 'अंतर्निहित';

  @override
  String get fileManagerExternal => 'बाहरी';

  @override
  String get fileBrowserStartFolder => 'प्रारंभिक फ़ोल्डर';

  @override
  String get fileBrowserStorage => 'डिवाइस संग्रहण';

  @override
  String get fileBrowserDownloads => 'डाउनलोड';

  @override
  String get fileBrowserLastFolder => 'पिछला खुला फ़ोल्डर';

  @override
  String get fileBrowserSort => 'इसके अनुसार क्रमबद्ध करें';

  @override
  String get fileBrowserSortName => 'नाम';

  @override
  String get fileBrowserSortDate => 'बदलाव की तारीख';

  @override
  String get fileBrowserSortSize => 'आकार';

  @override
  String get fileBrowserOrder => 'क्रम';

  @override
  String get fileBrowserAscending => 'आरोही';

  @override
  String get fileBrowserDescending => 'अवरोही';

  @override
  String get fileBrowserFoldersFirst => 'फ़ोल्डर हमेशा पहले';

  @override
  String get fileBrowserShowHidden => 'छिपी फ़ाइलें और फ़ोल्डर दिखाएँ';

  @override
  String get fileBrowserShowDetails => 'आकार और तारीख दिखाएँ';

  @override
  String get fileBrowserOptionsHelp =>
      'चुना हुआ फ़ोल्डर या चुनी हुई छवि का मूल फ़ोल्डर पहले खुलता है। हर क्रिया के लिए पिछला खुला फ़ोल्डर अलग याद रखा जाता है, रद्द करने के बाद भी। फ़ोल्डर उपलब्ध न होने पर डिवाइस संग्रहण या डाउनलोड खुलता है। फ़ोल्डर इतिहास केवल इसी डिवाइस पर रहता है।';

  @override
  String get fileBrowserSaveFailed =>
      'फ़ाइल ब्राउज़र की सेटिंग सहेजी नहीं जा सकीं।';

  @override
  String get settingsSectionStyle => 'समूहों का रूप';

  @override
  String get settingsSectionAccentBand => 'एक्सेंट पट्टी';

  @override
  String get settingsSectionSurface => 'साझा सतह';

  @override
  String get panelTextAndButtonsGroup => 'टेक्स्ट और बटन';

  @override
  String get settingsGroupScene => 'दृश्य';

  @override
  String get settingsGroupSky => 'आकाश और मौसम';

  @override
  String get settingsGroupAnimation => 'एनिमेशन और पूर्वावलोकन';

  @override
  String get settingsGroupSource => 'स्रोत';

  @override
  String get settingsGroupImageChange => 'चित्र बदलना';

  @override
  String get settingsGroupBrightness => 'चमक के स्तर';

  @override
  String get settingsGroupDisplay => 'प्रदर्शन';

  @override
  String get settingsGroupCredentials => 'कनेक्शन विवरण';

  @override
  String get settingsGroupClient => 'क्लाइंट पैरामीटर';

  @override
  String get settingsGroupAccount => 'खाता कनेक्शन';

  @override
  String get settingsGroupIndicators => 'संकेतक और संदेश';

  @override
  String get nightModePanelFill => 'चाँद के आइकन के लिए ऐक्सेंट रंग';

  @override
  String get settingsGroupFocusShape => 'फ़ोकस का रूप';

  @override
  String get settingsGroupBorder => 'बॉर्डर';

  @override
  String get settingsGroupMotion => 'गति';

  @override
  String get settingsGroupControl => 'नियंत्रण';

  @override
  String get settingsGroupPositionSize => 'स्थान और आकार';

  @override
  String get settingsGroupGroupsBackground => 'समूह और पृष्ठभूमि';

  @override
  String get settingsGroupText => 'पाठ';

  @override
  String get settingsGroupLayout => 'लेआउट';

  @override
  String get settingsGroupHeadings => 'शीर्षक';

  @override
  String get settingsGroupLaunchTarget => 'क्या लॉन्च करें';

  @override
  String get settingsGroupLaunchTiming => 'कब लॉन्च करें';

  @override
  String get settingsGroupBlockPosition => 'ब्लॉक का स्थान';

  @override
  String get settingsGroupBlockContent => 'ब्लॉक की सामग्री';

  @override
  String get settingsGroupLayers => 'प्रदर्शन परतें';

  @override
  String get settingsGroupAccess => 'पहुँच';

  @override
  String get settingsGroupContent => 'सामग्री';

  @override
  String get settingsGroupSourcesLimits => 'स्रोत और सीमाएँ';

  @override
  String get settingsGroupCards => 'कार्ड';

  @override
  String get settingsGroupStorage => 'संग्रहण';

  @override
  String get settingsGroupMode => 'मोड';

  @override
  String get settingsGroupExceptions => 'अपवाद';

  @override
  String get settingsGroupCurrentAction => 'वर्तमान कार्रवाई';

  @override
  String get settingsGroupHours => 'सक्रिय समय';

  @override
  String get settingsGroupSourceAccess => 'स्रोत और पहुँच';

  @override
  String get settingsGroupUpdate => 'अपडेट';

  @override
  String get settingsGroupSystemCommands => 'सिस्टम और आदेश';

  @override
  String get weatherTemplateWarning => 'चेतावनी';

  @override
  String get weatherTemplateDescription => 'बिना चिह्न का विवरण';

  @override
  String get weatherTemplateIcon => 'चिह्न';

  @override
  String get weatherTemplateBracesError =>
      'जोड़ेदार घुंघराले कोष्ठक जाँचें। साधारण कोष्ठक दिखाने के लिए उसे दो बार लिखें।';

  @override
  String get weatherTemplateUnknownError => 'अज्ञात संकेत:';

  @override
  String get weatherTemplateBreakError => 'केवल एक पंक्ति विराम की अनुमति है।';

  @override
  String get weatherTemplateValueError => 'कम से कम एक मौसम संकेत जोड़ें।';

  @override
  String get weatherTemplateLengthError =>
      'प्रारूप बहुत लंबा है: अधिकतम 2048 अक्षर और 64 तत्व।';

  @override
  String get sectionTitleSize => 'अनुभाग शीर्षक का आकार';

  @override
  String get sectionTitleGap => 'शीर्षक के नीचे की जगह';

  @override
  String get backupSyncResume => 'सिंक फिर से शुरू करें';

  @override
  String get backupSyncUseLocal => 'इस डिवाइस की सेटिंग इस्तेमाल करें';

  @override
  String get backupSyncUseRemote => 'स्टोरेज की सेटिंग इस्तेमाल करें';

  @override
  String get backupSyncMergeLocal => 'इस डिवाइस को प्राथमिकता देकर मिलाएँ';

  @override
  String get backupSyncMergeRemote => 'स्टोरेज को प्राथमिकता देकर मिलाएँ';

  @override
  String backupSyncPreviousDate(String date) {
    return 'इस डिवाइस का पिछला सिंक: $date';
  }

  @override
  String backupSyncRemoteDate(String date) {
    return 'स्टोरेज में मौजूद कॉपी: $date';
  }

  @override
  String get appPermissionsTitle => 'ऐप की अनुमतियाँ';

  @override
  String get appPermissionsGrant => 'अनुमतियाँ दें और चालू करें';

  @override
  String get appPermissionsRestore => 'बंद होने पर बहाल करें';

  @override
  String get appPermissionsReconnect => 'सेवा फिर से जोड़ें';

  @override
  String get appPermissionsDisable => 'सेवा और बहाली बंद करें';

  @override
  String get appPermissionsAutoStart => 'अपने आप शुरू होना';

  @override
  String get appPermissionsBackground => 'बैकग्राउंड गतिविधि';

  @override
  String get appPermissionsPending =>
      'यहाँ अनुमति देने के बाद बहाली शुरू होगी।';

  @override
  String get appPermissionsRetry =>
      'बहाली लंबित है। ADB जाँचें; दोबारा कोशिश अपने आप होगी।';

  @override
  String get appPermissionsIdentity =>
      'ऐप का हस्ताक्षर बदल गया है। फिर से अनुमति दें।';

  @override
  String get appPermissionsEmpty => 'सुलभता सेवा वाले अन्य ऐप नहीं हैं।';

  @override
  String get appPermissionsError =>
      'कार्रवाई पूरी नहीं हुई। ADB जाँचें और स्थिति रीफ़्रेश करें। कुछ बदलाव लागू हो सकते हैं।';

  @override
  String get appPermissionsConfirm =>
      'सुलभता, अपने आप शुरू होने और बैकग्राउंड गतिविधि की अनुमति देकर सेवा चालू करें? केवल फ़र्मवेयर द्वारा समर्थित कार्रवाइयाँ लागू होंगी। सुलभता इंटरफ़ेस की घटनाएँ पढ़ सकती है और आपकी ओर से कार्रवाई कर सकती है।';

  @override
  String get appPermissionsHelp =>
      'यहाँ अधिकृत सेवाओं के लिए बहाली डिफ़ॉल्ट रूप से चालू है। Android सेटिंग में बंद करने के बाद भी यह अनुमतियाँ और सेवा बहाल करती है। बहाली बंद करने पर मौजूदा पहुँच बनी रहती है। सेवा बंद करने से बहाली भी रुकती है; ऑटोस्टार्ट और बैकग्राउंड अनुमतियाँ बनी रहती हैं। फिर से जोड़ना केवल इस सेवा को पुनः शुरू करता है, ऐप की त्रुटियाँ ठीक नहीं करता। ADB आवश्यक है; Android जाँच में देरी कर सकता है। ऑटोस्टार्ट ऐप की स्क्रीन नहीं खोलता। स्थिति पिछली जाँच की है; असमर्थित कार्रवाइयों की अनुमति नहीं दी जाती।';

  @override
  String get weatherFieldUnsupported =>
      'यह स्रोत इस पैरामीटर का समर्थन नहीं करता';

  @override
  String get weatherFieldMissing => 'वर्तमान उत्तर में डेटा नहीं है';

  @override
  String get weatherCityOnly => 'केवल शहर';

  @override
  String get weatherMissingAsDash => 'अनुपलब्ध डेटा की जगह डैश';

  @override
  String get weatherPanelAlignment => 'ऊपरी पैनल की मौसम पंक्तियों का संरेखण';

  @override
  String get syncProtection => 'टोकन और सुरक्षा';

  @override
  String get syncKey => 'साझा सिंक्रोनाइज़ेशन कुंजी';

  @override
  String get syncKeyShow => 'कुंजी दिखाएँ';

  @override
  String get syncKeyCreate => 'कुंजी बनाएँ';

  @override
  String get syncKeyInvalid => '64 अक्षरों की हेक्साडेसिमल कुंजी दर्ज करें।';

  @override
  String get syncKeyHelp =>
      'टोकन और खाते सिंक करने के लिए सभी डिवाइस पर समान कुंजी रखें। एक डिवाइस पर बनाकर दूसरे डिवाइस पर भेजें। इसे सुरक्षित रखें: इसके बिना सुरक्षित डेटा नहीं पढ़ा जा सकता। कुंजी बदलने पर सभी डिवाइस अपडेट करें। Android अनुमतियाँ और हार्डवेयर कुंजियाँ स्थानीय रहती हैं।';

  @override
  String get syncFiles => 'सिंक्रोनाइज़ेशन फ़ाइलें';

  @override
  String get syncCleanup => 'पुरानी फ़ाइलें साफ़ करें';

  @override
  String get syncCleanupFailed =>
      'कुछ पुरानी फ़ाइलें नहीं हट सकीं। फिर से साफ़ करने की कोशिश करें।';

  @override
  String get syncDeleteConfirm => 'चुनी गई सिंक फ़ाइल हटाएँ?';

  @override
  String get syncDeleteFailed =>
      'सिंक फ़ाइल नहीं हट सकी। हटाने की अनुमति जाँचें और फिर से कोशिश करें।';

  @override
  String get backupAccount => 'खाता';

  @override
  String get backupNewAccount => 'दूसरा खाता जोड़ें';

  @override
  String get backupSetupWizard => 'सेटअप विज़ार्ड';

  @override
  String get backupSetupSummary => 'सारांश';

  @override
  String get backupSetupNext => 'अगला';

  @override
  String get backupSetupBack => 'वापस';

  @override
  String get backupFirstCopy => 'पहला बैकअप अभी बनाएँ';

  @override
  String get backupSyncAll => 'सब कुछ सिंक करें';

  @override
  String get backupFirstExchange => 'पहला आदान-प्रदान';

  @override
  String get backupNoRemote =>
      'स्टोरेज में सेटिंग नहीं हैं। यह डिवाइस अपनी सेटिंग अपलोड करेगा।';

  @override
  String get backupSetupStart => 'चालू करें';

  @override
  String get backupPassword => 'डेटा एन्क्रिप्शन पासवर्ड';

  @override
  String get backupPasswordRepeat => 'पासवर्ड दोहराएँ';

  @override
  String get backupPasswordMismatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get backupAccountLocalHelp =>
      'जुड़ा हुआ खाता या उसी प्रकार का दूसरा खाता चुनें। लॉगिन विवरण इसी डिवाइस पर रहते हैं। बैकअप और सिंक अपनी फ़ाइलें अलग संभालते हैं।';

  @override
  String get backupPasswordOptionalHelp =>
      'वैकल्पिक। ट्रांसफ़र होने वाले टोकन सहित पूरी फ़ाइल एन्क्रिप्ट करता है। बिना पासवर्ड फ़ाइल एन्क्रिप्ट नहीं होती। खाली मान एन्क्रिप्शन बंद करता है। दूसरे डिवाइस पर यही पासवर्ड चाहिए।';

  @override
  String get backupYandexDisk => 'Yandex Disk';

  @override
  String get backupYandexHelp =>
      'Disk पर अपने ऐप फ़ोल्डर तक पहुँच वाले Yandex OAuth ऐप का Client ID और Client Secret दर्ज करें। कनेक्ट करें और फ़ोन पर कोड की पुष्टि करें। साझा करने के लिए सभी डिवाइस पर एक ही OAuth क्लाइंट और खाता इस्तेमाल करें।';

  @override
  String get backupYandexConnect => 'Yandex Disk कनेक्ट करें';

  @override
  String get backupYandexReconnect => 'Yandex Disk फिर से कनेक्ट करें';

  @override
  String get backupYandexConnectionStatus => 'Yandex Disk कनेक्शन की स्थिति';

  @override
  String get yandexCodeExpired =>
      'Yandex Disk साइन-इन का समय समाप्त हो गया। नया कोड प्राप्त करने के लिए Yandex Disk कनेक्ट करें का चयन करें.';

  @override
  String get yandexConfigurationError =>
      'ग्राहक आईडी / ग्राहक रहस्य — Yandex OAuth';

  @override
  String get backupSmb => 'Samba / SMB 2–3';

  @override
  String get smbUrl => 'फ़ोल्डर SMB पता';

  @override
  String get smbUrlExample => 'उदाहरण: smb://192.168.1.10/Backups/CuteLauncher';

  @override
  String get smbAddressImport => 'फ़ाइल से SMB पता आयात करें';

  @override
  String get smbAddressImportError =>
      'SMB पता आयात नहीं हो सका। UTF-8 टेक्स्ट फ़ाइल चुनें जिसमें केवल एक smb:// पता हो।';

  @override
  String get smbPassword => 'पासवर्ड';

  @override
  String get smbAnonymousAccess => 'अनाम पहुँच';

  @override
  String get smbHelp =>
      'मौजूदा नेटवर्क फ़ोल्डर दर्ज करें: smb://server/share/CuteLauncher। पहुँच वाला उपयोगकर्ता नाम और पासवर्ड दें; डोमेन खाते के लिए DOMAIN\\user इस्तेमाल करें। अगर सर्वर बिना क्रेडेंशियल के कनेक्शन की अनुमति देता है, तो अनाम पहुँच चालू करें। SMB 2 या 3 अपने आप चुना जाता है। बैकअप और सिंक के लिए पढ़ने, लिखने और हटाने की अनुमति चाहिए।';

  @override
  String get recentRamTitle => 'रैम';

  @override
  String recentRamUsed(String used, String total, String percent) {
    return '$total में से $used उपयोग में · $percent%';
  }

  @override
  String recentRamAvailable(String value) {
    return '$value उपलब्ध';
  }

  @override
  String get recentRamUnloaded => 'मेमोरी से हटा दिया गया';

  @override
  String get recentRamUnavailable => 'डेटा उपलब्ध नहीं';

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
      'चुने गए स्टोरेज में सिंक्रोनाइज़ेशन की सेटिंग्स पहले से मौजूद हैं। चुनें कि उन्हें इस डिवाइस पर लागू करना है, इस डिवाइस की सेटिंग्स से बदलना है या मिलाना है। मिलाते समय अंतर होने पर आपकी चुनी हुई प्राथमिकता लागू होगी। विज़ार्ड के अंतिम चरण में पुष्टि के बाद आदान-प्रदान शुरू होगा।';

  @override
  String get launcherSettings => 'लॉन्चर सेटिंग';

  @override
  String get launcherFunctions => 'लॉन्चर की सुविधाएँ';

  @override
  String get widgetsAndPanels => 'विजेट और पैनल';

  @override
  String get launcherDefaultAndAdb => 'डिफ़ॉल्ट लॉन्चर और ADB';

  @override
  String get defaultLauncherViaAdb => 'ADB से सेट करें';

  @override
  String get defaultLauncherViaAccessibility =>
      'सुलभता से डिफ़ॉल्ट लॉन्चर सेट करें';

  @override
  String get automationAndComfort => 'ऑटोमेशन और सुविधा';

  @override
  String get maintenanceAndBackup => 'रखरखाव और बैकअप';

  @override
  String get performanceAndDiagnostics => 'प्रदर्शन और निदान';

  @override
  String get nightModeAndBrightness => 'रात्रि मोड और चमक';

  @override
  String get systemAndNotifications => 'सिस्टम और सूचनाएँ';

  @override
  String get settingsGeneralGroup => 'सामान्य';

  @override
  String get settingsManagementGroup => 'बैकअप और सिंक';

  @override
  String get settingsMaintenanceGroup => 'रखरखाव';

  @override
  String get supportDeveloper => 'डेवलपर का समर्थन करें';

  @override
  String get comingSoon => 'जल्द आ रहा है';

  @override
  String get mediaFolderSource => 'फ़ोल्डर से फ़ोटो या वीडियो';

  @override
  String get mediaFolderHelp =>
      'फ़ोटो चुने गए अंतराल के बाद बदलते हैं। यह विकल्प चालू होने पर हर वीडियो उसी अंतराल के पूरा होने तक बार-बार चलता है। बंद होने पर वीडियो चलना पूरा होते ही बदल जाता है।';

  @override
  String get mediaFolderTimedVideo => 'वीडियो बदलना';

  @override
  String get mediaFolderNext => 'अगली फ़ाइल';

  @override
  String get mediaFolderError =>
      'फ़ाइलें नहीं खुलीं। पहुँच और फ़ाइल फ़ॉर्मेट जाँचें।';

  @override
  String get settingsScreensaverGroup => 'स्क्रीनसेवर';

  @override
  String get homeSectionsGroup => 'सेक्शन और ऐप्स';

  @override
  String get homeVisualGroup => 'दिखावट';

  @override
  String get feedsAndOrder => 'फ़ीड और क्रम';

  @override
  String get visibleFeeds => 'दिखाई देने वाली फ़ीड';

  @override
  String get hiddenFeeds => 'छिपी फ़ीड';

  @override
  String get appChannelsOrderHint =>
      'स्थान बदलने के लिए ◄ / ► दबाएँ। ▲ / ▼ से क्रम या सूची बदलें। समाप्त करने के लिए OK या वापस दबाएँ।';

  @override
  String get controlAndAccessGroup => 'नियंत्रण और पहुँच';

  @override
  String get repairsAndDiagnosticsGroup => 'सुधार और निदान';

  @override
  String get appsAndServicesGroup => 'ऐप्स और सेवाएँ';

  @override
  String get deviceAndStatusGroup => 'डिवाइस और स्थिति';

  @override
  String get supportProjectGroup => 'प्रोजेक्ट का समर्थन';

  @override
  String get deletionGroup => 'हटाना';

  @override
  String get memoryOff => 'बंद';

  @override
  String get memoryArtworkDisk => 'डिस्क पर आइकन और बैनर';

  @override
  String get memoryDiskCaches => 'डिस्क कैश';

  @override
  String get memoryClearOne => 'साफ़ करें';

  @override
  String get memoryCacheHelp => 'कैश कैसे काम करते हैं';

  @override
  String get memoryCacheExplanation =>
      'RAM में इमेज तेज़ी से खुलती हैं। सीमा बढ़ाने पर ज़्यादा RAM लग सकती है। डिकोड की गई इमेज दिखाने के लिए तैयार होती हैं।\n\nडिस्क की कॉपियाँ रीस्टार्ट के बाद भी रहती हैं। स्टोरेज धीमा हो तो कैश बंद करके देखें। कॉपियाँ मिट जाएँगी और कवर दोबारा लोड करने में ज़्यादा डेटा लग सकता है। आपके बैनर सुरक्षित रहेंगे।\n\nप्रीलोड से आस-पास के कार्ड तैयार रहते हैं। स्क्रॉल अटके तो कार्ड की संख्या घटाएँ या प्रीलोड बंद करें।';

  @override
  String get memoryLimitsLocked =>
      'मेमोरी बचत से RAM और प्रीलोड सीमित होते हैं। डिस्क की सीमाएँ बदल सकते हैं।';

  @override
  String get memoryOccupied => 'उपयोग में मेमोरी';

  @override
  String get memorySettings => 'सीमाएँ और कैश';

  @override
  String get memoryDecodedApps => 'ऐप और इंटरफ़ेस की डिकोड की गई छवियाँ';

  @override
  String get memoryDecodedPosters => 'डिकोड किए गए पोस्टर';

  @override
  String get memoryPreload => 'पोस्टर प्रीलोड (कार्ड)';

  @override
  String get memoryBackgroundClear => 'लॉन्चर छोड़ते समय RAM कैश साफ़ करें';

  @override
  String get memoryResetLimits => 'डिफ़ॉल्ट मेमोरी सीमाएँ बहाल करें';

  @override
  String get memoryClearDisk => 'डिस्क पर सभी इमेज कैश साफ़ करें';

  @override
  String get memoryFreed => 'खाली की गई जगह';

  @override
  String get memoryDiskFailed => 'डिस्क कैश साफ़ नहीं हो सका। फिर प्रयास करें।';

  @override
  String get memoryLimitsFailed =>
      'मेमोरी सेटिंग सहेजी नहीं जा सकी। फिर प्रयास करें।';

  @override
  String get memoryClearRam => 'RAM कैश साफ़ करें';

  @override
  String get posterCacheRam => 'RAM में पोस्टर कैश';

  @override
  String get posterCacheDisk => 'डिस्क पर पोस्टर कैश';

  @override
  String get memoryAppChannelPosters => 'ऐप फ़ीड के पोस्टर';

  @override
  String get posterCacheSaveFailed => 'पोस्टर कैश की सीमा सहेजी नहीं जा सकी।';

  @override
  String get appChannelsSectionSettings => 'सेक्शन की सेटिंग';

  @override
  String get appFeedLiveBadge => 'लाइव';

  @override
  String get appFeedShowGenre => 'शैली दिखाएँ';

  @override
  String get appFeedRatingFormat => 'रेटिंग का प्रारूप';

  @override
  String get settingsLoadFailed => 'सेटिंग लोड नहीं हो सकीं।';

  @override
  String get diagnosticsReportsAndRecording => 'रिपोर्ट और रिकॉर्डिंग';

  @override
  String get diagnosticsClearRecordingConfirm =>
      'रिकॉर्डिंग रोकें और इस सत्र में इकट्ठा किया गया डेटा मिटाएँ?';

  @override
  String get appChannelVisible => 'फ़ीड दिखाएँ';

  @override
  String get renameAppChannel => 'फ़ीड का नाम बदलें';

  @override
  String get feedAppNameInTitle => 'फ़ीड के शीर्षक में ऐप का नाम';

  @override
  String get movingSectionsHint =>
      '▲ / ▼ — स्थान बदलें · OK या वापस — पूरा करें। अनुभाग को छिपाने या दिखाने के लिए उसे सूची की सीमा के पार ले जाएँ।';

  @override
  String get cuteLauncherSettings => 'CuteLauncher की सेटिंग';

  @override
  String get hiddenSectionBadge => 'छिपा हुआ';

  @override
  String get buttonsAndFocus => 'बटन और फ़ोकस';

  @override
  String get systemTiles => 'सिस्टम टाइल';

  @override
  String get compatibilityGroup => 'संगतता';

  @override
  String get storageDevicesGroup => 'स्टोरेज डिवाइस';

  @override
  String get overAppsGroup => 'अन्य ऐप्लिकेशन के ऊपर';

  @override
  String get remotePanelAssignButton => 'पैनल खोलने के लिए बटन तय करें';

  @override
  String get launcherChooseInAndroid => 'Android में लॉन्चर चुनें';

  @override
  String get openAndroidSettings => 'Android की सेटिंग खोलें';

  @override
  String get applicationsTabAll => 'सभी';

  @override
  String get applicationsTabSystem => 'सिस्टम';

  @override
  String get applicationsTabHidden => 'छिपे हुए';

  @override
  String get fileSettingsGroup => 'फ़ाइलें';

  @override
  String get builtInBrowserOptions => 'बिल्ट-इन फ़ाइल ब्राउज़र के विकल्प';

  @override
  String get remoteMappingsLimit =>
      'बटन के लिए पहले से 64 असाइनमेंट हैं। नया जोड़ने के लिए कोई एक हटाएँ।';

  @override
  String get groupTimerChoice => 'टाइमर चुनना';

  @override
  String get groupTimerDisplay => 'टाइमर का प्रदर्शन';

  @override
  String get groupServiceStatus => 'सेवा की स्थिति';

  @override
  String get groupServiceControl => 'सेवा नियंत्रण';

  @override
  String get groupFeedPosters => 'फ़ीड के पोस्टर';

  @override
  String get groupAppImages => 'ऐप टाइलें';

  @override
  String get groupDecodedImages => 'डिकोड की गई इमेज (RAM)';

  @override
  String get groupLandscapeSeasons => 'परिदृश्य और ऋतुएँ';

  @override
  String get groupAllFeedScrolling => 'सभी फ़ीड में लेबल स्क्रॉल करना';

  @override
  String get groupVpnConnection => 'VPN कनेक्शन';

  @override
  String get groupVpnTiming => 'VPN कब शुरू करें';

  @override
  String get groupLowBattery => 'कम बैटरी';

  @override
  String get groupCollectData => 'डेटा संग्रह';

  @override
  String get groupResultsExport => 'परिणाम और निर्यात';

  @override
  String get groupStorageProtection => 'स्टोरेज और सुरक्षा';

  @override
  String get groupAutomation => 'स्वचालन';

  @override
  String get groupOnDevice => 'इस डिवाइस पर';

  @override
  String get groupFromList => 'सूची से';

  @override
  String get wallpaperFreeze => 'वॉलपेपर स्थिर करें';

  @override
  String get wallpaperUnfreeze => 'वॉलपेपर फिर से बदलने दें';

  @override
  String get wallpaperDownload => 'वॉलपेपर डाउनलोड करें';

  @override
  String get wallpaperDownloaded => 'वॉलपेपर डाउनलोड फ़ोल्डर में सहेजा गया।';

  @override
  String get wallpaperDownloadFailed =>
      'वॉलपेपर डाउनलोड फ़ोल्डर में नहीं सहेजा जा सका।';

  @override
  String get wallpaperFreezeFailed => 'वॉलपेपर बदलने का मोड बदल नहीं सका।';

  @override
  String get newYearTitle => 'नए साल की सजावट';

  @override
  String get disableNewYearWallpaper => 'नए साल के वॉलपेपर बंद करें';

  @override
  String get enableNewYearWallpaper => 'नए साल के वॉलपेपर चालू करें';

  @override
  String get newYearWallpaperSettings => 'नए साल के वॉलपेपर की सेटिंग';

  @override
  String get newYearYear => 'नया साल';

  @override
  String get newYearUpcomingWish => 'आने वाले नए साल की शुभकामनाएँ!';

  @override
  String get newYearWish => 'नव वर्ष की शुभकामनाएँ!';

  @override
  String get newYearIntro =>
      'संतरे मीठे हों, रिमोट हमेशा अपनी जगह हो और पसंदीदा फ़िल्म सौवीं बार भी अपनों के साथ देखने का मज़ा आए। नए साल में बहस बस इस पर हो कि क्या देखें, और CuteLauncher एक ही बार में उसे खोल दे।';

  @override
  String get newYearAppearance => 'सजावट की सेटिंग';

  @override
  String get newYearCountdownTitle => 'नए साल में बाकी हैं…';

  @override
  String get newYearMidnightPreview => 'नए साल की आधी रात की झलक देखें';

  @override
  String get newYearWhen => 'कब चालू करें';

  @override
  String get newYearDates => '1 दिसंबर से 10 जनवरी तक';

  @override
  String get newYearAlways => 'हमेशा चालू';

  @override
  String get newYearOff => 'बंद';

  @override
  String get newYearMotion => 'सजावट में ऐनिमेशन';

  @override
  String get newYearWidgetsAndGarland => 'विजेट और झालर';

  @override
  String get newYearTilesAndSections => 'टाइलें और अनुभाग';

  @override
  String get newYearDesktop => 'होम स्क्रीन';

  @override
  String get newYearWidgetColor => 'विजेट का रंग';

  @override
  String get newYearWidgets => 'विजेट सजाएँ';

  @override
  String get newYearGarland => 'बत्तियों की लड़ी';

  @override
  String get newYearPath => 'लड़ी की जगह';

  @override
  String get newYearTop => 'ऊपरी किनारे पर';

  @override
  String get newYearFrames => 'दो घेरे';

  @override
  String get newYearToys => 'पेड़ के आभूषण';

  @override
  String get newYearLeft => 'बायाँ सेट';

  @override
  String get newYearRight => 'दायाँ सेट';

  @override
  String get newYearGlass => 'पुराने काँच के आभूषण';

  @override
  String get newYearCrystal => 'बर्फ़ के क्रिस्टल';

  @override
  String get newYearForest => 'जंगल के आभूषण';

  @override
  String get newYearSweets => 'जिंजरब्रेड और मिठाइयाँ';

  @override
  String get newYearSky => 'तारों भरा आसमान';

  @override
  String get newYearWood => 'रंगे हुए लकड़ी के आभूषण';

  @override
  String get newYearCycle => 'बारी-बारी से';

  @override
  String get newYearSpruce => 'देवदार की टहनियाँ';

  @override
  String get newYearGifts => 'होम स्क्रीन पर उपहार';

  @override
  String get newYearSnow => 'सामान्य वॉलपेपर पर बर्फ़';

  @override
  String get newYearTinsel => 'टाइलें सजाएँ';

  @override
  String get newYearAppTiles => 'ऐप टाइलें';

  @override
  String get newYearTileTinsel => 'चमकीली झालर';

  @override
  String get newYearVelvet => 'मखमली बो';

  @override
  String get newYearOpenedGift => 'आधा खुला उपहार';

  @override
  String get newYearFrostedGlass => 'काँच पर पाला';

  @override
  String get newYearTreePendant => 'लटकते आभूषण';

  @override
  String get newYearRibbonColor => 'रिबन का रंग';

  @override
  String get newYearRibbon => 'शीर्षकों पर रिबन';

  @override
  String get newYearPanels => 'सेटिंग पैनल';

  @override
  String get newYearBeads => 'किनारे पर काँच के मोती';

  @override
  String get newYearDivider => 'शीर्षक के नीचे टहनी';

  @override
  String get newYearCorner => 'कोने में गेंदें';

  @override
  String get newYearAccents => 'शीर्षकों के पास रोशनी';

  @override
  String get backupCopiesTitle => 'बैकअप';

  @override
  String get backupSetupCopy => 'बैकअप सेट करें';

  @override
  String get backupSetupSync => 'सिंक सेट करें';

  @override
  String get backupCreating => 'बैकअप बन रहा है';

  @override
  String get backupExchanging => 'सिंक हो रहा है';

  @override
  String get backupChooseAccount => 'खाता चुनें';

  @override
  String get backupCreateAccount => 'नया बनाएँ';

  @override
  String get backupSelectThis => 'यह खाता चुनें';

  @override
  String get backupAccountName => 'खाते का नाम';

  @override
  String get backupDeleteAccount => 'खाता हटाएँ';

  @override
  String get backupLocalSettings => 'स्थानीय बैकअप सेटिंग';

  @override
  String get backupSetPassword => 'पासवर्ड सेट करें';

  @override
  String get backupChangePassword => 'पासवर्ड बदलें';

  @override
  String get backupRemovePassword => 'पासवर्ड हटाएँ';

  @override
  String get backupStay => 'यहीं रहें';

  @override
  String get backupDiscard => 'बदलाव छोड़ें';

  @override
  String get backupPasswordTitle => 'बैकअप पासवर्ड';

  @override
  String get backupExchangeHint =>
      'टीवी की सेटिंग का संग्रहित सेटिंग से मिलान हो रहा है।';

  @override
  String get backupCreatingHint =>
      'टीवी की सेटिंग चुने गए संग्रह में सहेजी जा रही है।';

  @override
  String get backupCopyOptions => 'बैकअप सेटिंग';

  @override
  String get backupStorageMissing => 'संग्रह सेट नहीं है';

  @override
  String get backupSetupHint => 'टीवी की सेटिंग सहेजने के लिए संग्रह चुनें।';

  @override
  String get backupAfterSetup => 'सेटअप के बाद';

  @override
  String get backupPasswordSet => 'सेट है';

  @override
  String get backupPasswordUnset => 'सेट नहीं है';

  @override
  String get backupCopyFailedTitle => 'बैकअप विफल';

  @override
  String get backupSyncFailedTitle => 'सिंक विफल';
}
