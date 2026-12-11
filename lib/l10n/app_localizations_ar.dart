// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get aerialCollection => 'المجموعة';

  @override
  String get aerialShuffle => 'خلط كل المجموعات';

  @override
  String get aerialHint =>
      'تتكرر مقاطع الفيديو بدون صوت. يبقى المقطع الحالي متاحًا دون اتصال. الحد الأقصى لكل تنزيل هو 256 ميبي بايت.';

  @override
  String get aerialUnavailable => 'تعذّر تحميل مقطع فيديو جديد.';

  @override
  String get aerialDownload => 'تنزيل الفيديو';

  @override
  String get aerialValidation => 'اختبار التشغيل';

  @override
  String get weatherWindDirection => 'اتجاه الرياح';

  @override
  String get weatherPrecipitationProbability => 'احتمال الهطول';

  @override
  String get smoothRowScroll => 'تمرير سلس داخل الصفوف';

  @override
  String get rowScrollSpeed => 'سرعة تمرير الصفوف';

  @override
  String get smoothSectionScroll => 'تمرير سلس بين الأقسام';

  @override
  String get sectionScrollSpeed => 'سرعة التمرير بين الأقسام';

  @override
  String get replaceAppLayoutPending =>
      'تم تثبيت التطبيق. ستُستعاد مواضعه في الأقسام عند تحديث قائمة التطبيقات في المرة القادمة.';

  @override
  String get replaceApp => 'استبدال من ملف APK';

  @override
  String get replaceInSection => 'استبدال في القسم';

  @override
  String replaceAppConfirm(String oldApp, String newApp) {
    return 'سيزيل ADB التطبيق $oldApp وبياناته، ثم يثبّت $newApp. سيأخذ التطبيق الجديد مكان القديم في أقسامك.';
  }

  @override
  String get replaceAppInvalid =>
      'اختر ملف APK مستقلًا متوافقًا مع هذا التلفزيون.';

  @override
  String get replaceAppInstalled =>
      'التطبيق المحدد مثبّت بالفعل. اختر ملف APK آخر.';

  @override
  String get replaceAppPartial =>
      'أُزيل التطبيق القديم وتعذّر تأكيد التثبيت. تحقّق من التطبيقات المثبّتة وثبّت ملف APK المحدد عند الحاجة.';

  @override
  String remoteMappingActionsRequired(String addAction) {
    return 'قائمة الإجراءات فارغة. اضغط على «$addAction».';
  }

  @override
  String get remoteDpadUp => 'أعلى';

  @override
  String get remoteDpadDown => 'أسفل';

  @override
  String get remoteDpadLeft => 'يسار';

  @override
  String get remoteDpadRight => 'يمين';

  @override
  String get remoteAddAction => 'إضافة إجراء';

  @override
  String get remoteRemoveAction => 'إزالة الإجراء المحدد';

  @override
  String get remoteActionDelay => 'الانتظار قبل الإجراء (بالثواني)';

  @override
  String get screenshotSaveFolder => 'مجلد الحفظ';

  @override
  String get screenshotDelay => 'تأخير التقاط لقطة الشاشة';

  @override
  String get screenshotSettingsSaveFailed => 'تعذّر حفظ إعدادات لقطة الشاشة.';

  @override
  String get screenshotCaptureFailed =>
      'تعذّر حفظ لقطة الشاشة. تحقّق من اتصال ADB المحلي ومن مجلد الحفظ.';

  @override
  String get screenshotSettingsHelp =>
      'التقط صورة للشاشة هنا أو عيّن الإجراء لزر في جهاز التحكم. يتطلب الخياران اتصال ADB محليًا.';

  @override
  String get appIconPack => 'حزمة أيقونات التطبيقات';

  @override
  String get appIconPackHint =>
      'ثبّت حزمة أيقونات تدعم ADW أو Apex أو Nova على التلفزيون، ثم افتح هذه القائمة مجددًا.';

  @override
  String get videoFolderSource => 'مقاطع الفيديو من مجلد';

  @override
  String get videoFolderPlayback => 'التشغيل';

  @override
  String get videoFolderNext => 'الفيديو التالي';

  @override
  String get videoFolderError =>
      'لا توجد مقاطع قابلة للتشغيل. تحقق من المجلد والوصول إلى الملفات وتنسيقات الفيديو.';

  @override
  String get videoFolderHelp =>
      'تتكرر المقاطع بلا صوت. يبدأ الترتيب حسب التاريخ بآخر ملف عُدّل. لا تُدرج المجلدات الفرعية. التنسيقات: MP4/M4V وWebM وMKV. الحد 256 MiB إذا كان الحجم معروفًا، والدقة القصوى 3840×2160.';

  @override
  String get scrollContentLabels => 'تمرير التسميات الطويلة في الصفوف';

  @override
  String get contentLabelScrollMode => 'وضع التمرير';

  @override
  String get contentLabelScrollRestart => 'من البداية';

  @override
  String get contentLabelScrollLoop => 'حلقة متواصلة';

  @override
  String get contentAppTileStyle => 'مصدر المظهر';

  @override
  String get contentTileOwnAppearance => 'مظهر مخصص';

  @override
  String get contentTileCommonAppearance => 'المظهر العام';

  @override
  String get contentUseSourceLabels => 'استخدام التسميات من المظهر المحدد';

  @override
  String get contentLabelSelected => 'البطاقة المحددة فقط';

  @override
  String get contentLabelAll => 'كل البطاقات';

  @override
  String get weatherTextResetFormat => 'إعادة ضبط التنسيق';

  @override
  String get settingsReportFile => 'ملف التقرير';

  @override
  String get homeVisibleRowsLabel => 'الصفوف الظاهرة بالكامل';

  @override
  String get watchNextEmpty => 'لا توجد بطاقات لمتابعة المشاهدة بعد';

  @override
  String get inputsUnavailableStatus => 'لا توجد مداخل متاحة';

  @override
  String get remoteButtonsNoEvents => 'لا توجد أحداث بعد';

  @override
  String get informationBackgroundVerticalOffset => 'الإزاحة الرأسية';

  @override
  String get informationResetPositionSize =>
      'إعادة ضبط جميع إعدادات هذه الشاشة';

  @override
  String get weatherIconsGeometric => 'هندسية';

  @override
  String get weatherIconsCircled => 'داخل دائرة';

  @override
  String get informationCommonAppearance => 'الإعدادات العامة';

  @override
  String get informationTimeFormat => 'تنسيق الوقت';

  @override
  String get informationDateFormat => 'تنسيق التاريخ';

  @override
  String get informationInheritPanelTypography => 'وراثة مظهر اللوحة العلوية';

  @override
  String get informationResetTypography => 'إعادة ضبط الإعدادات';

  @override
  String get alignSectionTitles => 'محاذاة عناوين الأقسام مع البطاقات';

  @override
  String get homeAppName => 'اسم التطبيق على الشاشة الرئيسية';

  @override
  String get restoreSystemAppName => 'استعادة اسم النظام';

  @override
  String get settingsScrollbar => 'شريط التمرير';

  @override
  String get settingsScrollbarHidden => 'إخفاء تمامًا';

  @override
  String get settingsScrollbarOnScroll => 'إظهار أثناء التمرير';

  @override
  String get settingsScrollbarAlways => 'إظهار دائمًا';

  @override
  String get volumeKeysTitle => 'الضغط المطوّل على أزرار الصوت';

  @override
  String get volumeKeysMode => 'طريقة المعالجة';

  @override
  String get volumeKeysAuto => 'تلقائي: أثناء ظهور اللوحة';

  @override
  String get volumeKeysTimed => 'إيقاف مؤقت بمدة محددة';

  @override
  String get volumeKeysRepeat => 'تكرار مخصص';

  @override
  String get volumeKeysDuration => 'مدة الإيقاف المؤقت';

  @override
  String get volumeKeysHelp =>
      'في بعض أجهزة Android TV وGoogle TV، يعطل اعتراض الأزرار عبر تسهيل الاستخدام تكرار ضبط الصوت. قد يؤثر ذلك على جميع التطبيقات ما دامت الخدمة مفعلة.\n\n«تلقائي: أثناء ظهور اللوحة» هو الوضع الافتراضي الموصى به عند تفعيل تعيين الأزرار. يوقف ظهور المؤشر ترشيح الأزرار مؤقتًا. بعد المدة المحددة تُفحص النافذة: يستمر التمديد ما دامت ظاهرة، بحد أقصى دقيقة. إذا تعذر الوصول إليها، يُستخدم المؤقت.\n\n«إيقاف مؤقت بمدة محددة» يعيد الترشيح بعد 3 أو 5 أو 10 أو 15 أو 30 ثانية من آخر ظهور معروف للوحة. جرّبه إذا كان الوضع التلقائي غير مستقر، وزد المدة إذا كانت قصيرة.\n\n«تكرار مخصص» يغير الصوت حتى ترك الزر. يجب أن يرسل النظام حدثي الضغط والترك إلى الخدمة. لن يفيد دون هذين الحدثين، وقد يسبب خطوات مزدوجة. بدّل الوضع إذا لم يعمل بشكل صحيح.\n\nأثناء الإيقاف المؤقت لا تعمل التعيينات واعتراض Home. قد تغير الضغطة المطولة الأولى خطوة واحدة: اترك الزر ثم اضغط مطولًا مجددًا والمؤشر ظاهر. «معطل» يعيد التحكم الأصلي بالصوت ويحفظ التعيينات. يبقى الوضع المختار محفوظًا بعد إيقاف تعيين الأزرار وإعادة تشغيله.';

  @override
  String get fileStorageSettingsUnavailable =>
      'لا توفّر هذه البرامج الثابتة شاشة للوصول إلى جميع الملفات. استخدم مستعرض ملفات خارجي أو ثبّت مدير ملفات متوافقًا.';

  @override
  String get tileImageMode => 'صورة البلاطة';

  @override
  String get tileBannerImageMode => 'تطبيقات لها بانر';

  @override
  String get tileIconImageMode => 'تطبيقات بلا بانر';

  @override
  String get tileImageContain => 'إظهار الصورة كاملة';

  @override
  String get tileImageCover => 'ملء مع اقتصاص';

  @override
  String get tileImageEdgeColor => 'ملاءمة بلون الحافة';

  @override
  String get tileImageIcon => 'أيقونة بلون الحافة';

  @override
  String get tileImageModeHelp =>
      'اختر الوضع بشكل مستقل للتطبيقات ذات البانر والتي لا تملك بانر. يُطبّق عند اقتصاص الصورة بشكل البلاطة أو ظهور هوامش فارغة. يمكن عرض الصورة كاملة أو تكبيرها مع الحفاظ على نسبها واقتصاص الأطراف أو ملء الفراغ بلون أقرب حافة. استبدال البانر بأيقونة وألوان حوافها متاح فقط للتطبيقات ذات البانر. يُحفظ إعداد حجم الأيقونة.';

  @override
  String get wallhavenWallpaperHint =>
      'خلفيات عشوائية من Wallhaven حسب الموضوع: آمنة للعمل، بنسبة 16:9 ودقة Full HD أو أعلى. لا يلزم حساب أو مفتاح API. يتم التحديث أثناء فتح المشغّل وتبقى الخلفية السابقة عند حدوث خطأ.';

  @override
  String get renderCompatibilityTitle => 'إخراج رسومي متوافق';

  @override
  String get renderCompatibilityAutomatic => 'مفعّل تلقائيًا لهذا الجهاز';

  @override
  String get renderCompatibilityApply => 'تطبيق وإعادة تشغيل المشغّل';

  @override
  String get renderCompatibilityFailed => 'تعذّرت قراءة الإعداد أو تطبيقه';

  @override
  String get renderCompatibilityHelp =>
      'جرّب هذا الوضع إذا كانت الواجهة تومض مع التعتيم الليلي. يُفعّل تلقائيًا على الطرازات التي تم التحقق منها. على الأجهزة الأخرى، يُحفظ الخيار على هذا الجهاز فقط ويُطبّق بعد إعادة تشغيل المشغّل. قد يزيد الحمل الرسومي.';

  @override
  String get diagnosticsHubTitle => 'Diagnostics';

  @override
  String get tvCompatibilityTitle => 'فحص توافق الجهاز';

  @override
  String get tvCompatibilityRun => 'Run check';

  @override
  String get tvCompatibilityResults => 'نتائج فحص التوافق';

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
  String get adbWifiOwnedTitle => 'شبكة Wi-Fi تابعة لمعالج الإعداد';

  @override
  String get adbWifiOwned =>
      'لم تُجرَ تغييرات: أنشأ معالج إعداد Google شبكة Wi-Fi محفوظة. قد يؤدي تعطيله إلى حذف الشبكة وفصل الجهاز عن الإنترنت.\n\n1. تأكد من معرفة كلمة مرور Wi-Fi.\n2. افتح إعدادات شبكة Android وحدد الشبكة واختر نسيان الشبكة.\n3. أعد الاتصال من إعدادات الشبكة العادية في Android.\n4. ارجع إلى CuteLauncher وتحقق من ADB ثم أعد محاولة تعطيل المشغّل المدمج.\n\nإذا ظهرت الرسالة مجددًا، اترك المشغّل المدمج مفعّلًا: قد يعيد البرنامج الثابت إسناد الشبكة إلى معالج الإعداد.';

  @override
  String get adbWifiUnknown =>
      'Not changed: the owners of saved Wi-Fi networks could not be verified. Disabling the setup wizard is blocked to protect your connection. Check ADB and try again; some firmware does not provide this information.';

  @override
  String get backgroundSource => 'مصدر الخلفية';

  @override
  String get noAvailableCategories =>
      'لا توجد أقسام متاحة لإضافة هذا التطبيق إليها.';

  @override
  String get redditWallpaperTheme => 'موضوع ورق الجدران';

  @override
  String get redditThemeAll => 'مختلط';

  @override
  String get redditThemeNature => 'الطبيعة';

  @override
  String get redditThemeSpace => 'الفضاء';

  @override
  String get redditThemeCity => 'المدن';

  @override
  String get redditThemeMinimal => 'بساطتها';

  @override
  String get redditWallpaperResolution => 'الحد الأدنى من القرار';

  @override
  String get redditWallpaperHint =>
      'يقوم كل تحديث ناجح بتنزيل صورة أفقية مختلفة من مجتمع Reddit المحدد. الدقة هي الحد الأدنى للحجم الأصلي؛ لا يتم رفع مستوى الصور. يتم تشغيل التحديث عندما يكون المشغل مفتوحًا ويستأنف عند العودة. يتم تخطي محتوى البالغين ومقاطع الفيديو والمعارض. إذا قام Reddit بحظر الوصول أو لم يتم العثور على صورة مطابقة، فستظل خلفية الشاشة السابقة.';

  @override
  String get dialogCommandDetails => 'إظهار أوامر ADB';

  @override
  String get dialogAssign => 'تعيين';

  @override
  String get dialogApply => 'تطبيق';

  @override
  String get settingsValueNotSet => 'لم يتم ضبطه';

  @override
  String get settingsMenuPosition => 'موضع قائمة الإعدادات';

  @override
  String get settingsMenuLeft => 'اليسار';

  @override
  String get settingsMenuRight => 'صحيح';

  @override
  String get actionCompleted => 'اكتمل الإجراء';

  @override
  String get showRepositoryQrCode => 'رمز QR للمستودع';

  @override
  String get discussionQrCode => 'رمز QR للنقاش على 4PDA';

  @override
  String get resetSections => 'إعادة ضبط إعدادات القسم';

  @override
  String get resetSectionsConfirmation =>
      'هل تريد استعادة الأقسام الافتراضية؟ ستتم إزالة الأقسام المخصصة والفواصل والمحتويات المفضلة.';

  @override
  String get cardFocusMode => 'التركيز على العودة إلى المنزل';

  @override
  String get cardFocusRemember => 'احتفظ بالبطاقة المختارة';

  @override
  String get cardFocusFirst => 'البطاقة الأولى';

  @override
  String get cardFocusSettings => 'زر الإعدادات';

  @override
  String get aboutFlauncher => 'حول CuteLauncher';

  @override
  String get addCategory => 'إضافة فئة';

  @override
  String get addSection => 'إضافة قسم';

  @override
  String get alphabetical => 'أبجدي';

  @override
  String get appCardHighlightAnimation => 'رسوم متحركة لإبراز بطاقة التطبيق';

  @override
  String get appInfo => 'معلومات التطبيق';

  @override
  String get appKeyClick => 'صوت نقر عند الضغط على المفتاح';

  @override
  String get applications => 'التطبيقات';

  @override
  String get autoHideAppBar => 'إخفاء شريط الحالة تلقائياً';

  @override
  String get backButtonAction => 'إجراء زر الرجوع';

  @override
  String get category => 'فئة';

  @override
  String get categories => 'الفئات';

  @override
  String get columnCount => 'عدد الأعمدة';

  @override
  String get date => 'التاريخ';

  @override
  String get dateAndTimeFormat => 'تنسيق التاريخ والوقت';

  @override
  String get delete => 'حذف';

  @override
  String get dialogOptionBackButtonActionFirstFeedCard =>
      'أول بطاقة في القسم الحالي';

  @override
  String get dialogOptionBackButtonActionSectionStartThenUp =>
      'أول بطاقة، ثم الانتقال إلى الأقسام الأعلى';

  @override
  String get dialogOptionBackButtonActionDoNothing => 'عدم القيام بشيء';

  @override
  String get dialogOptionBackButtonActionShowScreensaver => 'إظهار شاشة التوقف';

  @override
  String get dialogOptionBackButtonActionShowClock => 'إظهار الساعة';

  @override
  String get dialogTextNoFileExplorer =>
      'يرجى تثبيت مستكشف الملفات لاختيار صورة.';

  @override
  String get dialogTitleBackButtonAction => 'اختر إجراء زر الرجوع';

  @override
  String disambiguateCategoryTitle(String title) {
    return '$title (فئة)';
  }

  @override
  String formattedDate(String dateString) {
    return 'التاريخ المنسق: $dateString';
  }

  @override
  String formattedTime(String timeString) {
    return 'الوقت المنسق: $timeString';
  }

  @override
  String get gradient => 'تدرج لوني';

  @override
  String get favoriteApps => 'التطبيقات المفضلة';

  @override
  String get grid => 'شبكة';

  @override
  String get height => 'الارتفاع';

  @override
  String get hide => 'إخفاء';

  @override
  String get hiddenApplications => 'التطبيقات المخفية';

  @override
  String get launcherSections => 'الأقسام';

  @override
  String get layout => 'التخطيط';

  @override
  String get loading => 'جارٍ التحميل';

  @override
  String get manual => 'يدوي';

  @override
  String get modifySection => 'تعديل القسم';

  @override
  String get mustNotBeEmpty => 'يجب ألا يكون فارغاً';

  @override
  String get name => 'الاسم';

  @override
  String get newSection => 'قسم جديد';

  @override
  String get noDateFormatSpecified => 'لم يتم تحديد تنسيق التاريخ';

  @override
  String get noTimeFormatSpecified => 'لم يتم تحديد تنسيق الوقت';

  @override
  String get nonTvApplications => 'تطبيقات غير تلفزيونية';

  @override
  String get open => 'فتح';

  @override
  String get orSelectFormatSpecifiers => 'أو حدد محددات التنسيق';

  @override
  String get openImage => 'اختيار ملف';

  @override
  String get picture => 'صورة أو فيديو محلي';

  @override
  String removeFrom(String name) {
    return 'إزالة من $name';
  }

  @override
  String get renameCategory => 'إعادة تسمية الفئة';

  @override
  String get reorder => 'إعادة ترتيب';

  @override
  String get row => 'صف';

  @override
  String get rowHeight => 'ارتفاع الصف';

  @override
  String get save => 'حفظ';

  @override
  String get spacer => 'فاصل';

  @override
  String get spacerMaxHeightRequirement =>
      'يجب أن يكون أكبر من 0 وأقل من أو يساوي 500';

  @override
  String get statusBar => 'شريط الحالة';

  @override
  String get settings => 'الإعدادات';

  @override
  String get show => 'إظهار';

  @override
  String get showCategoryTitles => 'إظهار عناوين الفئات';

  @override
  String get themes => 'السمات';

  @override
  String get hideHighlightOutlineOnHomescreen =>
      'إخفاء مخطط التمييز على الشاشة الرئيسية';

  @override
  String get appSelectorTransitionAnimation =>
      'رسوم متحركة لانتقال محدد التطبيقات';

  @override
  String get sort => 'فرز';

  @override
  String get systemSettings => 'إعدادات النظام';

  @override
  String textAboutDialog(String repoUrl) {
    return 'CuteLauncher — Kirill Shchetinnikov. Based on LTvLauncher (LeanBitLab) and FLauncher (Étienne Fesser). GNU GPLv3. $repoUrl';
  }

  @override
  String get textEmptyCategory => 'هذا القسم فارغ. اضغط على OK لإدارة الأقسام.';

  @override
  String get time => 'الوقت';

  @override
  String get titleStatusBarSettingsPage => 'اختر ما سيتم عرضه في شريط الحالة';

  @override
  String get tvApplications => 'تطبيقات التلفزيون';

  @override
  String get type => 'النوع';

  @override
  String get typeInTheDateFormat => 'اكتب تنسيق التاريخ';

  @override
  String get typeInTheHourFormat => 'اكتب تنسيق الوقت';

  @override
  String get uninstall => 'إلغاء التثبيت';

  @override
  String get wallpaper => 'خلفية';

  @override
  String get withEllipsisAddTo => 'إضافة إلى...';

  @override
  String get timeBasedWallpaper => 'صورة النهار/الليل';

  @override
  String get pickDayWallpaper => 'اختيار صورة النهار';

  @override
  String get pickNightWallpaper => 'اختيار صورة الليل';

  @override
  String get accessibility => 'إمكانية الوصول';

  @override
  String get defaultLauncherIsDefault => 'CuteLauncher هو المشغل الافتراضي';

  @override
  String get defaultLauncherNotDefault => 'CuteLauncher ليس المشغل الافتراضي';

  @override
  String get setAsDefaultLauncher => 'تعيين كمشغل افتراضي';

  @override
  String get defaultLauncherDescription =>
      'عند تعيينه كمشغل افتراضي، سيعود زر الصفحة الرئيسية دائماً إلى CuteLauncher. سيتم أيضاً تشغيل الجهاز مباشرة في CuteLauncher.';

  @override
  String get inputs => 'المدخلات';

  @override
  String get inputsUnavailableHint =>
      'لا يوفر هذا الجهاز أي مدخلات متاحة. تم تعطيل المفتاح وإخفاء الرمز. في صندوق التلفزيون، لا يتحكم هذا الخيار في مدخلات HDMI الخاصة بالتلفزيون المتصل.';

  @override
  String get inputSources => 'مصادر الإدخال';

  @override
  String get backupAndRestore => 'النسخ الاحتياطي والاستعادة';

  @override
  String get exportBackup => 'تصدير إلى ملف';

  @override
  String get importBackup => 'استيراد من ملف';

  @override
  String exportSuccess(String path) {
    return 'تم تصدير النسخ الاحتياطي بنجاح إلى $path';
  }

  @override
  String get importSuccess => 'تم استيراد النسخ الاحتياطي بنجاح';

  @override
  String get importConfirm =>
      'هل تريد استعادة هذه النسخة؟ سيحل تخطيطها محل التخطيط الحالي. قد تعود الإعدادات المفقودة من النسخة أو ذات القيم غير الصالحة إلى قيمها الافتراضية.';

  @override
  String get importError =>
      'لا يمكن استعادة الإعدادات من النسخة الاحتياطية. تحقق من الملف وحاول مرة أخرى.';

  @override
  String exportError(String error) {
    return 'فشل تصدير النسخ الاحتياطي: $error';
  }

  @override
  String get shareBackup => 'مشاركة النسخ الاحتياطي';

  @override
  String get shareBackupDescription =>
      'مشاركة النسخ الاحتياطي مع الأجهزة الأخرى على الشبكة المحلية';

  @override
  String get stopSharing => 'إيقاف المشاركة';

  @override
  String get localNetworkSharingActive => 'مشاركة الشبكة المحلية نشطة!';

  @override
  String get localNetworkSharingInstructions =>
      'قم بتوصيل جهاز آخر بنفس شبكة Wi-Fi وافتح عنوان URL التالي في متصفح الويب:';

  @override
  String get localNetworkSharingDetails =>
      'هنا يمكنك تنزيل إعدادات/تخطيط الجهاز الخاص بك أو رفع ملف نسخ احتياطي مرة أخرى إلى هذا الجهاز.';

  @override
  String failedToStartServer(String error) {
    return 'فشل بدء خادم المشاركة: $error';
  }

  @override
  String get notificationBell => 'جرس الإشعارات';

  @override
  String get autoHideNotificationBell => 'إخفاء جرس الإشعارات تلقائياً';

  @override
  String get continueWatching => 'متابعة المشاهدة';

  @override
  String get showContinueWatchingOnHome =>
      'إظهار متابعة المشاهدة على الصفحة الرئيسية';

  @override
  String get permissionDeniedContinueWatching =>
      'الإذن مطلوب لإظهار متابعة المشاهدة';

  @override
  String get interface => 'الواجهة';

  @override
  String get system => 'النظام';

  @override
  String get accentColor => 'لون التمييز';

  @override
  String get miscellaneous => 'متنوع';

  @override
  String get brightnessScheduler => 'مجدول السطوع';

  @override
  String get screensaverSettings => 'إعدادات شاشة التوقف';

  @override
  String get screensaverClockStyle => 'نمط ساعة شاشة التوقف';

  @override
  String get dataUsagePeriod => 'فترة استخدام البيانات';

  @override
  String get notificationAccess => 'الوصول إلى الإشعارات';

  @override
  String get granted => 'مُمنوح';

  @override
  String get permissionRequired => 'الإذن مطلوب';

  @override
  String get systemWidePopupAlert => 'تنبيه منبثق على مستوى النظام';

  @override
  String get overlayPermissionRequired => 'إذن التراكب مطلوب';

  @override
  String get enabled => 'مفعّل';

  @override
  String get disabled => 'معطّل';

  @override
  String get showAppNamesBelowIcons => 'إظهار أسماء التطبيقات أسفل الأيقونات';

  @override
  String get dataUsage => 'استخدام البيانات';

  @override
  String get networkIndicator => 'مؤشر الشبكة';

  @override
  String get homeButtonFix => 'إصلاح زر الصفحة الرئيسية (Google TV)';

  @override
  String get startOnBoot => 'التشغيل عند بدء الجهاز';

  @override
  String get appLanguage => 'اللغة';

  @override
  String get systemDefault => 'افتراضي النظام';

  @override
  String get english => 'الإنجليزية';

  @override
  String get spanish => 'الإسبانية';

  @override
  String get ukrainian => 'الأوكرانية';

  @override
  String get chinese => 'الصينية';

  @override
  String get french => 'الفرنسية';

  @override
  String get german => 'الألمانية';

  @override
  String get japanese => 'اليابانية';

  @override
  String get portuguese => 'البرتغالية';

  @override
  String get russian => 'الروسية';

  @override
  String get italian => 'الإيطالية';

  @override
  String get hindi => 'الهندية';

  @override
  String get korean => 'الكورية';

  @override
  String get arabic => 'العربية';

  @override
  String get turkish => 'التركية';

  @override
  String get hidePersistentNotifications => 'إخفاء الإشعارات الدائمة';

  @override
  String get hidePersistentNotificationsDesc =>
      'إخفاء إشعارات خدمات الخلفية والنظام';

  @override
  String get blockedNotificationApps => 'التطبيقات المحظورة';

  @override
  String get blockAppNotifications => 'حظر الإشعارات';

  @override
  String get unblockAppNotifications => 'إلغاء حظر الإشعارات';

  @override
  String get noBlockedApps => 'لا توجد تطبيقات محظورة';

  @override
  String get persistentNotification => 'دائم';

  @override
  String get unblockAll => 'إلغاء حظر الكل';

  @override
  String get weather => 'الطقس';

  @override
  String get showWeatherWarnings => 'إظهار تحذيرات الطقس والأمطار';

  @override
  String get temperatureUnit => 'وحدة درجة الحرارة';

  @override
  String get celsius => 'مئوية (°C)';

  @override
  String get fahrenheit => 'فهرنهايت (°F)';

  @override
  String get breezyWeatherSetupHint =>
      'قم بتثبيت تطبيق Breezy Weather وتفعيل \'مشاركة البيانات المحلية\' في إعداداته لعرض الطقس وتحذيرات الأمطار.';

  @override
  String get displayAndScreensaver => 'الشاشة وشاشة التوقف';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get continueWatchingDescription =>
      'عرض الأفلام والبرامج التلفزيونية التي تمت مشاهدتها مؤخرًا على الشاشة الرئيسية';

  @override
  String get continueWatchingPermissionDesc =>
      'يلزم الحصول على إذن خاص لقراءة سجل المشاهدة من تطبيقات التلفزيون:';

  @override
  String get requestPermission => 'طلب الإذن';

  @override
  String get dismiss => 'تجاهل';

  @override
  String get openApp => 'فتح';

  @override
  String get notificationOptions => 'خيارات الإشعار';

  @override
  String get noBlockedAppsDesc =>
      'يُسمح لجميع التطبيقات حاليًا بإظهار الإشعارات';

  @override
  String get notificationsAllowed => 'الإشعارات مسموحة';

  @override
  String get notificationsBlocked => 'الإشعارات محظورة';

  @override
  String get dpadDismissHint => 'يسار: تجاهل • موافق: خيارات';

  @override
  String get watchNextDeleteError =>
      'تعذر إزالة العنصر من \"متابعة المشاهدة\". حاول ثانية.';

  @override
  String get hideLauncherTile => 'إخفاء CuteLauncher في شبكة التطبيق';

  @override
  String get hideAndroidSettingsTile =>
      'إخفاء إعدادات Android في مربعات التطبيق';

  @override
  String get animateTileReordering => 'تحريك إعادة ترتيب البلاط';

  @override
  String get imageInputRejected =>
      'هذه الصورة تالفة أو كبيرة جدًا (بحد أقصى 8 MiB و48 ميجابكسل). اختر صورة أخرى.';

  @override
  String get memoryAdvanced => 'التشخيص المتقدم';

  @override
  String get memoryLauncherTitle => 'ذاكرة CuteLauncher';

  @override
  String get memoryUsage => 'استخدام الذاكرة';

  @override
  String memoryChange(String delta) {
    return '$delta مقارنة بالقياس السابق';
  }

  @override
  String get memoryCacheFiles => 'ملفات الصور في الذاكرة';

  @override
  String memoryCacheEntries(int count) {
    return 'العناصر: $count';
  }

  @override
  String memoryCacheResult(String before, String after) {
    return 'ذاكرة الصور المؤقتة: $before → $after';
  }

  @override
  String get memoryStale => 'تعذّر التحديث. يتم عرض القياس السابق.';

  @override
  String get memoryTechnical => 'التفاصيل التقنية';

  @override
  String get memoryObserve => 'مراقبة الذاكرة';

  @override
  String get memoryObserveStart => 'المراقبة لمدة دقيقة';

  @override
  String get memoryObserveStop => 'إيقاف المراقبة';

  @override
  String get memoryObserveRunning => 'جارٍ التسجيل · حتى دقيقة واحدة';

  @override
  String get memoryObserveFinished => 'توقف التسجيل';

  @override
  String get memoryObserveEmpty => 'لا توجد قياسات مسجلة';

  @override
  String memorySeconds(num seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return '$secondsString ث';
  }

  @override
  String get memoryReadingHelp => 'فهم القياسات';

  @override
  String get memorySaverHelp => 'تأثير توفير الذاكرة';

  @override
  String get memorySaveFailed => 'تعذّر حفظ وضع توفير الذاكرة. حاول مرة أخرى.';

  @override
  String get memoryTitle => 'الذاكرة';

  @override
  String get memoryRefresh => 'قياس الذاكرة';

  @override
  String get memoryMeasuring => 'قياس…';

  @override
  String get memoryClear => 'مسح ذاكرة التخزين المؤقت للصور';

  @override
  String get memorySaver => 'توفير الذاكرة';

  @override
  String get memorySaverDescription =>
      'وضع توفير الذاكرة:\n\n• يقلل من ذاكرة التخزين المؤقت للصور ونافذة التحميل المسبق للملصق.\n• تعطيل تمويه خلفية البلاط واللوحة وورق الحائط والمخطط التفصيلي النابض.\n• حدود الظلال على البلاط غير المركزة.\n• مسح ذاكرة التخزين المؤقت عندما ينتقل التطبيق إلى الخلفية.\n• بعد 6 ثوانٍ في الخلفية، تُزال الشاشة الرئيسية من الذاكرة. يُعاد تحميل المربعات عند العودة.\n\nهذه التأثيرات غير متوفرة في الإعدادات أثناء تمكين حفظ الذاكرة. تعود القيم المحفوظة الخاصة بهم عند تعطيل الوضع. قد يتم إعادة تحميل الصور في كثير من الأحيان.';

  @override
  String get memoryPss => 'مشاركة العملية (PSS)';

  @override
  String get memoryRss => 'ذاكرة العملية المقيمة (RSS)';

  @override
  String get memoryEncodedCache => 'ملفات الصور المخزنة مؤقتا';

  @override
  String get memoryDecodedCache => 'الصور التي تم فك تشفيرها مؤقتًا';

  @override
  String get memoryUnavailable => 'غير متاح';

  @override
  String get memoryUnit => 'MiB';

  @override
  String get memoryMeasuredAt => 'تقاس عند';

  @override
  String get memoryExplanation =>
      'تداخل PSS وRSS: لا تقم بإضافتهما معًا. تعد أحجام ذاكرة التخزين المؤقت جزءًا من ذاكرة التطبيق ولا تصف كل الذاكرة التي تحتفظ بها الصور النشطة. يؤدي مسح ذاكرة التخزين المؤقت إلى الحفاظ على إعداداتك وملفاتك؛ يتم تحميل الصور مرة أخرى عند الحاجة. قد يقوم Android بإرجاع الذاكرة لاحقًا. RSS هنا يأتي من النواة وPSS من Android؛ قد يقومون بحساب ذاكرة الرسومات بشكل مختلف.';

  @override
  String get memoryRecommendations =>
      'للحصول على ذاكرة أقل، قم بتمكين الحفظ وإظهار عدد أقل من بطاقات مواصلة المشاهدة واستخدام خلفيات أصغر أو تدرج.';

  @override
  String get memoryMeasurementFailed =>
      'قياس العملية غير متوفر. لا تزال معلومات ذاكرة التخزين المؤقت معروضة.';

  @override
  String get addToCategory => 'أضف إلى الفئة';

  @override
  String get addToFavorites => 'أضف إلى المفضلة';

  @override
  String get removeFromFavorites => 'إزالة من المفضلة';

  @override
  String get setCustomBanner => 'تعيين لافتة مخصصة';

  @override
  String get clearCustomBanner => 'مسح الشعار المخصص';

  @override
  String get bannerSetFailed =>
      'لا يمكن تعيين البانر. تحقق من الوصول إلى الصورة وحدد الملف مرة أخرى.';

  @override
  String get bannerClearFailed => 'تعذرت إزالة الشعار المخصص. حاول ثانية.';

  @override
  String get grantUsagePermission => 'منح إذن الاستخدام';

  @override
  String get removeFromContinueWatching => 'إزالة من متابعة المشاهدة';

  @override
  String hideAllFromApp(String appName) {
    return 'إخفاء الكل من $appName';
  }

  @override
  String get playResume => 'تشغيل / استئناف';

  @override
  String openNamedApp(String appName) {
    return 'افتح $appName';
  }

  @override
  String get selectedAccent => 'لهجة مختارة';

  @override
  String get homeButtonFixHint =>
      'إذا كنت تستخدم Google TV، فقم بتمكين \"Home Button Fix\" ضمن إعدادات إمكانية الوصول لجعل زر الصفحة الرئيسية يفتح هذا المشغل.';

  @override
  String get accessibilityPermission => 'إذن الوصول';

  @override
  String get shareFailed => 'فشلت المشاركة';

  @override
  String shareBackupError(String error) {
    return 'فشلت مشاركة النسخة الاحتياطية: $error';
  }

  @override
  String get exportComplete => 'نجاح التصدير';

  @override
  String get exportFailed =>
      'لا يمكن حفظ النسخة الاحتياطية. تحقق من الوصول إلى المجلد والتخزين المتاح.';

  @override
  String backupLoadError(String error) {
    return 'حدث خطأ أثناء تحميل النسخ الاحتياطية: $error';
  }

  @override
  String get noBackupFiles => 'لم يتم العثور على ملفات النسخ الاحتياطي.';

  @override
  String get importComplete => 'نجاح الاستيراد';

  @override
  String get importFailed => 'فشل الاستيراد';

  @override
  String get importAction => 'استيراد';

  @override
  String get continueWatchingApps => 'متابعة مشاهدة التطبيقات';

  @override
  String get blockedContinueWatching => 'تم حظره من متابعة المشاهدة';

  @override
  String get allAppsCanContinueWatching =>
      'يمكن لجميع التطبيقات المدعومة عرض العناصر في \"متابعة المشاهدة\".';

  @override
  String get unblockApp => 'إلغاء الحظر';

  @override
  String get unblockAllApps => 'إلغاء حظر جميع التطبيقات';

  @override
  String get appsWithContinueWatching => 'تطبيقات مع متابعة المشاهدة';

  @override
  String get watchNextAppsHint =>
      'توفر التطبيقات حاليًا عناصر \"مشاهدة التالي\" على شاشتك الرئيسية';

  @override
  String get noWatchNextApps =>
      'لا توجد تطبيقات توفر حاليًا عناصر متابعة المشاهدة.\nعندما تقوم التطبيقات المدعومة (مثل SmartTube أو خدمات البث) بإضافة عناصر، فسوف تظهر هنا.';

  @override
  String get allInstalledApps => 'جميع التطبيقات المثبتة';

  @override
  String get blockWatchNextHint =>
      'قم بالتبديل لمنع أي تطبيق من إضافة عناصر إلى متابعة المشاهدة';

  @override
  String get cardSize => 'حجم البطاقة';

  @override
  String get maximumItems => 'الحد الأقصى للعناصر';

  @override
  String get playbackProgressBar => 'شريط تقدم التشغيل';

  @override
  String get playbackPercentage => 'نسبة التشغيل';

  @override
  String get episodeVideoDetails => 'تفاصيل الحلقة والفيديو';

  @override
  String get restoreHiddenPrograms => 'استعادة البرامج المخفية';

  @override
  String get allHiddenProgramsRestored => 'تمت استعادة كافة البرامج المخفية';

  @override
  String get watchNextAccessAdb => 'مشاهدة الوصول التالي (مطلوب ADB)';

  @override
  String get supportLtvLauncher => 'دعم LTvLauncher';

  @override
  String get scanToDonate => 'قم بالمسح باستخدام كاميرا هاتفك للتبرع:';

  @override
  String get openInBrowser => 'فتح في المتصفح';

  @override
  String get close => 'إغلاق';

  @override
  String get launcherAuthor => 'CuteLauncher بواسطة Kirill Shchetinnikov';

  @override
  String get launcherCredits =>
      'مشغّل Android TV مستند إلى LTvLauncher من LeanBitLab وFLauncher من Étienne Fesser. مرخّص بموجب GNU GPLv3.';

  @override
  String get projectCredits => 'المشروع والاعتمادات';

  @override
  String get launcherRepository => 'مستودع CuteLauncher';

  @override
  String get originalProject => 'المشروع الأصلي: LTvLauncher';

  @override
  String get noInputsDetected => 'لم يتم الكشف عن أي مدخلات';

  @override
  String get reorderSectionsHint =>
      '▲ / ▼ لاختيار قسم · OK للفتح · ◄ / ► لبدء النقل';

  @override
  String get customName => 'الاسم المخصص';

  @override
  String get mostUsed => 'تردد الإطلاق';

  @override
  String get lastUsed => 'آخر استخدام';

  @override
  String get clearAll => 'مسح الكل';

  @override
  String get allCaughtUp => 'جميع المحاصرين!';

  @override
  String get notificationAccessAdb => 'الوصول إلى الإشعارات (مطلوب ADB)';

  @override
  String get openAppInfo => 'افتح معلومات التطبيق';

  @override
  String get overlayPermission => 'إذن التراكب';

  @override
  String get clockMinimal => 'الحد الأدنى';

  @override
  String get clockMinimalDescription => 'خط رفيع وأنيق (افتراضي)';

  @override
  String get clockBold => 'جريئة';

  @override
  String get clockBoldDescription => 'خط سميك ومرئي للغاية';

  @override
  String get clockRetro => 'الرجعية';

  @override
  String get clockRetroDescription => 'أحادية المسافة، نمط المحطة الرجعية';

  @override
  String get clockElegant => 'أنيق';

  @override
  String get clockElegantDescription => 'الخط الرقيق الكلاسيكي';

  @override
  String get clockNeon => 'نيون';

  @override
  String get clockNeonDescription => 'رفيع للغاية، طراز متوهج';

  @override
  String get clockPixel => 'بكسل';

  @override
  String get clockPixelDescription => 'جريئة أحادية المسافة، تشعر بالممرات';

  @override
  String get clockDigital => 'رقمي';

  @override
  String get clockDigitalDescription => 'عرض أحادي المسافة نظيف';

  @override
  String get themeDefault => 'الافتراضي';

  @override
  String get themePremium => 'قسط';

  @override
  String get themeClassic => 'كلاسيكي';

  @override
  String get themeCapsule => 'كبسولة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get actionCancelled => 'تم إلغاء الإجراء';

  @override
  String get ok => 'حسنًا';

  @override
  String get accessibilityGuide =>
      'افتح إعدادات الجهاز يدويًا، ثم إمكانية الوصول → CuteLauncher Home Button Fix، وقم بتمكين الخدمة. يعتمد موقع هذه القائمة واسمها على الشركة المصنعة للجهاز لديك.';

  @override
  String get notificationPermissionGuide =>
      'لا يمكن فتح إعدادات الوصول إلى الإشعارات على هذا الجهاز. إن السماح بالإشعارات الصادرة في معلومات التطبيق لا يمنح الوصول إلى الإشعارات من التطبيقات الأخرى.\n\nقم بتوصيل الجهاز الخاص بك عبر ADB وقم بتشغيل:';

  @override
  String get overlayPermissionGuide =>
      'لا يمكن فتح إعدادات إذن التراكب تلقائيًا.\n\nلتمكين النوافذ المنبثقة على التطبيقات الأخرى، قم بتوصيل الجهاز الخاص بك عبر ADB وقم بتشغيل:';

  @override
  String get watchNextPermissionGuide =>
      'لقراءة بطاقات متابعة المشاهدة من التطبيقات الأخرى، يتطلب Android TV وجود READ_WRITE_WATCH_NEXT_PROGRAMS.\n\nقم بتوصيل الجهاز الخاص بك عبر ADB وقم بتشغيل:';

  @override
  String get watchNextAccess => 'متابعة مشاهدة الوصول';

  @override
  String itemsCount(int count) {
    return 'عناصر $count';
  }

  @override
  String displayUpToItems(int count) {
    return 'عرض ما يصل إلى $count العناصر الأخيرة';
  }

  @override
  String get unlimitedItems => 'غير محدود';

  @override
  String get allAvailableItems => 'عرض كافة العناصر المتاحة';

  @override
  String get defaultOption => 'الافتراضي';

  @override
  String get manage => 'إدارة';

  @override
  String blockedCount(int count) {
    return 'تم حظر $count';
  }

  @override
  String hiddenCount(int count) {
    return '$count مخفي';
  }

  @override
  String blockedWatchNextCount(int count) {
    return 'تم الحظر من متابعة المشاهدة ($count)';
  }

  @override
  String get sizeExtraSmall => 'صغير جدًا';

  @override
  String get sizeVerySmall => 'صغير جدًا';

  @override
  String get sizeSmall => 'صغير';

  @override
  String get sizeCompact => 'مدمج';

  @override
  String get sizeMediumSmall => 'متوسطة صغيرة';

  @override
  String get sizeMedium => 'متوسط';

  @override
  String get sizeStandardDefault => 'قياسي (افتراضي)';

  @override
  String get sizeMediumLarge => 'متوسطة كبيرة';

  @override
  String get sizeLarge => 'كبير';

  @override
  String get sizeVeryLarge => 'كبير جدًا';

  @override
  String get sizeExtraLarge => 'كبير جدًا';

  @override
  String get sizeHuge => 'ضخم';

  @override
  String get tvApps => 'تطبيقات التلفزيون';

  @override
  String get nonTvApps => 'تطبيقات غير تلفزيونية';

  @override
  String get moviesShows => 'الأفلام والعروض';

  @override
  String get music => 'موسيقى';

  @override
  String get games => 'العاب';

  @override
  String get entertainment => 'الترفيه';

  @override
  String get liveTv => 'البث التلفزيوني المباشر';

  @override
  String get sports => 'الرياضة';

  @override
  String get news => 'أخبار';

  @override
  String get tools => 'أدوات';

  @override
  String get favorites => 'المفضلة';

  @override
  String get customSectionName => 'مخصص...';

  @override
  String get selectSectionName => 'حدد اسمًا';

  @override
  String get weeklyUsage => 'أسبوعي:';

  @override
  String get monthlyUsage => 'شهريا:';

  @override
  String get dailyUsage => 'يوميا:';

  @override
  String get appError => 'حدث خطأ ما';

  @override
  String get weatherRain => 'المطر';

  @override
  String get weatherSnow => 'ثلج';

  @override
  String get weatherStorm => 'عاصفة';

  @override
  String get weatherToday => 'اليوم';

  @override
  String get weatherTomorrow => 'غدا';

  @override
  String weatherOnDay(String day) {
    return 'على $day';
  }

  @override
  String weatherWarning(String probability, String condition, String day) {
    return '$probability$condition $day';
  }

  @override
  String get backupShareTitle => 'النسخ الاحتياطي CuteLauncher';

  @override
  String get noApplicationsFound => 'لم يتم العثور على أي تطبيقات';

  @override
  String get invalidDateFormat => 'التنسيق غير صالح';

  @override
  String get selectDateFormats => 'حدد التنسيقات أدناه';

  @override
  String activeItemsCount(int count) {
    return '$count العناصر النشطة';
  }

  @override
  String get colorPurple => 'أرجواني';

  @override
  String get colorTeal => 'البط البري';

  @override
  String get colorBlue => 'أزرق';

  @override
  String get colorOrange => 'برتقالي';

  @override
  String get colorPink => 'وردي';

  @override
  String get colorGreen => 'أخضر';

  @override
  String get colorWhite => 'أبيض';

  @override
  String get colorYellow => 'أصفر';

  @override
  String get colorRed => 'أحمر';

  @override
  String get colorCyan => 'سماوي';

  @override
  String get colorIndigo => 'نيلي';

  @override
  String get colorLime => 'الجير';

  @override
  String get colorAmber => 'العنبر';

  @override
  String get colorRose => 'روز';

  @override
  String get colorIceBlue => 'الجليد الأزرق';

  @override
  String get memoryFeatures => 'الذاكرة حسب الميزة (ذاكرة التخزين المؤقت)';

  @override
  String get memoryAppIcons => 'أيقونات التطبيقات (RAM)';

  @override
  String get memoryAppBanners => 'لافتات التطبيق (RAM)';

  @override
  String get memoryWatchNextPosters => 'مواصلة مشاهدة الملصقات';

  @override
  String get memoryOtherCaches => 'مخابئ الصور المشفرة الأخرى';

  @override
  String get memoryFeaturesExplanation =>
      'هذه هي وحدات بايت الصورة التي تم الاحتفاظ بها، والتي تم تضمينها بالفعل في إجمالي ذاكرة التخزين المؤقت المشفرة. الصفر يعني عدم وجود بايتات محتجزة في ذاكرة التخزين المؤقت هذه، وليس أن الميزة لا تستخدم أي ذاكرة. تشترك الخلفيات والصور المعروضة في ذاكرة التخزين المؤقت التي تم فك تشفيرها أعلاه؛ قد تكون الصور النشطة خارجها. لا يمكن تقسيم الطقس والإشعارات وكائنات Dart والمحرك حسب الميزة هنا. تم الإبلاغ عن رسومات الواجهة المشتركة أعلاه بواسطة Android وتم تضمينها بالفعل في PSS. ذاكرتهم جزء من العملية الإجمالية. لا تقم بإضافة هذه القيم المتداخلة.';

  @override
  String get memoryGraphics => 'رسومات الواجهة (مضمنة في PSS)';

  @override
  String get categoryVisible => 'إظهار الفئة';

  @override
  String get hiddenCategories => 'الفئات المخفية';

  @override
  String get visibleCategories => 'فئات مرئية';

  @override
  String get backupSavedToSelectedLocation =>
      'تم حفظ النسخة الاحتياطية في الموقع المحدد';

  @override
  String get tileHorizontalGap => 'التباعد الأفقي';

  @override
  String get tileVerticalGap => 'تباعد عمودي';

  @override
  String get tileShadow => 'الظل';

  @override
  String get tileCornerRadius => 'تقريب الزاوية';

  @override
  String get tileIconScale => 'حجم الأيقونة';

  @override
  String get tileBackgroundColor => 'خلفية البلاط';

  @override
  String get tileLabelSize => 'حجم التسمية';

  @override
  String get resetAppearance => 'إعادة ضبط المظهر';

  @override
  String get tileAppearance => 'مظهر البلاط';

  @override
  String get tileLabelColor => 'لون التسمية';

  @override
  String get tilePreviewName => 'تطبيق عينة';

  @override
  String get tileProportions => 'نسب البلاط';

  @override
  String get tileLarge => 'كبير';

  @override
  String get tileLabelBelow => 'أسفل البلاط';

  @override
  String get tileLabelInside => 'داخل البلاط';

  @override
  String get tileFocusScale => 'تكبير';

  @override
  String get tileMedium => 'متوسط';

  @override
  String get tileFocusBorder => 'لا حركة';

  @override
  String get tileSize => 'حجم البلاط';

  @override
  String get tileCompact => 'مدمج';

  @override
  String get tileLabelPosition => 'موقف التسمية';

  @override
  String get tileFocusEffect => 'تأثير التركيز';

  @override
  String get tileFocusStrength => 'تسليط الضوء على شدة';

  @override
  String get panelIndependent => 'الإعدادات المخصصة';

  @override
  String get panelAppearance => 'نمط اللوحة العلوية';

  @override
  String get panelBackground => 'خلفية اللوحة';

  @override
  String get blurPerformanceHint =>
      'التمويه قد يقلل من النعومة. يتم تعطيله أثناء تشغيل حفظ الذاكرة.';

  @override
  String get tileBlur => 'طمس وراء البلاط';

  @override
  String get panelBlur => 'طمس خلف اللوحة العلوية';

  @override
  String get panelShared => 'مثل الألواح';

  @override
  String get weatherMinutes => 'دقيقة';

  @override
  String get weatherOpenMeteoCredit =>
      'الطقس: Open-Meteo (open-meteo.com)، CC BY 4.0. API مجاني للاستخدام غير التجاري.';

  @override
  String get weatherRateLimit => 'تم الوصول إلى حد الطلب. حاول لاحقًا.';

  @override
  String get weatherYandexCredit =>
      'الطقس: الطقس ياندكس (yandex.ru/pogoda). يعتمد الوصول على خطة API الخاصة بك.';

  @override
  String get yandexWeather => 'ياندكس ويذر (REST)';

  @override
  String get weatherAuthorizationError =>
      'رفض مزود الطقس الطلب. تحقق من مفتاح API وقم بالوصول إلى الخدمة المحددة.';

  @override
  String get weatherYandexHint =>
      'يتطلب مفتاحًا يتمتع بإمكانية الوصول إلى توقعات REST. قد لا يعمل مفتاح خطة Yandex أخرى.';

  @override
  String get weatherSource => 'مصدر الطقس';

  @override
  String get weatherInterval => 'الفاصل الزمني للتحديث';

  @override
  String get weatherLongitude => 'خط الطول (-180 إلى 180)';

  @override
  String get weatherKeyRequired => 'أضف مفتاح Yandex API.';

  @override
  String get weatherLocationName => 'اسم المدينة (اختياري)';

  @override
  String get weatherLocation => 'الموقع';

  @override
  String get weatherApiKey => 'مفتاح ياندكس API';

  @override
  String get weatherInvalidResponse =>
      'قام مصدر الطقس بإرجاع بيانات غير صالحة.';

  @override
  String get weatherUnavailable =>
      'الطقس غير متوفر. يتم الاحتفاظ بالبيانات المستلمة مسبقًا إذا كانت متوفرة. تقتصر عمليات إعادة المحاولة على مرة واحدة كل 5 دقائق.';

  @override
  String get weatherStale => 'الطقس السابق';

  @override
  String get weatherLatitude => 'خط العرض (-90 إلى 90)';

  @override
  String get weatherCoordinatesError =>
      'اختر مدينة أو أدخل الإحداثيات أو حدّد الموقع تلقائيًا.';

  @override
  String get weatherRefresh => 'تحديث الطقس';

  @override
  String get weatherKeyPrivate =>
      'مخزنة فقط على هذا الجهاز، مستبعدة من النسخ الاحتياطية. الإدخال الفارغ يزيل المفتاح.';

  @override
  String get weatherUpdated => 'تم التحديث';

  @override
  String get onlineWallpaperError =>
      'غير قادر على تحميل هذه الصورة. يتم الاحتفاظ بالخلفية السابقة. حدد \"تحديث الخلفية\" لإعادة محاولة التنزيل.';

  @override
  String get onlineWallpaperHint =>
      'تُحفظ آخر صورة لاستخدامها دون اتصال (بحد أقصى 8 MiB).';

  @override
  String get onlineWallpaperHours => 'ح';

  @override
  String get onlineWallpaperInterval => 'تحميل الفاصل الزمني';

  @override
  String get onlineWallpaper => 'خلفية على الانترنت';

  @override
  String get onlineWallpaperUrlError =>
      'أدخل صورة HTTPS مباشرة URL بدون تفاصيل تسجيل الدخول.';

  @override
  String get onlineWallpaperEnabled => 'استخدم ورق الحائط على الإنترنت';

  @override
  String get onlineWallpaperSource => 'مصدر الصورة';

  @override
  String get bingWallpaper => 'صورة اليوم Bing';

  @override
  String get onlineWallpaperUrlSource => 'مباشر HTTPS URL';

  @override
  String get updatePlayOnly =>
      'يتلقى هذا التثبيت التحديثات من خلال Google Play.';

  @override
  String get updateCheck => 'تحقق الآن';

  @override
  String get updateInstalled => 'تم التثبيت';

  @override
  String get updateDownloadInstall => 'تحميل وتثبيت';

  @override
  String get updateNoRelease => 'لا يتوفر أي إصدار متوافق أحدث.';

  @override
  String get updateIncompatible =>
      'لا يتطابق APK مع هذا التطبيق أو الشهادة أو الإصدار الأحدث. تم حظر التثبيت.';

  @override
  String get updateError =>
      'غير قادر على التحقق من برنامج التثبيت أو تنزيله أو فتحه. حاول مرة أخرى لاحقًا.';

  @override
  String get updateAvailable => 'التحديث متاح';

  @override
  String get appUpdates => 'تحديثات التطبيق';

  @override
  String get updatePermission =>
      'اسمح بالتثبيت من هذا التطبيق في إعدادات Android، ثم ارجع هنا واضغط على \"تثبيت\" مرة أخرى.';

  @override
  String get updateInstall => 'قم بتثبيت التحديث الذي تم تنزيله';

  @override
  String get updateHint =>
      'المصدر: GitHub / KirillShchetinnikov/CuteLauncher-Releases. يتم تشغيل عمليات الفحص التلقائي أثناء فتح المشغل. يبدأ التنزيل عندما تختاره؛ يطلب منك Android تأكيد التثبيت. يتم الاحتفاظ بالبيانات الخاصة بك.';

  @override
  String get updateAutomatic => 'تحقق تلقائيا مرة واحدة في اليوم';

  @override
  String get allApplications => 'جميع التطبيقات';

  @override
  String get adbAccessibility => 'تمكين إصلاح زر الصفحة الرئيسية';

  @override
  String get adbAuthorization =>
      'قم باعتماد ترخيص ADB على الجهاز، ثم حاول مرة أخرى.';

  @override
  String get adbChangeConfirm =>
      'هل تريد تطبيق إعداد النظام هذا من خلال ADB؟ يتم حفظ تطبيق المنزل السابق قبل تغييره؛ ويتم الحفاظ على خدمات إمكانية الوصول الأخرى.';

  @override
  String get adbCheck => 'تحقق من الاتصال';

  @override
  String get adbDenied => 'ولم يسمح النظام أو يؤكد هذا التغيير.';

  @override
  String get adbDisable => 'تعطيل المشغل السابق';

  @override
  String get adbDisableConfirm =>
      'هل تريد تعطيل المشغل السابق المحفوظ؟ يتطلب هذا أن يكون CuteLauncher هو تطبيق Home الحالي. قم باستعادته باستخدام إجراء الاسترداد في هذا الإعداد.';

  @override
  String get adbHint =>
      'النموذج الأولي لهذا الجهاز فقط (127.0.0.1). قم بتمكين TCP ADB في خيارات المطور، وأدخل المنفذ الخاص به وقم بالموافقة على مطالبة التفويض على الجهاز. تصحيح الأخطاء اللاسلكية باستخدام رمز الاقتران غير مدعوم حتى الآن. يبقى المفتاح الخاص على هذا الجهاز، خارج النسخ الاحتياطية.';

  @override
  String get adbHome => 'اجعل CuteLauncher هو تطبيق المنزل';

  @override
  String get adbInvalid => 'أدخل منفذًا بين 1024 و65535.';

  @override
  String get adbNoRecovery =>
      'الاستعادة غير متاحة: لم يتم العثور على مشغل آخر أو حالة خدمة محفوظة.';

  @override
  String get remoteSeparateAdbSession => 'اتصال ADB منفصل لكل إجراء';

  @override
  String get adbPersistentBackgroundSession => 'جلسة دائمة لأوامر الخلفية';

  @override
  String get adbPersistentManualSession => 'جلسة دائمة للإجراءات اليدوية';

  @override
  String get adbGeneralSessionHelp =>
      'لأوامر الخلفية والإجراءات اليدوية اتصالان مستقلان عبر ADB. عند تفعيل الجلسة الدائمة لأحدهما، يبقى اتصاله مفتوحًا بعد أول طلب ناجح. وعند إيقافها، يُفتح اتصال جديد لكل عملية.';

  @override
  String get adbPort => 'منفذ تي سي بي ADB';

  @override
  String get adbReady => 'تم تأكيد الوصول إلى ADB.';

  @override
  String get adbRootWarning =>
      'اتصل CuteLauncher عبر ADB بصلاحيات الجذر. ترك تصحيح أخطاء ADB بصلاحيات الجذر غير آمن.';

  @override
  String get adbRestore => 'استعادة المشغل السابق';

  @override
  String get adbSuccess => 'تم تطبيق التغيير والتحقق منه.';

  @override
  String get adbTitle => 'إعداد ADB';

  @override
  String get adbUnavailable =>
      'غير قادر على الاتصال. تحقق من TCP ADB والمنفذ ومطالبة الترخيص.';

  @override
  String get nightModeScheduled => 'استخدام الجدول الزمني';

  @override
  String get nightModeTitle => 'الوضع الليلي';

  @override
  String get nightModeScope =>
      'هناك حاجة إلى إذن تراكب لتعتيم التطبيقات الأخرى. بدونها، يعمل التعتيم داخل CuteLauncher. لا يحتاج مرشح TCL إلى إذن تراكب. التعتيم الذي يزيد عن 80% قد يمنع Android الإدخال باللمس في التطبيقات الأخرى؛ لا تزال مفاتيح التحكم عن بعد الخاصة بالجهاز تعمل.';

  @override
  String get nightModeEnd => 'نهاية';

  @override
  String get nightModeStart => 'ابدأ';

  @override
  String get nightModeDim => 'يعتم';

  @override
  String get nightModeWarmth => 'مرشح دافئ';

  @override
  String get nightModeScheduleHint =>
      'يستخدم وقت الجهاز المحلي. يتم دعم فترات بين عشية وضحاها. تعمل أوقات البدء والانتهاء المتساوية على تعطيل عامل التصفية المجدول.';

  @override
  String get nightModeEnabled => 'تمكين الوضع الليلي';

  @override
  String get nightModePermission => 'السماح بالعرض على التطبيقات الأخرى';

  @override
  String get nightModePermissionGranted =>
      'العرض على التطبيقات الأخرى مسموح به';

  @override
  String get backupDownloadsFailed =>
      'لا يمكن حفظ النسخة الاحتياطية للتنزيلات.';

  @override
  String get backupSaveDownloads => 'حفظ النسخة الاحتياطية للتنزيلات';

  @override
  String get adbRestoreAccessibility => 'استعادة إمكانية الوصول';

  @override
  String get nightModeAdbConfirm =>
      'هل تريد السماح لـ CuteLauncher بالعرض فوق التطبيقات الأخرى باستخدام ADB المحلي؟ قم بتمكين تصحيح أخطاء TCP أولاً ثم قم بتخويل الاتصال. يستخدم المنفذ المحفوظ في معالج ADB، أو 5555.';

  @override
  String get nightModeAdbPermission => 'منح الإذن من خلال ADB';

  @override
  String get nightModeNotificationsHint =>
      'يتيح لك الإشعار إيقاف تشغيل عامل التصفية خارج CuteLauncher. بدونها، استخدم هذه القائمة.';

  @override
  String get nightModeNotificationsAllowed => 'يسمح بإشعار الوضع الليلي';

  @override
  String get nightModeNotifications => 'السماح بإشعار الوضع الليلي';

  @override
  String get categoryLastVisibleHint => 'يجب أن تظل فئة واحدة على الأقل مرئية.';

  @override
  String get diagnosticsClear => 'مسح تشخيصات الجلسة';

  @override
  String get diagnosticsReady => 'التقرير جاهز';

  @override
  String get diagnosticsCreate => 'إنشاء تقرير';

  @override
  String get diagnosticsOperations => 'العمليات المسجلة';

  @override
  String get diagnosticsCopied => 'تم نسخ التقرير';

  @override
  String get diagnosticsSharingNotice =>
      'أرسل ملف التشخيص إلى مطوّر CuteLauncher فقط عبر رسالة خاصة. يحتوي الملف على معلومات عن الجهاز والنظام وتشغيل CuteLauncher.\n\nيتضمن التقرير الموسّع أيضًا قائمة التطبيقات المثبّتة وإصداراتها وحالتها، بالإضافة إلى أسماء الأقسام ومحتواها وترتيبها.';

  @override
  String get diagnosticsStartRecording => 'بدء التشخيص الموسّع';

  @override
  String get diagnosticsFinishRecording => 'إنهاء التسجيل وإنشاء التقرير';

  @override
  String get diagnosticsStopRecording => 'إيقاف التسجيل';

  @override
  String get diagnosticsCreateExtended => 'إنشاء تقرير موسّع';

  @override
  String get diagnosticsRecordingActive => 'التسجيل الموسّع جارٍ';

  @override
  String get diagnosticsRecordingStopped => 'انتهى التسجيل';

  @override
  String get diagnosticsExtendedReady => 'التقرير الموسّع جاهز';

  @override
  String get diagnosticsRecordingFailed => 'تعذر بدء التسجيل الموسّع.';

  @override
  String get diagnosticsHint =>
      'يتضمن التقرير الأساسي معلومات الجهاز والأذونات والإعدادات وآخر 20 عملية كحد أقصى. للحصول على تقرير مفصل، ابدأ التشخيص الموسّع وأعد إظهار المشكلة ثم ارجع إلى هنا. يستمر التسجيل حتى 10 دقائق. يتضمن التقرير الموسّع سجلات مفصلة ونتائج التوافق والتطبيقات والأقسام. لا يُرسل شيء تلقائيًا.';

  @override
  String get diagnosticsTitle => 'تشخيص الأخطاء';

  @override
  String get diagnosticsCopyFailed => 'لا يمكن نسخ التقرير.';

  @override
  String get diagnosticsCopy => 'نسخ التقرير';

  @override
  String get diagnosticsCreating => 'جارٍ إنشاء التقرير...';

  @override
  String get tclBlueLightTitle => 'TCL مرشح الضوء الأزرق';

  @override
  String get tclBlueLightError =>
      'تعذر قراءة أو التحقق من إعداد عامل التصفية TCL. قم بتحديث حالته وحاول مرة أخرى.';

  @override
  String get tclBlueLightUnsupported =>
      'واجهة مرشح TCL غير متوفرة على هذا الجهاز.';

  @override
  String get tclBlueLightRefresh => 'قم بتحديث حالة عامل التصفية TCL';

  @override
  String get tclBlueLightHint =>
      'يتحكم في مرشح حماية صحة العين المدمج في التلفزيون. ويمكنه أيضًا متابعة جدول الوضع الليلي.';

  @override
  String get nightSolarSchedule => 'غروب الشمس وشروق الشمس';

  @override
  String get nightNextStart => 'البداية التالية';

  @override
  String get nightScheduleTimeHint =>
      'تستخدم الأوقات المنطقة الزمنية للجهاز. الإزاحات السلبية سابقة؛ الإزاحات الإيجابية تأتي في وقت لاحق.';

  @override
  String get nightTemperature => 'تصفية درجة حرارة اللون';

  @override
  String get nightScheduleSettings => 'إعدادات الجدول الزمني';

  @override
  String get nightCityName => 'اسم المدينة';

  @override
  String get nightSkipUntilNext => 'تعطيل الوضع الليلي حتى غروب الشمس التالي';

  @override
  String get nightSunriseOffset => 'النهاية بالنسبة لشروق الشمس';

  @override
  String get nightEnableUntilMorning =>
      'تمكين الوضع الليلي حتى شروق الشمس التالي';

  @override
  String get nightPermissions => 'الأذونات';

  @override
  String get nightTclSchedule => 'تضمين مرشح TCL في الجدول الزمني';

  @override
  String get nightSearchCity => 'بحث';

  @override
  String get nightRefreshSun => 'تحديث شروق الشمس وغروبها';

  @override
  String get nightSolarUnavailable =>
      'اختر مدينة وقم بتحديث أوقات الشمس. إذا لم يكن شروق الشمس أو غروبها متاحًا، فسيتوقف الجدول الشمسي مؤقتًا.';

  @override
  String get nightSunsetOffset => 'ابدأ بالنسبة لغروب الشمس';

  @override
  String get nightCityHint =>
      'اختر مدينتك بدلاً من منح الوصول إلى الموقع. يتم إرسال الإحداثيات المحددة إلى Sunrise-Sunset.org، أو GeoNames كبديل، لاسترداد أوقات الشمس.';

  @override
  String get nightResumeSchedule => 'العودة إلى الجدول الزمني';

  @override
  String get nightScheduleSource => 'نوع الجدول الزمني';

  @override
  String get nightSolarCached =>
      'استخدام أوقات الشمس المخزنة مؤقتًا؛ ستتم إعادة محاولة تحديث الإنترنت تلقائيًا.';

  @override
  String get nightTclScheduleHint =>
      'يستخدم نفس الجدول الزمني أثناء تمكين الوضع الليلي. تستمر التغييرات اليدوية على مرشح TCL حتى عملية النقل المجدولة التالية. ليس هناك حاجة إلى إذن تراكب.';

  @override
  String get nightRefreshPermission => 'تحديث حالة الإذن';

  @override
  String get nightCityNotFound => 'لم يتم العثور على مدن. حاول اسم آخر.';

  @override
  String get nightNoOffset => 'لا تعويض';

  @override
  String get nightManualSchedule => 'جدول مخصص';

  @override
  String get nightChooseCity => 'اختر المدينة';

  @override
  String get nightPermissionUnknown => 'حالة إذن التراكب غير معروفة';

  @override
  String get nightNextEnd => 'النهاية القادمة';

  @override
  String get nightTemporaryOff => 'يعتم مؤقتا حتى';

  @override
  String get nightCitySearchFailed =>
      'لا يمكن البحث عن المدن. تحقق من اتصالك بالإنترنت.';

  @override
  String get nightSolarAttribution =>
      'تُجلب أوقات الشروق والغروب من Sunrise-Sunset.org، ويُستخدم GeoNames عند تعذر ذلك. عند انقطاع الإنترنت تُحسب الأوقات الناقصة على الجهاز.';

  @override
  String get nightTemporaryOn => 'يتم التعتيم مؤقتًا حتى';

  @override
  String get homeScreen => 'الشاشة الرئيسية';

  @override
  String get appearanceSettings => 'المظهر';

  @override
  String get generalSettings => 'متقدم';

  @override
  String get advancedSettings => 'متقدم';

  @override
  String get controlAndStartup => 'المشغّل والتحكم بالجهاز';

  @override
  String get sectionsAndOrder => 'الأقسام والترتيب';

  @override
  String get topPanel => 'اللوحة العلوية';

  @override
  String get tileStyle => 'نمط البلاط';

  @override
  String get tilesAndLabels => 'البلاط والعلامات';

  @override
  String get highlightAndAnimation => 'تسليط الضوء والرسوم المتحركة';

  @override
  String get androidTvSettings => 'إعدادات Android TV';

  @override
  String get weatherSettings => 'إعدادات الطقس';

  @override
  String get showHighlightOutline => 'إظهار الخطوط العريضة المميزة';

  @override
  String get resetTilesAndPanel => 'إعادة ضبط إعدادات البلاط واللوحة';

  @override
  String get resetTilesAndPanelHint =>
      'هل تريد إعادة تعيين معلمات التجانب والتسمية والتمييز واللوحة العلوية الإضافية؟ يتم الحفاظ على ورق الحائط ولون التمييز ونمط البلاط ورؤية الملصق.';

  @override
  String get panelAppearanceSettings => 'مظهر اللوحة العلوية';

  @override
  String get panelSharedHint => 'تغيير المظهر في إعدادات البلاط.';

  @override
  String get effectsCompatibilityHint =>
      'مظهر إضافي: المخطط التفصيلي مرئي دائمًا ولا ينبض. لا يحتوي نمط الأبعاد على مخطط تفصيلي قديم؛ الكلاسيكية لا تنبض. تؤثر الشدة على الحجم والظل. القياس محدود المساحة.';

  @override
  String get sizeAndLayout => 'الحجم والتخطيط';

  @override
  String get labelsGroup => 'التسميات';

  @override
  String get surfaceGroup => 'السطح';

  @override
  String get clockAndDateGroup => 'الساعة والتاريخ';

  @override
  String get networkAndTrafficGroup => 'الشبكة وحركة المرور';

  @override
  String get buttonsGroup => 'الأزرار';

  @override
  String get notificationAppsHint =>
      'اختر التطبيقات التي تريد حظر إشعاراتها. يعني المفتاح المفعّل أن الإشعارات محظورة. تبقى القائمة مرتبة أبجديًا.';

  @override
  String get notificationPanelLink => 'مظهر اللوحة العلوية';

  @override
  String get overlayAccessAdb => 'العرض فوق التطبيقات الأخرى (ADB)';

  @override
  String get tileStyleModern => 'حديث';

  @override
  String get tileStyleVolume => 'الأبعاد';

  @override
  String get showTime => 'عرض الوقت';

  @override
  String get showDate => 'تاريخ العرض';

  @override
  String get showWeather => 'عرض الطقس';

  @override
  String get showNetwork => 'إظهار حالة الشبكة';

  @override
  String get showTraffic => 'عرض حركة المرور';

  @override
  String get scheduledBrightness => 'السطوع المقرر';

  @override
  String get followTileStyle => 'اتبع الاسلوب';

  @override
  String get androidTvSettingsHint => 'افتح إعدادات نظام الجهاز';

  @override
  String get autoHideTopPanel => 'إخفاء اللوحة تلقائيًا';

  @override
  String get showSectionTitles => 'إظهار عناوين الأقسام';

  @override
  String get usageDaily => 'يوميا';

  @override
  String get usageWeekly => 'أسبوعيا';

  @override
  String get usageMonthly => 'شهريا';

  @override
  String get onlineWallpaperAddress => 'عنوان الصورة (HTTPS)';

  @override
  String get watchNextAppLimits => 'الحدود لكل تطبيق';

  @override
  String get watchNextAppLimitsHint =>
      'تنطبق حدود المصدر قبل الحد الإجمالي. يحتفظ برنامج Unlimited بالحد الإجمالي فقط؛ المحتوى المخفي يظل مخفيًا.';

  @override
  String get rememberCategoryFocus => 'تذكر آخر بطاقة مركزة';

  @override
  String get automaticBackups => 'النسخ الاحتياطي للإعدادات ومزامنتها';

  @override
  String get automaticBackupsHint =>
      'نسخ يومية من الإعدادات والخلفيات واللافتات أثناء تنشيط المشغل. يتم تشغيل النسخة المفقودة بعد العودة إلى المشغل. تم تخزينها بشكل خاص على هذا الجهاز، بما يصل إلى 256 MiB؛ تؤدي إزالة التطبيق أو بياناته إلى حذفها. احتفظ بنسخة احتياطية خارجية أيضًا.';

  @override
  String get automaticBackupsEnabled => 'النسخ الاحتياطي التلقائي اليومي';

  @override
  String get automaticBackupsKeep => 'نسخ للاحتفاظ بها';

  @override
  String get automaticBackupCreateNow => 'قم بإنشاء نقطة استعادة الآن';

  @override
  String get automaticBackupFailed =>
      'فشلت عملية النسخ الاحتياطي. تحقق من المساحة الحرة وحاول مرة أخرى.';

  @override
  String get restorePoints => 'استعادة النقاط';

  @override
  String get noRestorePoints => 'لا توجد نقاط استعادة حتى الآن';

  @override
  String get updatePrereleases => 'التحديث إلى الإصدارات التجريبية';

  @override
  String get topPanelObjectsTitle => 'عناصر اللوحة العلوية';

  @override
  String get quickPanelObjectsTitle => 'عناصر الإعدادات السريعة';

  @override
  String get topPanelObjects => 'العناصر وترتيبها';

  @override
  String get panelTextBackground => 'خلفية النص والزر';

  @override
  String get panelTextBackgroundColor => 'لون خلفية النص والزر';

  @override
  String get panelTextColor => 'لون النص والزر';

  @override
  String get panelTextSize => 'حجم النص والزر';

  @override
  String get panelHeight => 'ارتفاع اللوحة';

  @override
  String get panelFont => 'خط النص';

  @override
  String get fontSans => 'بلا رقيق';

  @override
  String get fontSerif => 'شريف';

  @override
  String get fontMono => 'مونوسبيس';

  @override
  String get fontCondensed => 'مكثفة';

  @override
  String get trafficPermissionGranted =>
      'تم منح الوصول إلى إحصاءات حركة المرور';

  @override
  String get background => 'الخلفية';

  @override
  String get backgroundParameters => 'إعدادات المصدر';

  @override
  String get resetAppearanceHint =>
      'إعادة ضبط الخلفية واللكنة والبلاط والعلامات والتمييز والرسوم المتحركة؟';

  @override
  String get wallpaperDimming => 'شدة التعتيم';

  @override
  String get wallpaperPlacement => 'التنسيب';

  @override
  String get wallpaperVideoPlayer => 'مشغّل الفيديو';

  @override
  String get wallpaperDisplay => 'عرض ورق الحائط';

  @override
  String get wallpaperContain => 'إظهار الصورة كاملة';

  @override
  String get wallpaperBlurred => 'أكثر من نسخة غير واضحة';

  @override
  String get wallpaperCover => 'ملء الشاشة';

  @override
  String get wallpaperBrightness => 'سطوع ورق الحائط';

  @override
  String get wallpaperSaturation => 'التشبع';

  @override
  String get categoryPadding => 'حشوة الفئة';

  @override
  String get categoryLight => 'ضوء';

  @override
  String get categoryBlue => 'أزرق';

  @override
  String get categoryPurple => 'أرجواني';

  @override
  String get categoryAllRows => 'الكل';

  @override
  String get categoryTeal => 'البط البري';

  @override
  String get categoryMaxRows => 'صفوف شبكية مرئية';

  @override
  String get categoryDark => 'الظلام';

  @override
  String get categoryAppearance => 'مظهر الفئة';

  @override
  String get categoryBackground => 'خلفية الفئة';

  @override
  String get categoryTransparent => 'شفاف';

  @override
  String get slideshowInterval => 'تغيير الفاصل الزمني';

  @override
  String get slideshowFolderSelected =>
      'الوصول إلى المجلدات المحفوظة على هذا الجهاز.';

  @override
  String get slideshowRandom => 'ترتيب عشوائي';

  @override
  String get wallpaperSlideshow => 'عرض شرائح المجلد';

  @override
  String get slideshowNext => 'الصورة التالية';

  @override
  String get slideshowFolderRequired => 'اختر مجلدًا لبدء عرض الشرائح.';

  @override
  String get slideshowHint =>
      'ما يصل إلى 1000 صورة و4000 إدخال مجلد؛ ملفات تصل إلى 8 MiB. يتم تخطي الملفات الفاسدة ويتم الاحتفاظ بالصورة الأخيرة الجيدة. تتوقف التغييرات في الخلفية. اختر المجلد مرة أخرى بعد الاستعادة على جهاز آخر.';

  @override
  String get slideshowSeconds => 'ق';

  @override
  String get slideshowError =>
      'غير قادر على قراءة الصور. اختر مجلدًا يمكن الوصول إليه يحتوي على صور صالحة.';

  @override
  String get slideshowFolder => 'اختر المجلد';

  @override
  String get slideshowRecursive => 'تضمين المجلدات الفرعية';

  @override
  String get weatherSourceKeyRequired => 'أضف مفتاح API لمصدر الطقس هذا.';

  @override
  String get weatherOpenWeatherCredit =>
      'الطقس: OpenWeather (openweathermap.org). تلخص القيم اليومية فترات التنبؤ المتاحة لمدة ثلاث ساعات.';

  @override
  String get weatherOpenWeatherHint =>
      'استخدم مفتاحك للطقس الحالي والتنبؤات لمدة 5 أيام / 3 ساعات. يقدم كل تحديث طلبين؛ يعتمد الوصول والحدود على خطتك.';

  @override
  String get weatherOpenWeatherKey => 'مفتاح OpenWeather API';

  @override
  String get mediaPause => 'وقفة';

  @override
  String get showNowPlaying => 'عرض يتم تشغيله الآن على الصفحة الرئيسية';

  @override
  String get nowPlayingAccessHint =>
      'تتطلب عناصر التحكم في الوسائط الوصول إلى الإشعارات لـ CuteLauncher. يتم عرض الإجراءات التي يقدمها اللاعب فقط.';

  @override
  String get nowPlaying => 'العب الآن';

  @override
  String get mediaNext => 'المسار التالي';

  @override
  String get mediaPlay => 'استئناف';

  @override
  String get mediaControlError => 'اللاعب غير متاح أو لم يقبل هذا الإجراء.';

  @override
  String get nightUsageAccess => 'السماح بالوصول إلى الاستخدام';

  @override
  String get nightExcludedAppsHint =>
      'يتوقف التراكب ومرشح TCL المجدول في التطبيقات المحددة. مطلوب الوصول إلى الاستخدام؛ وبدون ذلك، لا يمكن تطبيق الاستثناءات.';

  @override
  String get nightExcludedApps => 'التطبيقات المستبعدة';

  @override
  String get adbPairPort => 'منفذ الاقتران';

  @override
  String get adbPairOverlayHint =>
      'افتح تصحيح الأخطاء اللاسلكية وقم بالاقتران برمز الاقتران. أبقِ مربع حوار رمز النظام مفتوحًا. يصبح هذا النموذج نشطًا بعد 30 ثانية. أدخل كلا المنفذين والرمز الموضح بواسطة Android.';

  @override
  String get adbOverlaySettings => 'أعد التحكم إلى الإعدادات لمدة 30 ثانية';

  @override
  String get adbTlsHint =>
      'استخدم تصحيح الأخطاء اللاسلكية في خيارات المطور. الاقتران والاتصال لهما منافذ مختلفة. إذا كان البرنامج الثابت الخاص بك لا يحتوي على شاشة رمز الاقتران أو يحظر تراكب النوافذ، فاستخدم TCP / RSA بدلاً من ذلك. تظل كافة الاتصالات محلية لهذا الجهاز.';

  @override
  String get adbPaired =>
      'يقترن. تحقق من الاتصال باستخدام منفذ اتصال تصحيح الأخطاء اللاسلكي.';

  @override
  String get adbTransport => 'طريقة الاتصال';

  @override
  String get adbPairCode => 'رمز مكون من ستة أرقام';

  @override
  String get adbOverlayRequired =>
      'يتطلب إدخال الرمز عبر الإعدادات إذنًا للعرض عبر التطبيقات الأخرى.';

  @override
  String get adbOverlayPermission => 'السماح بالعرض على التطبيقات الأخرى';

  @override
  String get adbTlsUnsupported =>
      'لا يمكن لهذه البرامج الثابتة فتح شاشة الإعدادات المطلوبة أو تراكب الاقتران. استخدم TCP/RSA.';

  @override
  String get adbConnectPort => 'منفذ الاتصال';

  @override
  String get adbTls => 'TLS/رمز الاقتران';

  @override
  String get adbTcp => 'تكب / آر إس إيه';

  @override
  String get adbPairingFailed =>
      'فشل الاقتران. تحقق من الكود ومنفذ الاقتران، واترك مربع حوار الكود Android مفتوحًا، ثم حاول مرة أخرى.';

  @override
  String get adbTlsDisabled =>
      'تم تعطيل تصحيح الأخطاء اللاسلكية أو أن حالته غير متوفرة. تمكينه في خيارات المطور.';

  @override
  String get adbPairOverlay => 'أدخل رمز الاقتران عبر الإعدادات';

  @override
  String get adbPair => 'زوج';

  @override
  String get adbDeveloperSettings => 'افتح خيارات المطور';

  @override
  String get adbTwoWindowsHint =>
      'إذا كانت هذه البرامج الثابتة تدعم نافذتين، فاحتفظ بمربع حوار إقران النظام مفتوحًا بجوار CuteLauncher وأدخل الرمز الخاص به هنا. الاقتران المباشر متاح فقط عندما تكون كلا النافذتين مفتوحتين.';

  @override
  String get adbTwoWindows => 'افتح الإعدادات في نافذة ثانية';

  @override
  String get autoLaunchBoot => 'بعد تمهيد الجهاز';

  @override
  String get autoLaunchOff => 'معطل';

  @override
  String get autoLaunchTitle => 'تشغيل تلقائي';

  @override
  String get autoLaunchDelay => 'تأخير الإطلاق';

  @override
  String get autoLaunchHdmi => 'قم بالتبديل إلى إدخال HDMI المحدد';

  @override
  String get autoLaunchWake => 'بعد الاستيقاظ';

  @override
  String get autoLaunchHint =>
      'اختر تطبيقًا أو إدخال HDMI لفتحه بعد بدء تشغيل الجهاز أو تنبيهه. قم بتعيين الحدث والتأخير أدناه. يتم تشغيل الإجراء مرة واحدة عندما يعرض Android CuteLauncher. أي إدخال عن بعد أو مغادرة الشاشة الرئيسية يلغي الانتظار. يمكنك تغيير مدخلات HDMI بحرية بعد ذلك. قم بتعيين CuteLauncher كمشغل افتراضي أو قم بتمكين البدء عند التمهيد إذا لزم الأمر. يتطلب اكتشاف التنبيه أن يظل CuteLauncher قيد التشغيل.';

  @override
  String autoLaunchSeconds(int seconds) {
    return '$seconds ثانية';
  }

  @override
  String get autoLaunchApp => 'افتح التطبيق المحدد';

  @override
  String get autoLaunchTarget => 'إطلاق الهدف';

  @override
  String get autoLaunchUnavailable =>
      'الهدف غير متاح أو أن البرنامج الثابت لا يسمح بهذا الإجراء.';

  @override
  String get autoLaunchCancelled => 'تم إلغاء الإطلاق المؤجل.';

  @override
  String get syncTitle => 'إعدادات الصرف';

  @override
  String get syncHint =>
      'احفظ ملف الإعدادات، ثم انقله إلى جهاز آخر وافتحه هناك. قم باستبدال الملف مرة أخرى لتحديث كلا الجهازين. تتم مشاركة الواجهة ونمط التجانب وتفضيلات العرض. تبقى التطبيقات والأقسام وملفات الخلفية والأذونات وHOME وقواعد التشغيل والأسرار على هذا الجهاز. هذا هو التبادل اليدوي. لا يتم استخدام أي حساب أو اتصال بالشبكة الخلفية.';

  @override
  String get syncExport => 'حفظ التغييرات في ملف';

  @override
  String get syncImport => 'فتح التغييرات من جهاز آخر';

  @override
  String get syncSaved => 'تم حفظ ملف تبادل الإعدادات.';

  @override
  String get syncFailed =>
      'غير قادر على تبادل الإعدادات. لا يتم الاحتفاظ بالاستيراد الجزئي. قم بفحص الملف أو فتحه مرة أخرى إذا تغيرت الإعدادات أثناء المراجعة.';

  @override
  String get syncPreviewHint =>
      'قم بمراجعة التغييرات قبل التقديم. بالنسبة للتعارضات، حدد كل صف لاختيار هذا الجهاز أو الملف. تم تحديد حفظ هذا الجهاز في البداية. إلغاء يترك الإعدادات دون تغيير.';

  @override
  String get syncNoChanges =>
      'لا توجد إعدادات جديدة. تقدم بطلب للاعتراف بالتاريخ المشترك.';

  @override
  String syncLocalValue(String value) {
    return 'هذا الجهاز: $value';
  }

  @override
  String syncFileValue(String value) {
    return 'من الملف: $value';
  }

  @override
  String get syncKeepLocal => 'الصراع: احتفظ بهذا الجهاز';

  @override
  String get syncUseFile => 'الصراع: استخدم الملف';

  @override
  String get syncApply => 'تطبيق التغييرات التي تمت مراجعتها';

  @override
  String get syncApplied =>
      'تم تبادل الإعدادات احفظ ملفًا جديدًا لإرسال النتيجة مرة أخرى.';

  @override
  String syncStyleParameters(int count) {
    return 'نمط مخصص: $count من الإعدادات (الاختلافات أدناه)';
  }

  @override
  String get cloudBackups => 'النسخ الاحتياطية السحابية';

  @override
  String get cloudHelp =>
      'WebDAV / Nextcloud. أدخل عنوان HTTPS لمجلد موجود وكلمة مرور التطبيق. التحويلات تتم يدوياً؛ يخزن هذا المجلد أحدث نسخة.';

  @override
  String get cloudUrl => 'عنوان المجلد HTTPS';

  @override
  String get cloudUser => 'اسم المستخدم';

  @override
  String get cloudPassword => 'كلمة مرور التطبيق';

  @override
  String get cloudConnect => 'فحص وحفظ الحساب';

  @override
  String get cloudCheck => 'تحقق من الاتصال';

  @override
  String get cloudDisconnect => 'افصل الحساب';

  @override
  String get cloudDisconnectConfirm =>
      'هل تريد إزالة هذا الحساب من الجهاز؟ ستبقى النسخ في السحابة.';

  @override
  String get cloudUpload => 'حفظ نسخة إلى السحابة';

  @override
  String get cloudDownload => 'استعادة من السحابة';

  @override
  String get cloudUploadConfirm =>
      'هل تريد استبدال Cutelauncher_backup.json في هذا المجلد بالإعدادات والبيانات الحالية؟';

  @override
  String get cloudSuccess => 'تم';

  @override
  String get cloudConfigurationError =>
      'تحقق من عنوان المجلد HTTPS واسم المستخدم وكلمة مرور التطبيق.';

  @override
  String get cloudAuthorizationError =>
      'تم رفض الوصول. تحقق من أذونات حسابك والمجلد.';

  @override
  String get cloudMissingError =>
      'لم يتم العثور على المجلد أو النسخة الاحتياطية.';

  @override
  String get cloudUnsupportedError =>
      'لا يدعم هذا العنوان عمليات WebDAV المطلوبة. لا يتم اتباع عمليات إعادة التوجيه؛ أدخل عنوان المجلد النهائي.';

  @override
  String get cloudNetworkError =>
      'فشل الاتصال أو انتهت مهلته. حاول مرة أخرى عندما تكون الشبكة متاحة.';

  @override
  String get cloudFailed =>
      'تعذر إكمال إجراء النسخ الاحتياطي. تحقق من الوصول إلى مساحة التخزين وحاول مرة أخرى.';

  @override
  String get cloudStorageError =>
      'تخزين الحساب غير متوفر. افصل الحساب وقم بتكوينه مرة أخرى.';

  @override
  String get adbPermissionChecking => 'جارٍ التحقق من الوصول…';

  @override
  String get adbPermissionConnected => 'ADB متصل · منح الإذن';

  @override
  String get adbPermissionDisconnected => 'تم قطع اتصال ADB · إعداد الاتصال';

  @override
  String get adbSetupIntro =>
      'قم بتمكين تصحيح الأخطاء والشبكة ADB في إعدادات مطور الجهاز، ثم ثق بـ CuteLauncher. جميع إجراءات ADB تكون على مسؤوليتك الخاصة.';

  @override
  String get adbOpenConnectionSettings => 'فتح إعدادات اتصال ADB';

  @override
  String get adbConnectionBlock => 'اتصال ADB';

  @override
  String get adbNotChecked => 'لم يتم التحقق من الاتصال';

  @override
  String get adbApplied => 'تم تطبيقه بالفعل';

  @override
  String get adbNotApplied => 'لم تطبق بعد';

  @override
  String get adbDefaultBlock => 'مشغّل الافتراضية';

  @override
  String get adbSystemDefault => 'افتح إعداد المشغل الافتراضي للنظام';

  @override
  String get adbAssignDefault => 'قم بتعيين CuteLauncher كمشغل افتراضي عبر ADB';

  @override
  String get adbRestoreDefault => 'قم باستعادة المشغل الافتراضي السابق عبر ADB';

  @override
  String get adbDefaultHint =>
      'استخدم ADB إذا لم تتمكن قائمة النظام من ضبط المشغل الافتراضي.';

  @override
  String get adbBuiltinHint =>
      'قد يؤدي تعطيل المشغّل المدمج إلى توقف بعض أزرار جهاز التحكم عن بُعد وقوائم الجهاز الخاصة بالشركة المصنّعة عن العمل. للتراجع عن ذلك، أعد تفعيل المشغّل المدمج.';

  @override
  String get adbHomeBlock => 'زر الصفحة الرئيسية وبدء التشغيل';

  @override
  String get adbEnableService => 'تمكين خدمة الوصول إلى CuteLauncher عبر ADB';

  @override
  String get adbHomeOverride => 'تجاوز زر الصفحة الرئيسية';

  @override
  String get adbHomeOptional =>
      'إذا تم تعطيل المشغل المدمج، فإن تجاوز الصفحة الرئيسية والتشغيل عند بدء تشغيل الجهاز يعد أمرًا اختياريًا.';

  @override
  String get adbEnableBuiltin => 'تمكين المشغل المدمج عبر ADB';

  @override
  String get adbDisableBuiltin => 'قم بتعطيل المشغل المدمج عبر ADB';

  @override
  String get adbNoBuiltin =>
      'لم يتم العثور على قاذفات Google TV / Android TV مدمجة.';

  @override
  String get adbChanged =>
      'تغيرت الدولة. تحقق من الاتصال وأكد الإجراء مرة أخرى.';

  @override
  String get adbEffectHome =>
      'سيطلب CuteLauncher من Android تعيينه كمشغّل النظام الافتراضي، ثم يتحقق من النتيجة. سيُحفظ المشغّل الحالي للاستعادة.';

  @override
  String get adbEffectRestore =>
      'سيتم تمكين المشغل السابق وجعله افتراضيًا. إذا لم يكن متاحًا أو لم يتم حفظه، فسيتم تحديد أول مشغل آخر متاح. هذا لا يؤدي إلى تعطيل زر الصفحة الرئيسية.';

  @override
  String get adbEffectDisable =>
      'سيتم تعطيل تطبيق Launcher المدمج لمستخدم الجهاز. قد تتوقف قوائم وأزرار الجهاز عن العمل. لم يتم إلغاء تثبيت التطبيق.';

  @override
  String get adbRecoveryHomeDisable =>
      'سيتم أيضًا تعطيل معالج إعداد Google TV بالكامل، بما في ذلك شاشة الاسترداد الرئيسية، بحيث يصبح CuteLauncher هو المشغل الافتراضي. لن تكون ميزات معالج الإعداد متاحة حتى تتم عملية الاستعادة. سيتم حفظ الحالات الأصلية لكلتا الحزمتين لاستعادتهما.';

  @override
  String get adbRecoveryHomeRestore =>
      'سيعود معالج الإعداد Google TV أيضًا إلى حالته المحفوظة.';

  @override
  String get adbDisableHomeUnavailable =>
      'شاشة رئيسية أخرى لها أولوية أعلى. لا يمكن تعطيله بأمان بواسطة هذا المشغل.';

  @override
  String get adbEffectEnable =>
      'ستتم استعادة المشغل المدمج إلى حالته المحفوظة، أو سيتم تمكينه إذا لم يتم حفظ أي حالة. قد يقوم النظام بتحديده كمشغل افتراضي مرة أخرى.';

  @override
  String get adbEffectAccessibility =>
      'سيتم تمكين خدمة الوصول CuteLauncher. يمكنه استقبال الأحداث المنزلية؛ يتم التحكم في الاعتراض بواسطة مفتاح منفصل. يتم الحفاظ على الخدمات الأخرى.';

  @override
  String get adbEffectAccessibilityRestore =>
      'ستعود خدمة CuteLauncher إلى حالتها قبل منح الوصول إلى ADB. يتم الحفاظ على خدمات إمكانية الوصول الأخرى.';

  @override
  String get adbEffectOverlay =>
      'سيتم السماح لـ CuteLauncher بعرض النوافذ فوق التطبيقات الأخرى، بما في ذلك الفلتر الليلي.';

  @override
  String get adbEffectNotifications =>
      'سوف يتلقى CuteLauncher إمكانية الوصول إلى الإشعارات من خلال خدمة المستمع الخاصة به.';

  @override
  String get adbEffectWatchNext =>
      'سيحصل CuteLauncher على حق الوصول إلى متابعة مشاهدة البيانات.';

  @override
  String get adbEffectUsage =>
      'سيتلقى CuteLauncher إمكانية الوصول إلى إحصائيات الاستخدام لحركة المرور واكتشاف التطبيق الأمامي.';

  @override
  String get adbEffectWriteSettings =>
      'سيتم السماح لـ CuteLauncher بتغيير إعدادات سطوع النظام.';

  @override
  String get adbNoAvailableLauncher =>
      'لم يتم العثور على قاذفات مثبتة أخرى. الاستعادة غير متوفرة.';

  @override
  String get adbUnsupported =>
      'غير متوفر على هذا الجهاز: لا يوجد أمر ADB مدعوم.';

  @override
  String get adbHomeUnchanged =>
      'أبقى Android المشغّل الحالي. لتوجيه زر الشاشة الرئيسية إلى CuteLauncher، اضبط Home Button Fix.';

  @override
  String get nightBatteryExempt => 'CuteLauncher معفى من التحسين';

  @override
  String get nightBatteryHint =>
      'قد يساعد في تشغيل الجدول الزمني في الخلفية. لا يضمن بقاء العملية في وضع الاستعداد.';

  @override
  String get nightBatteryOptimized => 'CuteLauncher يخضع للتحسين';

  @override
  String get nightBatteryTitle => 'تحسين البطارية';

  @override
  String get nightBatteryUnavailable =>
      'إعدادات النظام غير متوفرة في هذه البرامج الثابتة أو تم رفض الوصول إليها.';

  @override
  String get nightBatteryUnknown => 'حالة الإعفاء غير معروفة';

  @override
  String get nightBatteryOpenApps => 'افتح إعدادات التطبيقات';

  @override
  String get nightBatteryGuide =>
      '1. في إعدادات التطبيقات، افتح الوصول الخاص للتطبيقات.\n2. حدد تحسين البطارية (أحيانًا توفير الطاقة).\n3. ابحث عن CuteLauncher؛ حدد جميع التطبيقات إذا لزم الأمر.\n4. قم بتعطيل التحسين أو حدد غير مقيد.\nتعتمد أسماء القائمة ومدى توفرها على البرامج الثابتة للجهاز.';

  @override
  String get updateNotifications => 'إظهار إشعارات التحديث';

  @override
  String get diagnosticsSave => 'حفظ التقرير إلى ملف';

  @override
  String get diagnosticsSaved => 'تم حفظ التقرير';

  @override
  String get diagnosticsSaveFailed =>
      'لا يمكن حفظ التقرير. تحقق من مدير الملفات والمجلد الوجهة.';

  @override
  String get memoryCacheSize => 'حجم ذاكرة التخزين المؤقت للصورة';

  @override
  String get memoryProcess => 'ذاكرة التطبيق';

  @override
  String get memoryImages => 'مخابئ الصور';

  @override
  String get diagnosticsExportOpened =>
      'اختر مجلدًا في مدير الملفات واحفظ التقرير.';

  @override
  String get adbDisableService =>
      'قم بتعطيل خدمة الوصول إلى CuteLauncher عبر ADB';

  @override
  String get adbDefaultSettings => 'إعدادات المشغل الافتراضية';

  @override
  String get adbHomeSettings => 'إعدادات زر الصفحة الرئيسية';

  @override
  String get adbAccessibilitySettings => 'افتح إعدادات إمكانية الوصول';

  @override
  String get adbAccessibilityGuide =>
      'فعّل خدمة CuteLauncher في إعدادات Android، ثم ارجع إلى المشغّل.';

  @override
  String get adbEffectAccessibilityDisable =>
      'سيتم تعطيل خدمة CuteLauncher. سوف يتوقف اعتراض المنزل. يتم الحفاظ على خدمات إمكانية الوصول الأخرى.';

  @override
  String get backupAutoEnabled => 'النسخ الاحتياطي التلقائي';

  @override
  String get backupClientId => 'معرف العميل';

  @override
  String get backupClientSecret => 'سر العميل';

  @override
  String get backupCloudImportConfirm =>
      'سيتم استبدال جميع الإعدادات والفئات والصور المحلية بالبيانات السحابية. يكمل؟';

  @override
  String get backupConfigured => 'تم تكوينه';

  @override
  String get backupConfigureConnection => 'إعداد الاتصال';

  @override
  String get backupCheckingConnection => 'جارٍ التحقق من الاتصال…';

  @override
  String get backupConnectionVerified => 'نجح التحقق من الاتصال';

  @override
  String get backupConnectionCheckFailed => 'تعذّر التحقق من الاتصال.';

  @override
  String get backupConnection => 'إعدادات الاتصال';

  @override
  String get backupCreated => 'تم إنشاؤها';

  @override
  String get backupDaily => 'يوميا';

  @override
  String get backupDriveHelp =>
      'حدد ربط Google Drive وقم بتأكيد الرمز الموجود على هاتفك. تكون النسخ الاحتياطية مرئية في المجلد CuteLauncher الموجود في Google Drive، حيث يمكنك تنزيلها أو حذفها. احتفظ بأسماء الملفات دون تغيير للاستعادة داخل التطبيق. أعد الاتصال بعد الترقية من النسخ الاحتياطية المخفية؛ لا يتم ترحيل النسخ الاحتياطية القديمة تلقائيًا.';

  @override
  String get backupFrequency => 'تردد النسخ الاحتياطي';

  @override
  String get backupHourly => 'كل ساعة';

  @override
  String get backupLocal => 'نسخ محلية';

  @override
  String get backupMinutes => 'دقيقة';

  @override
  String get backupMode => 'الوضع';

  @override
  String get backupNever => 'لا يوجد نسخة احتياطية حتى الآن';

  @override
  String get backupNotConfigured => 'لم يتم تكوينه';

  @override
  String get backupOptions => 'خيارات النسخ الاحتياطي';

  @override
  String get backupSaveMode => 'النسخ الاحتياطي التلقائي';

  @override
  String get backupScope => 'النسخ الاحتياطي عبر الأجهزة';

  @override
  String get backupSyncScope => 'التزامن عبر الأجهزة';

  @override
  String get backupSeparate => 'منفصلة لكل جهاز';

  @override
  String get backupShared => 'نفس الإعدادات لجميع الأجهزة';

  @override
  String get backupStorage => 'التخزين';

  @override
  String get backupSyncHelp =>
      'تنزيل البيانات وتحميل التغييرات. التغيير الأخير يفوز بالصراعات. يجب أن تكون ساعات الأجهزة صحيحة. يتم تشغيل المزامنة أثناء فتح المشغل.';

  @override
  String get backupSyncLimit => 'لا تحقق أكثر من ذلك';

  @override
  String get backupSyncMode => 'مزامنة الإعدادات';

  @override
  String get backupSyncOptions => 'خيارات المزامنة';

  @override
  String get backupTime => 'وقت النسخ الاحتياطي';

  @override
  String get backupWeekday => 'يوم من الأسبوع';

  @override
  String get backupWeekly => 'أسبوعيا';

  @override
  String get backupGoogleDrive => 'Google Drive';

  @override
  String get backupLocalHelp =>
      'يتم حذف النسخ المحلية مع التطبيق أو بياناته. احتفظ بنسخة خارج الجهاز أيضًا.';

  @override
  String get panelObjectOrder => 'ترتيب العناصر';

  @override
  String get panelInformationGroup => 'معلومات';

  @override
  String get panelOrderHint =>
      '◄ / ► لاختيار النقل أو إنهائه؛ ▲ / ▼ لتغيير الترتيب والنقل بين الجانبين عند حدود المجموعات؛ OK / Back للإنهاء.';

  @override
  String get panelTextBackgroundTransparency => 'شفافية خلفية النص والزر';

  @override
  String get weatherCityHint =>
      'أدخل اسم المدينة باللغة الإنجليزية، على سبيل المثال موسكو.';

  @override
  String get weatherCityNotFound =>
      'تعذر تحديد المدينة. اختر مدينة في إعدادات الموقع.';

  @override
  String get weatherLocationAutomatic => 'احصل تلقائيا';

  @override
  String get weatherLocationAutomaticHint =>
      'الحصول على إحداثيات الجهاز. مطلوب إذن الموقع.';

  @override
  String get weatherLocationManual => 'أدخل يدويا';

  @override
  String get manualLocationInput => 'طريقة الإدخال';

  @override
  String get manualLocationCity => 'المدينة';

  @override
  String get manualLocationCoordinates => 'الإحداثيات';

  @override
  String get weatherLocationPermissionDenied =>
      'اسمح بالوصول إلى الموقع في إعدادات Android وحاول مرة أخرى.';

  @override
  String get weatherLocationUnavailable =>
      'تعذر الحصول على الإحداثيات. تحقق من إعدادات موقع Android أو أدخل المدينة يدويًا.';

  @override
  String get nightFilterSettings => 'إعدادات التصفية';

  @override
  String get nightScheduleMenu => 'الجدول الزمني';

  @override
  String get nightScheduleInactive => 'الجدول الزمني معطل';

  @override
  String get nightLocation => 'الموقع';

  @override
  String get nightLocationAutomatic => 'احصل تلقائيا';

  @override
  String get nightLocationManual => 'أدخل يدويا';

  @override
  String get nightLocationFailed =>
      'الموقع غير متاح. تحقق من إعدادات الأذونات وموقع النظام.';

  @override
  String get nightCitySearchHint =>
      'أدخل اسم المدينة. يمكنك إضافة المنطقة أو البلد بعد فاصلة.';

  @override
  String get nightOverlayBrief => 'السماح للمرشح بالظهور فوق التطبيقات الأخرى.';

  @override
  String get weatherGetLocation => 'احصل على الموقع';

  @override
  String get backupLastCreated => 'تم إنشاء آخر نسخة احتياطية:';

  @override
  String get backupManagement => 'إدارة النسخ الاحتياطية';

  @override
  String get backupCopyList => 'قائمة النسخ الاحتياطي';

  @override
  String get backupRefreshCopyList => 'تحديث قائمة النسخ الاحتياطي';

  @override
  String get backupCreateNow => 'قم بإنشاء نسخة احتياطية جديدة الآن';

  @override
  String get backupFolderPath => 'مجلد النسخ الاحتياطي';

  @override
  String get backupPrivateFolder => 'مجلد التطبيق الخاص';

  @override
  String get backupRestoreCopy => 'استعادة هذه النسخة الاحتياطية';

  @override
  String get backupDeleteConfirm => 'هل تريد حذف النسخة الاحتياطية المحددة؟';

  @override
  String get blockedAppsGroup => 'التطبيقات المحظورة';

  @override
  String get notificationSettingsButton => 'إعدادات الإخطار';

  @override
  String get hidePersistentNotificationsHint =>
      'إخفاء الإشعارات المستمرة في القائمة وعبر التطبيقات الأخرى.';

  @override
  String get nightTransitionTime => 'وقت الانتقال';

  @override
  String get brightnessSolar => 'استخدم جدول الوضع الليلي';

  @override
  String get brightnessAfterSunrise => 'بعد شروق الشمس';

  @override
  String get brightnessAfterSunset => 'بعد غروب الشمس';

  @override
  String get brightnessTransitionTime => 'وقت انتقال السطوع';

  @override
  String get brightnessSolarUnavailable =>
      'الجدول الزمني للوضع الليلي غير متاح. التحقق من أوقاته ومكانه.';

  @override
  String get persistentNotificationCannotDelete =>
      'لا يمكن حذف هذا الإشعار المستمر. يمكنك فقط منعه.';

  @override
  String get diagnosticsCreateFailed =>
      'تعذر إنشاء التقرير التشخيصي. حاول ثانية.';

  @override
  String get backupListFailed =>
      'تعذر تحميل قائمة النسخ الاحتياطي. تحقق من الوصول إلى وحدة التخزين المحددة.';

  @override
  String get updateInstallerFailed =>
      'لا يمكن فتح مثبت التحديث. حاول مرة أخرى وتأكد من توفر برنامج التثبيت Android.';

  @override
  String get backupFolderFailed =>
      'لا يمكن تحديد أو حفظ مجلد النسخ الاحتياطي. اختر مجلدًا يمكن الوصول إليه وحاول مرة أخرى.';

  @override
  String get updateDownloadFailed =>
      'تعذر تنزيل التحديث. تحقق من اتصالك بالإنترنت والتخزين المتاح.';

  @override
  String get backupDeleteFailed =>
      'لا يمكن حذف النسخة الاحتياطية. تحقق من أذونات الحذف وحاول مرة أخرى.';

  @override
  String get updateCheckFailed =>
      'لا يمكن التحقق من وجود تحديثات. تحقق من اتصالك بالإنترنت وحاول مرة أخرى.';

  @override
  String get backupCreateFailed =>
      'تعذر إنشاء النسخة الاحتياطية. تحقق من الوصول إلى مساحة التخزين والمساحة المتاحة.';

  @override
  String get wallpaperChangeFailed =>
      'لا يمكن تغيير خلفية الشاشة. تحقق من الوصول إلى الملف وحاول مرة أخرى.';

  @override
  String get backupDownloadsFolder => 'التنزيلات / CuteLauncher';

  @override
  String get backupChooseFolder => 'اختر مجلدًا في مدير الملفات';

  @override
  String get backupFolderPickerUnavailable =>
      'لا يتوفر منتقي المجلدات على هذا الجهاز. اختر التنزيلات / CuteLauncher أو مجلد التطبيق الداخلي.';

  @override
  String get driveConfigurationError =>
      'بيانات اعتماد Google Drive مفقودة أو غير صالحة. أدخل معرف العميل وسر العميل الخاص بعميل التلفزيون OAuth.';

  @override
  String get driveCodeExpired =>
      'انتهت مهلة تسجيل الدخول Google Drive. حدد التحقق من الحساب وحفظه للحصول على رمز جديد.';

  @override
  String get brightnessAfterNightStart => 'ليلا';

  @override
  String get brightnessAfterNightEnd => 'النهار';

  @override
  String get backupSyncSettings => 'الإعدادات للمزامنة';

  @override
  String get backupSyncHomeGroup => 'الشاشة الرئيسية والأقسام والتطبيقات';

  @override
  String get backupSyncAppearanceGroup => 'المظهر والخلفيات واللافتات';

  @override
  String get backupSyncDisplayGroup => 'الوضع الليلي والسطوع وشاشة التوقف';

  @override
  String get backupSyncControlsGroup => 'المشغّل والتحكم بالجهاز';

  @override
  String get backupSyncGeneralGroup => 'اللغة والتحديثات والإعدادات الأخرى';

  @override
  String get backupSyncGroupsHelp =>
      'تبقى الكتل المعطلة على هذا الجهاز. اختر كتل المزامنة لكل جهاز على حدة.';

  @override
  String get backupSyncGroupsFailed =>
      'لا يمكن حفظ تحديد الإعدادات للمزامنة. حاول ثانية.';

  @override
  String get tileLayoutMode => 'تخطيط البلاط';

  @override
  String get tileLayoutAuto => 'أوتوماتيكي حسب حجم البلاط';

  @override
  String get tileLayoutColumns => 'عدد الأعمدة الثابتة';

  @override
  String get tileLayoutRows => 'عدد الصفوف الثابتة';

  @override
  String get tileRowCount => 'عدد الصفوف';

  @override
  String get useGlobalTileSettings => 'استخدم الإعدادات العالمية';

  @override
  String get centerSelection => 'موقف الاختيار';

  @override
  String get selectionBottom => 'أسفل';

  @override
  String get selectionLower => 'الوسط السفلي';

  @override
  String get selectionCenter => 'مركز';

  @override
  String get selectionUpper => 'العلوي الأوسط';

  @override
  String get selectionTop => 'أعلى';

  @override
  String get settingsStyle => 'نمط الإعدادات';

  @override
  String get tileFocusEnlargement => 'توسيع التركيز';

  @override
  String get tileFocusShadowStrength => 'قوة الظل';

  @override
  String get tileFocusLift => 'ارفع';

  @override
  String get tileFocusLiftHeight => 'ارتفاع الرفع';

  @override
  String get tileFocusBorderColor => 'التركيز على لون الحدود';

  @override
  String get tileFocusAccentColor => 'لون مميز';

  @override
  String get tileFocusDynamicColor => 'الألوان الديناميكية';

  @override
  String get tileSizeFromColumns =>
      'يتم تحديد حجم البلاط من خلال عدد الأعمدة وعرض القسم.';

  @override
  String get resetSectionToGlobal => 'إعادة ضبط الإعدادات على القيم المشتركة';

  @override
  String get resetSectionToGlobalHint =>
      'هل تريد استعادة عناوين الأقسام المشتركة والأيقونات والخلفية وإعادة تعيين الحشو؟';

  @override
  String get resetStyleSection => 'إعادة تعيين هذا القسم';

  @override
  String get resetStyleSectionHint =>
      'هل تريد استعادة الإعدادات الافتراضية لهذا القسم فقط؟';

  @override
  String get notificationStyle => 'نمط الإخطار';

  @override
  String get styleBackgroundColor => 'لون الخلفية';

  @override
  String get styleTransparency => 'شفافية الخلفية';

  @override
  String get styleTextSize => 'حجم النص';

  @override
  String get styleTextColor => 'لون النص';

  @override
  String get noticeSize => 'حجم الإخطار';

  @override
  String get noticeStylePreview => 'معاينة الإخطار';

  @override
  String get backupSyncHomeOptions => 'السلوك والخيارات العامة';

  @override
  String get backupSyncBackground => 'الخلفية واللافتات المخصصة';

  @override
  String get backupSyncTiles => 'البلاط والقائمة وأسلوب الإخطار';

  @override
  String get backupSyncWeatherSource => 'المصدر والمكان';

  @override
  String get backupSyncWeatherDisplay => 'عرض الطقس ووحدات درجة الحرارة';

  @override
  String get backupSyncNotificationSettings => 'عرض الإخطارات والمرشحات';

  @override
  String get backupSyncOther => 'إعدادات أخرى';

  @override
  String get tileFocusBorderStyle => 'نمط الحدود';

  @override
  String get tileFocusOutline => 'الخطوط العريضة';

  @override
  String get tileFocusGlow => 'توهج';

  @override
  String get tileFocusNoBorder => 'لا الحدود';

  @override
  String get tileShowFocusShadow => 'إظهار الظل';

  @override
  String get homeLayoutRow => 'صف أفقي';

  @override
  String get homeLayoutRows => 'صفوف متعددة';

  @override
  String get homeLayoutGrid => 'الشبكة';

  @override
  String get homeCardCount => 'بطاقات مرئية عبر';

  @override
  String get homeAuto => 'تلقائي';

  @override
  String get homeFree => 'التمرير الحر';

  @override
  String get homeAnchored => 'القسم الراسي';

  @override
  String get homeScrollMode => 'التمرير القسم';

  @override
  String get homeSectionPosition => 'موقف القسم النشط';

  @override
  String get homeLabelMode => 'تسميات التطبيق';

  @override
  String get homeLabelNone => 'لا تسميات';

  @override
  String get homeLabelSelected => 'التطبيق المختار فقط';

  @override
  String get homeLabelAll => 'جميع التطبيقات';

  @override
  String get homeInherited => 'القيمة الموروثة';

  @override
  String get homeOwnReset => 'استعادة الإعدادات المشتركة';

  @override
  String get homeParameters => 'سلوك الشاشة الرئيسية';

  @override
  String get homeSectionStyle => 'مظهر القسم';

  @override
  String get homeSectionGap => 'المسافة بين الأقسام';

  @override
  String get homeSectionIcons => 'ايقونات القسم';

  @override
  String get sectionTitleIcon => 'أيقونة عنوان القسم';

  @override
  String get sectionIconPhotos => 'الصور';

  @override
  String get sectionIconFolder => 'مجلد';

  @override
  String get sectionIconReading => 'القراءة';

  @override
  String get sectionIconKids => 'للأطفال';

  @override
  String get sectionIconSmartHome => 'المنزل الذكي';

  @override
  String get sectionIconTravel => 'السفر';

  @override
  String get sectionIconPodcasts => 'البودكاست';

  @override
  String get homeInactiveTransparency => 'شفافية الأقسام غير النشطة';

  @override
  String get homeFadeInactiveFeeds =>
      'تطبيق الشفافية على الخلاصات غير النشطة أيضًا';

  @override
  String get homeResetSection => 'استعادة مظهر القسم الموروث';

  @override
  String get homeCalculatedSize => 'يتم حساب الحجم من عدد البطاقات';

  @override
  String homeGapLimited(int gap) {
    return 'يقتصر التباعد على $gap للحفاظ على عدد البطاقات المحدد.';
  }

  @override
  String get homeResetLayout => 'إعادة تعيين تخطيط القسم';

  @override
  String homeVisibleRows(int count) {
    return 'صفوف مرئية بالكامل: $count';
  }

  @override
  String get homeStylePartial =>
      'ينطبق فقط على الأقسام التي ترث هذه القيمة وتدعمها في تخطيطها الحالي.';

  @override
  String get homeStyleUnavailable =>
      'غير متوفر في إعدادات القسم الحالي. تحقق من التخطيط والتجاوزات المحلية.';

  @override
  String get homeStyleNeedsRows => 'متاح لصفوف متعددة أو شبكة.';

  @override
  String get homeStyleNeedsLabels => 'تمكين التسميات لتغيير حجمها ولونها.';

  @override
  String get homeStyleNeedsAllLabels =>
      'ينطبق الموضع فقط على التصنيفات الموجودة على جميع البطاقات. يبقى العنوان المحدد أسفل القسم.';

  @override
  String get homeStyleNeedsScale => 'حدد تأثير التركيز التوسيع.';

  @override
  String get homeStyleNeedsLift => 'حدد تأثير تركيز الرفع.';

  @override
  String get homeStyleNeedsBorder =>
      'قم بتمكين المخطط التفصيلي أو التوهج أولاً.';

  @override
  String get homeStyleNeedsTitle =>
      'تمكين عنوان القسم لإظهار الأيقونة الخاصة به.';

  @override
  String get homeStyleEconomy =>
      'تم تعطيله عن طريق توفير الذاكرة. يتم الاحتفاظ بالقيمة المحفوظة.';

  @override
  String get homeStyleOpaque => 'زِد شفافية خلفية البلاطات لرؤية التمويه.';

  @override
  String get homeStyleOverridden =>
      'تستخدم الأقسام المرئية قيمها الخاصة. اختر \"استخدام العمومي\" في أحد الأقسام لتطبيق هذا الإعداد.';

  @override
  String get homeStyleIconHint =>
      'يؤثر حجم الرمز على البطاقات التي تحتوي على رمز تطبيق. تملأ لافتات التلفزيون البطاقة بشكل مستقل.';

  @override
  String get homeStyleShadowHint =>
      'يحد حفظ الذاكرة من ظل البطاقات غير النشطة إلى 4. ويتم تكوين ظل التركيز بشكل منفصل.';

  @override
  String get homeStyleTransparent =>
      'يختفي لون خلفية البلاطة عند شفافية 100%. قلّل شفافية الخلفية لإظهاره.';

  @override
  String get homeStyleSingleColumn =>
      'لا تحتوي الشبكة ذات العمود الواحد على فجوات أفقية.';

  @override
  String get homeStyleAutoOnly =>
      'يتغير الحجم فقط في الأقسام ذات عدد البطاقات التلقائية التي ترث الحجم العالمي.';

  @override
  String get sleepTimerThirtySeconds => '30 ثانية (اختبار)';

  @override
  String get sleepTimer => 'توقيت النوم';

  @override
  String sleepTimerMinutes(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String sleepTimerHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ساعة',
      many: '$hours ساعة',
      few: '$hours ساعات',
      two: 'ساعتان',
      one: 'ساعة واحدة',
      zero: '0 ساعة',
    );
    return '$_temp0';
  }

  @override
  String get sleepTimerHourAndHalf => '1.5 ساعة';

  @override
  String get sleepTimerAllowExact => 'السماح بالتوقيت الدقيق';

  @override
  String get sleepTimerExactRequired =>
      'اسمح بالمؤقتات الدقيقة في إعدادات Android، ثم حدد المدة مرة أخرى.';

  @override
  String get sleepTimerAccessRequired =>
      'قم بتمكين إمكانية الوصول إلى CuteLauncher أو قم بتوصيل ADB المحلي في الإعدادات → أخرى → ADB.';

  @override
  String get sleepTimerFailed =>
      'تعذر ضبط مؤقت النوم أو إكماله. تحقق من إمكانية الوصول وADB المحلي.';

  @override
  String get nightIgnoreHdmiInputs => 'تجاهل مدخلات HDMI';

  @override
  String get nightIgnoreHdmiInputsHint =>
      'قم بإيقاف الفلتر الليلي مؤقتًا أثناء مشاهدة HDMI. مطلوب الوصول إلى الاستخدام؛ يعتمد اكتشاف الإدخال على البرامج الثابتة للجهاز.';

  @override
  String get inputsSettings => 'إعدادات الإدخال';

  @override
  String get inputsUseCecNames => 'استخدم أسماء الأجهزة من CEC';

  @override
  String get inputsNamesHint =>
      'أولوية الاسم: اسمك في CuteLauncher → CEC (في حالة التمكين) → الاسم من إعدادات Android → اسم الإدخال القياسي.';

  @override
  String get inputNameHint => 'اتركه فارغًا للحصول على اسم تلقائي';

  @override
  String get inputsSaveFailed => 'لا يمكن حفظ إعدادات الإدخال';

  @override
  String get inputIcon => 'رمز الإدخال';

  @override
  String get inputIconTv => 'تلفزيون';

  @override
  String get inputIconGame => 'وحدة تحكم اللعبة';

  @override
  String get inputIconComputer => 'الكمبيوتر';

  @override
  String get inputIconReceiver => 'المتلقي';

  @override
  String get inputIconDisc => 'مشغل الأقراص';

  @override
  String get inputIconStream => 'جهاز التدفق';

  @override
  String get nightInputExclusions => 'استثناءات الإدخال';

  @override
  String get nightSelectInputs => 'حدد المدخلات لتجاهلها';

  @override
  String get nightNoInputsSelected =>
      'لم يتم تحديد أي مدخلات. سيتم تطبيق الفلتر على كل إدخال.';

  @override
  String get nightPictureExclusions => 'استثناءات وضع الصورة';

  @override
  String get nightPictureExclusionsHint =>
      'حدد الأوضاع التي توقف التعتيم مؤقتًا، والتراكب الدافئ ومرشح TCL المرتبط. يتم الحفاظ على الجدول الزمني. تم التحقق من الاكتشاف على TCL؛ الوصول إلى الاستخدام غير مطلوب.';

  @override
  String get nightPictureUnavailable =>
      'وضع الصورة الحالي غير متوفر في هذه البرامج الثابتة. يتم حفظ اختيارك. تنطبق الاستثناءات فقط عند نجاح الكشف.';

  @override
  String get nightPictureCurrent => 'الوضع الحالي';

  @override
  String get nightPictureRefresh => 'تحديث الوضع الحالي';

  @override
  String get nightPictureCode => 'رمز الوضع';

  @override
  String get nightPictureStandard => 'قياسي';

  @override
  String get nightPictureDynamic => 'ديناميكي';

  @override
  String get nightPictureMovie => 'فيلم';

  @override
  String get nightPictureSport => 'رياضة';

  @override
  String get nightPictureIntelligent => 'ذكي';

  @override
  String get nightPictureBright => 'ساطع (Dolby Vision)';

  @override
  String get nightPictureOrdinary => 'قياسي';

  @override
  String get systemApplications => 'تطبيقات النظام';

  @override
  String get removeFromCategory => 'إزالة من الفئة';

  @override
  String get noRemovableCategories =>
      'لم يُضف هذا التطبيق يدويًا إلى أي قسم. لا يمكن إزالته من الأقسام التلقائية القياسية (كل التطبيقات، تطبيقات التلفاز، التطبيقات الأخرى)؛ استخدم إخفاء. يمكن تعديل المفضلة يدويًا.';

  @override
  String get remoteButtonsTitle => 'إعادة تعيين أزرار جهاز التحكم';

  @override
  String get remoteButtonsStart => 'فحص الأزرار (120 ثانية)';

  @override
  String get remoteButtonsStop => 'إيقاف الفحص';

  @override
  String get remoteButtonsControlsHint =>
      'ابدأ الفحص، ثم اضغط الأزرار في أي قائمة أو تطبيق مفتوح. أوقفه هنا أو انتظر 120 ثانية.';

  @override
  String get remoteButtonsHint =>
      'بعد الفحص يُحفظ التقرير في المسار المعروض ويستبدل التقرير السابق. انسخه عبر ADB: adb pull <path>. قد لا تتاح بعض أزرار النظام والشركة المصنعة للخدمة.';

  @override
  String get remoteButtonsEmpty =>
      'لا توجد أحداث بعد. إذا فتح زر تطبيقًا، عُد إلى هنا لرؤية النتيجة.';

  @override
  String get remoteButtonsService => 'الخدمة متصلة';

  @override
  String get remoteButtonsRefresh => 'تحديث';

  @override
  String get remoteBindings => 'تعيينات الأزرار';

  @override
  String get remoteMappingsEnabled => 'تفعيل إعادة التعيين';

  @override
  String get remoteMappingsAdd => 'إضافة تعيين';

  @override
  String get remoteMappingKey => 'الزر';

  @override
  String get remoteMappingAction => 'الإجراء';

  @override
  String get remoteMappingChooseAction => 'اختيار إجراء';

  @override
  String get remoteMappingNavigationGroup => 'أزرار جهاز التحكم (keycode)';

  @override
  String get remoteMappingPowerTimerGroup => 'الطاقة والمؤقت';

  @override
  String get remotePickerNavigate => 'تنقّل';

  @override
  String get remotePickerSelect => 'اختيار';

  @override
  String get remoteMappingScreenSoundGroup => 'الشاشة والصوت';

  @override
  String get remoteMappingAutomationGroup => 'الأتمتة';

  @override
  String get remoteMappingLiveTv => 'فتح البث التلفزيوني';

  @override
  String get remoteMappingTclEpg => 'دليل برامج TCL';

  @override
  String get remoteMappingAdbCommand => 'أمر ADB';

  @override
  String get remoteMappingAdbImport => 'استيراد الأمر من ملف';

  @override
  String get remoteMappingAdbHelp =>
      'أدخل أمر ADB shell أو اختر ملف TXT أو SH بترميز UTF-8. يُنفَّذ الأمر على هذا الجهاز عند الضغط على الزر المعيّن.';

  @override
  String get remoteMappingAdbInvalid => 'أدخل أمر ADB لا يتجاوز 4096 حرفًا.';

  @override
  String get remoteMappingDisplaySettings => 'إعدادات العرض';

  @override
  String get remoteMappingMenu => 'القائمة';

  @override
  String get remoteMappingPageUp => 'صفحة لأعلى';

  @override
  String get remoteMappingPageDown => 'صفحة لأسفل';

  @override
  String get remoteMappingCopy => 'نسخ';

  @override
  String get remoteMappingPaste => 'لصق';

  @override
  String get remoteMappingChannelUp => 'القناة +';

  @override
  String get remoteMappingChannelDown => 'القناة −';

  @override
  String get remoteMappingLastChannel => 'رجوع إلى القناة السابقة';

  @override
  String get remoteMappingMediaPlayPause => 'تشغيل / إيقاف مؤقت';

  @override
  String get remoteMappingMediaPlay => 'تشغيل';

  @override
  String get remoteMappingMediaStop => 'إيقاف';

  @override
  String get remoteMappingMediaPrevious => 'المقطع السابق';

  @override
  String get remoteMappingMediaRewind => 'ترجيع';

  @override
  String get remoteMappingMediaFastForward => 'تقديم سريع';

  @override
  String get remoteMappingMediaRecord => 'تسجيل';

  @override
  String get remoteMappingMediaAudioTrack => 'المسار الصوتي';

  @override
  String get remoteMappingCaptions => 'الترجمة';

  @override
  String get remoteMappingSoundSettings => 'إعدادات الصوت';

  @override
  String get remoteMappingManageAppsSettings => 'إدارة التطبيقات';

  @override
  String get remoteMappingStorageSettings => 'التخزين';

  @override
  String get remoteMappingCaptioningSettings => 'إعدادات الترجمة';

  @override
  String get remoteMappingBluetoothSettings => 'إعدادات البلوتوث';

  @override
  String get remoteMappingMute => 'كتم الصوت أو إعادته';

  @override
  String get remoteMappingNeedsAdb => 'يتطلب ADB';

  @override
  String get remoteMappingLearn => 'اكتشاف زر التحكم';

  @override
  String get remoteMappingLearnHint =>
      'اضغط زرًا إضافيًا خلال 30 ثانية. أزرار التنقل وPower والبحث الصوتي ومستوى الصوت محمية.';

  @override
  String get remoteMappingsHint =>
      'تتطلب التعيينات خدمة إمكانية الوصول. تُعلّق في المحرر وأثناء التشخيص. تبقى وظائف Home وBack والأسهم وOK للتنقل.';

  @override
  String get remoteMappingsReset => 'إعادة ضبط التعيينات';

  @override
  String get remoteMappingsResetConfirm =>
      'حذف جميع التعيينات وإيقاف إعادة التعيين؟';

  @override
  String get remoteMappingInvalid =>
      'تعذر الحفظ. تحقق من الزر والهدف. تتطلب webhooks اتصال HTTPS أو HTTP على شبكة محلية.';

  @override
  String get remoteMappingBack => 'رجوع';

  @override
  String get remoteMappingProfile => 'الملف الشخصي';

  @override
  String get remoteMappingChannels => 'القنوات';

  @override
  String get remoteMappingQuickSettings => 'إعدادات TCL السريعة';

  @override
  String get remoteMappingTrigger => 'نوع الضغط';

  @override
  String get remoteMappingPress => 'ضغط قصير';

  @override
  String get remoteMappingHold => 'ضغط مطوّل';

  @override
  String get remoteMappingHoldHint =>
      'اضغط 650 مللي ثانية: إجراء واحد دون الضغط القصير. إذا عُيّن الضغط المطوّل فقط، فلن يفعل الضغط القصير شيئًا.';

  @override
  String get remotePanelDescription =>
      'تعرض لوحة الإعدادات السريعة أدواتك فوق التطبيقات الأخرى. لفتحها بجهاز التحكم، عيّن إجراء «لوحة الإعدادات السريعة» لزر من اختيارك.';

  @override
  String get remotePanel => 'لوحة الإعدادات السريعة';

  @override
  String get remotePanelSettingsBackground => 'استخدام لون خلفية الإعدادات';

  @override
  String get remotePanelPreview => 'فتح اللوحة';

  @override
  String get settingsHelp => 'مزيد من المعلومات';

  @override
  String get settingsHelpScroll => '▲ / ▼ — تمرير النص';

  @override
  String get panelClockStyle => 'مظهر الساعة';

  @override
  String get clockPreset => 'نمط الخط';

  @override
  String get clockCustom => 'مخصص';

  @override
  String get clockWeight => 'سُمك الخط';

  @override
  String get clockGlow => 'توهج النص';

  @override
  String get clockAnimate => 'تحريك الأرقام';

  @override
  String get clockBackground => 'خلفية الساعة';

  @override
  String get clockRadius => 'استدارة زوايا الخلفية';

  @override
  String get dateCalendarEnabled => 'فتح التقويم عند الضغط على التاريخ';

  @override
  String get calendarTitle => 'التقويم';

  @override
  String get dateSettings => 'إعدادات التاريخ';

  @override
  String get clockSharedBackground => 'استخدام خلفية العناصر الأخرى';

  @override
  String get clockDefaultBackground => 'الخلفية الافتراضية';

  @override
  String get remotePanelInheritAppearance => 'استخدام مظهر اللوحة العلوية';

  @override
  String get remotePanelDisabledInLauncher =>
      'لوحة الإعدادات السريعة معطلة أثناء ظهور CuteLauncher على الشاشة.';

  @override
  String get remoteAccessSettings => 'إعدادات الوصول';

  @override
  String get remoteButtonsTest => 'اختبار الأزرار';

  @override
  String remoteMappingDeleteConfirm(String name) {
    return 'هل تريد حذف التعيين «$name»؟';
  }

  @override
  String get remoteMappingConflict =>
      'تم تعيين هذا الزر ونوع الضغط بالفعل. اختر زرًا أو نوع ضغط آخر.';

  @override
  String get cleanerTitle => 'مدير تعطيل التطبيقات';

  @override
  String get cleanerRefresh => 'Refresh applications';

  @override
  String get cleanerSnapshot => 'Save original state';

  @override
  String get cleanerRestore => 'استعادة الحالة الأساسية';

  @override
  String get cleanerSnapshotSaved => 'Original state saved';

  @override
  String get cleanerExportSnapshot => 'Export original state';

  @override
  String get cleanerSafe => 'Disable verified applications';

  @override
  String get cleanerNoSafe =>
      'لا توجد قائمة تطبيقات نظام مطابقة لهذا الطراز والبرنامج الثابت.';

  @override
  String get cleanerLocal => 'Disable using a local list';

  @override
  String get cleanerProject => 'Project catalog lists';

  @override
  String get cleanerRemoteProject => 'Refresh catalog from GitHub';

  @override
  String get cleanerExternal => 'CleanYourTV examples';

  @override
  String get cleanerDisabledExport => 'تصدير تقرير التطبيقات المعطلة إلى ملف';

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
      'تُنشأ الحالة الأساسية مرة واحدة عند أول تحديث ناجح للقائمة ولا يمكن حذفها أو استبدالها من المشغّل. وهي مرتبطة بالبرنامج الثابت. تحفظ الحالات اليدوية أوضاع التطبيقات باسم وتاريخ ويمكن استعادتها وحذفها وتصديرها. لا تحتوي النسخ على APK أو بيانات التطبيقات. تتطلب الاستعادة ADB محلياً. عند تفعيل حماية تكرار الأعطال يحاول المشغّل استعادة الحالة الأساسية تلقائياً. مسح بيانات المشغّل أو إلغاء تثبيته يحذف النسخ أيضاً؛ لا يمكن منع وصول root.';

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
  String get interfaceCalm => 'هادئ';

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
  String get landscapeDemoDrizzle => 'رذاذ';

  @override
  String get landscapeDemoDownpour => 'مطر غزير';

  @override
  String get landscapeDemoSleet => 'مطر ممزوج بالثلج';

  @override
  String get landscapeDemoLightSnow => 'ثلوج خفيفة';

  @override
  String get landscapeDemoBlizzard => 'عاصفة ثلجية';

  @override
  String get landscapeDemoScattered => 'سحب متفرقة';

  @override
  String get landscapeDemoOvercast => 'سماء ملبدة بالغيوم';

  @override
  String get landscapeDemoThunderstorm => 'عاصفة رعدية مع برق';

  @override
  String get landscapeDemoRainbow => 'قوس قزح بعد المطر';

  @override
  String get landscapeDemoStart => 'Demonstrate changes';

  @override
  String get landscapeDemoStop => 'إيقاف';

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
  String get landscapeMotion => 'تحريك الطقس';

  @override
  String get wallpaperPrecipitationHelp =>
      'عرض المطر والثلج حسب الطقس الحالي. تتوقف الحركة مؤقتًا أثناء عرض الفيديو. يظهر البرق أثناء العواصف الرعدية، وتظهر الشهب في الليالي الصافية.';

  @override
  String get landscapeSunrise => 'الشروق';

  @override
  String get landscapeSunset => 'الغروب';

  @override
  String get landscapeScheduleCurrent => 'الجدول المستخدم';

  @override
  String get landscapeHelp =>
      'في الوضع التلقائي يُحسب الشروق والغروب محليًا باستخدام الموقع المحفوظ. إذا تعذر الحساب، تُستخدم أوقات الجدول المخصص. Seasons follow the local month and hemisphere; automatic hemisphere uses weather coordinates, then Night mode coordinates, then the Northern Hemisphere. With time of day off, the scene stays in daylight; with seasons off, it stays in summer. Weather uses current data from the selected weather source, without extra requests. Missing or stale weather shows clear skies. Clouds, precipitation and fog can be disabled independently. Motion is off by default, stops when Home is hidden, and is disabled in memory saving mode or when reduced motion is requested.';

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
  String get informationGroup => 'الساعة والتاريخ والطقس';

  @override
  String get informationSettings => 'إعدادات المجموعة';

  @override
  String get informationAppearance => 'مظهر المجموعة';

  @override
  String get informationSize => 'حجم المجموعة';

  @override
  String get informationPosition => 'موضع الساعة والنص';

  @override
  String get informationClockLeft => 'الساعة يسارًا والنص يمينًا';

  @override
  String get informationClockRight => 'النص يسارًا والساعة يمينًا';

  @override
  String get informationSpacing => 'المسافة بين الساعة والنص';

  @override
  String get informationBackground => 'خلفية المجموعة';

  @override
  String get homeResetTilesHint =>
      'هل تريد استعادة القيم المشتركة لجميع المربعات والتسميات في هذه الشاشة؟';

  @override
  String get homeResetLayoutHint =>
      'هل تريد إعادة تعيين تخطيط هذا القسم واستعادة مظهره المشترك وإزالة الهوامش الداخلية؟ سيتم الاحتفاظ بالتطبيقات وترتيبها.';

  @override
  String get networkSummary => 'الشبكة';

  @override
  String get networkConnected => 'الإنترنت متاح';

  @override
  String get networkOffline => 'لا يوجد اتصال بالإنترنت';

  @override
  String get networkDisconnected => 'غير متصل';

  @override
  String get networkConnection => 'الاتصال';

  @override
  String get networkSignal => 'الإشارة';

  @override
  String get networkLinkSpeed => 'سرعة ارتباط Wi-Fi';

  @override
  String get networkTrafficRate => 'حركة بيانات الجهاز · استقبال / إرسال';

  @override
  String get networkSystemSettings => 'إعدادات شبكة النظام';

  @override
  String get networkUnavailable => 'غير متاح';

  @override
  String get networkMobile => 'شبكة الهاتف المحمول';

  @override
  String get networkFrequency => 'التردد';

  @override
  String get networkWifiChannel => 'القناة';

  @override
  String get networkMbps => 'ميغابت/ث';

  @override
  String get networkKbps => 'كيلوبايت/ث';

  @override
  String get networkReadFailed => 'تعذرت قراءة حالة الشبكة';

  @override
  String get clockItalic => 'مائل';

  @override
  String get settingsWrapNavigation => 'التنقل الدائري في الإعدادات';

  @override
  String get panelWrapNavigation => 'التنقل الدائري في اللوحة';

  @override
  String get panelWrapNavigationHelp =>
      'تنقل الأسهم من الحافة إلى الجانب المقابل. اضغط مطولاً على السهم لمواصلة التنقل بين الجانبين.';

  @override
  String get networkReceive => 'استقبال';

  @override
  String get networkSend => 'إرسال';

  @override
  String get landscapeCelestialBodies => 'الشمس والقمر';

  @override
  String get landscapeStarRotation => 'دوران النجوم';

  @override
  String get tvPowerTitle => 'إدارة الطاقة';

  @override
  String remotePowerWithConfirmation(String action) {
    return '$action (مع التأكيد)';
  }

  @override
  String remotePowerWithoutConfirmation(String action) {
    return '$action (دون تأكيد)';
  }

  @override
  String get tvPowerOff => 'إيقاف الجهاز';

  @override
  String get tvPowerReboot => 'إعادة تشغيل الجهاز';

  @override
  String get tvPowerOffConfirm => 'وضع الجهاز في وضع الاستعداد؟';

  @override
  String get tvPowerRebootConfirm =>
      'إعادة تشغيل الجهاز؟ سيتم إغلاق التطبيقات المفتوحة.';

  @override
  String get tvPowerSent => 'تم إرسال الأمر';

  @override
  String get tvPowerFailed => 'تعذر الإرسال. تحقق من ADB أو تسهيل الاستخدام.';

  @override
  String get tvPowerHelp =>
      'السكون يفعّل الاستعداد عبر خدمة تسهيل الاستخدام في CuteLauncher أو ADB المحلي. يتطلب إيقاف التشغيل وإعادة التشغيل ADB المحلي. على جهاز التلفاز الخارجي يتحكم الأمر بالجهاز نفسه؛ يعتمد التلفاز على HDMI-CEC والبرنامج الثابت.';

  @override
  String get cleanerLists => 'قوائم التعطيل';

  @override
  String get cleanerRecovery => 'نسخ احتياطية لحالة التطبيقات';

  @override
  String get cleanerExports => 'التقارير';

  @override
  String get cleanerUpdating => 'جارٍ تحديث قائمة التطبيقات…';

  @override
  String get cleanerRefreshRequired => 'حدّث قائمة التطبيقات أولاً.';

  @override
  String get cleanerPreinstalled => 'تطبيق مثبت مسبقاً';

  @override
  String get cleanerNotSystem => 'هذا ليس تطبيق نظام.';

  @override
  String get cleanerMinimalRisk => 'الحد الأدنى';

  @override
  String get cleanerCacheFailure => 'تعذر حفظ القائمة للزيارة التالية.';

  @override
  String get cleanerUserApps => 'تطبيقات المستخدم';

  @override
  String get cleanerPreinstalledApps => 'التطبيقات المثبتة مسبقاً';

  @override
  String get cleanerSystemApps => 'تطبيقات النظام';

  @override
  String get cleanerBaseline => 'الحالة الأصلية الأساسية';

  @override
  String get cleanerManualStates => 'إدارة الحالات اليدوية';

  @override
  String get cleanerManualSave => 'حفظ الحالة الحالية';

  @override
  String get cleanerDateName => 'استخدام التاريخ والوقت';

  @override
  String get cleanerCustomName => 'إدخال اسم';

  @override
  String get cleanerStateExport => 'تصدير الحالة المحفوظة إلى ملف';

  @override
  String get cleanerStateRestoreHelp =>
      'ستُستعاد حالات تمكين التطبيقات وتعطيلها المحفوظة لهذا البرنامج الثابت. لن تتغير التطبيقات المثبتة لاحقاً. تُتخطى التطبيقات المفقودة ومحاولات تعطيل المكونات المحمية. لا تُستعاد بيانات التطبيقات.';

  @override
  String get cleanerCopiesHelp =>
      'تُنشأ الحالة الأساسية مرة واحدة عند أول تحديث ناجح للقائمة ولا يمكن حذفها أو استبدالها من المشغّل. وهي مرتبطة بالبرنامج الثابت. تحفظ الحالات اليدوية أوضاع التطبيقات باسم وتاريخ ويمكن استعادتها وحذفها وتصديرها. لا تحتوي النسخ على APK أو بيانات التطبيقات. تتطلب الاستعادة ADB محلياً. عند تفعيل حماية تكرار الأعطال يحاول المشغّل استعادة الحالة الأساسية تلقائياً. مسح بيانات المشغّل أو إلغاء تثبيته يحذف النسخ أيضاً؛ لا يمكن منع وصول root.';

  @override
  String get cleanerSearch => 'البحث بالاسم';

  @override
  String get cleanerCatalogUpdateRequired => 'حدّث الكتالوج من GitHub أولاً.';

  @override
  String get cleanerNoSearchResults => 'لا توجد سجلات مطابقة.';

  @override
  String get cleanerAlreadyDisabled =>
      'جميع تطبيقات هذه القائمة الموجودة على هذا الجهاز معطلة بالفعل.';

  @override
  String get cleanerAlreadyEnabled =>
      'جميع تطبيقات هذه القائمة الموجودة على هذا الجهاز مفعلة بالفعل.';

  @override
  String get cleanerNoInstalled =>
      'لا توجد تطبيقات مطابقة من هذه القائمة مثبتة على هذا الجهاز.';

  @override
  String get cleanerListProtected => 'التطبيقات المتبقية محمية من التعطيل.';

  @override
  String get cleanerSnapshotFailed => 'تعذر حفظ الحالة. لم يتم تعطيل أي تطبيق.';

  @override
  String get cleanerDisableAllPreinstalled =>
      'تعطيل جميع التطبيقات المثبتة مسبقاً';

  @override
  String get cleanerEnableAllPreinstalled =>
      'تمكين جميع التطبيقات المثبتة مسبقاً';

  @override
  String get cleanerPreinstalledList => 'قائمة التطبيقات المثبتة مسبقاً';

  @override
  String cleanerBeforeList(String listName) {
    return 'قبل تطبيق القائمة: $listName';
  }

  @override
  String get sleepTimerSettings => 'إعدادات مؤقت الإيقاف';

  @override
  String get sleepTimerPresets => 'مدد المؤقت';

  @override
  String get sleepTimerDisplay => 'العرض أثناء تشغيل المؤقت';

  @override
  String get sleepTimerRemaining => 'الوقت المتبقي';

  @override
  String get sleepTimerEndTime => 'وقت الإيقاف';

  @override
  String get sleepTimerBoth => 'الوقت المتبقي ووقت الإيقاف';

  @override
  String get sleepTimerShowSeconds => 'إظهار الثواني';

  @override
  String get sleepTimerShowOverApps => 'إظهار المؤقت فوق التطبيقات';

  @override
  String get sleepTimerOverlayHelp =>
      'فعّل خدمة تسهيل الاستخدام في CuteLauncher لإظهاره فوق التطبيقات.';

  @override
  String get sleepTimerCloseAfterSelection => 'إغلاق الأداة بعد اختيار المؤقت';

  @override
  String get sleepTimerAdd => 'إضافة مؤقت';

  @override
  String get sleepTimerEdit => 'تعديل المؤقت';

  @override
  String get sleepTimerHoursLabel => 'ساعات';

  @override
  String get sleepTimerMinutesLabel => 'دقائق';

  @override
  String get sleepTimerSecondsLabel => 'ثوانٍ';

  @override
  String get sleepTimerInvalidDuration =>
      'أدخل مدة أكبر من صفر: الساعات 0–999999 والدقائق والثواني 0–59.';

  @override
  String get sleepTimerDeleteConfirmation =>
      'حذف هذا المؤقت؟ سيستمر العد التنازلي الجاري.';

  @override
  String get sleepTimerResetConfirmation =>
      'استعادة المؤقتات الافتراضية وترتيبها؟ ستحذف المؤقتات المخصصة وسيستمر العد التنازلي الجاري.';

  @override
  String get sleepTimerReorderHint =>
      '◄ / ► أو اضغط مطولاً على OK للنقل. ▲ / ▼ لتغيير الترتيب والنقل بين القوائم الظاهرة والمخفية. OK لإنهاء النقل.';

  @override
  String get sleepTimerSaveFailed => 'تعذر حفظ إعدادات المؤقت.';

  @override
  String get sleepTimerVisible => 'ظاهرة';

  @override
  String get sleepTimerHidden => 'مخفية';

  @override
  String get sleepTimerReset => 'إعادة ضبط المؤقتات';

  @override
  String get cleanerListSnapshotHelp =>
      'قبل التعطيل بالقائمة تُحفظ حالات التطبيقات المحددة فقط. استعادتها لا تغيّر التطبيقات الأخرى. الحد هو 100 حالة يدوية وتلقائية. إذا فشل الحفظ فلن يبدأ التعطيل.';

  @override
  String get trafficSettings => 'إعدادات حركة البيانات';

  @override
  String get trafficTitle => 'حركة البيانات';

  @override
  String get trafficReceived => 'المستلم';

  @override
  String get trafficSent => 'المرسل';

  @override
  String get trafficTotal => 'الإجمالي';

  @override
  String get stopApp => 'إيقاف';

  @override
  String get restartApp => 'إعادة التشغيل';

  @override
  String get appRestartLaunchFailed => 'تم إيقاف التطبيق، لكن تعذّر فتحه.';

  @override
  String get backgroundImageFormats =>
      'الصور: JPEG وPNG وWebP وGIF وBMP — حتى 8 MiB و48 ميغابكسل و16,384 بكسل لكل جانب.';

  @override
  String get backgroundMediaFormats =>
      'الصور: JPEG وPNG وWebP وGIF وBMP — حتى 8 MiB و48 ميغابكسل و16,384 بكسل لكل جانب.\nالفيديو: MP4/M4V وWebM وMKV — حتى 256 MiB و3840×2160. دعم الترميز حسب الجهاز؛ يفضّل MP4 مع H.264. يتكرر دون صوت ويتوقف خارج الشاشة الرئيسية. لا يُضمّن في النسخ الاحتياطية.';

  @override
  String get backgroundFormatError =>
      'تنسيق غير مدعوم أو ملف تالف. اختر ملفًا صالحًا بأحد التنسيقات المذكورة.';

  @override
  String backgroundFileTooLarge(String maxMiB) {
    return 'الملف كبير جدًا. الحد الأقصى: $maxMiB MiB. اختر ملفًا أصغر.';
  }

  @override
  String get backgroundImageResolutionError =>
      'الصورة كبيرة جدًا: الحد الأقصى 48 ميغابكسل و16,384 بكسل لكل جانب.';

  @override
  String get backgroundVideoResolutionError =>
      'دقة الفيديو عالية جدًا. اختر حتى 3840×2160 أو 2160×3840.';

  @override
  String get backgroundVideoCodecError =>
      'تعذّر تشغيل الفيديو: الترميز غير مدعوم أو الملف تالف. جرّب MP4 مع H.264.';

  @override
  String get backgroundFileApplied => 'تم اختيار الملف وتحديث الخلفية.';

  @override
  String get noticePosition => 'موضع الإشعارات';

  @override
  String get noticeBottomRight => 'أسفل اليمين';

  @override
  String get noticeBottomLeft => 'أسفل اليسار';

  @override
  String get noticeTopRight => 'أعلى اليمين';

  @override
  String get noticeTopLeft => 'أعلى اليسار';

  @override
  String get overlayAppearance => 'المظهر فوق التطبيقات';

  @override
  String get overlayAppearanceTopPanel => 'مثل الشريط العلوي';

  @override
  String get overlayAppearanceDark => 'داكن';

  @override
  String get overlayWhereToShow => 'مكان العرض';

  @override
  String get overlayAtPanelWidget => 'في موضع الأداة في الشريط العلوي';

  @override
  String get notificationOpenFailed =>
      'تعذّر فتح إجراء الإشعار. قد لا يكون متاحًا الآن.';

  @override
  String get adbWifiOverride => 'تعطيل على أي حال…';

  @override
  String get adbWifiRiskTitle => 'هل تريد التعطيل رغم المخاطر؟';

  @override
  String get adbWifiRiskEffect =>
      'سيتم تعطيل المشغّل المدمج ومعالج إعداد Google.';

  @override
  String get adbWifiRiskLoss =>
      'قد يحذف Android شبكات Wi-Fi المحفوظة. قد يصبح اتصال Wi-Fi وADB اللاسلكي غير متاحين.';

  @override
  String get adbWifiRiskRecovery =>
      'إعادة تفعيل المعالج لن تستعيد الشبكات المحذوفة تلقائيًا. ستحتاج إلى إعادة الاتصال بشبكة Wi-Fi وإدخال كلمة المرور.';

  @override
  String get adbWifiRiskConsent => 'تابع فقط إذا كنت تعرف كلمة مرور Wi-Fi.';

  @override
  String get adbWifiDisable => 'تعطيل';

  @override
  String get recentAppsTitle => 'التطبيقات المفتوحة';

  @override
  String get recentAppsPanelType => 'اللوحة';

  @override
  String get recentAppsAutomatic => 'تلقائي';

  @override
  String get recentAppsCustom => 'لوحة CuteLauncher';

  @override
  String get recentAppsSystem => 'اللوحة المدمجة';

  @override
  String get recentAppsOpen => 'فتح اللوحة';

  @override
  String get recentAppsRefresh => 'تحديث';

  @override
  String get recentAppsCloseAll => 'إغلاق الكل';

  @override
  String get recentAppsEmpty => 'لا توجد تطبيقات تلفاز بمهام مفتوحة';

  @override
  String get recentAppsUnavailable => 'التطبيقات المفتوحة غير متاحة.';

  @override
  String get recentAppsAdbRequired =>
      'اتصل بـ ADB المحلي لفتح لوحة التطبيقات المفتوحة.';

  @override
  String get recentAppsAccessibilityRequired =>
      'فعّل خدمة CuteLauncher في إعدادات تسهيل الاستخدام.';

  @override
  String get recentAppsHelp =>
      'تظهر تطبيقات التلفاز ذات المهام المفتوحة فقط. إغلاق الكل يوقف تطبيقات المستخدم في هذه القائمة. يبقى CuteLauncher مفتوحًا. عيّن زرًا في أداة إعادة التعيين. تتطلب لوحة CuteLauncher خدمة ADB وإذن تسهيل الاستخدام.';

  @override
  String get recentAppsHomeHint =>
      'يدعم Home الضغط المطوّل فقط. يعيد الضغط القصير إلى CuteLauncher. يعمل التعيين خارج المشغّل أيضًا.';

  @override
  String get sectionRulesHelp =>
      'يمكن إعادة تسمية الأقسام القياسية أو نقلها أو إخفاؤها، لكن لا يمكن حذفها؛ يجب إبقاء قسم واحد ظاهرًا. تُملأ قوائم كل التطبيقات وتطبيقات التلفاز والتطبيقات الأخرى حسب نوع التشغيل لا الاسم؛ الإخفاء يزيل التطبيق من الثلاث. تُملأ المفضلة والأقسام الخاصة يدويًا. الترتيب يدوي أو حسب الاسم أو تكرار التشغيل أو آخر تشغيل، والمظهر لكل قسم. تعرض متابعة المشاهدة توصيات التطبيقات ويمكن إخفاؤها أو نقلها.';

  @override
  String get remoteMappingNamePlaceholder => 'اسم الزر';

  @override
  String get remoteMappingAssign => 'تعيين زر';

  @override
  String get remoteMappingCapture => 'التقاط';

  @override
  String remoteMappingCaptured(String key) {
    return 'الزر الملتقط: $key';
  }

  @override
  String get remoteMappingCaptureHint =>
      'اختر التقاط ثم اضغط زر جهاز التحكم. يمكنك تكرار الالتقاط. اختر موافق لاعتماد الاختيار.';

  @override
  String get remoteMappingCaptureTimeout => 'لم يتم التقاط زر. حاول مجددًا.';

  @override
  String get remoteMappingCaptureFailed =>
      'تعذر الالتقاط. تحقق من صلاحية خدمة تسهيل الاستخدام.';

  @override
  String get remoteMappingServiceRequired =>
      'اربط خدمة تسهيل الاستخدام في إعدادات الوصول.';

  @override
  String get remoteMappingKeyRequired =>
      'لم يتم تعيين زر. اختر تعيين زر والتقطه.';

  @override
  String get remoteMappingHomeHoldRequired => 'اختر الضغط المطول لزر Home.';

  @override
  String get remoteMappingAppRequired => 'اختر تطبيقًا لتشغيله.';

  @override
  String get remoteMappingUrlRequired => 'أدخل رابط Webhook أو استورده.';

  @override
  String get remoteMappingUrlInvalid =>
      'رابط غير صالح. استخدم HTTPS أو HTTP محليًا مع مسار، دون مسافات أو بيانات دخول أو جزء #.';

  @override
  String get remoteMappingSaveFailed =>
      'تعذر الحفظ. حاول مجددًا؛ تم الاحتفاظ بقيم المحرر.';

  @override
  String get remoteMappingDeleteFailed => 'تعذر الحذف. حاول مجددًا.';

  @override
  String get remoteMappingRecents => 'لوحة التطبيقات المفتوحة';

  @override
  String get remoteMappingImport => 'استيراد رابط من ملف';

  @override
  String get remoteMappingImportHint =>
      'اختر ملف نص UTF-8 يحتوي رابط Webhook فقط، دون أوامر أو شروح. ستتم إزالة فواصل الأسطر.';

  @override
  String get remoteMappingImportInvalid =>
      'يجب أن يحتوي الملف رابط Webhook صالحًا فقط: HTTPS أو HTTP محليًا، دون أوامر أو شروح.';

  @override
  String get remoteMappingImportFailed =>
      'تعذرت القراءة. اختر ملف نص UTF-8 متاحًا بحجم لا يتجاوز 64 كيلوبايت.';

  @override
  String get vpnTitle => 'VPN';

  @override
  String get vpnSettings => 'إعدادات VPN';

  @override
  String get vpnApp => 'تطبيق VPN';

  @override
  String get vpnAutomatic => 'تلقائي';

  @override
  String get vpnNone => 'غير محدد';

  @override
  String get vpnProfile => 'ملف VPN';

  @override
  String get vpnOnlyActive => 'إظهار عند الاتصال فقط';

  @override
  String get vpnShowName => 'إظهار اسم التطبيق';

  @override
  String get vpnColor => 'تمييز الاتصال بلون';

  @override
  String get vpnNotify => 'إشعار بنتائج الأوامر';

  @override
  String get vpnConnected => 'VPN متصل';

  @override
  String get vpnDisconnected => 'VPN غير متصل';

  @override
  String get vpnUnknown => 'حالة VPN غير متاحة';

  @override
  String get vpnConnect => 'اتصال';

  @override
  String get vpnDisconnect => 'قطع الاتصال';

  @override
  String get vpnOpenApp => 'فتح تطبيق VPN';

  @override
  String get vpnAndroidSettings => 'إعدادات VPN في Android';

  @override
  String get vpnAllowControl => 'السماح بالتحكم في VPN';

  @override
  String get vpnFailed => 'فشل إجراء VPN';

  @override
  String get vpnUnsupported =>
      'لا يدعم هذا العميل التحكم المباشر. يمكنك فتح التطبيق.';

  @override
  String get vpnOther => 'يوجد اتصال VPN آخر أو غير معروف. التحكم غير متاح.';

  @override
  String get vpnStartup => 'VPN عند بدء تشغيل الجهاز';

  @override
  String get vpnPending => 'بانتظار اتصال VPN';

  @override
  String get vpnHelp =>
      'يكتشف التحديد التلقائي اتصال VPN النشط ويتذكره لإعادة الاتصال. يتطلب اكتشاف التطبيق والملف اتصال ADB محليًا. يدعم التحكم المباشر AmneziaWG وWireGuard مع إذن التحكم وتفعيل التحكم عن بُعد في العميل. يستخدم Happ وMantaRay الملف المحدد في العميل.';

  @override
  String get vpnProfileHelp =>
      'أدخل اسم الملف الدقيق من تطبيق VPN: حتى 15 حرفًا لاتينيًا أو رقمًا أو رمزًا من _ = + . -. يُكتشف الاسم تلقائيًا عند الاتصال اليدوي إذا كان متاحًا.';

  @override
  String get vpnStartupHelp =>
      'يبدأ VPN بالإضافة إلى إجراءات بدء التشغيل المعتادة. اضبط الملف والأذونات أولًا. انتظار الشبكة محدود ولا يُستبدل VPN نشط. تُكتشف الاستيقاظات فقط أثناء تشغيل عملية المشغّل.';

  @override
  String get vpnStartupMethod => 'طريقة بدء VPN';

  @override
  String get vpnStartupClient => 'عبر تطبيق VPN';

  @override
  String get vpnStartupAlwaysOn => 'VPN دائم التشغيل في Android';

  @override
  String get vpnAlwaysOnManaged =>
      'يدير Android هذا الاتصال في وضع VPN دائم التشغيل. عطّل الوضع في إعدادات بدء التشغيل أو Android.';

  @override
  String get vpnRestartRequired => 'أعد تشغيل الجهاز لتطبيق وضع النظام.';

  @override
  String get vpnAlwaysOnHelp =>
      'يعيّن عميلًا معدًّا كاتصال VPN دائم التشغيل عبر ADB TCP المحلي. يطبّق Android الاختيار بعد إعادة تشغيل الجهاز. لا يتم تفعيل أو تغيير حظر الاتصالات دون VPN. تعيد مغادرة الوضع اختيار النظام السابق.';

  @override
  String get vpnClientConfirmation => 'أكّد الأمر في نافذة MantaRay.';

  @override
  String get informationTapAction => 'عند الضغط على الكتلة';

  @override
  String get informationShowBoth => 'الطقس والتقويم';

  @override
  String get weatherTextFormat => 'تنسيق نص الطقس';

  @override
  String get weatherTextTemperature => 'درجة الحرارة';

  @override
  String get weatherTextApparent => 'الحرارة المحسوسة';

  @override
  String get weatherTextConditions => 'حالة الطقس';

  @override
  String get weatherTextHumidity => 'الرطوبة';

  @override
  String get weatherTextLow => 'الصغرى اليوم';

  @override
  String get weatherTextHigh => 'العظمى اليوم';

  @override
  String get weatherTextLiteral => 'نص مخصص';

  @override
  String get weatherTextNewline => 'فاصل سطر';

  @override
  String get weatherTextBefore => 'قبل الكتلة';

  @override
  String get weatherTextAfter => 'بعد الكتلة';

  @override
  String get weatherTextYourFormat => 'تنسيقك';

  @override
  String get weatherTextAdd => 'إضافة كتلة';

  @override
  String get weatherTextMoveEarlier => 'نقل إلى موضع سابق';

  @override
  String get weatherTextMoveLater => 'نقل إلى موضع لاحق';

  @override
  String get weatherTextHelp =>
      'أدخل النص والاختصارات بين أقواس معقوفة أو أدرجها عند المؤشر بالأزرار. لا فرق بين الأحرف الكبيرة والصغيرة. تختفي الأقواس العادية حول قيمة عند غياب بياناتها. كرر الأقواس المعقوفة لعرضها كنص. يسمح بفاصل سطر واحد. يمكن إدخال الحروف والأرقام والمسافات وأي رموز قابلة للطباعة، مثل: () [] / : ; + − ° % ·.';

  @override
  String get weatherTextSaveError => 'تعذّر حفظ تنسيق نص الطقس.';

  @override
  String get weatherTextSampleCity => 'القاهرة';

  @override
  String weatherTextMetersPerSecond(String speed) {
    return '$speed م/ث';
  }

  @override
  String weatherFeelsLike(String temperature) {
    return 'المحسوسة $temperature';
  }

  @override
  String get weatherForecastTitle => 'توقعات الطقس';

  @override
  String get weatherForecastPeriod => 'فترة التوقعات';

  @override
  String weatherForecastDays(int days) {
    return '$days أيام';
  }

  @override
  String get weatherForecastView => 'عرض التوقعات';

  @override
  String get weatherForecastCards => 'بطاقات مدمجة';

  @override
  String get weatherForecastList => 'قائمة مفصلة';

  @override
  String weatherForecastAvailable(int available, int requested) {
    return 'الأيام المتاحة: $available من $requested';
  }

  @override
  String get weatherForecastTvTime => 'تواريخ التوقعات حسب توقيت الجهاز';

  @override
  String get weatherClear => 'صافٍ';

  @override
  String get weatherCloudy => 'غائم';

  @override
  String get weatherFog => 'ضباب';

  @override
  String get weatherWind => 'رياح';

  @override
  String get weatherPrecipitation => 'هطول الأمطار';

  @override
  String get showVolume => 'إظهار مستوى الصوت';

  @override
  String get remoteBatteryTitle => 'بطارية جهاز التحكم';

  @override
  String remoteBatteryCurrent(int value) {
    return 'الشحن الحالي: $value٪';
  }

  @override
  String get remoteBatteryToday => 'بدأ رصد هذا المستوى اليوم';

  @override
  String remoteBatteryHeld(String duration) {
    return 'بقي الشحن ثابتًا لمدة $duration';
  }

  @override
  String remoteBatteryDropToday(int value) {
    return 'انخفض الشحن اليوم بنسبة $value٪';
  }

  @override
  String remoteBatteryDrop(int value, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يومًا',
      few: '$days أيام',
      two: 'يومين',
      one: 'يوم واحد',
    );
    return 'انخفض الشحن بنسبة $value٪ خلال $_temp0';
  }

  @override
  String remoteBatteryWeekly(String rate) {
    return 'متوسط الاستهلاك: $rate٪ أسبوعيًا';
  }

  @override
  String remoteBatteryEstimate(String duration) {
    return 'المدة المتبقية تقريبًا: $duration';
  }

  @override
  String remoteBatteryLast(int value, String date) {
    return 'آخر قراءة: $value٪ · $date';
  }

  @override
  String get remoteBatteryHistory => 'سجل الشحن';

  @override
  String remoteBatteryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n يومًا',
      few: '$n أيام',
      two: 'يومين',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String remoteBatteryWeeks(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n أسبوعًا',
      few: '$n أسابيع',
      two: 'أسبوعين',
      one: 'أسبوع واحد',
    );
    return '$_temp0';
  }

  @override
  String remoteBatteryMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n شهرًا',
      few: '$n أشهر',
      two: 'شهرين',
      one: 'شهر واحد',
    );
    return '$_temp0';
  }

  @override
  String get remoteBatteryBluetoothPermission => 'الوصول إلى بلوتوث';

  @override
  String get remoteBatteryDevice => 'جهاز عرض الشحن';

  @override
  String get remoteBatteryBluetoothAddress => 'عنوان Bluetooth';

  @override
  String get remoteBatterySelectionFailed => 'تعذّر اختيار الجهاز';

  @override
  String get remoteBatteryShowPercent => 'إظهار نسبة الشحن';

  @override
  String get remoteBatteryColorLowCharge => 'تلوين الأداة عند انخفاض الشحن';

  @override
  String get remoteBatteryLowThreshold => 'عتبة الشحن المنخفض';

  @override
  String get audioStatusTitle => 'مستوى الصوت ومخرج الصوت';

  @override
  String get audioOutputTv => 'مكبرات الصوت';

  @override
  String get audioOutputHeadphones => 'سماعات الرأس';

  @override
  String get audioOutputMultiple => 'متعدد';

  @override
  String get audioMuted => 'الصوت مكتوم';

  @override
  String get backgroundStartupTitle => 'تطبيقات الخلفية';

  @override
  String get backgroundStartupFailed => 'تعذر تحميل الإعدادات أو حفظها';

  @override
  String get backgroundStartupRetry => 'إعادة المحاولة';

  @override
  String get backgroundStartupEmpty => 'لا توجد تطبيقات مستخدم';

  @override
  String get backgroundStartupUnavailable => 'التشغيل في الخلفية غير متاح';

  @override
  String get backgroundStartupRequested => 'تم طلب التشغيل';

  @override
  String get backgroundStartupHelp =>
      'حدد التطبيقات لتشغيلها مرة واحدة في الخلفية بعد إقلاع الجهاز. يجب فتح CuteLauncher خلال دقيقة: عيّنه شاشة رئيسية أو فعّل تشغيله عند الإقلاع. تبدأ التطبيقات بالتتابع خلف الشاشة الرئيسية؛ تحديدها لا يشغلها فورًا. استخدام جهاز التحكم أو مغادرة المشغّل يلغي عمليات التشغيل المتبقية. الاستيقاظ من السكون لا يعيد تشغيلها. لا يمكن تحديد التطبيقات غير المتوافقة. التشغيل لا يفعّل ميزات داخل التطبيق ولا يضمن العمل المستمر. امنح الأذونات واضبط العمل في الخلفية داخل التطبيق نفسه. قد يوقفه Android أو نظام الجهاز. تُحفظ الاختيارات على هذا الجهاز فقط.';

  @override
  String get backgroundStartupToggle => 'التشغيل التلقائي في الخلفية';

  @override
  String get systemWidgetSettings => 'إعدادات أداة النظام';

  @override
  String get systemShowCpu => 'إظهار CPU في اللوحة';

  @override
  String get systemShowRam => 'إظهار RAM في اللوحة';

  @override
  String get systemStorage => 'التخزين: المتاح / الإجمالي';

  @override
  String get systemUptime => 'مدة التشغيل (ساعات:دقائق)';

  @override
  String get systemShowTemperature => 'إظهار درجة حرارة CPU في اللوحة';

  @override
  String get systemTemperature => 'درجة حرارة CPU';

  @override
  String get systemAvailable => 'RAM المتاحة';

  @override
  String get systemHistory => 'الساعة الأخيرة · المتوسطات والقمم';

  @override
  String get systemNow => 'الآن';

  @override
  String get systemHourAgo => '−60 دقيقة';

  @override
  String get systemUpdateInterval => 'فاصل التحديث';

  @override
  String get systemWidgetHelp =>
      'تتحدث القراءات بالفاصل المحدد من ثانية إلى 10 ثوانٍ (5 افتراضيًا) عندما تكون اللوحة مرئية. تعرض الرسوم متوسطات كل دقيقة وقممها. تترك التطبيقات الأخرى والسكون وأخطاء القراءة فجوات. يُحفظ السجل في الذاكرة ويُمسح عند إعادة تشغيل عملية المشغّل. يعتمد توفر CPU ودرجة الحرارة على البرنامج الثابت. أوقف جميع قراءات اللوحة لعرض الأيقونة فقط.';

  @override
  String get slideshowBrowseFolders => 'تصفح المجلدات';

  @override
  String get slideshowEnterFolderPath => 'إدخال مسار المجلد';

  @override
  String get slideshowSystemPicker => 'الاختيار في مستعرض الملفات الخارجي';

  @override
  String get slideshowFolderPath => 'مسار المجلد';

  @override
  String get slideshowUseFolder => 'استخدام هذا المجلد';

  @override
  String get slideshowParentFolder => 'المجلد الأعلى';

  @override
  String get slideshowStoragePermission =>
      'اسمح بالوصول إلى الملفات في إعدادات Android لاستخدام متصفح الملفات المدمج.';

  @override
  String get slideshowPickerUnavailable =>
      'لا يحتوي هذا الجهاز على منتقي مجلدات. استخدم المتصفح المدمج أو أدخل المسار يدويًا.';

  @override
  String get slideshowFolderUnavailable =>
      'المجلد غير متاح. تحقق من المسار وتوصيل وحدة التخزين وإذن الوصول.';

  @override
  String get slideshowStorageHelp =>
      'يقرأ المتصفح المدمج مجلدات الجهاز ووحدات التخزين المتصلة. في Android 11 أو أحدث، اسمح بالوصول إلى جميع الملفات؛ وفي Android 9–10، اسمح بالوصول إلى التخزين. يمكنك إدخال مسار مثل /storage/emulated/0/Pictures. لا يتم تعديل الملفات.';

  @override
  String get fileBrowserTitle => 'اختيار ملف';

  @override
  String get filePickerChoose => 'اختيار متصفح الملفات';

  @override
  String get filePickerSystem => 'مستعرض ملفات خارجي';

  @override
  String get filePickerBuiltIn => 'متصفح الملفات المدمج';

  @override
  String get fileBrowserEmpty => 'لا توجد عناصر لعرضها';

  @override
  String get fileBrowserUnavailable =>
      'تعذر فتح هذا الموقع. تحقق من إمكانية الوصول وحاول مرة أخرى.';

  @override
  String get networkAndVpnGroup => 'الشبكة وVPN';

  @override
  String get soundAndInputsGroup => 'الصوت والمدخلات';

  @override
  String get timerAndNightModeGroup => 'المؤقت والوضع الليلي';

  @override
  String get systemSettingsGroup => 'إعدادات النظام';

  @override
  String get appChannelsTitle => 'خلاصات التطبيقات';

  @override
  String get appChannelsHelp =>
      'اختر حتى 16 خلاصة. يعتمد توفرها على القنوات التي تنشرها التطبيقات والبرنامج الثابت للجهاز. تُخفى الخلاصات الفارغة. يُحفظ الاختيار على هذا الجهاز.';

  @override
  String get appChannelsUnavailable =>
      'تعذّرت قراءة الخلاصات. تحقق من إذن الوصول إلى برامج التلفاز.';

  @override
  String get appChannelsEmpty => 'لا توجد خلاصات تطبيقات متاحة.';

  @override
  String get appChannelsLaunchFailed => 'تعذّر فتح هذا المحتوى.';

  @override
  String get appChannelsSaveFailed => 'تعذّر حفظ الاختيار. اختر حتى 16 خلاصة.';

  @override
  String get sectionDeleteConfirm =>
      'هل تريد حذف هذا القسم؟ ستبقى التطبيقات المثبتة.';

  @override
  String get sectionDeleteFailed => 'تعذر حذف القسم. حاول مرة أخرى.';

  @override
  String get appChannelsAccess => 'الوصول إلى خلاصات التطبيقات';

  @override
  String get appChannelsMissing => 'خلاصة غير متاحة';

  @override
  String get wallpaperRefresh => 'تحديث الخلفية';

  @override
  String get quickActionsTitle => 'إجراءات سريعة';

  @override
  String get quickActionsSettings => 'إعدادات الإجراءات السريعة';

  @override
  String get quickActionsEmpty => 'اختر الأوامر في إعدادات القائمة.';

  @override
  String get quickActionsWallpaperUnavailable =>
      'لا يمكن تغيير هذه الخلفية يدويًا.';

  @override
  String get quickActionsWallpaperFailed => 'تعذّر تحديث الخلفية.';

  @override
  String get quickActionsSleep => 'السكون';

  @override
  String get quickActionsShutdownConfirm =>
      'هل تريد إيقاف تشغيل الجهاز بالكامل؟';

  @override
  String get quickActionsScreensaverUnavailable => 'يتعذر تشغيل شاشة التوقف.';

  @override
  String get quickActionsPowerHelp =>
      'يتطلب السكون خدمة تسهيل الاستخدام في CuteLauncher أو ADB المحلي. يتطلب إيقاف التشغيل وإعادة التشغيل ADB المحلي.';

  @override
  String get wallpaperDimmingHelp =>
      'تحافظ 100% على التعتيم الأصلي وتضاعفه 200%. هذه ليست عتامة طبقة سوداء.';

  @override
  String get resetLauncherSettings => 'إعادة ضبط جميع الإعدادات';

  @override
  String get resetLauncherSettingsConfirmation =>
      'ستُحذف جميع إعدادات CuteLauncher وبياناته المحلية، بما فيها الأقسام والمفضلة وتعيينات جهاز التحكم والاتصالات والملفات في مساحة تخزين التطبيق. سيُغلق CuteLauncher وسيكون تشغيله التالي كتثبيت جديد. يجب منح صلاحيات الوصول مجدداً. ستبقى الملفات خارج مساحة تخزين CuteLauncher والتطبيقات الأخرى.';

  @override
  String get resetLauncherSettingsError =>
      'تعذّر إكمال إعادة ضبط الإعدادات. حاول مرة أخرى.';

  @override
  String get fileBrowserCurrentFolder => 'المجلد الحالي';

  @override
  String get fileBrowserFileName => 'اسم الملف';

  @override
  String get fileBrowserNoFolders => 'لا توجد مجلدات فرعية';

  @override
  String get fileBrowserNoFiles => 'لا توجد ملفات مطابقة';

  @override
  String get fileBrowserPartial => 'يُعرض جزء من محتويات المجلد فقط';

  @override
  String get fileBrowserReadNameHint => '← المجلد الأصل · → الاسم الكامل';

  @override
  String fileBrowserSavedTo(String path) {
    return 'تم الحفظ: $path';
  }

  @override
  String get backupDriveConnect => 'ربط Google Drive';

  @override
  String get discardChangesTitle => 'تجاهل التغييرات؟';

  @override
  String get discardChangesMessage => 'ستُفقد التغييرات غير المحفوظة.';

  @override
  String get backgroundFileUnavailable => 'الملف غير متاح';

  @override
  String get backupLastSuccess => 'آخر إجراء ناجح:';

  @override
  String get informationObjectPlacement => 'الموضع';

  @override
  String get informationPlacement => 'موضع المجموعة';

  @override
  String get informationOnBackground => 'على الخلفية';

  @override
  String get informationBackgroundPosition => 'موضع المجموعة';

  @override
  String get informationBackgroundOffset => 'الإزاحة الأفقية';

  @override
  String get informationBackgroundResetOffset => 'إعادة ضبط الإزاحة';

  @override
  String get informationBackgroundContentAlignment => 'المحاذاة داخل المجموعة';

  @override
  String get informationBackgroundHelp =>
      'اختر اللوحة العلوية أو الخلفية أو الإخفاء لكل من الساعة والتاريخ والطقس بشكل مستقل. عناصر الخلفية لا تستجيب للإدخال ولا تحرك المربعات. تظل الإعدادات السريعة مستقلة. ينطبق الخياران على كتلة الخلفية بأكملها: الوقت والتاريخ والطقس. يزيل الأول حجب الجبال، ويضع الثاني الكتلة أمام السحب والهطول والضباب.';

  @override
  String get informationAboveLandscape => 'أمام المنظر الطبيعي';

  @override
  String get informationAboveWeather => 'أمام تأثيرات الطقس';

  @override
  String get informationTime => 'الساعة';

  @override
  String get informationDate => 'التاريخ';

  @override
  String get backgroundInformationAppearance => 'المظهر على الخلفية';

  @override
  String onlineWallpaperFailureStage(String stage) {
    String _temp0 = intl.Intl.selectLogic(stage, {
      'initialize': 'تهيئة التخزين',
      'metadata': 'طلب المصدر',
      'download': 'تنزيل الصورة',
      'validation': 'التحقق من الصورة',
      'save': 'حفظ الخلفية',
      'other': 'حفظ الخلفية',
    });
    return '$_temp0';
  }

  @override
  String onlineWallpaperFailureReason(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'dns': 'تعذر حل عنوان الخادم (DNS).',
      'connection': 'تعذر إنشاء اتصال بالخادم أو الحفاظ عليه.',
      'tls': 'خطأ في الاتصال الآمن أو الشهادة (TLS).',
      'timeout': 'انتهت مهلة الطلب.',
      'http': 'أعاد الخادم خطأ.',
      'redirect': 'إعادة توجيه غير صالحة أو عدد كبير من عمليات إعادة التوجيه.',
      'insecureUrl': 'رابط غير آمن: يلزم HTTPS دون بيانات تسجيل دخول.',
      'tooLarge': 'تتجاوز الاستجابة الحد المسموح للحجم.',
      'dimensions': 'تتجاوز أبعاد الصورة الحد المسموح.',
      'invalidResponse': 'أعاد المصدر بيانات غير صالحة.',
      'noImage': 'لم يُرجع المصدر صورًا جديدة مناسبة.',
      'invalidImage': 'الملف تالف أو تنسيق الصورة غير مدعوم.',
      'storage': 'تعذرت قراءة ملفات الخلفية أو كتابتها.',
      'unknown': 'خطأ غير معروف.',
      'other': 'خطأ غير معروف.',
    });
    return '$_temp0';
  }

  @override
  String get informationPanelAppearance => 'مظهر اللوحة';

  @override
  String get informationData => 'التنسيقات والبيانات';

  @override
  String get informationGroupingMinimum => 'يلزم عنصران على الأقل';

  @override
  String get screenshotSceneMode => 'وضع لقطة الشاشة';

  @override
  String get screenshotSceneHour => 'الساعات';

  @override
  String get screenshotSceneMinute => 'الدقائق';

  @override
  String get screenshotSceneHelp =>
      'يضبط وقت المنظر وساعة الخلفية وطقس المنظر. يظل نشطًا بعد إغلاق الإعدادات. لا يغير وقت النظام أو بيانات الطقس أو الإعدادات المحفوظة. تبدأ هذه النسخة بعد إعادة التشغيل عند 16:00 بطقس غائم.';

  @override
  String get autoLaunchWaitForInternet => 'انتظار الإنترنت';

  @override
  String get autoLaunchWaitForInternetHelp =>
      'بعد التأخير، انتظر حتى 60 ثانية لتأكيد الاتصال بالإنترنت، ثم شغّل التطبيق. يؤدي استخدام جهاز التحكم أو مغادرة الشاشة الرئيسية إلى إلغاء التشغيل.';

  @override
  String get remoteMappingIgnore => 'تجاهل الزر';

  @override
  String get remoteMappingBlackScreen => 'تبديل Black Screen';

  @override
  String get remoteMappingToggleNightMode => 'تبديل الوضع الليلي';

  @override
  String get remoteMappingToggleDiagnostics => 'التشخيص الموسّع (بدء وإيقاف)';

  @override
  String get remoteMappingUpdateLauncher => 'تحديث المشغّل';

  @override
  String remoteMappingUpdateFound(String version) {
    return 'التحديث $version متاح. اضغط مرة أخرى للتثبيت.';
  }

  @override
  String get remoteMappingScreenshot => 'التقاط لقطة شاشة';

  @override
  String get remoteMappingBlackOverlay => 'شاشة سوداء';

  @override
  String get remoteMappingBlackOverlayHelp =>
      'اضغط مرة لإخفاء الصورة ومرة أخرى أو اضغط رجوع لإعادتها. يظل الجهاز قيد التشغيل.';

  @override
  String get remoteMappingTclScreenOff => 'إطفاء شاشة TCL';

  @override
  String get remoteMappingTclScreenOffHelp =>
      'يُفعّل وضع الصوت فقط في أجهزة TCL المتوافقة. إذا منع Android تشغيله، يلزم تفعيل اتصال ADB محلي.';

  @override
  String get remoteMappingBlackScreenHelp =>
      'اضغط مرة لإظهار الشاشة السوداء ومرة أخرى لإخفائها. يلزم تثبيت Black Screen من jApp وتفعيل الإصدار المدفوع والسماح بالظهور فوق التطبيقات الأخرى.';

  @override
  String get adbHomeDependencyProtected =>
      'تم حظر التعطيل: توجد تبعية لوظيفة نظام أو تعذر التحقق منها. راجع التشخيص للتفاصيل.';

  @override
  String get cleanerOperationResultTitle => 'نتيجة آخر عملية';

  @override
  String get cleanerUnchanged => 'دون تغيير';

  @override
  String get cleanerNotAttempted => 'لم تتم المحاولة';

  @override
  String get cleanerPackageMissing => 'التطبيق غير موجود';

  @override
  String get cleanerReadFailed => 'تعذرت قراءة الحالة';

  @override
  String get cleanerJournalFailed => 'تعذر حفظ سجل الاستعادة';

  @override
  String get cleanerCommandFailed => 'فشل الأمر';

  @override
  String get cleanerVerificationFailed => 'لم يتم تأكيد الحالة الجديدة';

  @override
  String get inputsCecStateOnly => 'حالة HDMI عبر CEC فقط';

  @override
  String get inputsCecStateOnlyHelp =>
      'فعّل هذا إذا أبلغ البرنامج الثابت عن حالات منافذ غير صحيحة. تُستخدم بيانات CEC فقط؛ بدونها تكون الحالة غير معروفة. تبقى جميع المداخل في القائمة.';

  @override
  String get backgroundInformationOrderHint =>
      'OK أو ◄ / ► — بدء النقل أو إنهاؤه؛ ▲ / ▼ — تغيير الترتيب من الأعلى إلى الأسفل؛ رجوع — إنهاء.';

  @override
  String get homeStyleNeedsSectionBackground => 'اختر لون خلفية القسم.';

  @override
  String get updateWrongPackage =>
      'ملف APK مخصص لتطبيق آخر. نزّل تحديث CuteLauncher من المصدر الرسمي.';

  @override
  String get updateNotNewer =>
      'ملف APK الذي تم تنزيله يحمل نفس البناء أو بناءً أقدم. لا يمكن تثبيت إلا بناء أحدث.';

  @override
  String get updateSignersUnavailable =>
      'لم يوفر Android شهادات التطبيق المثبت أو ملف APK. تعذر التحقق من التوقيع؛ تم حظر التثبيت.';

  @override
  String get updateSignatureMismatch =>
      'توقيع APK يختلف عن توقيع CuteLauncher المثبت. تم حظر التحديث. أخبر المطور بمصدر الإصدار المثبت.';

  @override
  String get updateInvalidFile =>
      'تعذر على Android قراءة APK: الملف مفقود أو فارغ أو كبير جدًا أو غير معروف. نزّل التحديث مجددًا.';

  @override
  String get updateWhatsNew => 'ما الجديد';

  @override
  String get updateNotesUnavailable => 'تعذّر عرض تفاصيل التحديث.';

  @override
  String get updateVerificationFailed =>
      'حدث خطأ أثناء التحقق من APK. تم حظر التثبيت. حاول مجددًا؛ إذا تكرر الخطأ، أرسل تقرير تشخيص إلى المطور.';

  @override
  String get updateChecking => 'جارٍ البحث عن تحديثات…';

  @override
  String updateDownloading(int percent) {
    return 'جارٍ تنزيل التحديث… $percent٪';
  }

  @override
  String get updateVerifying => 'جارٍ التحقق من ملف التحديث…';

  @override
  String get updateReady => 'التحديث جاهز للتثبيت';

  @override
  String get feedFormat => 'تنسيق الأغلفة';

  @override
  String get feedFormatAuto => 'تلقائي';

  @override
  String get feedFormatLandscape => 'أفقي';

  @override
  String get feedFormatPortrait => 'عمودي';

  @override
  String get feedFormatHelp =>
      'يختار الوضع التلقائي تنسيقًا واحدًا لكل خلاصة من بيانات التطبيق أو أول ثلاثة أغلفة محملة ويحفظه على هذا الجهاز. عند التعادل يُستخدم الأفقي. تُعرض النسب الأخرى كاملة على خلفية. يمكنك اختيار التنسيق يدويًا.';

  @override
  String get networkSpeedTitle => 'سرعة الشبكة';

  @override
  String get networkSpeedSettings => 'إعدادات سرعة الشبكة';

  @override
  String get networkSpeedInterval => 'فاصل التحديث';

  @override
  String get networkSpeedHelp =>
      'متوسط سرعتي الاستقبال والإرسال عبر واجهات شبكة الجهاز. هذه حركة البيانات الحالية وليست اختبار سرعة اتصال. تتوقف القراءات عند إخفاء الأداة أو في الخلفية أو عند إطفاء الشاشة. عند استئناف القياس، تبقى آخر قراءة ظاهرة حتى تتوفر قراءة جديدة.';

  @override
  String networkSpeedUnit(String unit) {
    return '$unit/ث';
  }

  @override
  String get customDateFormat => 'تنسيق مخصص';

  @override
  String get customDateFormatError =>
      'استخدم رموز التاريخ في المساعدة. ضع النص بين علامتي اقتباس مفردتين وأغلقهما.';

  @override
  String get customDateFormatHelp =>
      'd / dd — اليوم\nM / MM — رقم الشهر\nMMM / MMMM — اسم الشهر المختصر / الكامل\nEEE / EEEE — يوم الأسبوع المختصر / الكامل\nyy / yyyy — السنة\nL…LLLL — الشهر المستقل\nD…DDD — يوم السنة؛ G — العصر\nالفواصل: مسافة، . / - ,\nنص: \'التاريخ:\'؛ علامة اقتباس واحدة: \'\'\nحالة الأحرف مهمة. رموز الوقت غير مدعومة.\nمثال: EEEE, d. MMMM yyyy';

  @override
  String get apodWallpaper => 'NASA APOD — صورة اليوم الفلكية';

  @override
  String get apodWallpaperHint =>
      'صورة يومية من NASA APOD. في أيام الفيديو تُستخدم صورة حديثة. تختلف الأحجام ونسب الأبعاد. تظهر هنا معلومات المؤلف ورابط النشر. الصور ملك لأصحاب الحقوق.';

  @override
  String get backupDriveClientImport => 'استيراد Client ID وSecret من JSON';

  @override
  String get backupDriveClientImported =>
      'تم استيراد بيانات العميل. اتصل بـ Google Drive.';

  @override
  String get backupDriveClientImportFailed =>
      'تعذر استيراد بيانات العميل. اختر ملف JSON من Google Cloud لنوع TVs and Limited Input devices بحجم لا يتجاوز 64 KiB.';

  @override
  String get dateFormatPreview => 'معاينة';

  @override
  String get backupDriveConnectionStatus => 'حالة اتصال Google Drive';

  @override
  String get backupDriveReconnect => 'إعادة الاتصال بـ Google Drive';

  @override
  String get syncFilesEmpty => 'لا توجد ملفات مزامنة بعد';

  @override
  String get syncFilesLoadFailed =>
      'تعذّر تحميل ملفات المزامنة. تحقّق من إمكانية الوصول إلى مساحة التخزين.';

  @override
  String get backupSyncNow => 'المزامنة الآن';

  @override
  String get backupSyncAutomatic => 'المزامنة التلقائية';

  @override
  String get backupLastSync => 'آخر مزامنة';

  @override
  String get backupNotSynced => 'لم تتم المزامنة بعد';

  @override
  String get backupFileTitle => 'ملف النسخة الاحتياطية';

  @override
  String get backupSyncRefresh => 'تحديث';

  @override
  String get backupSyncRefreshFailed =>
      'تعذرت مزامنة الإعدادات. تحقق من الوصول إلى التخزين وحاول مجددًا.';

  @override
  String get backupThisTv => 'هذا الجهاز';

  @override
  String get backupOtherTv => 'جهاز آخر';

  @override
  String get backupTvUnknown => 'جهاز غير معروف';

  @override
  String get panelTooltips => 'إظهار التلميحات المنبثقة في اللوحات';

  @override
  String get networkStorageTitle => 'التخزين الشبكي';

  @override
  String get usbStorageTitle => 'وحدات تخزين USB';

  @override
  String get storageScreenUnavailable => 'إعدادات التخزين غير متاحة.';

  @override
  String get appSections => 'أقسام التطبيق';

  @override
  String get noAppSections => 'هذا التطبيق غير موجود في أي قسم.';

  @override
  String get volumeWidgetSettings => 'إعدادات مستوى الصوت';

  @override
  String get volumeWidgetContent => 'محتوى الأداة';

  @override
  String get volumeWidgetContentBoth => 'مستوى الصوت والمخرج';

  @override
  String get volumeWidgetContentVolume => 'مستوى الصوت فقط';

  @override
  String get volumeWidgetContentOutput => 'مخرج الصوت فقط';

  @override
  String get volumeUpdateInterval => 'فاصل التحديث';

  @override
  String get showVolumeOverlay => 'إظهار مستوى الصوت فوق التطبيقات';

  @override
  String get volumeOverlayHelp =>
      'يتطلّب ذلك تفعيل خدمة تسهيل الاستخدام في CuteLauncher.';

  @override
  String get clockHoursColor => 'لون الساعات';

  @override
  String get clockMinutesColor => 'لون الدقائق';

  @override
  String get clockColorMode => 'وضع ألوان الساعة';

  @override
  String get clockSingleColor => 'لون واحد للساعة';

  @override
  String get clockSplitColors => 'ألوان مختلفة للساعة';

  @override
  String get clockShowColon => 'إظهار النقطتين';

  @override
  String get appLaunchGroup => 'التشغيل';

  @override
  String get applicationInfoSettings => 'إعدادات معلومات التطبيق';

  @override
  String get applicationInfoCheckOnOpen => 'التحقق من الحالة عند الفتح';

  @override
  String get applicationInfoButtonsHint => 'OK — إظهار أو إخفاء · ◄ / ► — نقل';

  @override
  String get applicationInfoMovingHint => '▲ / ▼ — نقل · OK أو رجوع — إنهاء';

  @override
  String get applicationInfoProcessHelp =>
      'يمكن للمشغّل التحقق مرة واحدة عند الفتح. لا يظهر الإيقاف وإعادة التشغيل إلا إذا كان التطبيق قيد التشغيل. أبقِ التحقق اليدوي ظاهرًا أو فعّل التحقق عند الفتح لتظهر هذه الإجراءات.';

  @override
  String get applicationInfoNoActions => 'لا توجد إجراءات لعرضها';

  @override
  String get appManagementGroup => 'إدارة التطبيق';

  @override
  String get appCheckProcess => 'التحقق من الحالة';

  @override
  String get appProcessNotChecked => 'لم يتم التحقق من الحالة';

  @override
  String get appProcessRunning => 'قيد التشغيل';

  @override
  String get appProcessStopped => 'ليس قيد التشغيل';

  @override
  String get weatherCustomServer => 'خادم مخصص (Open-Meteo)';

  @override
  String get widgetsSettingsTitle => 'إعدادات الأدوات';

  @override
  String get widgetSettings => 'إعدادات الأداة';

  @override
  String get weatherServerUrlImport => 'استيراد العنوان من ملف';

  @override
  String get weatherServerUrlImportError =>
      'فشل الاستيراد: اختر ملفًا نصيًا بترميز UTF-8 بحجم يصل إلى 4 كيلوبايت يحتوي فقط على عنوان HTTPS الأساسي للخادم.';

  @override
  String get weatherImportReadError =>
      'تعذرت قراءة ملف الاستيراد. تحقق من إمكانية الوصول إلى الملف.';

  @override
  String get weatherImportEncodingError =>
      'فشل الاستيراد: الملف ليس بترميز UTF-8.';

  @override
  String get weatherImportTooLargeError =>
      'فشل الاستيراد: حجم الملف أكبر من 4 كيلوبايت.';

  @override
  String get weatherImportSaveError =>
      'تعذر حفظ القيمة. حاول إدخالها أو استيرادها مجددًا.';

  @override
  String get weatherTokenInvalid => 'تنسيق الرمز غير صالح.';

  @override
  String get weatherServerUrl => 'عنوان HTTPS للخادم';

  @override
  String get weatherServerUrlHint =>
      'أدخل عنوان HTTPS الأساسي دون /v1/forecast أو بيانات اعتماد أو استعلام أو جزء.';

  @override
  String get weatherServerCoordinates => 'إدخال الإحداثيات';

  @override
  String get weatherServerCoordinatesHint =>
      'أدخل خط العرض وخط الطول مفصولين بفاصلة، واستخدم نقطة عشرية. مثال: 50.0, 30.0.';

  @override
  String get weatherIconPack => 'مجموعة أيقونات الطقس';

  @override
  String get weatherIconSize => 'حجم رموز الطقس';

  @override
  String get weatherIconsStandard => 'قياسية';

  @override
  String get weatherIconsOutline => 'مخططة';

  @override
  String get weatherIconsSolid => 'ممتلئة';

  @override
  String get weatherIconsDuotone => 'ثنائية اللون';

  @override
  String get weatherIconsPixel => 'بكسلية';

  @override
  String get weatherTextColor => 'لون نص الطقس';

  @override
  String get weatherIconColor => 'لون أيقونات الطقس';

  @override
  String get weatherIconFollowsText => 'مطابقة لون نص الطقس';

  @override
  String get informationDateColor => 'لون التاريخ';

  @override
  String get clockTextColor => 'لون الساعة';

  @override
  String get weatherServerToken => 'رمز Bearer (اختياري)';

  @override
  String get weatherServerTokenImport => 'استيراد الرمز من ملف';

  @override
  String get weatherServerTokenImportError =>
      'فشل الاستيراد: اختر ملفًا نصيًا بترميز UTF-8 بحجم لا يتجاوز 4 كيلوبايت ويحتوي على الرمز فقط.';

  @override
  String get weatherCheckConnection => 'فحص الاتصال';

  @override
  String get weatherServerAccessError =>
      'رفض الخادم الوصول. تحقق من الرمز وأذونات الخادم.';

  @override
  String get weatherServerParametersError =>
      'رفض الخادم معاملات الطلب أو الإحداثيات.';

  @override
  String get informationComposition => 'تنسيق العناصر';

  @override
  String get informationLayout => 'تخطيط الكتلة';

  @override
  String get informationPositionSize => 'الموضع والحجم';

  @override
  String get informationTypography => 'الخط والأرقام';

  @override
  String get informationColors => 'الألوان والتأثيرات';

  @override
  String get informationLayers => 'طبقات الخلفية';

  @override
  String get informationAvoidOverlap => 'عدم حجب الكتلة بالإعدادات';

  @override
  String get weatherPresetBrief => 'مختصر';

  @override
  String get weatherPresetFeels => 'المحسوسة';

  @override
  String get weatherPresetDetails => 'مفصل';

  @override
  String get informationAvoidOverlapHelp =>
      'أثناء تعديل الخلفية تنتقل الإعدادات مؤقتًا إلى الجانب الأقل حجبًا للكتلة. تظهر معاينة منفصلة إذا لم يتوفر جانب خالٍ. يعود جانب القائمة المعتاد عند الخروج.';

  @override
  String get informationProfileHelp =>
      'تنسيقات وألوان اللوحة والخلفية مستقلة، ومصدر الطقس مشترك. تستخدم الإعدادات السريعة والتوقعات مظهر اللوحة العلوية، مع احتفاظ الإعدادات السريعة بإعدادات الظهور والتجميع الخاصة بها.';

  @override
  String get weatherCompactLayout =>
      'عندما يكون الطقس مع التاريخ في كتلة واحدة، يظهر فاصل السطر كمسافة. لا يتغير التنسيق المحفوظ.';

  @override
  String get weatherFormatInvalid =>
      'أضف حقل طقس. يُسمح بما يصل إلى 12 كتلة وفاصل سطر واحد و60 حرفًا لكل حقل نصي.';

  @override
  String get fileManagerPreference => 'طريقة اختيار الملفات';

  @override
  String get fileManagerAsk => 'السؤال في كل مرة';

  @override
  String get fileManagerBuiltIn => 'مدمج';

  @override
  String get fileManagerExternal => 'خارجي';

  @override
  String get fileBrowserStartFolder => 'مجلد البداية';

  @override
  String get fileBrowserStorage => 'تخزين الجهاز';

  @override
  String get fileBrowserDownloads => 'التنزيلات';

  @override
  String get fileBrowserLastFolder => 'آخر مجلد مفتوح';

  @override
  String get fileBrowserSort => 'الترتيب حسب';

  @override
  String get fileBrowserSortName => 'الاسم';

  @override
  String get fileBrowserSortDate => 'تاريخ التعديل';

  @override
  String get fileBrowserSortSize => 'الحجم';

  @override
  String get fileBrowserOrder => 'اتجاه الترتيب';

  @override
  String get fileBrowserAscending => 'تصاعدي';

  @override
  String get fileBrowserDescending => 'تنازلي';

  @override
  String get fileBrowserFoldersFirst => 'المجلدات أولاً دائماً';

  @override
  String get fileBrowserShowHidden => 'إظهار الملفات والمجلدات المخفية';

  @override
  String get fileBrowserShowDetails => 'إظهار الحجم والتاريخ';

  @override
  String get fileBrowserOptionsHelp =>
      'يُفتح المجلد المحدد أو المجلد الأصلي للصورة المحددة أولاً. يتم تذكر آخر مجلد مفتوح لكل إجراء على حدة، حتى بعد الإلغاء. إذا كان المجلد غير متاح، يُفتح تخزين الجهاز أو التنزيلات. يبقى سجل المجلدات على هذا الجهاز فقط.';

  @override
  String get fileBrowserSaveFailed => 'تعذر حفظ إعدادات متصفح الملفات.';

  @override
  String get settingsSectionStyle => 'مظهر المجموعات';

  @override
  String get settingsSectionAccentBand => 'شريط بلون التمييز';

  @override
  String get settingsSectionSurface => 'سطح مشترك';

  @override
  String get panelTextAndButtonsGroup => 'النص والأزرار';

  @override
  String get settingsGroupScene => 'المشهد';

  @override
  String get settingsGroupSky => 'السماء والطقس';

  @override
  String get settingsGroupAnimation => 'الحركة والمعاينة';

  @override
  String get settingsGroupSource => 'المصدر';

  @override
  String get settingsGroupImageChange => 'تبديل الصور';

  @override
  String get settingsGroupBrightness => 'مستويات السطوع';

  @override
  String get settingsGroupDisplay => 'العرض';

  @override
  String get settingsGroupCredentials => 'بيانات الاتصال';

  @override
  String get settingsGroupClient => 'إعدادات العميل';

  @override
  String get settingsGroupAccount => 'ربط الحساب';

  @override
  String get settingsGroupIndicators => 'المؤشرات والرسائل';

  @override
  String get nightModePanelFill => 'لون تمييز لأيقونة القمر';

  @override
  String get settingsGroupFocusShape => 'مظهر التركيز';

  @override
  String get settingsGroupBorder => 'الإطار';

  @override
  String get settingsGroupMotion => 'الحركة';

  @override
  String get settingsGroupControl => 'التحكم';

  @override
  String get settingsGroupPositionSize => 'الموضع والحجم';

  @override
  String get settingsGroupGroupsBackground => 'المجموعات والخلفية';

  @override
  String get settingsGroupText => 'النص';

  @override
  String get settingsGroupLayout => 'التخطيط';

  @override
  String get settingsGroupHeadings => 'العناوين';

  @override
  String get settingsGroupLaunchTarget => 'ما سيتم تشغيله';

  @override
  String get settingsGroupLaunchTiming => 'وقت التشغيل';

  @override
  String get settingsGroupBlockPosition => 'موضع الكتلة';

  @override
  String get settingsGroupBlockContent => 'محتوى الكتلة';

  @override
  String get settingsGroupLayers => 'طبقات العرض';

  @override
  String get settingsGroupAccess => 'الوصول';

  @override
  String get settingsGroupContent => 'المحتوى';

  @override
  String get settingsGroupSourcesLimits => 'المصادر والحدود';

  @override
  String get settingsGroupCards => 'البطاقات';

  @override
  String get settingsGroupStorage => 'التخزين';

  @override
  String get settingsGroupMode => 'الوضع';

  @override
  String get settingsGroupExceptions => 'الاستثناءات';

  @override
  String get settingsGroupCurrentAction => 'الإجراء الحالي';

  @override
  String get settingsGroupHours => 'أوقات العمل';

  @override
  String get settingsGroupSourceAccess => 'المصدر والوصول';

  @override
  String get settingsGroupUpdate => 'التحديث';

  @override
  String get settingsGroupSystemCommands => 'النظام والأوامر';

  @override
  String get weatherTemplateWarning => 'تحذير';

  @override
  String get weatherTemplateDescription => 'وصف بدون رمز';

  @override
  String get weatherTemplateIcon => 'رمز';

  @override
  String get weatherTemplateBracesError =>
      'تحقق من تطابق الأقواس المعقوفة. كرر القوس لعرضه كنص.';

  @override
  String get weatherTemplateUnknownError => 'اختصار غير معروف:';

  @override
  String get weatherTemplateBreakError => 'يسمح بفاصل سطر واحد فقط.';

  @override
  String get weatherTemplateValueError => 'أضف اختصار طقس واحدًا على الأقل.';

  @override
  String get weatherTemplateLengthError =>
      'التنسيق طويل جدًا: الحد الأقصى 2048 حرفًا و64 عنصرًا.';

  @override
  String get sectionTitleSize => 'حجم عنوان القسم';

  @override
  String get sectionTitleGap => 'المسافة أسفل العنوان';

  @override
  String get backupSyncResume => 'استئناف المزامنة';

  @override
  String get backupSyncUseLocal => 'استخدام إعدادات هذا الجهاز';

  @override
  String get backupSyncUseRemote => 'استخدام إعدادات التخزين';

  @override
  String get backupSyncMergeLocal => 'دمج مع أولوية لهذا الجهاز';

  @override
  String get backupSyncMergeRemote => 'دمج مع أولوية للتخزين';

  @override
  String backupSyncPreviousDate(String date) {
    return 'آخر مزامنة لهذا الجهاز: $date';
  }

  @override
  String backupSyncRemoteDate(String date) {
    return 'نسخة التخزين: $date';
  }

  @override
  String get appPermissionsTitle => 'أذونات التطبيقات';

  @override
  String get appPermissionsGrant => 'منح الأذونات والتفعيل';

  @override
  String get appPermissionsRestore => 'الاستعادة عند التعطيل';

  @override
  String get appPermissionsReconnect => 'إعادة توصيل الخدمة';

  @override
  String get appPermissionsDisable => 'إيقاف الخدمة والاستعادة';

  @override
  String get appPermissionsAutoStart => 'التشغيل التلقائي';

  @override
  String get appPermissionsBackground => 'النشاط في الخلفية';

  @override
  String get appPermissionsPending => 'تبدأ الاستعادة بعد منح الوصول هنا.';

  @override
  String get appPermissionsRetry =>
      'الاستعادة قيد الانتظار. تحقق من ADB؛ تتم إعادة المحاولة تلقائيًا.';

  @override
  String get appPermissionsIdentity =>
      'تغير توقيع التطبيق. امنح الوصول مجددًا.';

  @override
  String get appPermissionsEmpty =>
      'لا توجد تطبيقات أخرى بخدمات تسهيل الاستخدام.';

  @override
  String get appPermissionsError =>
      'تعذر إكمال العملية. تحقق من ADB وحدّث الحالة. ربما طُبقت بعض التغييرات.';

  @override
  String get appPermissionsConfirm =>
      'السماح بتسهيل الاستخدام والتشغيل التلقائي والنشاط في الخلفية ثم تفعيل الخدمة؟ تُطبق فقط العمليات التي يدعمها البرنامج الثابت. يمكن لتسهيل الاستخدام قراءة أحداث الواجهة وتنفيذ إجراءات نيابةً عنك.';

  @override
  String get appPermissionsHelp =>
      'الاستعادة مفعلة افتراضيًا للخدمات التي تمنحها الوصول هنا. تعيد الأذونات وتفعيل الخدمة حتى بعد تعطيلها في إعدادات Android. إيقاف الاستعادة يحتفظ بالوصول الحالي. إيقاف الخدمة يوقف الاستعادة أيضًا، مع إبقاء أذونات التشغيل التلقائي والخلفية. إعادة التوصيل تعيد تشغيل هذه الخدمة فقط ولا تصلح أخطاء التطبيق. يلزم ADB وقد يؤخر Android الفحوصات. التشغيل التلقائي لا يفتح شاشة التطبيق. الحالات تعكس آخر فحص؛ لا تُمنح العمليات غير المدعومة.';

  @override
  String get weatherFieldUnsupported => 'هذا المصدر لا يدعم المعلمة';

  @override
  String get weatherFieldMissing => 'لا توجد بيانات في الاستجابة الحالية';

  @override
  String get weatherCityOnly => 'المدينة فقط';

  @override
  String get weatherMissingAsDash => 'شرطات بدلًا من البيانات المفقودة';

  @override
  String get weatherPanelAlignment => 'محاذاة أسطر الطقس في اللوحة العلوية';

  @override
  String get syncProtection => 'الرموز والحماية';

  @override
  String get syncKey => 'مفتاح المزامنة المشترك';

  @override
  String get syncKeyShow => 'عرض المفتاح';

  @override
  String get syncKeyCreate => 'إنشاء مفتاح';

  @override
  String get syncKeyInvalid => 'أدخل مفتاحًا سداسيًا عشريًا من 64 محرفًا.';

  @override
  String get syncKeyHelp =>
      'استخدم المفتاح نفسه على جميع الأجهزة لمزامنة الرموز والحسابات. أنشئه على جهاز وانقله إلى البقية. احتفظ به: لا يمكن قراءة البيانات المحمية بدونه. عند تغييره حدّث جميع الأجهزة. تبقى أذونات Android ومفاتيح العتاد محلية.';

  @override
  String get syncFiles => 'ملفات المزامنة';

  @override
  String get syncCleanup => 'تنظيف الملفات القديمة';

  @override
  String get syncCleanupFailed =>
      'تعذّر حذف بعض الملفات القديمة. أعد محاولة التنظيف.';

  @override
  String get syncDeleteConfirm => 'هل تريد حذف ملف المزامنة المحدد؟';

  @override
  String get syncDeleteFailed =>
      'تعذّر حذف ملف المزامنة. تحقّق من أذونات الحذف وحاول مرة أخرى.';

  @override
  String get backupAccount => 'الحساب';

  @override
  String get backupNewAccount => 'ربط حساب آخر';

  @override
  String get backupSetupWizard => 'معالج الإعداد';

  @override
  String get backupSetupSummary => 'الملخص';

  @override
  String get backupSetupNext => 'التالي';

  @override
  String get backupSetupBack => 'رجوع';

  @override
  String get backupFirstCopy => 'إنشاء أول نسخة احتياطية الآن';

  @override
  String get backupSyncAll => 'مزامنة الكل';

  @override
  String get backupFirstExchange => 'التبادل الأول';

  @override
  String get backupNoRemote =>
      'لا توجد إعدادات في التخزين. سيرفع هذا الجهاز إعداداته.';

  @override
  String get backupSetupStart => 'تفعيل';

  @override
  String get backupPassword => 'كلمة مرور تشفير البيانات';

  @override
  String get backupPasswordRepeat => 'تأكيد كلمة المرور';

  @override
  String get backupPasswordMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get backupAccountLocalHelp =>
      'استخدم حسابًا متصلًا أو حسابًا آخر من النوع نفسه. تبقى بيانات الدخول على هذا الجهاز. تُدار ملفات النسخ والمزامنة بشكل منفصل.';

  @override
  String get backupPasswordOptionalHelp =>
      'اختياري. يُشفّر الملف كله بما فيه الرموز القابلة للنقل. دون كلمة مرور يبقى الملف غير مشفّر. القيمة الفارغة توقف التشفير. تحتاج الأجهزة الأخرى إلى كلمة المرور نفسها.';

  @override
  String get backupYandexDisk => 'Yandex Disk';

  @override
  String get backupYandexHelp =>
      'أدخل Client ID وClient Secret لتطبيق Yandex OAuth لديه حق الوصول إلى مجلد التطبيق على Disk. اتصل وأكد الرمز على هاتفك. استخدم عميل OAuth والحساب نفسيهما على جميع الأجهزة للمشاركة.';

  @override
  String get backupYandexConnect => 'ربط Yandex Disk';

  @override
  String get backupYandexReconnect => 'إعادة الاتصال بـ Yandex Disk';

  @override
  String get backupYandexConnectionStatus => 'حالة اتصال Yandex Disk';

  @override
  String get yandexCodeExpired =>
      'انتهت مهلة تسجيل الدخول Yandex Disk. حدد التحقق من الحساب وحفظه للحصول على رمز جديد.';

  @override
  String get yandexConfigurationError =>
      'معرف العميل / سر العميل — Yandex OAuth';

  @override
  String get backupSmb => 'Samba / SMB 2–3';

  @override
  String get smbUrl => 'عنوان المجلد SMB';

  @override
  String get smbUrlExample => 'مثال: smb://192.168.1.10/Backups/CuteLauncher';

  @override
  String get smbAddressImport => 'استيراد عنوان SMB من ملف';

  @override
  String get smbAddressImportError =>
      'تعذّر استيراد عنوان SMB. اختر ملف TXT بترميز UTF-8 يحتوي على عنوان smb:// واحد.';

  @override
  String get smbPassword => 'كلمة المرور';

  @override
  String get smbAnonymousAccess => 'وصول مجهول';

  @override
  String get smbHelp =>
      'أدخل مجلد شبكة موجودًا: smb://server/share/CuteLauncher. أدخل اسم المستخدم وكلمة المرور المصرح لهما؛ لحساب المجال استخدم DOMAIN\\user. فعّل الوصول المجهول إذا كان الخادم يسمح بالاتصال دون بيانات اعتماد. يُختار SMB 2 أو 3 تلقائيًا. يتطلب النسخ الاحتياطي والمزامنة أذونات القراءة والكتابة والحذف.';

  @override
  String get recentRamTitle => 'ذاكرة RAM';

  @override
  String recentRamUsed(String used, String total, String percent) {
    return 'المستخدم $used من $total · $percent٪';
  }

  @override
  String recentRamAvailable(String value) {
    return 'المتاح $value';
  }

  @override
  String get recentRamUnloaded => 'أُزيل من الذاكرة';

  @override
  String get recentRamUnavailable => 'لا توجد بيانات';

  @override
  String recentRamMiB(String value) {
    return '$value ميبيبايت';
  }

  @override
  String recentRamGiB(String value) {
    return '$value جيبيبايت';
  }

  @override
  String recentRamApp(String value) {
    return '≈ $value';
  }

  @override
  String get backupExistingSettingsHelp =>
      'تحتوي وحدة التخزين المحددة بالفعل على إعدادات مزامنة. اختر تطبيقها على هذا الجهاز أو استبدالها بإعداداته أو دمجها. إذا اختلفت الإعدادات عند الدمج، فستُستخدم الأولوية التي تختارها. يبدأ التبادل بعد التأكيد في الخطوة الأخيرة من المعالج.';

  @override
  String get launcherSettings => 'إعدادات المشغّل';

  @override
  String get launcherFunctions => 'ميزات المشغّل';

  @override
  String get widgetsAndPanels => 'الأدوات واللوحات';

  @override
  String get launcherDefaultAndAdb => 'المشغّل الافتراضي وADB';

  @override
  String get defaultLauncherViaAdb => 'تعيين عبر ADB';

  @override
  String get defaultLauncherViaAccessibility =>
      'تعيين المشغّل الافتراضي عبر تسهيل الاستخدام';

  @override
  String get automationAndComfort => 'الأتمتة والراحة';

  @override
  String get maintenanceAndBackup => 'الصيانة والنسخ الاحتياطية';

  @override
  String get performanceAndDiagnostics => 'الأداء والتشخيص';

  @override
  String get nightModeAndBrightness => 'الوضع الليلي والسطوع';

  @override
  String get systemAndNotifications => 'النظام والإشعارات';

  @override
  String get settingsGeneralGroup => 'عام';

  @override
  String get settingsManagementGroup => 'النسخ الاحتياطية والمزامنة';

  @override
  String get settingsMaintenanceGroup => 'الصيانة';

  @override
  String get supportDeveloper => 'دعم المطوّر';

  @override
  String get comingSoon => 'قريبًا';

  @override
  String get mediaFolderSource => 'صور أو فيديو من مجلد';

  @override
  String get mediaFolderHelp =>
      'تتغير الصور حسب الفاصل المحدد. عند تفعيل «تبديل الفيديو»، تتكرر المقاطع حتى ينتهي الفاصل نفسه. عند إيقافه، يتغير الفيديو عند انتهاء تشغيله.';

  @override
  String get mediaFolderTimedVideo => 'تبديل الفيديو';

  @override
  String get mediaFolderNext => 'الملف التالي';

  @override
  String get mediaFolderError =>
      'تعذّر فتح الملفات. تحقق من صلاحية الوصول وتنسيقات الملفات.';

  @override
  String get settingsScreensaverGroup => 'شاشة التوقف';

  @override
  String get homeSectionsGroup => 'الأقسام والتطبيقات';

  @override
  String get homeVisualGroup => 'المظهر';

  @override
  String get feedsAndOrder => 'الخلاصات والترتيب';

  @override
  String get visibleFeeds => 'الخلاصات الظاهرة';

  @override
  String get hiddenFeeds => 'الخلاصات المخفية';

  @override
  String get appChannelsOrderHint =>
      '◄ / ► لبدء النقل. ▲ / ▼ لتغيير الترتيب أو النقل بين القوائم. OK أو رجوع للإنهاء.';

  @override
  String get controlAndAccessGroup => 'التحكم والوصول';

  @override
  String get repairsAndDiagnosticsGroup => 'الإصلاحات والتشخيص';

  @override
  String get appsAndServicesGroup => 'التطبيقات والخدمات';

  @override
  String get deviceAndStatusGroup => 'الجهاز والحالة';

  @override
  String get supportProjectGroup => 'دعم المشروع';

  @override
  String get deletionGroup => 'الحذف';

  @override
  String get memoryOff => 'معطّل';

  @override
  String get memoryArtworkDisk => 'الأيقونات واللافتات على القرص';

  @override
  String get memoryDiskCaches => 'ذاكرات التخزين المؤقت على القرص';

  @override
  String get memoryClearOne => 'مسح';

  @override
  String get memoryCacheHelp => 'كيف يعمل التخزين المؤقت؟';

  @override
  String get memoryCacheExplanation =>
      'تفتح الصور أسرع من ذاكرة RAM. رفع الحد قد يستهلك ذاكرة أكبر. الصور المفكوكة الترميز جاهزة للعرض.\n\nتبقى نسخ القرص بعد إعادة التشغيل. إذا كان التخزين بطيئًا فجرّب تعطيل التخزين المؤقت. ستُحذف النسخ وقد يزداد استهلاك البيانات عند تنزيل الأغلفة مجددًا. ستبقى لافتاتك الخاصة.\n\nيجهز التحميل المسبق البطاقات المجاورة. إذا تعثر التمرير فقلل عدد البطاقات أو أوقف التحميل المسبق.';

  @override
  String get memoryLimitsLocked =>
      'يحد توفير الذاكرة من استخدام RAM والتحميل المسبق. يمكنك تعديل حدود القرص.';

  @override
  String get memoryOccupied => 'الذاكرة المستخدمة';

  @override
  String get memorySettings => 'الحدود وذاكرات التخزين المؤقت';

  @override
  String get memoryDecodedApps => 'صور التطبيقات والواجهة بعد فك ترميزها';

  @override
  String get memoryDecodedPosters => 'الملصقات بعد فك ترميزها';

  @override
  String get memoryPreload => 'التحميل المسبق للملصقات (عدد البطاقات)';

  @override
  String get memoryBackgroundClear =>
      'مسح ذاكرة RAM المؤقتة عند مغادرة المشغّل';

  @override
  String get memoryResetLimits => 'استعادة حدود الذاكرة الافتراضية';

  @override
  String get memoryClearDisk => 'مسح كل ذاكرات الصور المؤقتة على القرص';

  @override
  String get memoryFreed => 'المساحة المحررة';

  @override
  String get memoryDiskFailed => 'تعذّر مسح ذاكرة القرص المؤقتة. حاول مجددًا.';

  @override
  String get memoryLimitsFailed => 'تعذّر حفظ إعدادات الذاكرة. حاول مجددًا.';

  @override
  String get memoryClearRam => 'مسح ذاكرة RAM المؤقتة';

  @override
  String get posterCacheRam => 'ذاكرة التخزين المؤقت للملصقات في الذاكرة (RAM)';

  @override
  String get posterCacheDisk => 'ذاكرة التخزين المؤقت للملصقات على القرص';

  @override
  String get memoryAppChannelPosters => 'ملصقات خلاصات التطبيقات';

  @override
  String get posterCacheSaveFailed =>
      'تعذّر حفظ حد ذاكرة التخزين المؤقت للملصقات.';

  @override
  String get appChannelsSectionSettings => 'إعدادات القسم';

  @override
  String get appFeedLiveBadge => 'مباشر';

  @override
  String get appFeedShowGenre => 'عرض النوع';

  @override
  String get appFeedRatingFormat => 'تنسيق التقييم';

  @override
  String get settingsLoadFailed => 'تعذّر تحميل الإعدادات.';

  @override
  String get diagnosticsReportsAndRecording => 'التقارير والتسجيل';

  @override
  String get diagnosticsClearRecordingConfirm =>
      'هل تريد إيقاف التسجيل وحذف البيانات التي جُمعت خلال هذه الجلسة؟';

  @override
  String get appChannelVisible => 'عرض الخلاصة';

  @override
  String get renameAppChannel => 'إعادة تسمية الخلاصة';

  @override
  String get feedAppNameInTitle => 'اسم التطبيق في عنوان الخلاصة';

  @override
  String get movingSectionsHint =>
      '▲ / ▼ للنقل · OK أو رجوع للإنهاء. انقل القسم عبر حد القائمة لإخفائه أو إظهاره.';

  @override
  String get cuteLauncherSettings => 'إعدادات CuteLauncher';

  @override
  String get hiddenSectionBadge => 'مخفي';

  @override
  String get buttonsAndFocus => 'الأزرار والتركيز';

  @override
  String get systemTiles => 'مربعات النظام';

  @override
  String get compatibilityGroup => 'التوافق';

  @override
  String get storageDevicesGroup => 'أجهزة التخزين';

  @override
  String get overAppsGroup => 'فوق التطبيقات الأخرى';

  @override
  String get remotePanelAssignButton => 'تعيين زر لفتح اللوحة';

  @override
  String get launcherChooseInAndroid => 'اختيار المشغّل في Android';

  @override
  String get openAndroidSettings => 'فتح إعدادات Android';

  @override
  String get applicationsTabAll => 'الكل';

  @override
  String get applicationsTabSystem => 'النظام';

  @override
  String get applicationsTabHidden => 'المخفية';

  @override
  String get fileSettingsGroup => 'الملفات';

  @override
  String get builtInBrowserOptions => 'خيارات متصفح الملفات المدمج';

  @override
  String get remoteMappingsLimit =>
      'هناك 64 تعيينًا للأزرار بالفعل. احذف واحدًا لإضافة تعيين جديد.';

  @override
  String get groupTimerChoice => 'اختيار المؤقت';

  @override
  String get groupTimerDisplay => 'عرض المؤقت';

  @override
  String get groupServiceStatus => 'حالة الخدمة';

  @override
  String get groupServiceControl => 'التحكم في الخدمة';

  @override
  String get groupFeedPosters => 'ملصقات الخلاصات';

  @override
  String get groupAppImages => 'مربعات التطبيقات';

  @override
  String get groupDecodedImages => 'الصور بعد فك الترميز (RAM)';

  @override
  String get groupLandscapeSeasons => 'المنظر الطبيعي والفصول';

  @override
  String get groupAllFeedScrolling => 'تمرير التسميات في جميع الخلاصات';

  @override
  String get groupVpnConnection => 'اتصال VPN';

  @override
  String get groupVpnTiming => 'متى يبدأ اتصال VPN';

  @override
  String get groupLowBattery => 'انخفاض شحن البطارية';

  @override
  String get groupCollectData => 'جمع البيانات';

  @override
  String get groupResultsExport => 'النتائج والتصدير';

  @override
  String get groupStorageProtection => 'التخزين والحماية';

  @override
  String get groupAutomation => 'التشغيل التلقائي';

  @override
  String get groupOnDevice => 'على هذا الجهاز';

  @override
  String get groupFromList => 'من قائمة';

  @override
  String get wallpaperFreeze => 'تجميد الخلفية';

  @override
  String get wallpaperUnfreeze => 'إلغاء تجميد الخلفية';

  @override
  String get wallpaperDownload => 'تنزيل الخلفية';

  @override
  String get wallpaperDownloaded => 'تم حفظ الخلفية في مجلد التنزيلات.';

  @override
  String get wallpaperDownloadFailed => 'تعذّر حفظ الخلفية في مجلد التنزيلات.';

  @override
  String get wallpaperFreezeFailed => 'تعذّر تغيير وضع تبديل الخلفية.';

  @override
  String get newYearTitle => 'زينة رأس السنة';

  @override
  String get disableNewYearWallpaper => 'إيقاف خلفيات رأس السنة';

  @override
  String get enableNewYearWallpaper => 'تفعيل خلفيات رأس السنة';

  @override
  String get newYearWallpaperSettings => 'إعدادات خلفيات رأس السنة';

  @override
  String get newYearYear => 'رأس السنة';

  @override
  String get newYearUpcomingWish => 'نتمنى لكم عامًا سعيدًا مقدمًا!';

  @override
  String get newYearWish => 'كل عام وأنتم بخير!';

  @override
  String get newYearIntro =>
      'نتمنى لكم يوسفيًا حلوًا وجهاز تحكم في متناول اليد وأحبة يشاركونكم فيلمكم المفضل ولو للمرة المئة. وليكن اختيار الفيلم حيرتكم الوحيدة وليفتحه CuteLauncher بضغطة واحدة.';

  @override
  String get newYearAppearance => 'إعدادات الزينة';

  @override
  String get newYearCountdownTitle => 'بقي على رأس السنة…';

  @override
  String get newYearMidnightPreview => 'معاينة منتصف ليلة رأس السنة';

  @override
  String get newYearWhen => 'وقت التفعيل';

  @override
  String get newYearDates => 'من 1 ديسمبر إلى 10 يناير';

  @override
  String get newYearAlways => 'مفعّل دائمًا';

  @override
  String get newYearOff => 'معطّل';

  @override
  String get newYearMotion => 'تحريك الزينة';

  @override
  String get newYearWidgetsAndGarland => 'الأدوات وسلسلة الأضواء';

  @override
  String get newYearTilesAndSections => 'البلاطات والأقسام';

  @override
  String get newYearDesktop => 'الشاشة الرئيسية';

  @override
  String get newYearWidgetColor => 'لون الأدوات';

  @override
  String get newYearWidgets => 'زينة الأدوات';

  @override
  String get newYearGarland => 'سلسلة المصابيح';

  @override
  String get newYearPath => 'موضع المصابيح';

  @override
  String get newYearTop => 'على الحافة العلوية';

  @override
  String get newYearFrames => 'إطاران';

  @override
  String get newYearToys => 'زينة الشجرة';

  @override
  String get newYearLeft => 'المجموعة اليسرى';

  @override
  String get newYearRight => 'المجموعة اليمنى';

  @override
  String get newYearGlass => 'زجاج عتيق';

  @override
  String get newYearCrystal => 'بلورات الجليد';

  @override
  String get newYearForest => 'زينة الغابة';

  @override
  String get newYearSweets => 'خبز الزنجبيل والحلوى';

  @override
  String get newYearSky => 'سماء مرصعة بالنجوم';

  @override
  String get newYearWood => 'خشب مطلي';

  @override
  String get newYearCycle => 'بالتناوب';

  @override
  String get newYearSpruce => 'أغصان التنوب';

  @override
  String get newYearGifts => 'هدايا على الشاشة الرئيسية';

  @override
  String get newYearSnow => 'الثلج على الخلفيات غير التكيفية';

  @override
  String get newYearTinsel => 'تزيين البلاطات';

  @override
  String get newYearAppTiles => 'بلاطات التطبيقات';

  @override
  String get newYearTileTinsel => 'شرائط لامعة';

  @override
  String get newYearVelvet => 'فيونكة مخملية';

  @override
  String get newYearOpenedGift => 'هدية مفتوحة جزئيًا';

  @override
  String get newYearFrostedGlass => 'صقيع على الزجاج';

  @override
  String get newYearTreePendant => 'زينة شجرة متدلية';

  @override
  String get newYearRibbonColor => 'لون الأشرطة';

  @override
  String get newYearRibbon => 'شرائط عناوين الأقسام';

  @override
  String get newYearPanels => 'لوحات الإعدادات';

  @override
  String get newYearBeads => 'خرز زجاجي على الحواف';

  @override
  String get newYearDivider => 'غصن تحت العنوان';

  @override
  String get newYearCorner => 'كرات في الزاوية';

  @override
  String get newYearAccents => 'أضواء قرب العناوين';

  @override
  String get backupCopiesTitle => 'النسخ الاحتياطية';

  @override
  String get backupSetupCopy => 'إعداد النسخ الاحتياطي';

  @override
  String get backupSetupSync => 'إعداد المزامنة';

  @override
  String get backupCreating => 'جارٍ إنشاء نسخة';

  @override
  String get backupExchanging => 'جارٍ المزامنة';

  @override
  String get backupChooseAccount => 'اختيار الحساب';

  @override
  String get backupCreateAccount => 'إنشاء حساب جديد';

  @override
  String get backupSelectThis => 'استخدام هذا الحساب';

  @override
  String get backupAccountName => 'اسم الحساب';

  @override
  String get backupDeleteAccount => 'حذف الحساب';

  @override
  String get backupLocalSettings => 'إعدادات النسخ المحلية';

  @override
  String get backupSetPassword => 'تعيين كلمة مرور';

  @override
  String get backupChangePassword => 'تغيير كلمة المرور';

  @override
  String get backupRemovePassword => 'إزالة كلمة المرور';

  @override
  String get backupStay => 'البقاء';

  @override
  String get backupDiscard => 'تجاهل التغييرات';

  @override
  String get backupPasswordTitle => 'كلمة مرور النسخ الاحتياطية';

  @override
  String get backupExchangeHint =>
      'تتم مقارنة إعدادات التلفزيون بالإعدادات المخزنة.';

  @override
  String get backupCreatingHint =>
      'يتم حفظ إعدادات التلفزيون في وحدة التخزين المحددة.';

  @override
  String get backupCopyOptions => 'إعدادات النسخ الاحتياطي';

  @override
  String get backupStorageMissing => 'لم يتم إعداد التخزين';

  @override
  String get backupSetupHint => 'اختر مكان تخزين إعدادات التلفزيون.';

  @override
  String get backupAfterSetup => 'بعد الإعداد';

  @override
  String get backupPasswordSet => 'معيّنة';

  @override
  String get backupPasswordUnset => 'غير معيّنة';

  @override
  String get backupCopyFailedTitle => 'تعذر إنشاء النسخة';

  @override
  String get backupSyncFailedTitle => 'تعذرت المزامنة';
}
