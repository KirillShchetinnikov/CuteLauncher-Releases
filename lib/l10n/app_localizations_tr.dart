// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get aerialCollection => 'Koleksiyon';

  @override
  String get aerialShuffle => 'Tümünü karıştır';

  @override
  String get aerialHint =>
      'Videolar sessizce döngüde oynatılır. Geçerli video çevrimdışı kullanılabilir. Her indirme 256 MiB ile sınırlıdır.';

  @override
  String get aerialUnavailable => 'Yeni video yüklenemedi.';

  @override
  String get aerialDownload => 'Video indirme';

  @override
  String get aerialValidation => 'Oynatma denetimi';

  @override
  String get weatherWindDirection => 'Rüzgâr yönü';

  @override
  String get weatherPrecipitationProbability => 'Yağış olasılığı';

  @override
  String get smoothRowScroll => 'Satır içinde yumuşak kaydırma';

  @override
  String get rowScrollSpeed => 'Satır içi kaydırma hızı';

  @override
  String get smoothSectionScroll => 'Bölümler arasında yumuşak kaydırma';

  @override
  String get sectionScrollSpeed => 'Bölümler arası kaydırma hızı';

  @override
  String get replaceAppLayoutPending =>
      'Uygulama yüklendi. Uygulama listesi yeniden güncellendiğinde bölümlerdeki konumları geri yüklenecek.';

  @override
  String get replaceApp => 'APK ile değiştir';

  @override
  String get replaceInSection => 'Bölümde değiştir';

  @override
  String replaceAppConfirm(String oldApp, String newApp) {
    return 'ADB, $oldApp uygulamasını verileriyle birlikte kaldırıp $newApp uygulamasını yükleyecek. Yeni uygulama bölümlerinizde eskisinin yerini alacak.';
  }

  @override
  String get replaceAppInvalid =>
      'Bu TV ile uyumlu, tek başına kurulabilen bir APK seçin.';

  @override
  String get replaceAppInstalled =>
      'Seçilen uygulama zaten yüklü. Başka bir APK seçin.';

  @override
  String get replaceAppPartial =>
      'Eski uygulama kaldırıldı. Yükleme doğrulanamadı. Yüklü uygulamaları kontrol edin ve gerekirse seçilen APK’yı yükleyin.';

  @override
  String remoteMappingActionsRequired(String addAction) {
    return 'Eylem listesi boş. “$addAction” seçeneğini seçin.';
  }

  @override
  String get remoteDpadUp => 'Yukarı';

  @override
  String get remoteDpadDown => 'Aşağı';

  @override
  String get remoteDpadLeft => 'Sol';

  @override
  String get remoteDpadRight => 'Sağ';

  @override
  String get remoteAddAction => 'Eylem ekle';

  @override
  String get remoteRemoveAction => 'Seçili eylemi kaldır';

  @override
  String get remoteActionDelay => 'Eylem öncesi bekleme (saniye)';

  @override
  String get screenshotSaveFolder => 'Kayıt klasörü';

  @override
  String get screenshotDelay => 'Yakalama gecikmesi';

  @override
  String get screenshotSettingsSaveFailed =>
      'Ekran görüntüsü ayarları kaydedilemedi.';

  @override
  String get screenshotCaptureFailed =>
      'Ekran görüntüsü kaydedilemedi. Yerel ADB bağlantısını ve kayıt klasörünü kontrol edin.';

  @override
  String get screenshotSettingsHelp =>
      'Ekran görüntüsünü buradan alın veya bu işlemi bir kumanda düğmesine atayın. Her iki seçenek için yerel ADB bağlantısı gerekir.';

  @override
  String get appIconPack => 'Uygulama simge paketi';

  @override
  String get appIconPackHint =>
      'TV’ye ADW, Apex veya Nova uyumlu bir simge paketi yükleyip bu listeyi yeniden açın.';

  @override
  String get videoFolderSource => 'Klasördeki videolar';

  @override
  String get videoFolderPlayback => 'Oynatma';

  @override
  String get videoFolderNext => 'Sonraki video';

  @override
  String get videoFolderError =>
      'Oynatılabilir video yok. Klasörü, dosya erişimini ve video biçimlerini kontrol edin.';

  @override
  String get videoFolderHelp =>
      'Videolar sessiz ve döngü halinde oynatılır. Tarihe göre sıralamada en son değiştirilen dosya önce gelir. Alt klasörler dahil edilmez. Biçimler: MP4/M4V, WebM ve MKV. Sınırlar: boyut biliniyorsa 256 MiB ve 3840×2160.';

  @override
  String get scrollContentLabels => 'Satırlardaki uzun etiketleri kaydır';

  @override
  String get contentLabelScrollMode => 'Kaydırma modu';

  @override
  String get contentLabelScrollRestart => 'Baştan başlat';

  @override
  String get contentLabelScrollLoop => 'Döngü';

  @override
  String get contentAppTileStyle => 'Görünüm kaynağı';

  @override
  String get contentTileOwnAppearance => 'Özel görünüm';

  @override
  String get contentTileCommonAppearance => 'Ortak görünüm';

  @override
  String get contentUseSourceLabels => 'Seçilen görünümün etiketlerini kullan';

  @override
  String get contentLabelSelected => 'Yalnızca seçili kart';

  @override
  String get contentLabelAll => 'Tüm kartlar';

  @override
  String get weatherTextResetFormat => 'Biçimi sıfırla';

  @override
  String get settingsReportFile => 'Rapor dosyası';

  @override
  String get homeVisibleRowsLabel => 'Tamamen görünür satırlar';

  @override
  String get watchNextEmpty => 'Henüz izlemeye devam etme kartı yok';

  @override
  String get inputsUnavailableStatus => 'Kullanılabilir giriş yok';

  @override
  String get remoteButtonsNoEvents => 'Henüz olay yok';

  @override
  String get informationBackgroundVerticalOffset => 'Dikey kaydırma';

  @override
  String get informationResetPositionSize =>
      'Bu ekrandaki tüm ayarları sıfırla';

  @override
  String get weatherIconsGeometric => 'Geometrik';

  @override
  String get weatherIconsCircled => 'Daire içinde';

  @override
  String get informationCommonAppearance => 'Ortak ayarlar';

  @override
  String get informationTimeFormat => 'Saat biçimi';

  @override
  String get informationDateFormat => 'Tarih biçimi';

  @override
  String get informationInheritPanelTypography => 'Üst panel görünümünü devral';

  @override
  String get informationResetTypography => 'Ayarları sıfırla';

  @override
  String get alignSectionTitles => 'Bölüm başlıklarını kutucuklarla hizala';

  @override
  String get homeAppName => 'Ana ekrandaki uygulama adı';

  @override
  String get restoreSystemAppName => 'Sistem adını geri yükle';

  @override
  String get settingsScrollbar => 'Kaydırma çubuğu';

  @override
  String get settingsScrollbarHidden => 'Tamamen gizle';

  @override
  String get settingsScrollbarOnScroll => 'Kaydırırken göster';

  @override
  String get settingsScrollbarAlways => 'Her zaman göster';

  @override
  String get volumeKeysTitle => 'Ses düğmelerini basılı tutma';

  @override
  String get volumeKeysMode => 'Düzeltme yöntemi';

  @override
  String get volumeKeysAuto => 'Otomatik: panel görünürken';

  @override
  String get volumeKeysTimed => 'Süreli duraklatma';

  @override
  String get volumeKeysRepeat => 'Özel tekrar';

  @override
  String get volumeKeysDuration => 'Duraklatma süresi';

  @override
  String get volumeKeysHelp =>
      'Bazı Android TV ve Google TV cihazlarında erişilebilirlikle tuş yakalama, sistemin ses tekrarını bozar. Hizmet açıkken tüm uygulamalar etkilenebilir.\n\n‘Otomatik: panel görünürken’, tuş eşleme açıldığında önerilen varsayılan moddur. Gösterge görününce tuş filtresi duraklatılır. Seçilen sürenin ardından pencere kontrol edilir: görünürse duraklatma en fazla bir dakikaya kadar uzatılır. Pencereye erişilemiyorsa zamanlayıcı kullanılır.\n\n‘Süreli duraklatma’, panelin son algılanan görünümünden 3, 5, 10, 15 veya 30 saniye sonra filtreyi geri getirir. Otomatik mod kararsızsa deneyin; süre kısa gelirse artırın.\n\n‘Özel tekrar’, düğmeyi bırakana kadar sesi değiştirir. Yazılımın basma ve bırakma olaylarını hizmete iletmesi gerekir. Olaylar gelmiyorsa yardımcı olmaz; çift adım da oluşabilir. Yanlış çalışıyorsa başka mod seçin.\n\nDuraklatma sırasında eşlemeler ve Home yakalama kullanılamaz. İlk uzun basış tek adım olabilir: bırakıp gösterge görünürken yeniden basılı tutun. ‘Devre dışı’, eşlemeleri koruyarak sistemin ses denetimini geri getirir. Tuş eşlemeyi kapatıp açınca mod seçimi korunur.';

  @override
  String get fileStorageSettingsUnavailable =>
      'Bu donanım yazılımında tüm dosyalara erişim ekranı bulunmuyor. Harici dosya gezginini kullanın veya uyumlu bir dosya yöneticisi yükleyin.';

  @override
  String get tileImageMode => 'Kutucuk görseli';

  @override
  String get tileBannerImageMode => 'Banner bulunan uygulamalar';

  @override
  String get tileIconImageMode => 'Banner bulunmayan uygulamalar';

  @override
  String get tileImageContain => 'Görselin tamamını sığdır';

  @override
  String get tileImageCover => 'Kırparak doldur';

  @override
  String get tileImageEdgeColor => 'Kenar rengiyle sığdır';

  @override
  String get tileImageIcon => 'Kenar rengiyle simge';

  @override
  String get tileImageModeHelp =>
      'Banner bulunan ve bulunmayan uygulamalar için modları ayrı seçin. Kutucuk şekli görseli kırptığında veya boş kenarlar bıraktığında uygulanır. Görselin tamamını sığdırın, oranları koruyarak büyütüp kırpın ya da boşluğu en yakın kenarın rengiyle doldurun. Banner yerine simge ve kenar renklerini kullanma seçeneği yalnızca banner bulunan uygulamalarda vardır. Simge boyutu ayarı korunur.';

  @override
  String get wallhavenWallpaperHint =>
      'Seçilen temaya göre rastgele Wallhaven duvar kâğıtları: SFW, 16:9, en az Full HD. Hesap veya API anahtarı gerekmez. Başlatıcı açıkken güncellenir; hata durumunda önceki duvar kâğıdı korunur.';

  @override
  String get renderCompatibilityTitle => 'Uyumlu grafik çıkışı';

  @override
  String get renderCompatibilityAutomatic =>
      'Bu cihaz için otomatik olarak etkin';

  @override
  String get renderCompatibilityApply => 'Uygula ve başlatıcıyı yeniden başlat';

  @override
  String get renderCompatibilityFailed => 'Ayar okunamadı veya uygulanamadı';

  @override
  String get renderCompatibilityHelp =>
      'Gece karartması sırasında arayüz titriyorsa bu modu deneyin. Doğrulanmış modellerde otomatik olarak etkinleştirilir. Diğer cihazlarda seçim yalnızca bu cihaza kaydedilir ve başlatıcı yeniden başlatıldıktan sonra uygulanır. Grafik yükünü artırabilir.';

  @override
  String get diagnosticsHubTitle => 'Diagnostics';

  @override
  String get tvCompatibilityTitle => 'Cihaz uyumluluğunu denetle';

  @override
  String get tvCompatibilityRun => 'Run check';

  @override
  String get tvCompatibilityResults => 'Uyumluluk denetimi sonuçları';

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
  String get adbWifiOwnedTitle => 'Wi-Fi kurulum sihirbazına ait';

  @override
  String get adbWifiOwned =>
      'Değişiklik yapılmadı: kayıtlı bir Wi-Fi ağı Google kurulum sihirbazı tarafından oluşturulmuş. Sihirbazı kapatmak ağı silebilir ve cihazın bağlantısını kesebilir.\n\n1. Wi-Fi parolasını bildiğinizden emin olun.\n2. Android ağ ayarlarını açın, ağı seçin ve Ağı unut seçeneğini kullanın.\n3. Normal Android ağ ayarlarından yeniden bağlanın.\n4. CuteLauncher’a dönün, ADB’yi kontrol edin ve yerleşik başlatıcıyı kapatmayı yeniden deneyin.\n\nMesaj tekrarlanırsa yerleşik başlatıcıyı açık bırakın: yazılım ağı tekrar sihirbaza atayabilir.';

  @override
  String get adbWifiUnknown =>
      'Not changed: the owners of saved Wi-Fi networks could not be verified. Disabling the setup wizard is blocked to protect your connection. Check ADB and try again; some firmware does not provide this information.';

  @override
  String get backgroundSource => 'Arka plan kaynağı';

  @override
  String get noAvailableCategories =>
      'Bu uygulamanın eklenebileceği bölüm yok.';

  @override
  String get redditWallpaperTheme => 'Duvar kağıdı teması';

  @override
  String get redditThemeAll => 'Karışık';

  @override
  String get redditThemeNature => 'Doğa';

  @override
  String get redditThemeSpace => 'Uzay';

  @override
  String get redditThemeCity => 'Şehirler';

  @override
  String get redditThemeMinimal => 'Minimalizm';

  @override
  String get redditWallpaperResolution => 'Minimum çözünürlük';

  @override
  String get redditWallpaperHint =>
      'Her başarılı yenileme, seçilen Reddit topluluğundan farklı bir yatay görüntü indirir. Çözünürlük minimum orijinal boyuttur; resimler büyütülmüyor. Yenileme, başlatıcı açıkken çalışır ve geri döndüğünüzde devam eder. Yetişkinlere uygun içerik, videolar ve galeriler atlanır. Reddit erişimi engellerse veya eşleşen görüntü bulunamazsa önceki duvar kağıdı kalır.';

  @override
  String get dialogCommandDetails => 'ADB komutlarını göster';

  @override
  String get dialogAssign => 'Ata';

  @override
  String get dialogApply => 'Uygula';

  @override
  String get settingsValueNotSet => 'Ayarlanmadı';

  @override
  String get settingsMenuPosition => 'Ayarlar menüsü konumu';

  @override
  String get settingsMenuLeft => 'Sol';

  @override
  String get settingsMenuRight => 'Sağ';

  @override
  String get actionCompleted => 'İşlem tamamlandı';

  @override
  String get showRepositoryQrCode => 'Depo QR kodu';

  @override
  String get discussionQrCode => '4PDA tartışmasının QR kodu';

  @override
  String get resetSections => 'Bölüm ayarlarını sıfırla';

  @override
  String get resetSectionsConfirmation =>
      'Varsayılan bölümler geri yüklensin mi? Özel bölümler, ara parçalar ve Sık Kullanılanlar içerikleri kaldırılacaktır.';

  @override
  String get cardFocusMode => 'Eve dönüşe odaklanın';

  @override
  String get cardFocusRemember => 'Seçilen kartı koru';

  @override
  String get cardFocusFirst => 'İlk kart';

  @override
  String get cardFocusSettings => 'Ayarlar düğmesi';

  @override
  String get aboutFlauncher => 'CuteLauncher Hakkında';

  @override
  String get addCategory => 'Kategori ekle';

  @override
  String get addSection => 'Bölüm ekle';

  @override
  String get alphabetical => 'Alfabetik';

  @override
  String get appCardHighlightAnimation => 'Uygulama kartı vurgulama animasyonu';

  @override
  String get appInfo => 'Uygulama bilgisi';

  @override
  String get appKeyClick => 'Tuşa basıldığında tıklama sesi';

  @override
  String get applications => 'Uygulamalar';

  @override
  String get autoHideAppBar => 'Durum çubuğunu otomatik gizle';

  @override
  String get backButtonAction => 'Geri düğmesi eylemi';

  @override
  String get category => 'Kategori';

  @override
  String get categories => 'Kategoriler';

  @override
  String get columnCount => 'Sütun sayısı';

  @override
  String get date => 'Tarih';

  @override
  String get dateAndTimeFormat => 'Tarih ve saat biçimi';

  @override
  String get delete => 'Sil';

  @override
  String get dialogOptionBackButtonActionFirstFeedCard =>
      'Geçerli bölümün ilk kartına git';

  @override
  String get dialogOptionBackButtonActionSectionStartThenUp =>
      'İlk karta git, ardından bölüm bölüm yukarı çık';

  @override
  String get dialogOptionBackButtonActionDoNothing => 'Hiçbir şey yapma';

  @override
  String get dialogOptionBackButtonActionShowScreensaver =>
      'Ekran koruyucuyu göster';

  @override
  String get dialogOptionBackButtonActionShowClock => 'Saati göster';

  @override
  String get dialogTextNoFileExplorer =>
      'Resim seçmek için lütfen bir dosya gezgini yükleyin.';

  @override
  String get dialogTitleBackButtonAction => 'Geri düğmesi eylemini seçin';

  @override
  String disambiguateCategoryTitle(String title) {
    return '$title (Kategori)';
  }

  @override
  String formattedDate(String dateString) {
    return 'Biçimlendirilmiş tarih: $dateString';
  }

  @override
  String formattedTime(String timeString) {
    return 'Biçimlendirilmiş saat: $timeString';
  }

  @override
  String get gradient => 'Gradyan';

  @override
  String get favoriteApps => 'Favori Uygulamalar';

  @override
  String get grid => 'Izgara';

  @override
  String get height => 'Yükseklik';

  @override
  String get hide => 'Gizle';

  @override
  String get hiddenApplications => 'Gizli Uygulamalar';

  @override
  String get launcherSections => 'Bölümler';

  @override
  String get layout => 'Düzen';

  @override
  String get loading => 'Yükleniyor';

  @override
  String get manual => 'Manuel';

  @override
  String get modifySection => 'Bölümü değiştir';

  @override
  String get mustNotBeEmpty => 'Boş bırakılamaz';

  @override
  String get name => 'Ad';

  @override
  String get newSection => 'Yeni bölüm';

  @override
  String get noDateFormatSpecified => 'Tarih biçimi belirtilmedi';

  @override
  String get noTimeFormatSpecified => 'Saat biçimi belirtilmedi';

  @override
  String get nonTvApplications => 'TV Dışı Uygulamalar';

  @override
  String get open => 'Aç';

  @override
  String get orSelectFormatSpecifiers => 'Veya biçim belirteçlerini seçin';

  @override
  String get openImage => 'Dosya seç';

  @override
  String get picture => 'Yerel resim veya video';

  @override
  String removeFrom(String name) {
    return '$name öğesinden kaldır';
  }

  @override
  String get renameCategory => 'Kategoriyi yeniden adlandır';

  @override
  String get reorder => 'Yeniden sırala';

  @override
  String get row => 'Satır';

  @override
  String get rowHeight => 'Satır yüksekliği';

  @override
  String get save => 'Kaydet';

  @override
  String get spacer => 'Ayırıcı';

  @override
  String get spacerMaxHeightRequirement =>
      '0\'dan büyük ve 500\'den küçük veya eşit olmalıdır';

  @override
  String get statusBar => 'Durum çubuğu';

  @override
  String get settings => 'Ayarlar';

  @override
  String get show => 'Göster';

  @override
  String get showCategoryTitles => 'Kategori başlıklarını göster';

  @override
  String get themes => 'Temalar';

  @override
  String get hideHighlightOutlineOnHomescreen =>
      'Ana ekranda vurgu anahattını gizle';

  @override
  String get appSelectorTransitionAnimation =>
      'Uygulama seçici geçiş animasyonu';

  @override
  String get sort => 'Sırala';

  @override
  String get systemSettings => 'Sistem ayarları';

  @override
  String textAboutDialog(String repoUrl) {
    return 'CuteLauncher — Kirill Shchetinnikov. Based on LTvLauncher (LeanBitLab) and FLauncher (Étienne Fesser). GNU GPLv3. $repoUrl';
  }

  @override
  String get textEmptyCategory =>
      'Bu bölüm boş. Bölümleri yönetmek için OK tuşuna basın.';

  @override
  String get time => 'Saat';

  @override
  String get titleStatusBarSettingsPage =>
      'Durum çubuğunda neyin görüntüleneceğini seçin';

  @override
  String get tvApplications => 'TV Uygulamaları';

  @override
  String get type => 'Tür';

  @override
  String get typeInTheDateFormat => 'Tarih biçimini yazın';

  @override
  String get typeInTheHourFormat => 'Saat biçimini yazın';

  @override
  String get uninstall => 'Kaldır';

  @override
  String get wallpaper => 'Duvar kağıdı';

  @override
  String get withEllipsisAddTo => 'Şuraya ekle...';

  @override
  String get timeBasedWallpaper => 'Gündüz/Gece resmi';

  @override
  String get pickDayWallpaper => 'Gündüz resmini seç';

  @override
  String get pickNightWallpaper => 'Gece resmini seç';

  @override
  String get accessibility => 'Erişilebilirlik';

  @override
  String get defaultLauncherIsDefault => 'CuteLauncher varsayılan başlatıcıdır';

  @override
  String get defaultLauncherNotDefault =>
      'CuteLauncher varsayılan başlatıcı değildir';

  @override
  String get setAsDefaultLauncher => 'Varsayılan başlatıcı olarak ayarla';

  @override
  String get defaultLauncherDescription =>
      'Varsayılan başlatıcı olarak ayarlandığında, Ana Sayfa düğmesi her zaman CuteLauncher\'a döner. Cihaz da doğrudan CuteLauncher\'da başlar.';

  @override
  String get inputs => 'Girişler';

  @override
  String get inputsUnavailableHint =>
      'Bu cihaz kullanılabilir giriş sağlamıyor. Anahtar devre dışı bırakılır ve simge gizlenir. Bir TV kutusunda bu seçenek bağlı TV\'nin HDMI girişlerini kontrol etmez.';

  @override
  String get inputSources => 'Giriş Kaynakları';

  @override
  String get backupAndRestore => 'Yedekleme ve Geri Yükleme';

  @override
  String get exportBackup => 'Dosyaya aktar';

  @override
  String get importBackup => 'Dosyadan içe aktar';

  @override
  String exportSuccess(String path) {
    return 'Yedek başarıyla $path konumuna dışa aktarıldı';
  }

  @override
  String get importSuccess => 'Yedek başarıyla içe aktarıldı';

  @override
  String get importConfirm =>
      'Bu yedek geri yüklensin mi? Yedekteki düzen mevcut düzenin yerini alacak. Yedekte bulunmayan veya değeri geçersiz olan ayarlar varsayılan değerlerine dönebilir.';

  @override
  String get importError =>
      'Ayarlar yedeklemeden geri yüklenemedi. Dosyayı kontrol edip tekrar deneyin.';

  @override
  String exportError(String error) {
    return 'Yedek dışa aktarılamadı: $error';
  }

  @override
  String get shareBackup => 'Yedeği Paylaş';

  @override
  String get shareBackupDescription =>
      'Yedeği yerel ağdaki diğer cihazlarla paylaş';

  @override
  String get stopSharing => 'Paylaşımı Durdur';

  @override
  String get localNetworkSharingActive => 'Yerel ağ paylaşımı etkin!';

  @override
  String get localNetworkSharingInstructions =>
      'Başka bir cihazı aynı Wi-Fi ağına bağlayın ve bir web tarayıcısında aşağıdaki URL\'yi açın:';

  @override
  String get localNetworkSharingDetails =>
      'Buradan cihaz ayarlarınızı/düzeninizi indirebilir veya bir yedek dosyasını bu cihaza geri yükleyebilirsiniz.';

  @override
  String failedToStartServer(String error) {
    return 'Paylaşım sunucusu başlatılamadı: $error';
  }

  @override
  String get notificationBell => 'Bildirim Zili';

  @override
  String get autoHideNotificationBell => 'Bildirim Zilini otomatik gizle';

  @override
  String get continueWatching => 'İzlemeye Devam Et';

  @override
  String get showContinueWatchingOnHome =>
      'Ana Ekranda İzlemeye Devam Et\'i göster';

  @override
  String get permissionDeniedContinueWatching =>
      'İzlemeye Devam Et\'i göstermek için izin gerekli';

  @override
  String get interface => 'Arayüz';

  @override
  String get system => 'Sistem';

  @override
  String get accentColor => 'Vurgu Rengi';

  @override
  String get miscellaneous => 'Çeşitli';

  @override
  String get brightnessScheduler => 'Parlaklık Zamanlayıcısı';

  @override
  String get screensaverSettings => 'Ekran Koruyucu Ayarları';

  @override
  String get screensaverClockStyle => 'Ekran Koruyucu Saat Stili';

  @override
  String get dataUsagePeriod => 'Veri Kullanım Dönemi';

  @override
  String get notificationAccess => 'Bildirim Erişimi';

  @override
  String get granted => 'Verildi';

  @override
  String get permissionRequired => 'İzin Gerekli';

  @override
  String get systemWidePopupAlert => 'Sistem Geneli Açılır Pencere Uyarısı';

  @override
  String get overlayPermissionRequired => 'Kaplama İzni Gerekli';

  @override
  String get enabled => 'Etkin';

  @override
  String get disabled => 'Devre Dışı';

  @override
  String get showAppNamesBelowIcons =>
      'Uygulama adlarını simgelerin altında göster';

  @override
  String get dataUsage => 'Veri Kullanımı';

  @override
  String get networkIndicator => 'Ağ Göstergesi';

  @override
  String get homeButtonFix => 'Ana Sayfa Düğmesi Düzeltmesi (Google TV)';

  @override
  String get startOnBoot => 'Cihaz açıldığında başlat';

  @override
  String get appLanguage => 'Dil';

  @override
  String get systemDefault => 'Sistem Varsayılanı';

  @override
  String get english => 'İngilizce';

  @override
  String get spanish => 'İspanyolca';

  @override
  String get ukrainian => 'Ukraynaca';

  @override
  String get chinese => 'Çince';

  @override
  String get french => 'Fransızca';

  @override
  String get german => 'Almanca';

  @override
  String get japanese => 'Japonca';

  @override
  String get portuguese => 'Portekizce';

  @override
  String get russian => 'Rusça';

  @override
  String get italian => 'İtalyanca';

  @override
  String get hindi => 'Hintçe';

  @override
  String get korean => 'Korece';

  @override
  String get arabic => 'Arapça';

  @override
  String get turkish => 'Türkçe';

  @override
  String get hidePersistentNotifications => 'Kalıcı Bildirimleri Gizle';

  @override
  String get hidePersistentNotificationsDesc =>
      'Arka plan servisi ve sistem bildirimlerini gizle';

  @override
  String get blockedNotificationApps => 'Engellenen Uygulamalar';

  @override
  String get blockAppNotifications => 'Bildirimleri Engelle';

  @override
  String get unblockAppNotifications => 'Bildirim Engelini Kaldır';

  @override
  String get noBlockedApps => 'Engellenen uygulama yok';

  @override
  String get persistentNotification => 'Kalıcı';

  @override
  String get unblockAll => 'Tümünün Engelini Kaldır';

  @override
  String get weather => 'Hava Durumu';

  @override
  String get showWeatherWarnings => 'Hava Durumu ve Yağmur Uyarılarını Göster';

  @override
  String get temperatureUnit => 'Sıcaklık Birimi';

  @override
  String get celsius => 'Santigrat (°C)';

  @override
  String get fahrenheit => 'Fahrenhayt (°F)';

  @override
  String get breezyWeatherSetupHint =>
      'Hava durumu ve yağmur uyarılarını görmek için Breezy Weather\'ı yükleyin ve ayarlarından \'Yerel veri paylaşımı\' / \'Gadgetbridge\' özelliğini etkinleştirin.';

  @override
  String get displayAndScreensaver => 'Ekran ve Ekran Koruyucu';

  @override
  String get notifications => 'Bildirimler';

  @override
  String get continueWatchingDescription =>
      'Son izlenen filmleri ve dizileri ana ekranda göster';

  @override
  String get continueWatchingPermissionDesc =>
      'TV uygulamalarından izleme geçmişini okumak için özel izin gereklidir:';

  @override
  String get requestPermission => 'İzin İste';

  @override
  String get dismiss => 'Kapat';

  @override
  String get openApp => 'Aç';

  @override
  String get notificationOptions => 'Bildirim Seçenekleri';

  @override
  String get noBlockedAppsDesc =>
      'Şu anda tüm uygulamaların bildirim göstermesine izin veriliyor';

  @override
  String get notificationsAllowed => 'Bildirimlere İzin Verildi';

  @override
  String get notificationsBlocked => 'Bildirimler Engellendi';

  @override
  String get dpadDismissHint => 'Sol: Kapat • Tamam: Seçenekler';

  @override
  String get watchNextDeleteError =>
      'Öğe İzlemeye Devam Et\'ten kaldırılamadı. Tekrar deneyin.';

  @override
  String get hideLauncherTile => 'CuteLauncher\'yi uygulama kılavuzunda gizle';

  @override
  String get hideAndroidSettingsTile =>
      'Uygulama kutucuklarında Android ayarlarını gizle';

  @override
  String get animateTileReordering =>
      'Parçacıkların yeniden sıralamasını canlandırın';

  @override
  String get imageInputRejected =>
      'Bu resim hasarlı veya çok büyük (maksimum 8 MiB ve 48 megapiksel). Başka bir resim seçin.';

  @override
  String get memoryAdvanced => 'Gelişmiş tanılama';

  @override
  String get memoryLauncherTitle => 'CuteLauncher belleği';

  @override
  String get memoryUsage => 'Bellek kullanımı';

  @override
  String memoryChange(String delta) {
    return 'Önceki ölçüme göre $delta';
  }

  @override
  String get memoryCacheFiles => 'Bellekteki görüntü dosyaları';

  @override
  String memoryCacheEntries(int count) {
    return 'Öğe: $count';
  }

  @override
  String memoryCacheResult(String before, String after) {
    return 'Görüntü önbellekleri: $before → $after';
  }

  @override
  String get memoryStale => 'Güncellenemedi. Önceki ölçüm gösteriliyor.';

  @override
  String get memoryTechnical => 'Teknik ayrıntılar';

  @override
  String get memoryObserve => 'Bellek izleme';

  @override
  String get memoryObserveStart => '1 dakika izle';

  @override
  String get memoryObserveStop => 'İzlemeyi durdur';

  @override
  String get memoryObserveRunning => 'Kaydediliyor · en fazla 1 dakika';

  @override
  String get memoryObserveFinished => 'Kayıt durduruldu';

  @override
  String get memoryObserveEmpty => 'Henüz ölçüm yok';

  @override
  String memorySeconds(num seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return '$secondsString sn';
  }

  @override
  String get memoryReadingHelp => 'Ölçümleri anlama';

  @override
  String get memorySaverHelp => 'Bellek tasarrufunun etkileri';

  @override
  String get memorySaveFailed => 'Tasarruf modu kaydedilemedi. Tekrar deneyin.';

  @override
  String get memoryTitle => 'Bellek';

  @override
  String get memoryRefresh => 'Belleği ölç';

  @override
  String get memoryMeasuring => 'Ölçme…';

  @override
  String get memoryClear => 'Görüntü önbelleklerini temizle';

  @override
  String get memorySaver => 'Bellek tasarrufu';

  @override
  String get memorySaverDescription =>
      'Bellek tasarrufu modu:\n\n• Görüntü önbelleklerini ve poster önyükleme penceresini azaltır.\n• Döşeme, panel ve duvar kağıdı arka plan bulanıklığını ve ana hatların yanıp sönmesini devre dışı bırakır.\n• Odaklanmamış döşemelerdeki gölgeleri sınırlar.\n• Uygulama arka plana geçtiğinde önbellekleri temizler.\n• Ana ekran, arka planda 6 saniye kaldıktan sonra bellekten kaldırılır. Geri döndüğünüzde kutucuklar yeniden yüklenir.\n\nBellek tasarrufu etkinken bu efektler ayarlarda kullanılamaz. Mod devre dışı bırakıldığında kayıtlı değerleri geri döner. Resimler daha sık yeniden yüklenebilir.';

  @override
  String get memoryPss => 'İşlem paylaşımı (PSS)';

  @override
  String get memoryRss => 'Yerleşik işlem belleği (RSS)';

  @override
  String get memoryEncodedCache => 'Önbelleğe alınmış görüntü dosyaları';

  @override
  String get memoryDecodedCache => 'Önbelleğe alınmış kodu çözülmüş resimler';

  @override
  String get memoryUnavailable => 'Kullanılamıyor';

  @override
  String get memoryUnit => 'MiB';

  @override
  String get memoryMeasuredAt => 'Ölçülen';

  @override
  String get memoryExplanation =>
      'PSS ve RSS çakışıyor: bunları birbirine eklemeyin. Önbellek boyutları uygulama belleğinin bir parçasıdır ve etkin görsellerin tuttuğu tüm belleği açıklamaz. Önbellekleri temizlemek ayarlarınızı ve dosyalarınızı korur; gerektiğinde görüntüler tekrar yüklenir. Android daha sonra belleği geri döndürebilir. Burada RSS çekirdekten, PSS ise Android\'den geliyor; grafik belleğini farklı şekilde hesaba katabilirler.';

  @override
  String get memoryRecommendations =>
      'Daha az bellek için kaydetmeyi etkinleştirin, daha az İzlemeye devam kartı gösterin ve daha küçük duvar kağıtları veya degrade kullanın.';

  @override
  String get memoryMeasurementFailed =>
      'Proses ölçümü mevcut değil. Önbellek bilgileri hâlâ gösteriliyor.';

  @override
  String get addToCategory => 'Kategoriye Ekle';

  @override
  String get addToFavorites => 'Favorilere Ekle';

  @override
  String get removeFromFavorites => 'Favorilerden kaldır';

  @override
  String get setCustomBanner => 'Özel Banner Ayarla';

  @override
  String get clearCustomBanner => 'Özel Banner\'ı Temizle';

  @override
  String get bannerSetFailed =>
      'Banner ayarlanamadı. Resme erişimi kontrol edin ve dosyayı tekrar seçin.';

  @override
  String get bannerClearFailed => 'Özel banner kaldırılamadı. Tekrar deneyin.';

  @override
  String get grantUsagePermission => 'Kullanım İzni Ver';

  @override
  String get removeFromContinueWatching => 'İzlemeye Devam Et\'ten kaldır';

  @override
  String hideAllFromApp(String appName) {
    return '$appName\'den hepsini gizle';
  }

  @override
  String get playResume => 'Oynat / Devam Et';

  @override
  String openNamedApp(String appName) {
    return '$appName\'yi açın';
  }

  @override
  String get selectedAccent => 'Seçilen Vurgu';

  @override
  String get homeButtonFixHint =>
      'Google TV kullanıyorsanız Ana Sayfa düğmesinin bu başlatıcıyı açmasını sağlamak için Erişilebilirlik ayarları altında \"Ana Sayfa Düğmesini Düzeltme\"yi etkinleştirin.';

  @override
  String get accessibilityPermission => 'Erişilebilirlik İzni';

  @override
  String get shareFailed => 'Paylaşım Başarısız';

  @override
  String shareBackupError(String error) {
    return 'Yedekleme paylaşılamadı: $error';
  }

  @override
  String get exportComplete => 'İhracat Başarısı';

  @override
  String get exportFailed =>
      'Yedekleme kaydedilemedi. Klasör erişimini ve kullanılabilir depolama alanını kontrol edin.';

  @override
  String backupLoadError(String error) {
    return 'Yedeklemeler yüklenirken hata oluştu: $error';
  }

  @override
  String get noBackupFiles => 'Yedekleme dosyası bulunamadı.';

  @override
  String get importComplete => 'İçe Aktarma Başarısı';

  @override
  String get importFailed => 'İçe Aktarma Başarısız';

  @override
  String get importAction => 'İthalat';

  @override
  String get continueWatchingApps => 'Uygulamaları İzlemeye Devam Et';

  @override
  String get blockedContinueWatching => 'İzlemeye Devam Etme Engellendi';

  @override
  String get allAppsCanContinueWatching =>
      'Desteklenen tüm uygulamalar İzlemeye Devam Et bölümündeki öğeleri gösterebilir.';

  @override
  String get unblockApp => 'Engellemeyi kaldır';

  @override
  String get unblockAllApps => 'Tüm Uygulamaların Engelini Kaldır';

  @override
  String get appsWithContinueWatching =>
      'İzlemeye Devam Et özelliğine sahip uygulamalar';

  @override
  String get watchNextAppsHint =>
      'Şu anda ana ekranınızda Sonraki İzle öğelerini sunan uygulamalar';

  @override
  String get noWatchNextApps =>
      'Şu anda hiçbir uygulama İzlemeye Devam Et öğeleri sunmuyor.\nDesteklenen uygulamalar (SmartTube veya akış hizmetleri gibi) öğe eklediğinde burada görünürler.';

  @override
  String get allInstalledApps => 'Tüm Yüklü Uygulamalar';

  @override
  String get blockWatchNextHint =>
      'Herhangi bir uygulamanın İzlemeye Devam Et\'e öğe eklemesini engellemek için kapatın';

  @override
  String get cardSize => 'Kart Boyutu';

  @override
  String get maximumItems => 'Maksimum Öğeler';

  @override
  String get playbackProgressBar => 'Oynatma İlerleme Çubuğu';

  @override
  String get playbackPercentage => 'Oynatma Yüzdesi';

  @override
  String get episodeVideoDetails => 'Bölüm ve Video Detayları';

  @override
  String get restoreHiddenPrograms => 'Gizli Programları Geri Yükle';

  @override
  String get allHiddenProgramsRestored => 'Tüm gizli programlar geri yüklendi';

  @override
  String get watchNextAccessAdb => 'Sonraki Erişimi İzle (ADB Gerekli)';

  @override
  String get supportLtvLauncher => 'LTvLauncher\'yi destekleyin';

  @override
  String get scanToDonate =>
      'Bağış yapmak için telefonunuzun kamerasını tarayın:';

  @override
  String get openInBrowser => 'Tarayıcıda Aç';

  @override
  String get close => 'Kapat';

  @override
  String get launcherAuthor => 'CuteLauncher, Kirill Shchetinnikov tarafından';

  @override
  String get launcherCredits =>
      'Android TV başlatıcısı, LeanBitLab\'nin LTvLauncher\'sini ve Étienne Fesser\'nin FLauncher\'sini temel alır. GNU GPLv3 kapsamında lisanslanmıştır.';

  @override
  String get projectCredits => 'Proje ve Krediler';

  @override
  String get launcherRepository => 'CuteLauncher Deposu';

  @override
  String get originalProject => 'Orijinal proje: LTvLauncher';

  @override
  String get noInputsDetected => 'Hiçbir giriş algılanmadı';

  @override
  String get reorderSectionsHint =>
      '▲ / ▼ — bölüm seç · OK — aç · ◄ / ► — taşımaya başla';

  @override
  String get customName => 'Özel Ad';

  @override
  String get mostUsed => 'Başlatma sıklığı';

  @override
  String get lastUsed => 'Son Kullanılan';

  @override
  String get clearAll => 'Tümünü Temizle';

  @override
  String get allCaughtUp => 'Hepsi yakalandı!';

  @override
  String get notificationAccessAdb => 'Bildirim Erişimi (ADB Gerekli)';

  @override
  String get openAppInfo => 'Uygulama Bilgilerini Aç';

  @override
  String get overlayPermission => 'Yer Paylaşımı İzni';

  @override
  String get clockMinimal => 'Asgari';

  @override
  String get clockMinimalDescription => 'İnce, zarif yazı tipi (Varsayılan)';

  @override
  String get clockBold => 'Kalın';

  @override
  String get clockBoldDescription => 'Kalın, son derece görünür yazı tipi';

  @override
  String get clockRetro => 'retro';

  @override
  String get clockRetroDescription => 'Tek aralıklı, retro terminal stili';

  @override
  String get clockElegant => 'zarif';

  @override
  String get clockElegantDescription => 'Klasik serif yazı tipi';

  @override
  String get clockNeon => 'neon';

  @override
  String get clockNeonDescription => 'Ultra ince, parlak tarz';

  @override
  String get clockPixel => 'Piksel';

  @override
  String get clockPixelDescription => 'Cesur tek aralıklı, arcade hissi';

  @override
  String get clockDigital => 'Dijital';

  @override
  String get clockDigitalDescription => 'Tek aralıklı ekranı temizle';

  @override
  String get themeDefault => 'Varsayılan';

  @override
  String get themePremium => 'prim';

  @override
  String get themeClassic => 'Klasik';

  @override
  String get themeCapsule => 'Kapsül';

  @override
  String get cancel => 'İptal';

  @override
  String get actionCancelled => 'İşlem iptal edildi';

  @override
  String get ok => 'tamam';

  @override
  String get accessibilityGuide =>
      'Cihaz ayarlarını manuel olarak açın, ardından Erişilebilirlik → CuteLauncher Ana Sayfa Düğmesini Düzeltme seçeneğini açın ve hizmeti etkinleştirin. Bu menünün konumu ve adı cihaz üreticinize bağlıdır.';

  @override
  String get notificationPermissionGuide =>
      'Bu cihazda bildirim erişim ayarları açılamadı. Uygulama Bilgisi\'nde giden bildirimlere izin verilmesi, diğer uygulamalardan gelen bildirimlere erişim izni vermez.\n\nCihazınızı ADB aracılığıyla bağlayın ve çalıştırın:';

  @override
  String get overlayPermissionGuide =>
      'Yer paylaşımı izin ayarları otomatik olarak açılamadı.\n\nDiğer uygulamaların üzerinden açılır pencereleri etkinleştirmek için cihazınızı ADB aracılığıyla bağlayın ve şunu çalıştırın:';

  @override
  String get watchNextPermissionGuide =>
      'Diğer uygulamalardan İzlemeye Devam Et kartlarını okumak için Android TV, READ_WRITE_WATCH_NEXT_PROGRAMS gerektirir.\n\nCihazınızı ADB aracılığıyla bağlayın ve çalıştırın:';

  @override
  String get watchNextAccess => 'İzlemeye Devam Et erişimi';

  @override
  String itemsCount(int count) {
    return '$count öğeleri';
  }

  @override
  String displayUpToItems(int count) {
    return '$count\'ye kadar yeni öğeleri görüntüle';
  }

  @override
  String get unlimitedItems => 'Sınırsız';

  @override
  String get allAvailableItems => 'Mevcut tüm öğeleri görüntüle';

  @override
  String get defaultOption => 'Varsayılan';

  @override
  String get manage => 'Yönet';

  @override
  String blockedCount(int count) {
    return '$count engellendi';
  }

  @override
  String hiddenCount(int count) {
    return '$count gizli';
  }

  @override
  String blockedWatchNextCount(int count) {
    return 'İzlemeye Devam Etmesi Engellendi ($count)';
  }

  @override
  String get sizeExtraSmall => 'Ekstra Küçük';

  @override
  String get sizeVerySmall => 'Çok Küçük';

  @override
  String get sizeSmall => 'Küçük';

  @override
  String get sizeCompact => 'Kompakt';

  @override
  String get sizeMediumSmall => 'Orta Küçük';

  @override
  String get sizeMedium => 'Orta';

  @override
  String get sizeStandardDefault => 'Standart (Varsayılan)';

  @override
  String get sizeMediumLarge => 'Orta Büyük';

  @override
  String get sizeLarge => 'Büyük';

  @override
  String get sizeVeryLarge => 'Çok Büyük';

  @override
  String get sizeExtraLarge => 'Ekstra Büyük';

  @override
  String get sizeHuge => 'Devasa';

  @override
  String get tvApps => 'TV Uygulamaları';

  @override
  String get nonTvApps => 'TV Dışı Uygulamalar';

  @override
  String get moviesShows => 'Filmler ve Programlar';

  @override
  String get music => 'Müzik';

  @override
  String get games => 'Oyunlar';

  @override
  String get entertainment => 'Eğlence';

  @override
  String get liveTv => 'Canlı TV';

  @override
  String get sports => 'Spor';

  @override
  String get news => 'Haberler';

  @override
  String get tools => 'Araçlar';

  @override
  String get favorites => 'Favoriler';

  @override
  String get customSectionName => 'Özel...';

  @override
  String get selectSectionName => 'Bir ad seçin';

  @override
  String get weeklyUsage => 'Haftalık:';

  @override
  String get monthlyUsage => 'Aylık:';

  @override
  String get dailyUsage => 'Günlük:';

  @override
  String get appError => 'Bir şeyler ters gitti';

  @override
  String get weatherRain => 'Yağmur';

  @override
  String get weatherSnow => 'Kar';

  @override
  String get weatherStorm => 'Fırtına';

  @override
  String get weatherToday => 'bugün';

  @override
  String get weatherTomorrow => 'yarın';

  @override
  String weatherOnDay(String day) {
    return '$day\'de';
  }

  @override
  String weatherWarning(String probability, String condition, String day) {
    return '$probability$condition $day';
  }

  @override
  String get backupShareTitle => 'CuteLauncher Yedekleme';

  @override
  String get noApplicationsFound => 'Hiçbir uygulama bulunamadı';

  @override
  String get invalidDateFormat => 'Geçersiz biçim';

  @override
  String get selectDateFormats => 'Aşağıdaki formatları seçin';

  @override
  String activeItemsCount(int count) {
    return '$count aktif ürün(ler)';
  }

  @override
  String get colorPurple => 'Mor';

  @override
  String get colorTeal => 'turkuaz';

  @override
  String get colorBlue => 'Mavi';

  @override
  String get colorOrange => 'Turuncu';

  @override
  String get colorPink => 'Pembe';

  @override
  String get colorGreen => 'Yeşil';

  @override
  String get colorWhite => 'Beyaz';

  @override
  String get colorYellow => 'Sarı';

  @override
  String get colorRed => 'Kırmızı';

  @override
  String get colorCyan => 'Camgöbeği';

  @override
  String get colorIndigo => 'Çivit mavisi';

  @override
  String get colorLime => 'kireç';

  @override
  String get colorAmber => 'kehribar';

  @override
  String get colorRose => 'Gül';

  @override
  String get colorIceBlue => 'Buz Mavisi';

  @override
  String get memoryFeatures => 'Özelliğe göre bellek (önbellekler)';

  @override
  String get memoryAppIcons => 'Uygulama simgeleri (RAM)';

  @override
  String get memoryAppBanners => 'Uygulama banner\'ları (RAM)';

  @override
  String get memoryWatchNextPosters => 'Posterleri İzlemeye Devam Edin';

  @override
  String get memoryOtherCaches => 'Diğer kodlanmış görüntü önbellekleri';

  @override
  String get memoryFeaturesExplanation =>
      'Bunlar, kodlanmış önbellek toplamına zaten dahil edilmiş olan, tutulan görüntü baytlarıdır. Sıfır, özelliğin bellek kullanmadığı anlamına gelmez, önbellekte tutulan bayt olmadığı anlamına gelir. Duvar kağıtları ve görüntülenen resimler yukarıdaki kodu çözülmüş önbelleği paylaşır; aktif görüntüler bunun dışında olabilir. Hava durumu, bildirimler, Dart nesneleri ve motor burada özelliğe göre bölünemez. Paylaşılan arayüz grafikleri yukarıda Android tarafından rapor edilmiştir ve zaten PSS\'ye dahil edilmiştir. Hafızaları sürecin toplamının bir parçasıdır. Bu çakışan değerleri eklemeyin.';

  @override
  String get memoryGraphics => 'Arayüz grafikleri (PSS\'ye dahildir)';

  @override
  String get categoryVisible => 'Kategoriyi göster';

  @override
  String get hiddenCategories => 'Gizli kategoriler';

  @override
  String get visibleCategories => 'Görünür kategoriler';

  @override
  String get backupSavedToSelectedLocation =>
      'Yedekleme seçilen konuma kaydedildi';

  @override
  String get tileHorizontalGap => 'Yatay aralık';

  @override
  String get tileVerticalGap => 'Dikey aralık';

  @override
  String get tileShadow => 'Gölge';

  @override
  String get tileCornerRadius => 'Köşe yuvarlama';

  @override
  String get tileIconScale => 'Simge boyutu';

  @override
  String get tileBackgroundColor => 'Döşeme arka planı';

  @override
  String get tileLabelSize => 'Etiket boyutu';

  @override
  String get resetAppearance => 'Görünümü sıfırla';

  @override
  String get tileAppearance => 'Döşeme görünümü';

  @override
  String get tileLabelColor => 'Etiket rengi';

  @override
  String get tilePreviewName => 'Örnek uygulama';

  @override
  String get tileProportions => 'Fayans oranları';

  @override
  String get tileLarge => 'Büyük';

  @override
  String get tileLabelBelow => 'Döşemenin altında';

  @override
  String get tileLabelInside => 'Döşemenin içinde';

  @override
  String get tileFocusScale => 'Büyüt';

  @override
  String get tileMedium => 'Orta';

  @override
  String get tileFocusBorder => 'Hareket yok';

  @override
  String get tileSize => 'Döşeme boyutu';

  @override
  String get tileCompact => 'Kompakt';

  @override
  String get tileLabelPosition => 'Etiket konumu';

  @override
  String get tileFocusEffect => 'Odaklanma efekti';

  @override
  String get tileFocusStrength => 'Yoğunluğu vurgulayın';

  @override
  String get panelIndependent => 'Özel ayarlar';

  @override
  String get panelAppearance => 'Üst panel stili';

  @override
  String get panelBackground => 'Panel arka planı';

  @override
  String get blurPerformanceHint =>
      'Bulanıklaştırma düzgünlüğü azaltabilir. Bellek tasarrufu açıkken devre dışı bırakılır.';

  @override
  String get tileBlur => 'Fayansların arkasını bulanıklaştırın';

  @override
  String get panelBlur => 'Üst panelin arkasını bulanıklaştırın';

  @override
  String get panelShared => 'Panelleri beğen';

  @override
  String get weatherMinutes => 'dk.';

  @override
  String get weatherOpenMeteoCredit =>
      'Hava Durumu: Open-Meteo (open-meteo.com), CC BY 4.0. Ticari olmayan kullanım için ücretsiz API.';

  @override
  String get weatherRateLimit => 'İstek sınırına ulaşıldı. Daha sonra deneyin.';

  @override
  String get weatherYandexCredit =>
      'Hava Durumu: Yandex Hava Durumu (yandex.ru/pogoda). Erişim API planınıza bağlıdır.';

  @override
  String get yandexWeather => 'Yandex Hava Durumu (REST)';

  @override
  String get weatherAuthorizationError =>
      'Hava durumu sağlayıcısı talebi reddetti. API anahtarını kontrol edin ve seçilen hizmete erişin.';

  @override
  String get weatherYandexHint =>
      'REST tahmin erişimine sahip bir anahtar gerektirir. Başka bir Yandex planının anahtarı çalışmayabilir.';

  @override
  String get weatherSource => 'Hava durumu kaynağı';

  @override
  String get weatherInterval => 'Güncelleme aralığı';

  @override
  String get weatherLongitude => 'Boylam (-180 ila 180)';

  @override
  String get weatherKeyRequired => 'Yandex API anahtarı ekleyin.';

  @override
  String get weatherLocationName => 'Şehir adı (isteğe bağlı)';

  @override
  String get weatherLocation => 'Konum';

  @override
  String get weatherApiKey => 'Yandex API anahtarı';

  @override
  String get weatherInvalidResponse =>
      'Hava durumu kaynağı geçersiz veri döndürdü.';

  @override
  String get weatherUnavailable =>
      'Hava durumu kullanılamıyor. Daha önce alınan veriler mevcutsa korunur. Yeniden denemeler her 5 dakikada bir ile sınırlıdır.';

  @override
  String get weatherStale => 'Önceki hava durumu';

  @override
  String get weatherLatitude => 'Enlem (-90 ila 90)';

  @override
  String get weatherCoordinatesError =>
      'Bir şehir seçin, koordinatları girin veya konumu otomatik olarak alın.';

  @override
  String get weatherRefresh => 'Hava durumunu yenile';

  @override
  String get weatherKeyPrivate =>
      'Yalnızca bu cihazda depolanır, yedeklemelerin dışında bırakılır. Boş giriş anahtarı kaldırır.';

  @override
  String get weatherUpdated => 'Güncellendi';

  @override
  String get onlineWallpaperError =>
      'Bu resim yüklenemiyor. Önceki duvar kağıdı korunur. İndirmeyi yeniden denemek için “Duvar kâğıdını yenile”i seçin.';

  @override
  String get onlineWallpaperHint =>
      'Son resim çevrimdışı kullanım için saklanır (en fazla 8 MiB).';

  @override
  String get onlineWallpaperHours => 'sa';

  @override
  String get onlineWallpaperInterval => 'İndirme aralığı';

  @override
  String get onlineWallpaper => 'Çevrimiçi duvar kağıdı';

  @override
  String get onlineWallpaperUrlError =>
      'Oturum açma ayrıntıları olmadan doğrudan bir HTTPS görüntüsü URL girin.';

  @override
  String get onlineWallpaperEnabled => 'Çevrimiçi duvar kağıdını kullan';

  @override
  String get onlineWallpaperSource => 'Resim kaynağı';

  @override
  String get bingWallpaper => 'Günün Bing görüntüsü';

  @override
  String get onlineWallpaperUrlSource => 'Doğrudan HTTPS URL';

  @override
  String get updatePlayOnly =>
      'Bu kurulum, güncellemeleri Google Play aracılığıyla alır.';

  @override
  String get updateCheck => 'Şimdi kontrol et';

  @override
  String get updateInstalled => 'Yüklendi';

  @override
  String get updateDownloadInstall => 'İndirin ve yükleyin';

  @override
  String get updateNoRelease => 'Daha yeni uyumlu bir sürüm mevcut değil.';

  @override
  String get updateIncompatible =>
      'APK bu uygulamayla, sertifikayla veya daha yeni bir sürümle eşleşmiyor. Kurulum engellendi.';

  @override
  String get updateError =>
      'Yükleyici kontrol edilemiyor, indirilemiyor veya açılamıyor. Daha sonra tekrar deneyin.';

  @override
  String get updateAvailable => 'Güncelleme mevcut';

  @override
  String get appUpdates => 'Uygulama güncellemeleri';

  @override
  String get updatePermission =>
      'Android ayarlarında bu uygulamadan kuruluma izin verin, buraya dönün ve tekrar Kur\'a basın.';

  @override
  String get updateInstall => 'İndirilen güncellemeyi yükle';

  @override
  String get updateHint =>
      'Kaynak: GitHub / KirillShchetinnikov/CuteLauncher-Releases. Otomatik kontroller başlatıcı açıkken çalışır. İndirme, seçtiğiniz anda başlar; Android sizden kurulumu onaylamanızı ister. Verileriniz saklanmaktadır.';

  @override
  String get updateAutomatic => 'Günde bir kez otomatik olarak kontrol edin';

  @override
  String get allApplications => 'Tüm uygulamalar';

  @override
  String get adbAccessibility => 'Ana Sayfa Düğmesi Düzeltmeyi Etkinleştir';

  @override
  String get adbAuthorization =>
      'Cihazda ADB yetkilendirmesini onaylayın ve tekrar deneyin.';

  @override
  String get adbChangeConfirm =>
      'Bu sistem ayarı ADB aracılığıyla uygulansın mı? Önceki Home uygulaması değiştirilmeden önce kaydedilir; diğer erişilebilirlik hizmetleri korunur.';

  @override
  String get adbCheck => 'Bağlantıyı kontrol edin';

  @override
  String get adbDenied => 'Sistem bu değişikliğe izin vermedi veya onaylamadı.';

  @override
  String get adbDisable => 'Önceki başlatıcıyı devre dışı bırak';

  @override
  String get adbDisableConfirm =>
      'Kaydedilen önceki başlatıcı devre dışı bırakılsın mı? Bunun için CuteLauncher\'nin geçerli Ev uygulaması olması gerekir. Bu kurulumdaki kurtarma eylemiyle geri yükleyin.';

  @override
  String get adbHint =>
      'Yalnızca bu cihaz için prototip (127.0.0.1). Geliştirici seçeneklerinde TCP ADB\'yi etkinleştirin, bağlantı noktasını girin ve cihazdaki yetkilendirme istemini onaylayın. Eşleştirme koduyla kablosuz hata ayıklama henüz desteklenmiyor. Özel anahtar, yedeklemelerin dışında bu cihazda kalır.';

  @override
  String get adbHome => 'CuteLauncher\'yi Ev uygulaması yapın';

  @override
  String get adbInvalid =>
      '1024 ile 65535 arasında bir bağlantı noktası girin.';

  @override
  String get adbNoRecovery =>
      'Geri yükleme kullanılamıyor: Başka başlatıcı veya kayıtlı hizmet durumu bulunamadı.';

  @override
  String get remoteSeparateAdbSession => 'Her işlem için ayrı ADB oturumu';

  @override
  String get adbPersistentBackgroundSession =>
      'Arka plan komutları için kalıcı oturum';

  @override
  String get adbPersistentManualSession =>
      'Elle başlatılan işlemler için kalıcı oturum';

  @override
  String get adbGeneralSessionHelp =>
      'Arka plan komutları ve elle başlatılan işlemler ayrı ADB bağlantıları kullanır. İlk başarılı istekten sonra bağlantıyı açık tutmak için ilgili seçeneği açın. Her işlem için yeni bir bağlantı açmak için seçeneği kapatın.';

  @override
  String get adbPort => 'TCP ADB bağlantı noktası';

  @override
  String get adbReady => 'ADB erişimi onaylandı.';

  @override
  String get adbRootWarning =>
      'CuteLauncher, ADB’ye root yetkileriyle bağlandı. Root yetkili ADB hata ayıklamasını açık bırakmak güvenli değildir.';

  @override
  String get adbRestore => 'Önceki başlatıcıyı geri yükle';

  @override
  String get adbSuccess => 'Değişiklik uygulandı ve doğrulandı.';

  @override
  String get adbTitle => 'ADB kurulumu';

  @override
  String get adbUnavailable =>
      'Bağlantı kurulamıyor. TCP ADB\'yi, bağlantı noktasını ve yetkilendirme istemini kontrol edin.';

  @override
  String get nightModeScheduled => 'Programı kullan';

  @override
  String get nightModeTitle => 'Gece modu';

  @override
  String get nightModeScope =>
      'Diğer uygulamaları karartmak için yer paylaşımı izni gereklidir. Bu olmadan, karartma CuteLauncher\'nin içinde çalışır. TCL filtresinin yer paylaşımı iznine ihtiyacı yoktur. %80\'in üzerinde opaklık Android diğer uygulamalardaki dokunma girişini engelleyebilir; cihazın uzaktan kumanda tuşları hâlâ çalışıyor.';

  @override
  String get nightModeEnd => 'Bitiş';

  @override
  String get nightModeStart => 'Başlat';

  @override
  String get nightModeDim => 'Karartma';

  @override
  String get nightModeWarmth => 'Sıcak filtre';

  @override
  String get nightModeScheduleHint =>
      'Yerel cihaz saatini kullanır. Gecelik dönemler desteklenmektedir. Eşit başlangıç ​​ve bitiş saatleri, zamanlanmış filtreyi devre dışı bırakır.';

  @override
  String get nightModeEnabled => 'Gece modunu etkinleştir';

  @override
  String get nightModePermission =>
      'Diğer uygulamaların üzerinde görüntülenmeye izin ver';

  @override
  String get nightModePermissionGranted =>
      'İzin verilen diğer uygulamaların üzerinde görüntüleme';

  @override
  String get backupDownloadsFailed =>
      'Yedekleme İndirilenler\'e kaydedilemedi.';

  @override
  String get backupSaveDownloads => 'Yedeği İndirilenler\'e kaydet';

  @override
  String get adbRestoreAccessibility =>
      'Erişilebilirlik erişimini geri yükleyin';

  @override
  String get nightModeAdbConfirm =>
      'Yerel ADB kullanılarak CuteLauncher\'nin diğer uygulamalar üzerinde görüntülenmesine izin verilsin mi? Önce TCP hata ayıklamasını etkinleştirin ve bağlantıyı yetkilendirin. ADB sihirbazında veya 5555\'te kayıtlı bağlantı noktasını kullanır.';

  @override
  String get nightModeAdbPermission => 'ADB aracılığıyla izin verin';

  @override
  String get nightModeNotificationsHint =>
      'Bildirim, filtreyi CuteLauncher dışında kapatmanıza olanak tanır. O olmadan bu menüyü kullanın.';

  @override
  String get nightModeNotificationsAllowed =>
      'Gece modu bildirimine izin verildi';

  @override
  String get nightModeNotifications => 'Gece modu bildirimine izin ver';

  @override
  String get categoryLastVisibleHint =>
      'En az bir kategori görünür kalmalıdır.';

  @override
  String get diagnosticsClear => 'Oturum teşhislerini temizle';

  @override
  String get diagnosticsReady => 'Rapor hazır';

  @override
  String get diagnosticsCreate => 'Rapor oluştur';

  @override
  String get diagnosticsOperations => 'Kaydedilen işlemler';

  @override
  String get diagnosticsCopied => 'Rapor kopyalandı';

  @override
  String get diagnosticsSharingNotice =>
      'Tanılama dosyasını yalnızca CuteLauncher geliştiricisine özel mesajla gönderin. Dosyada cihaz, sistem ve CuteLauncher’ın çalışması hakkında bilgiler bulunur.\n\nGenişletilmiş raporda ayrıca yüklü uygulamaların listesi, sürümleri ve durumları ile bölümlerin adları, içerikleri ve sırası yer alır.';

  @override
  String get diagnosticsStartRecording => 'Genişletilmiş tanılamayı başlat';

  @override
  String get diagnosticsFinishRecording => 'Kaydı bitir ve rapor oluştur';

  @override
  String get diagnosticsStopRecording => 'Kaydı durdur';

  @override
  String get diagnosticsCreateExtended => 'Genişletilmiş rapor oluştur';

  @override
  String get diagnosticsRecordingActive => 'Genişletilmiş kayıt sürüyor';

  @override
  String get diagnosticsRecordingStopped => 'Kayıt tamamlandı';

  @override
  String get diagnosticsExtendedReady => 'Genişletilmiş rapor hazır';

  @override
  String get diagnosticsRecordingFailed => 'Genişletilmiş kayıt başlatılamadı.';

  @override
  String get diagnosticsHint =>
      'Temel rapor cihaz bilgilerini, izinleri, ayarları ve son 20 işleme kadar olan kayıtları içerir. Ayrıntılı rapor için genişletilmiş tanılamayı başlatın, sorunu yeniden oluşturun ve buraya dönün. Kayıt en fazla 10 dakika sürer. Genişletilmiş raporda ayrıntılı günlükler, uyumluluk sonuçları, uygulamalar ve bölümler bulunur. Hiçbir veri otomatik gönderilmez.';

  @override
  String get diagnosticsTitle => 'Hata teşhisi';

  @override
  String get diagnosticsCopyFailed => 'Rapor kopyalanamadı.';

  @override
  String get diagnosticsCopy => 'Raporu kopyala';

  @override
  String get diagnosticsCreating => 'Rapor oluşturuluyor…';

  @override
  String get tclBlueLightTitle => 'TCL mavi ışık filtresi';

  @override
  String get tclBlueLightError =>
      'TCL filtre ayarı okunamadı veya doğrulanamadı. Durumunu yenileyin ve tekrar deneyin.';

  @override
  String get tclBlueLightUnsupported =>
      'TCL filtre arayüzü bu cihazda mevcut değil.';

  @override
  String get tclBlueLightRefresh => 'TCL filtre durumunu yenile';

  @override
  String get tclBlueLightHint =>
      'TV\'nin yerleşik Göz Sağlığı Koruma filtresini kontrol eder. Ayrıca gece modu programını da takip edebilir.';

  @override
  String get nightSolarSchedule => 'Gün batımı ve gün doğumu';

  @override
  String get nightNextStart => 'Sonraki başlangıç';

  @override
  String get nightScheduleTimeHint =>
      'Saatler cihaz saat dilimini kullanır. Negatif dengelemeler daha erkendir; pozitif ofsetler daha sonradır.';

  @override
  String get nightTemperature => 'Filtre renk sıcaklığı';

  @override
  String get nightScheduleSettings => 'Zamanlama ayarları';

  @override
  String get nightCityName => 'Şehir adı';

  @override
  String get nightSkipUntilNext =>
      'Bir sonraki gün batımına kadar gece modunu devre dışı bırakın';

  @override
  String get nightSunriseOffset => 'Güneşin doğuşuna göre bitiş';

  @override
  String get nightEnableUntilMorning =>
      'Bir sonraki gün doğumuna kadar gece modunu etkinleştirin';

  @override
  String get nightPermissions => 'İzinler';

  @override
  String get nightTclSchedule => 'TCL filtresini programa dahil et';

  @override
  String get nightSearchCity => 'Ara';

  @override
  String get nightRefreshSun => 'Gün doğumu ve gün batımını yenileyin';

  @override
  String get nightSolarUnavailable =>
      'Bir şehir seçin ve güneş saatlerini yenileyin. Gün doğumu veya gün batımı mevcut değilse güneş enerjisi programı duraklatılır.';

  @override
  String get nightSunsetOffset => 'Gün batımına göre başlayın';

  @override
  String get nightCityHint =>
      'Konum erişimine izin vermek yerine şehrinizi seçin. Seçilen koordinatlar, güneş zamanlarını almak için Sunrise-Sunset.org\'a veya yedek olarak GeoNames\'ye gönderilir.';

  @override
  String get nightResumeSchedule => 'Programa dön';

  @override
  String get nightScheduleSource => 'Zamanlama türü';

  @override
  String get nightSolarCached =>
      'Önbelleğe alınmış güneş zamanlarını kullanma; İnternet yenileme otomatik olarak yeniden denenecektir.';

  @override
  String get nightTclScheduleHint =>
      'Gece modu etkinken aynı programı kullanır. TCL filtresinde yapılan manuel değişiklikler bir sonraki programlı geçişe kadar sürer. Kaplama iznine gerek yoktur.';

  @override
  String get nightRefreshPermission => 'İzin durumunu yenile';

  @override
  String get nightCityNotFound =>
      'Hiçbir şehir bulunamadı. Başka bir ad deneyin.';

  @override
  String get nightNoOffset => 'Ofset yok';

  @override
  String get nightManualSchedule => 'Özel program';

  @override
  String get nightChooseCity => 'Şehir seç';

  @override
  String get nightPermissionUnknown => 'Yer paylaşımı izin durumu bilinmiyor';

  @override
  String get nightNextEnd => 'Sonraki son';

  @override
  String get nightTemporaryOff => 'Karartma geçici olarak kapalı';

  @override
  String get nightCitySearchFailed =>
      'Şehirler aranamadı. İnternet bağlantınızı kontrol edin.';

  @override
  String get nightSolarAttribution =>
      'Gün doğumu ve gün batımı saatleri Sunrise-Sunset.org üzerinden alınır, gerekirse GeoNames kullanılır. İnternet yoksa cihaz eksik saatleri hesaplar.';

  @override
  String get nightTemporaryOn => 'Karartma geçici olarak açık';

  @override
  String get homeScreen => 'Ana ekran';

  @override
  String get appearanceSettings => 'Görünüm';

  @override
  String get generalSettings => 'Gelişmiş';

  @override
  String get advancedSettings => 'Gelişmiş';

  @override
  String get controlAndStartup => 'Başlatıcı ve cihaz denetimleri';

  @override
  String get sectionsAndOrder => 'Bölümler ve sipariş';

  @override
  String get topPanel => 'Üst panel';

  @override
  String get tileStyle => 'Döşeme stili';

  @override
  String get tilesAndLabels => 'Döşemeler ve etiketler';

  @override
  String get highlightAndAnimation => 'Vurgulama ve animasyon';

  @override
  String get androidTvSettings => 'Android TV ayarları';

  @override
  String get weatherSettings => 'Hava durumu ayarları';

  @override
  String get showHighlightOutline => 'Vurgu ana hatlarını göster';

  @override
  String get resetTilesAndPanel => 'Döşeme ve panel ayarlarını sıfırlayın';

  @override
  String get resetTilesAndPanelHint =>
      'Ek döşeme, etiket, vurgulama ve üst panel parametreleri sıfırlansın mı? Duvar kağıdı, vurgu rengi, döşeme stili ve etiket görünürlüğü korunur.';

  @override
  String get panelAppearanceSettings => 'Üst panel görünümü';

  @override
  String get panelSharedHint => 'Döşeme ayarlarında görünümü değiştirin.';

  @override
  String get effectsCompatibilityHint =>
      'Ek görünüm: ana hat her zaman görünürdür ve darbe yapmaz. Boyutsal stilin eski bir taslağı yoktur; klasik nabız atmıyor. Yoğunluk ölçeği ve gölgeyi etkiler; ölçeklendirme alanla sınırlıdır.';

  @override
  String get sizeAndLayout => 'Boyut ve düzen';

  @override
  String get labelsGroup => 'Etiketler';

  @override
  String get surfaceGroup => 'Yüzey';

  @override
  String get clockAndDateGroup => 'Saat ve tarih';

  @override
  String get networkAndTrafficGroup => 'Ağ ve trafik';

  @override
  String get buttonsGroup => 'Düğmeler';

  @override
  String get notificationAppsHint =>
      'Bildirimleri engellenecek uygulamaları seçin. Açık anahtar bildirimlerin engellendiğini gösterir. Liste alfabetik sırada kalır.';

  @override
  String get notificationPanelLink => 'Üst panel görünümü';

  @override
  String get overlayAccessAdb => 'Diğer uygulamaların üzerinde görüntüle (ADB)';

  @override
  String get tileStyleModern => 'Çağdaş';

  @override
  String get tileStyleVolume => 'boyutlu';

  @override
  String get showTime => 'Zamanı göster';

  @override
  String get showDate => 'Tarihi göster';

  @override
  String get showWeather => 'Hava durumunu göster';

  @override
  String get showNetwork => 'Ağ durumunu göster';

  @override
  String get showTraffic => 'Trafiği göster';

  @override
  String get scheduledBrightness => 'Zamanlanmış parlaklık';

  @override
  String get followTileStyle => 'Stili takip et';

  @override
  String get androidTvSettingsHint => 'Cihazın sistem ayarlarını açın';

  @override
  String get autoHideTopPanel => 'Paneli otomatik olarak gizle';

  @override
  String get showSectionTitles => 'Bölüm başlıklarını göster';

  @override
  String get usageDaily => 'Günlük';

  @override
  String get usageWeekly => 'Haftalık';

  @override
  String get usageMonthly => 'Aylık';

  @override
  String get onlineWallpaperAddress => 'Resim adresi (HTTPS)';

  @override
  String get watchNextAppLimits => 'Uygulama başına sınırlar';

  @override
  String get watchNextAppLimitsHint =>
      'Kaynak limitleri genel limitten önce uygulanır. Sınırsız yalnızca genel sınırı korur; gizli içerik gizli kalır.';

  @override
  String get rememberCategoryFocus => 'Son odaklanılan kartı hatırla';

  @override
  String get automaticBackups => 'Ayarları yedekleme ve eşitleme';

  @override
  String get automaticBackupsHint =>
      'Başlatıcı etkinken ayarların, duvar kağıtlarının ve bannerların günlük kopyaları. Kaçırılan bir kopya, başlatıcıya döndükten sonra çalıştırılır. Toplamda en fazla 256 MiB olmak üzere bu cihazda özel olarak depolanır; uygulamayı veya verilerini kaldırmak onları siler. Harici bir yedek de bulundurun.';

  @override
  String get automaticBackupsEnabled => 'Günlük otomatik yedekleme';

  @override
  String get automaticBackupsKeep => 'Saklanacak kopyalar';

  @override
  String get automaticBackupCreateNow =>
      'Şimdi bir geri yükleme noktası oluşturun';

  @override
  String get automaticBackupFailed =>
      'Yedekleme işlemi başarısız oldu. Boş alanı kontrol edip tekrar deneyin.';

  @override
  String get restorePoints => 'Noktaları geri yükle';

  @override
  String get noRestorePoints => 'Henüz geri yükleme noktası yok';

  @override
  String get updatePrereleases => 'Ön sürümlere güncelle';

  @override
  String get topPanelObjectsTitle => 'Üst panel öğeleri';

  @override
  String get quickPanelObjectsTitle => 'Hızlı ayar öğeleri';

  @override
  String get topPanelObjects => 'Öğeler ve sıralama';

  @override
  String get panelTextBackground => 'Metin ve düğme arka planı';

  @override
  String get panelTextBackgroundColor => 'Metin ve düğme arka plan rengi';

  @override
  String get panelTextColor => 'Metin ve düğme rengi';

  @override
  String get panelTextSize => 'Metin ve düğme boyutu';

  @override
  String get panelHeight => 'Panel yüksekliği';

  @override
  String get panelFont => 'Metin yazı tipi';

  @override
  String get fontSans => 'Sans serif';

  @override
  String get fontSerif => 'Serif';

  @override
  String get fontMono => 'Tek uzay';

  @override
  String get fontCondensed => 'Yoğunlaştırılmış';

  @override
  String get trafficPermissionGranted =>
      'Trafik istatistiklerine erişim izni verildi';

  @override
  String get background => 'Arkaplan';

  @override
  String get backgroundParameters => 'Kaynak ayarları';

  @override
  String get resetAppearanceHint =>
      'Arka plan, vurgu, döşemeler, etiketler, vurgulama ve animasyon sıfırlansın mı?';

  @override
  String get wallpaperDimming => 'Karartma gücü';

  @override
  String get wallpaperPlacement => 'Yerleştirme';

  @override
  String get wallpaperVideoPlayer => 'Video oynatıcı';

  @override
  String get wallpaperDisplay => 'Duvar kağıdı ekranı';

  @override
  String get wallpaperContain => 'Resmin tamamını göster';

  @override
  String get wallpaperBlurred => 'Bulanık kopyanın üzerinde';

  @override
  String get wallpaperCover => 'Ekranı doldur';

  @override
  String get wallpaperBrightness => 'Duvar kağıdı parlaklığı';

  @override
  String get wallpaperSaturation => 'Doygunluk';

  @override
  String get categoryPadding => 'Kategori dolgusu';

  @override
  String get categoryLight => 'Işık';

  @override
  String get categoryBlue => 'Mavi';

  @override
  String get categoryPurple => 'Mor';

  @override
  String get categoryAllRows => 'Hepsi';

  @override
  String get categoryTeal => 'turkuaz';

  @override
  String get categoryMaxRows => 'Görünür ızgara satırları';

  @override
  String get categoryDark => 'Karanlık';

  @override
  String get categoryAppearance => 'Kategori görünümü';

  @override
  String get categoryBackground => 'Kategori arka planı';

  @override
  String get categoryTransparent => 'Şeffaf';

  @override
  String get slideshowInterval => 'Aralığı değiştir';

  @override
  String get slideshowFolderSelected => 'Klasör erişimi bu cihaza kaydedildi.';

  @override
  String get slideshowRandom => 'Rastgele sıra';

  @override
  String get wallpaperSlideshow => 'Klasör slayt gösterisi';

  @override
  String get slideshowNext => 'Sonraki resim';

  @override
  String get slideshowFolderRequired =>
      'Slayt gösterisini başlatmak için bir klasör seçin.';

  @override
  String get slideshowHint =>
      '1.000\'e kadar görüntü ve 4.000\'e kadar klasör girişi; 8 MiB\'ye kadar dosyalar. Bozuk dosyalar atlanır ve son iyi görüntü korunur. Değişiklikler arka planda durur. Başka bir cihaza geri yükledikten sonra klasörü tekrar seçin.';

  @override
  String get slideshowSeconds => 's';

  @override
  String get slideshowError =>
      'Resimler okunamıyor. Geçerli görseller içeren erişilebilir bir klasör seçin.';

  @override
  String get slideshowFolder => 'Klasör seç';

  @override
  String get slideshowRecursive => 'Alt klasörleri dahil et';

  @override
  String get weatherSourceKeyRequired =>
      'Bu hava durumu kaynağı için bir API anahtarı ekleyin.';

  @override
  String get weatherOpenWeatherCredit =>
      'Hava Durumu: OpenWeather (openweathermap.org). Günlük değerler mevcut üç saatlik tahmin dönemlerini özetler.';

  @override
  String get weatherOpenWeatherHint =>
      'Mevcut Hava Durumu ve 5 günlük / 3 saatlik Tahmin için anahtarınızı kullanın. Her güncelleme iki istekte bulunur; erişim ve sınırlar planınıza bağlıdır.';

  @override
  String get weatherOpenWeatherKey => 'OpenWeather API anahtarı';

  @override
  String get mediaPause => 'Duraklat';

  @override
  String get showNowPlaying => 'Şimdi Ana Sayfada oynatıldığını göster';

  @override
  String get nowPlayingAccessHint =>
      'Medya kontrolleri CuteLauncher için bildirim erişimi gerektirir. Yalnızca oynatıcı tarafından sağlanan eylemler gösterilir.';

  @override
  String get nowPlaying => 'Şimdi oynatılıyor';

  @override
  String get mediaNext => 'Sonraki parça';

  @override
  String get mediaPlay => 'Devam et';

  @override
  String get mediaControlError =>
      'Oyuncu müsait değil veya bu işlemi kabul etmedi.';

  @override
  String get nightUsageAccess => 'Kullanım erişimine izin ver';

  @override
  String get nightExcludedAppsHint =>
      'Seçilen uygulamalarda yer paylaşımı ve planlanmış TCL filtresi duraklatılır. Kullanım erişimi gereklidir; bu olmadan istisnalar uygulanamaz.';

  @override
  String get nightExcludedApps => 'Hariç tutulan uygulamalar';

  @override
  String get adbPairPort => 'Eşleştirme bağlantı noktası';

  @override
  String get adbPairOverlayHint =>
      'Kablosuz hata ayıklamayı açın ve eşleştirme koduyla eşleştirin. Sistem kodu iletişim kutusunu açık tutun. Bu form 30 saniye sonra aktif hale gelir. Her iki bağlantı noktasını ve Android tarafından gösterilen kodu girin.';

  @override
  String get adbOverlaySettings =>
      'Kontrolü 30 saniyeliğine Ayarlar\'a döndürün';

  @override
  String get adbTlsHint =>
      'Geliştirici seçeneklerinde Kablosuz hata ayıklamayı kullanın. Eşleştirme ve bağlantının farklı bağlantı noktaları vardır. Ürün yazılımınızda eşleştirme kodu ekranı yoksa veya yer paylaşımlı pencereleri engelliyorsa, bunun yerine TCP / RSA\'yı kullanın. Tüm bağlantılar bu cihazda yerel kalır.';

  @override
  String get adbPaired =>
      'Eşleştirildi. Kablosuz hata ayıklama bağlantı noktasını kullanarak bağlantıyı kontrol edin.';

  @override
  String get adbTransport => 'Bağlantı yöntemi';

  @override
  String get adbPairCode => 'Altı haneli kod';

  @override
  String get adbOverlayRequired =>
      'Ayarlar üzerinden kod girişi, diğer uygulamaların üzerinde görüntülenme izni gerektirir.';

  @override
  String get adbOverlayPermission =>
      'Diğer uygulamaların üzerinde görüntülenmeye izin ver';

  @override
  String get adbTlsUnsupported =>
      'Bu ürün yazılımı gerekli Ayarlar ekranını veya eşleştirme katmanını açamıyor. TCP / RSA\'yı kullanın.';

  @override
  String get adbConnectPort => 'Bağlantı noktası';

  @override
  String get adbTls => 'TLS / eşleştirme kodu';

  @override
  String get adbTcp => 'TCP/RSA';

  @override
  String get adbPairingFailed =>
      'Eşleştirme başarısız oldu. Kodu ve eşleştirme bağlantı noktasını kontrol edin, Android kod iletişim kutusunu açık tutun ve tekrar deneyin.';

  @override
  String get adbTlsDisabled =>
      'Kablosuz hata ayıklama devre dışı veya durumu kullanılamıyor. Geliştirici seçeneklerinde etkinleştirin.';

  @override
  String get adbPairOverlay => 'Ayarlar\'a eşleştirme kodunu girin';

  @override
  String get adbPair => 'Çift';

  @override
  String get adbDeveloperSettings => 'Geliştirici seçeneklerini aç';

  @override
  String get adbTwoWindowsHint =>
      'Bu ürün yazılımı iki pencereyi destekliyorsa, CuteLauncher\'nin yanındaki sistem eşleştirme iletişim kutusunu açık tutun ve kodunu buraya girin. Doğrudan eşleştirme yalnızca her iki pencere de açıkken kullanılabilir.';

  @override
  String get adbTwoWindows => 'Ayarları ikinci bir pencerede açın';

  @override
  String get autoLaunchBoot => 'Cihaz açıldıktan sonra';

  @override
  String get autoLaunchOff => 'Devre dışı';

  @override
  String get autoLaunchTitle => 'Otomatik başlatma';

  @override
  String get autoLaunchDelay => 'Başlatma gecikmesi';

  @override
  String get autoLaunchHdmi => 'Seçilen bir HDMI girişine geçiş yap';

  @override
  String get autoLaunchWake => 'Uyandıktan sonra';

  @override
  String get autoLaunchHint =>
      'cihaz başlatıldıktan veya uyandırıldıktan sonra açılacak bir uygulamayı veya HDMI girişini seçin. Olayı ve gecikmeyi aşağıda ayarlayın. Android, CuteLauncher\'yi gösterdiğinde eylem bir kez çalıştırılır. Herhangi bir uzaktan giriş veya ana ekrandan ayrılma, beklemeyi iptal eder. HDMI girişlerini daha sonra serbestçe değiştirebilirsiniz. CuteLauncher\'yi varsayılan başlatıcı olarak ayarlayın veya gerekirse Başlatma sırasında başlat seçeneğini etkinleştirin. Uyanıklık tespiti CuteLauncher\'nin çalışmaya devam etmesini gerektirir.';

  @override
  String autoLaunchSeconds(int seconds) {
    return '$seconds saniye';
  }

  @override
  String get autoLaunchApp => 'Seçilen bir uygulamayı aç';

  @override
  String get autoLaunchTarget => 'Hedefi başlat';

  @override
  String get autoLaunchUnavailable =>
      'Hedef kullanılamıyor veya ürün yazılımı bu eyleme izin vermiyor.';

  @override
  String get autoLaunchCancelled => 'Gecikmeli başlatma iptal edildi.';

  @override
  String get syncTitle => 'Değişim ayarları';

  @override
  String get syncHint =>
      'Bir ayar dosyasını kaydedin, başka bir cihaza aktarın ve orada açın. Her iki cihazı da güncel hale getirmek için dosyayı geri değiştirin. Arayüz, döşeme stili ve ekran tercihleri ​​paylaşılır. Uygulamalar, bölümler, duvar kağıdı dosyaları, izinler, HOME, başlatma kuralları ve sırlar bu cihazda kalır. Bu manuel değişimdir; hiçbir hesap veya arka plan ağ bağlantısı kullanılmaz.';

  @override
  String get syncExport => 'Değişiklikleri bir dosyaya kaydetme';

  @override
  String get syncImport => 'Değişiklikleri başka bir cihazdan açma';

  @override
  String get syncSaved => 'Ayarlar değişim dosyası kaydedildi.';

  @override
  String get syncFailed =>
      'Ayarlar değiştirilemiyor. Kısmi ithalat yapılmaz. İnceleme sırasında ayarlar değiştiyse dosyayı kontrol edin veya tekrar açın.';

  @override
  String get syncPreviewHint =>
      'Uygulamadan önce değişiklikleri inceleyin. Çakışmalarda bu cihazı veya dosyayı seçmek için her satırı seçin. Bu cihazın tutulması başlangıçta seçilir. İptal, ayarları değiştirmeden bırakır.';

  @override
  String get syncNoChanges =>
      'Yeni ayar yok. Paylaşılan geçmişi onaylamak için başvurun.';

  @override
  String syncLocalValue(String value) {
    return 'Bu cihaz: $value';
  }

  @override
  String syncFileValue(String value) {
    return 'Dosyadan: $value';
  }

  @override
  String get syncKeepLocal => 'Çakışma: Bu cihazı koruyun';

  @override
  String get syncUseFile => 'Çakışma: dosyayı kullan';

  @override
  String get syncApply => 'İncelenen değişiklikleri uygula';

  @override
  String get syncApplied =>
      'Ayarlar değiştirildi. Sonucu geri göndermek için yeni bir dosya kaydedin.';

  @override
  String syncStyleParameters(int count) {
    return 'Özel stil: $count parametre (farklar aşağıda)';
  }

  @override
  String get cloudBackups => 'Bulut yedeklemeleri';

  @override
  String get cloudHelp =>
      'WebDAV / Nextcloud. Mevcut bir klasörün HTTPS adresini ve bir uygulama şifresini girin. Transferler manueldir; bu klasör en son kopyayı saklar.';

  @override
  String get cloudUrl => 'Klasör HTTPS adresi';

  @override
  String get cloudUser => 'Kullanıcı adı';

  @override
  String get cloudPassword => 'Uygulama şifresi';

  @override
  String get cloudConnect => 'Hesabı kontrol edin ve kaydedin';

  @override
  String get cloudCheck => 'Bağlantıyı kontrol edin';

  @override
  String get cloudDisconnect => 'Hesabın bağlantısını kes';

  @override
  String get cloudDisconnectConfirm =>
      'Bu hesap cihazdan kaldırılsın mı? Buluttaki kopyalar kalacaktır.';

  @override
  String get cloudUpload => 'Bir kopyasını buluta kaydet';

  @override
  String get cloudDownload => 'Buluttan geri yükleme';

  @override
  String get cloudUploadConfirm =>
      'Bu klasördeki sevimlilauncher_backup.json geçerli ayarlar ve verilerle değiştirilsin mi?';

  @override
  String get cloudSuccess => 'Bitti';

  @override
  String get cloudConfigurationError =>
      'HTTPS klasör adresini, kullanıcı adını ve uygulama şifresini kontrol edin.';

  @override
  String get cloudAuthorizationError =>
      'Erişim reddedildi. Hesap ve klasör izinlerinizi kontrol edin.';

  @override
  String get cloudMissingError => 'Klasör veya yedekleme bulunamadı.';

  @override
  String get cloudUnsupportedError =>
      'Bu adres gerekli WebDAV işlemlerini desteklemiyor. Yönlendirmelere uyulmuyor; son klasör adresini girin.';

  @override
  String get cloudNetworkError =>
      'Bağlantı başarısız oldu veya zaman aşımına uğradı. Ağ kullanılabilir olduğunda tekrar deneyin.';

  @override
  String get cloudFailed =>
      'Yedekleme işlemi tamamlanamadı. Depolama erişimini kontrol edin ve tekrar deneyin.';

  @override
  String get cloudStorageError =>
      'Hesap depolama alanı kullanılamıyor. Hesabın bağlantısını kesin ve yeniden yapılandırın.';

  @override
  String get adbPermissionChecking => 'Erişim kontrol ediliyor…';

  @override
  String get adbPermissionConnected => 'ADB bağlandı · izin ver';

  @override
  String get adbPermissionDisconnected =>
      'ADB bağlantısı kesildi · bağlantıyı kurun';

  @override
  String get adbSetupIntro =>
      'Cihazın geliştirici ayarlarında hata ayıklamayı ve ağ ADB\'yi etkinleştirin, ardından CuteLauncher\'ye güvenin. Tüm ADB eylemlerinin riski size aittir.';

  @override
  String get adbOpenConnectionSettings => 'ADB bağlantı ayarlarını aç';

  @override
  String get adbConnectionBlock => 'ADB bağlantısı';

  @override
  String get adbNotChecked => 'Bağlantı kontrol edilmedi';

  @override
  String get adbApplied => 'Zaten uygulandı';

  @override
  String get adbNotApplied => 'Henüz uygulanmadı';

  @override
  String get adbDefaultBlock => 'Varsayılan başlatıcı';

  @override
  String get adbSystemDefault => 'Sistem varsayılan başlatıcı ayarını aç';

  @override
  String get adbAssignDefault =>
      'CuteLauncher\'yi ADB aracılığıyla varsayılan başlatıcı olarak ayarlayın';

  @override
  String get adbRestoreDefault =>
      'Önceki varsayılan başlatıcıyı ADB aracılığıyla geri yükleyin';

  @override
  String get adbDefaultHint =>
      'Sistem menüsü varsayılan başlatıcıyı ayarlayamıyorsa ADB\'yi kullanın.';

  @override
  String get adbBuiltinHint =>
      'Yerleşik başlatıcıyı devre dışı bırakırsanız uzaktan kumandadaki bazı düğmeler ve üreticiye özgü cihaz menüleri çalışmayabilir. Bu değişikliği geri almak için yerleşik başlatıcıyı yeniden etkinleştirin.';

  @override
  String get adbHomeBlock => 'Ana sayfa düğmesi ve başlatma';

  @override
  String get adbEnableService =>
      'CuteLauncher erişilebilirlik hizmetini ADB aracılığıyla etkinleştirin';

  @override
  String get adbHomeOverride => 'Ana Sayfa düğmesini geçersiz kıl';

  @override
  String get adbHomeOptional =>
      'Yerleşik başlatıcı devre dışı bırakılırsa Ana Sayfa\'nın geçersiz kılınması ve cihaz başlatıldığında başlatılması isteğe bağlıdır.';

  @override
  String get adbEnableBuiltin =>
      'ADB aracılığıyla yerleşik başlatıcıyı etkinleştirin';

  @override
  String get adbDisableBuiltin =>
      'ADB aracılığıyla yerleşik başlatıcıyı devre dışı bırakın';

  @override
  String get adbNoBuiltin =>
      'Yerleşik Google TV / Android TV başlatıcısı bulunamadı.';

  @override
  String get adbChanged =>
      'Devlet değişti. Bağlantıyı kontrol edin ve işlemi tekrar onaylayın.';

  @override
  String get adbEffectHome =>
      'CuteLauncher, Android\'den kendisini varsayılan başlatıcı olarak ayarlamasını isteyecek ve sonucu kontrol edecek. Mevcut başlatıcı geri yükleme için kaydedilecek.';

  @override
  String get adbEffectRestore =>
      'Önceki başlatıcı etkinleştirilecek ve varsayılan hale getirilecek. Mevcut değilse veya kaydedilmemişse mevcut ilk başlatıcı seçilir. Bu, Ana Sayfa Düğmesi Düzeltmeyi devre dışı bırakmaz.';

  @override
  String get adbEffectDisable =>
      'Yerleşik başlatıcı uygulaması Android kullanıcısı için devre dışı bırakılacaktır. Üreticiye özgü menüler ve düğmeleri çalışmayı durdurabilir. Uygulama kaldırılmıyor.';

  @override
  String get adbRecoveryHomeDisable =>
      'CuteLauncher\'nin varsayılan başlatıcı olabilmesi için, kurtarma ana ekranı da dahil olmak üzere Google TV kurulum sihirbazının tamamı da devre dışı bırakılacaktır. Kurulum sihirbazı özellikleri restorasyona kadar kullanılamayacaktır. Her iki paketin orijinal durumları geri yükleme için kaydedilecektir.';

  @override
  String get adbRecoveryHomeRestore =>
      'Google TV kurulum sihirbazı da kayıtlı durumuna geri dönecektir.';

  @override
  String get adbDisableHomeUnavailable =>
      'Başka bir ana ekranın önceliği daha yüksektir. Bu başlatıcı tarafından güvenli bir şekilde devre dışı bırakılamaz.';

  @override
  String get adbEffectEnable =>
      'Yerleşik başlatıcı kayıtlı durumuna geri yüklenecek veya herhangi bir durum kaydedilmemişse etkinleştirilecektir. Sistem onu ​​tekrar varsayılan başlatıcı olarak seçebilir.';

  @override
  String get adbEffectAccessibility =>
      'CuteLauncher erişilebilirlik hizmeti etkinleştirilecektir. Ev etkinliklerini alabilir; müdahale ayrı bir anahtarla kontrol edilir. Diğer hizmetler korunur.';

  @override
  String get adbEffectAccessibilityRestore =>
      'CuteLauncher hizmeti, ADB erişimi verilmeden önceki durumuna geri dönecektir. Diğer erişilebilirlik hizmetleri korunur.';

  @override
  String get adbEffectOverlay =>
      'CuteLauncher\'nin gece filtresi de dahil olmak üzere diğer uygulamaların üzerinde pencereleri görüntülemesine izin verilecek.';

  @override
  String get adbEffectNotifications =>
      'CuteLauncher, kendi dinleyici hizmeti aracılığıyla bildirim erişimi alacaktır.';

  @override
  String get adbEffectWatchNext =>
      'CuteLauncher, İzlemeye devam etme verilerine erişim elde edecek.';

  @override
  String get adbEffectUsage =>
      'CuteLauncher, trafik ve ön plandaki uygulama tespiti için kullanım istatistikleri erişimine sahip olacaktır.';

  @override
  String get adbEffectWriteSettings =>
      'CuteLauncher\'nin sistem parlaklık ayarlarını değiştirmesine izin verilecek.';

  @override
  String get adbNoAvailableLauncher =>
      'Yüklü başka başlatıcı bulunamadı. Restorasyon kullanılamıyor.';

  @override
  String get adbUnsupported =>
      'Bu cihazda kullanılamıyor: desteklenen ADB komutu yok.';

  @override
  String get adbHomeUnchanged =>
      'Android mevcut başlatıcıyı korudu. Ana ekran düğmesiyle CuteLauncher\'ı açmak için Home Button Fix\'i ayarlayın.';

  @override
  String get nightBatteryExempt => 'CuteLauncher optimizasyondan muaftır';

  @override
  String get nightBatteryHint =>
      'Programın arka planda çalışmasına yardımcı olabilir. İşlemin bekleme modunda hayatta kalacağını garanti etmez.';

  @override
  String get nightBatteryOptimized => 'CuteLauncher optimizasyona tabidir';

  @override
  String get nightBatteryTitle => 'Pil optimizasyonu';

  @override
  String get nightBatteryUnavailable =>
      'Bu ürün yazılımında sistem ayarları kullanılamıyor veya erişim reddedildi.';

  @override
  String get nightBatteryUnknown => 'Muafiyet durumu bilinmiyor';

  @override
  String get nightBatteryOpenApps => 'Uygulama ayarlarını aç';

  @override
  String get nightBatteryGuide =>
      '1. Uygulama ayarlarında Özel uygulama erişimini açın.\n2. Pil optimizasyonunu (bazen Enerji tasarrufu) seçin.\n3. CuteLauncher\'yi bulun; gerekiyorsa Tüm uygulamalar\'ı seçin.\n4. Optimizasyonu devre dışı bırakın veya Sınırsız\'ı seçin.\nMenü adları ve kullanılabilirliği cihaz donanım yazılımına bağlıdır.';

  @override
  String get updateNotifications => 'Güncelleme bildirimlerini göster';

  @override
  String get diagnosticsSave => 'Raporu dosyaya kaydet';

  @override
  String get diagnosticsSaved => 'Rapor kaydedildi';

  @override
  String get diagnosticsSaveFailed =>
      'Rapor kaydedilemedi. Dosya yöneticisini ve hedef klasörü kontrol edin.';

  @override
  String get memoryCacheSize => 'Görüntü önbellek boyutu';

  @override
  String get memoryProcess => 'Uygulama belleği';

  @override
  String get memoryImages => 'Görüntü önbellekleri';

  @override
  String get diagnosticsExportOpened =>
      'Dosya yöneticisinde bir klasör seçin ve raporu kaydedin.';

  @override
  String get adbDisableService =>
      'CuteLauncher erişilebilirlik hizmetini ADB aracılığıyla devre dışı bırakın';

  @override
  String get adbDefaultSettings => 'Varsayılan başlatıcı ayarları';

  @override
  String get adbHomeSettings => 'Ana sayfa düğmesi ayarları';

  @override
  String get adbAccessibilitySettings => 'Erişilebilirlik ayarlarını aç';

  @override
  String get adbAccessibilityGuide =>
      'Android ayarlarında CuteLauncher hizmetini etkinleştirip başlatıcıya dönün.';

  @override
  String get adbEffectAccessibilityDisable =>
      'CuteLauncher hizmeti devre dışı bırakılacak. Eve müdahale durdurulacak. Diğer erişilebilirlik hizmetleri korunur.';

  @override
  String get backupAutoEnabled => 'Otomatik yedekleme';

  @override
  String get backupClientId => 'Müşteri Kimliği';

  @override
  String get backupClientSecret => 'Müşteri Sırrı';

  @override
  String get backupCloudImportConfirm =>
      'Tüm yerel ayarlar, kategoriler ve görseller bulut verileriyle değiştirilecek. Devam etmek?';

  @override
  String get backupConfigured => 'Yapılandırılmış';

  @override
  String get backupConfigureConnection => 'Bağlantıyı yapılandır';

  @override
  String get backupCheckingConnection => 'Bağlantı kontrol ediliyor…';

  @override
  String get backupConnectionVerified => 'Bağlantı kontrolü başarılı';

  @override
  String get backupConnectionCheckFailed => 'Bağlantı kontrol edilemedi.';

  @override
  String get backupConnection => 'Bağlantı ayarları';

  @override
  String get backupCreated => 'Oluşturuldu';

  @override
  String get backupDaily => 'Günlük';

  @override
  String get backupDriveHelp =>
      '“Google Drive bağla” seçeneğini seçin ve telefonunuzdaki kodu onaylayın. Yedeklemeler, Google Drive\'deki CuteLauncher klasöründe görünür; bunları indirebilir veya silebilirsiniz. Uygulama içi geri yükleme için dosya adlarını değiştirmeden tutun. Gizli yedeklemelerden yükseltme yaptıktan sonra yeniden bağlanın; eski yedeklemeler otomatik olarak taşınmaz.';

  @override
  String get backupFrequency => 'Yedekleme sıklığı';

  @override
  String get backupHourly => 'Saatlik';

  @override
  String get backupLocal => 'Yerel kopyalar';

  @override
  String get backupMinutes => 'dk.';

  @override
  String get backupMode => 'Mod';

  @override
  String get backupNever => 'Henüz yedekleme yok';

  @override
  String get backupNotConfigured => 'Yapılandırılmadı';

  @override
  String get backupOptions => 'Yedekleme seçenekleri';

  @override
  String get backupSaveMode => 'Otomatik yedekleme';

  @override
  String get backupScope => 'Cihazlar arasında yedekleme';

  @override
  String get backupSyncScope => 'Cihazlar arasında senkronizasyon';

  @override
  String get backupSeparate => 'Her cihaz için ayrı';

  @override
  String get backupShared => 'Tüm cihazlar için aynı ayarlar';

  @override
  String get backupStorage => 'Depolama';

  @override
  String get backupSyncHelp =>
      'Verileri indirin ve değişiklikleri yükleyin. Son değişiklik çatışmaları kazanır. Cihazların saatleri doğru olmalıdır. Başlatıcı açıkken senkronizasyon çalışır.';

  @override
  String get backupSyncLimit => 'Şundan daha sık kontrol etmeyin:';

  @override
  String get backupSyncMode => 'Ayarları eşitleme';

  @override
  String get backupSyncOptions => 'Senkronizasyon seçenekleri';

  @override
  String get backupTime => 'Yedekleme süresi';

  @override
  String get backupWeekday => 'Haftanın günü';

  @override
  String get backupWeekly => 'Haftalık';

  @override
  String get backupGoogleDrive => 'Google Drive';

  @override
  String get backupLocalHelp =>
      'Yerel kopyalar uygulama veya verileriyle birlikte silinir. Bir kopyasını da cihazın dışında saklayın.';

  @override
  String get panelObjectOrder => 'Nesne sırası';

  @override
  String get panelInformationGroup => 'Bilgi';

  @override
  String get panelOrderHint =>
      '◄ / ► taşımayı başlatır veya bitirir; ▲ / ▼ sıralamayı değiştirir ve grup sınırında diğer tarafa taşır; OK / Geri bitirir.';

  @override
  String get panelTextBackgroundTransparency =>
      'Metin ve düğme arka planı şeffaflığı';

  @override
  String get weatherCityHint =>
      'Şehir adını İngilizce olarak girin, örneğin Moskova.';

  @override
  String get weatherCityNotFound =>
      'Şehir belirlenemedi. Konum ayarlarından şehri seçin.';

  @override
  String get weatherLocationAutomatic => 'Otomatik olarak al';

  @override
  String get weatherLocationAutomaticHint =>
      'Cihaz koordinatlarını alın. Konum izni gereklidir.';

  @override
  String get weatherLocationManual => 'Manuel olarak girin';

  @override
  String get manualLocationInput => 'Giriş yöntemi';

  @override
  String get manualLocationCity => 'Şehir';

  @override
  String get manualLocationCoordinates => 'Koordinatlar';

  @override
  String get weatherLocationPermissionDenied =>
      'Android ayarlarında konum erişimine izin verin ve tekrar deneyin.';

  @override
  String get weatherLocationUnavailable =>
      'Koordinatlar alınamadı. Android konum ayarlarını kontrol edin veya manuel olarak bir şehir girin.';

  @override
  String get nightFilterSettings => 'Filtre ayarları';

  @override
  String get nightScheduleMenu => 'Program';

  @override
  String get nightScheduleInactive => 'Program kapalı';

  @override
  String get nightLocation => 'Konum';

  @override
  String get nightLocationAutomatic => 'Otomatik olarak al';

  @override
  String get nightLocationManual => 'Manuel olarak girin';

  @override
  String get nightLocationFailed =>
      'Konum kullanılamıyor. İzin ve sistem konumu ayarlarını kontrol edin.';

  @override
  String get nightCitySearchHint =>
      'Şehir adını girin. Virgülden sonra bölge veya ülke ekleyebilirsiniz.';

  @override
  String get nightOverlayBrief =>
      'Filtrenin diğer uygulamaların üzerinde görünmesine izin verir.';

  @override
  String get weatherGetLocation => 'Konumu al';

  @override
  String get backupLastCreated => 'Son yedekleme oluşturuldu:';

  @override
  String get backupManagement => 'Yedeklemeleri yönet';

  @override
  String get backupCopyList => 'Yedekleme listesi';

  @override
  String get backupRefreshCopyList => 'Yedekleme listesini yenile';

  @override
  String get backupCreateNow => 'Şimdi yeni bir yedek oluşturun';

  @override
  String get backupFolderPath => 'Yedekleme klasörü';

  @override
  String get backupPrivateFolder => 'Özel uygulama klasörü';

  @override
  String get backupRestoreCopy => 'Bu yedeği geri yükle';

  @override
  String get backupDeleteConfirm => 'Seçilen yedekleme silinsin mi?';

  @override
  String get blockedAppsGroup => 'Engellenen uygulamalar';

  @override
  String get notificationSettingsButton => 'Bildirim ayarları';

  @override
  String get hidePersistentNotificationsHint =>
      'Listede ve diğer uygulamalarda kalıcı bildirimleri gizleyin.';

  @override
  String get nightTransitionTime => 'Geçiş zamanı';

  @override
  String get brightnessSolar => 'Gece modu programını kullan';

  @override
  String get brightnessAfterSunrise => 'Güneş doğduktan sonra';

  @override
  String get brightnessAfterSunset => 'Gün batımından sonra';

  @override
  String get brightnessTransitionTime => 'Parlaklık geçiş süresi';

  @override
  String get brightnessSolarUnavailable =>
      'Gece modu programı kullanılamıyor. Saatlerini ve yerini kontrol edin.';

  @override
  String get persistentNotificationCannotDelete =>
      'Bu kalıcı bildirim silinemez. Sadece engelleyebilirsiniz.';

  @override
  String get diagnosticsCreateFailed =>
      'Tanılama raporu oluşturulamadı. Tekrar deneyin.';

  @override
  String get backupListFailed =>
      'Yedekleme listesi yüklenemedi. Seçilen depolamaya erişimi kontrol edin.';

  @override
  String get updateInstallerFailed =>
      'Güncelleme yükleyicisi açılamadı. Tekrar deneyin ve Android yükleyicinin mevcut olup olmadığını kontrol edin.';

  @override
  String get backupFolderFailed =>
      'Yedekleme klasörü seçilemedi veya kaydedilemedi. Erişilebilir bir klasör seçin ve tekrar deneyin.';

  @override
  String get updateDownloadFailed =>
      'Güncelleme indirilemedi. İnternet bağlantınızı ve kullanılabilir depolama alanınızı kontrol edin.';

  @override
  String get backupDeleteFailed =>
      'Yedekleme silinemedi. Silme izinlerini kontrol edip tekrar deneyin.';

  @override
  String get updateCheckFailed =>
      'Güncellemeler kontrol edilemedi. İnternet bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get backupCreateFailed =>
      'Yedekleme oluşturulamadı. Depolama erişimini ve kullanılabilir alanı kontrol edin.';

  @override
  String get wallpaperChangeFailed =>
      'Duvar kağıdı değiştirilemedi. Dosya erişimini kontrol edip tekrar deneyin.';

  @override
  String get backupDownloadsFolder => 'İndirilenler / CuteLauncher';

  @override
  String get backupChooseFolder => 'Dosya yöneticisinde bir klasör seçin';

  @override
  String get backupFolderPickerUnavailable =>
      'Bu cihazda klasör seçici mevcut değil. İndirilenler / CuteLauncher\'yi veya dahili uygulama klasörünü seçin.';

  @override
  String get driveConfigurationError =>
      'Google Drive kimlik bilgileri eksik veya geçersiz. TV OAuth istemcinizin İstemci Kimliğini ve İstemci Sırrını girin.';

  @override
  String get driveCodeExpired =>
      'Google Drive oturum açma işlemi zaman aşımına uğradı. Yeni bir kod almak için Hesabı kontrol et ve kaydet\'i seçin.';

  @override
  String get brightnessAfterNightStart => 'Gece vakti';

  @override
  String get brightnessAfterNightEnd => 'Gündüz';

  @override
  String get backupSyncSettings => 'Senkronize edilecek ayarlar';

  @override
  String get backupSyncHomeGroup => 'Ana ekran, bölümler ve uygulamalar';

  @override
  String get backupSyncAppearanceGroup => 'Görünüm, duvar kağıtları ve afişler';

  @override
  String get backupSyncDisplayGroup => 'Gece modu, parlaklık ve ekran koruyucu';

  @override
  String get backupSyncControlsGroup => 'Başlatıcı ve cihaz denetimleri';

  @override
  String get backupSyncGeneralGroup => 'Dil, güncellemeler ve diğer ayarlar';

  @override
  String get backupSyncGroupsHelp =>
      'Devre dışı bloklar bu cihazda kalır. Eşitlenecek blokları her cihazda ayrı seçin.';

  @override
  String get backupSyncGroupsFailed =>
      'Senkronizasyon için ayar seçimi kaydedilemedi. Tekrar deneyin.';

  @override
  String get tileLayoutMode => 'Döşeme düzeni';

  @override
  String get tileLayoutAuto => 'Döşeme boyutuna göre otomatik';

  @override
  String get tileLayoutColumns => 'Sabit sütun sayısı';

  @override
  String get tileLayoutRows => 'Sabit satır sayısı';

  @override
  String get tileRowCount => 'Satır sayısı';

  @override
  String get useGlobalTileSettings => 'Genel ayarları kullan';

  @override
  String get centerSelection => 'Seçim konumu';

  @override
  String get selectionBottom => 'Alt';

  @override
  String get selectionLower => 'Alt orta';

  @override
  String get selectionCenter => 'Merkez';

  @override
  String get selectionUpper => 'Üst orta';

  @override
  String get selectionTop => 'Üst';

  @override
  String get settingsStyle => 'Ayarlar stili';

  @override
  String get tileFocusEnlargement => 'Odak büyütme';

  @override
  String get tileFocusShadowStrength => 'Gölge gücü';

  @override
  String get tileFocusLift => 'Asansör';

  @override
  String get tileFocusLiftHeight => 'Kaldırma yüksekliği';

  @override
  String get tileFocusBorderColor => 'Kenarlık rengine odaklan';

  @override
  String get tileFocusAccentColor => 'Vurgu rengi';

  @override
  String get tileFocusDynamicColor => 'Dinamik renkler';

  @override
  String get tileSizeFromColumns =>
      'Döşeme boyutu sütun sayısı ve bölüm genişliğine göre belirlenir.';

  @override
  String get resetSectionToGlobal => 'Ayarları paylaşılan değerlere sıfırla';

  @override
  String get resetSectionToGlobalHint =>
      'Paylaşılan bölüm başlıkları, simgeler ve arka plan geri yüklensin ve dolgular sıfırlansın mı?';

  @override
  String get resetStyleSection => 'Bu bölümü sıfırla';

  @override
  String get resetStyleSectionHint =>
      'Yalnızca bu bölüm için varsayılanlar geri yüklensin mi?';

  @override
  String get notificationStyle => 'Bildirim stili';

  @override
  String get styleBackgroundColor => 'Arka plan rengi';

  @override
  String get styleTransparency => 'Arka plan şeffaflığı';

  @override
  String get styleTextSize => 'Metin boyutu';

  @override
  String get styleTextColor => 'Metin rengi';

  @override
  String get noticeSize => 'Bildirim boyutu';

  @override
  String get noticeStylePreview => 'Bildirim önizlemesi';

  @override
  String get backupSyncHomeOptions => 'Davranış ve genel seçenekler';

  @override
  String get backupSyncBackground => 'Arka plan ve özel bannerlar';

  @override
  String get backupSyncTiles => 'Döşeme, menü ve bildirim stili';

  @override
  String get backupSyncWeatherSource => 'Kaynak ve konum';

  @override
  String get backupSyncWeatherDisplay =>
      'Hava durumu ekranı ve sıcaklık birimleri';

  @override
  String get backupSyncNotificationSettings => 'Bildirim ekranı ve filtreler';

  @override
  String get backupSyncOther => 'Diğer ayarlar';

  @override
  String get tileFocusBorderStyle => 'Kenarlık stili';

  @override
  String get tileFocusOutline => 'Taslak';

  @override
  String get tileFocusGlow => 'Parıltı';

  @override
  String get tileFocusNoBorder => 'Sınır yok';

  @override
  String get tileShowFocusShadow => 'Gölgeyi göster';

  @override
  String get homeLayoutRow => 'Yatay sıra';

  @override
  String get homeLayoutRows => 'Çoklu satırlar';

  @override
  String get homeLayoutGrid => 'Izgara';

  @override
  String get homeCardCount => 'Genel olarak görünür kartlar';

  @override
  String get homeAuto => 'Otomatik';

  @override
  String get homeFree => 'Ücretsiz kaydırma';

  @override
  String get homeAnchored => 'Bağlantılı bölüm';

  @override
  String get homeScrollMode => 'Bölüm kaydırma';

  @override
  String get homeSectionPosition => 'Aktif bölüm konumu';

  @override
  String get homeLabelMode => 'Uygulama etiketleri';

  @override
  String get homeLabelNone => 'Etiket yok';

  @override
  String get homeLabelSelected => 'Yalnızca seçilen uygulama';

  @override
  String get homeLabelAll => 'Tüm uygulamalar';

  @override
  String get homeInherited => 'Devralınan değer';

  @override
  String get homeOwnReset => 'Ortak ayarları geri yükle';

  @override
  String get homeParameters => 'Ana ekran davranışı';

  @override
  String get homeSectionStyle => 'Bölüm görünümü';

  @override
  String get homeSectionGap => 'Bölümler arasındaki boşluk';

  @override
  String get homeSectionIcons => 'Bölüm simgeleri';

  @override
  String get sectionTitleIcon => 'Bölüm başlığı simgesi';

  @override
  String get sectionIconPhotos => 'Fotoğraflar';

  @override
  String get sectionIconFolder => 'Klasör';

  @override
  String get sectionIconReading => 'Okuma';

  @override
  String get sectionIconKids => 'Çocuklar için';

  @override
  String get sectionIconSmartHome => 'Akıllı ev';

  @override
  String get sectionIconTravel => 'Seyahat';

  @override
  String get sectionIconPodcasts => 'Podcast\'ler';

  @override
  String get homeInactiveTransparency => 'Etkin olmayan bölümlerin şeffaflığı';

  @override
  String get homeFadeInactiveFeeds =>
      'Şeffaflığı etkin olmayan akışlara da uygula';

  @override
  String get homeResetSection => 'Devralınan bölümün görünümünü geri yükleme';

  @override
  String get homeCalculatedSize => 'Boyut kart sayısına göre hesaplanır';

  @override
  String homeGapLimited(int gap) {
    return 'Seçilen kart sayısını korumak için aralık $gap ile sınırlıdır.';
  }

  @override
  String get homeResetLayout => 'Bölüm düzenini sıfırla';

  @override
  String homeVisibleRows(int count) {
    return 'Tamamen görünür satırlar: $count';
  }

  @override
  String get homeStylePartial =>
      'Yalnızca bu değeri devralan ve onu geçerli düzenlerinde destekleyen bölümler için geçerlidir.';

  @override
  String get homeStyleUnavailable =>
      'Geçerli bölüm ayarlarında mevcut değil. Düzeni ve yerel geçersiz kılmaları kontrol edin.';

  @override
  String get homeStyleNeedsRows =>
      'Birden çok satır veya ızgara için kullanılabilir.';

  @override
  String get homeStyleNeedsLabels =>
      'Etiketlerin boyutunu ve rengini değiştirmesini etkinleştirin.';

  @override
  String get homeStyleNeedsAllLabels =>
      'Konum yalnızca tüm kartlardaki etiketler için geçerlidir. Seçilen başlık bölümün altında kalır.';

  @override
  String get homeStyleNeedsScale => 'Büyütme odak efektini seçin.';

  @override
  String get homeStyleNeedsLift => 'Kaldırma odak efektini seçin.';

  @override
  String get homeStyleNeedsBorder =>
      'Önce bir taslağı veya parlamayı etkinleştirin.';

  @override
  String get homeStyleNeedsTitle =>
      'Simgesini göstermek için bölüm başlığını etkinleştirin.';

  @override
  String get homeStyleEconomy =>
      'Bellek tasarrufu nedeniyle devre dışı bırakıldı. Kaydedilen değer korunur.';

  @override
  String get homeStyleOpaque =>
      'Bulanıklığı görmek için döşeme arka planının şeffaflığını artırın.';

  @override
  String get homeStyleOverridden =>
      'Görünür bölümler kendi değerlerini kullanır. Bu ayarı uygulamak için bir bölümde \"Genel kullan\"ı seçin.';

  @override
  String get homeStyleIconHint =>
      'Simge boyutu, uygulama simgesine sahip kartları etkiler. TV afişleri kartı bağımsız olarak doldurur.';

  @override
  String get homeStyleShadowHint =>
      'Bellek tasarrufu, etkin olmayan kartların gölgesini 4 ile sınırlar. Odak gölgesi ayrı olarak yapılandırılır.';

  @override
  String get homeStyleTransparent =>
      'Şeffaflık %100 olduğunda döşemenin arka plan rengi görünmez. Rengi görmek için arka planın şeffaflığını azaltın.';

  @override
  String get homeStyleSingleColumn =>
      'Tek sütunlu ızgarada yatay boşluk yoktur.';

  @override
  String get homeStyleAutoOnly =>
      'Boyut yalnızca genel boyutu devralan Otomatik kart sayımına sahip bölümlerde değişir.';

  @override
  String get sleepTimerThirtySeconds => '30 saniye (test)';

  @override
  String get sleepTimer => 'Uyku zamanlayıcısı';

  @override
  String sleepTimerMinutes(int minutes) {
    return '$minutes dk.';
  }

  @override
  String sleepTimerHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours saat',
      one: '1 saat',
    );
    return '$_temp0';
  }

  @override
  String get sleepTimerHourAndHalf => '1,5 saat';

  @override
  String get sleepTimerAllowExact => 'Hassas zamanlayıcılara izin ver';

  @override
  String get sleepTimerExactRequired =>
      'Android ayarlarında hassas zamanlayıcılara izin verin, ardından tekrar bir süre seçin.';

  @override
  String get sleepTimerAccessRequired =>
      'CuteLauncher erişilebilirliğini etkinleştirin veya Ayarlar → Diğer → ADB bölümünden yerel ADB\'yi bağlayın.';

  @override
  String get sleepTimerFailed =>
      'Uyku zamanlayıcısı ayarlanamadı veya tamamlanamadı. Erişilebilirliği ve yerel ADB\'yi kontrol edin.';

  @override
  String get nightIgnoreHdmiInputs => 'HDMI girişlerini yoksay';

  @override
  String get nightIgnoreHdmiInputsHint =>
      'HDMI izlerken gece filtresini duraklatın. Kullanım erişimi gereklidir; giriş tespiti cihaz donanım yazılımına bağlıdır.';

  @override
  String get inputsSettings => 'Giriş ayarları';

  @override
  String get inputsUseCecNames => 'CEC\'deki cihaz adlarını kullanın';

  @override
  String get inputsNamesHint =>
      'Ad önceliği: CuteLauncher içindeki adınız → CEC (etkinse) → Android ayarlarındaki ad → standart giriş adı.';

  @override
  String get inputNameHint => 'Otomatik ad için boş bırakın';

  @override
  String get inputsSaveFailed => 'Giriş ayarları kaydedilemedi';

  @override
  String get inputIcon => 'Giriş simgesi';

  @override
  String get inputIconTv => 'televizyon';

  @override
  String get inputIconGame => 'Oyun konsolu';

  @override
  String get inputIconComputer => 'Bilgisayar';

  @override
  String get inputIconReceiver => 'Alıcı';

  @override
  String get inputIconDisc => 'Disk oynatıcı';

  @override
  String get inputIconStream => 'Akış cihazı';

  @override
  String get nightInputExclusions => 'Giriş hariç tutmalar';

  @override
  String get nightSelectInputs => 'Yoksayılacak girişleri seçin';

  @override
  String get nightNoInputsSelected =>
      'Hiçbir giriş seçilmedi. Filtre her girişe uygulanacaktır.';

  @override
  String get nightPictureExclusions => 'Resim modu hariç tutmaları';

  @override
  String get nightPictureExclusionsHint =>
      'Karartmayı duraklatan modları, sıcak kaplamayı ve bağlantılı TCL filtreyi seçin. Program korunur. Algılama TCL\'de doğrulandı; kullanım erişimi gerekli değildir.';

  @override
  String get nightPictureUnavailable =>
      'Geçerli resim modu bu cihaz yazılımında mevcut değildir. Seçiminiz kaydedildi; hariç tutmalar yalnızca algılama başarılı olduğunda geçerlidir.';

  @override
  String get nightPictureCurrent => 'Mevcut mod';

  @override
  String get nightPictureRefresh => 'Geçerli modu yenile';

  @override
  String get nightPictureCode => 'Mod kodu';

  @override
  String get nightPictureStandard => 'Standart';

  @override
  String get nightPictureDynamic => 'Dinamik';

  @override
  String get nightPictureMovie => 'Film';

  @override
  String get nightPictureSport => 'Spor';

  @override
  String get nightPictureIntelligent => 'Akıllı';

  @override
  String get nightPictureBright => 'Parlak (Dolby Vision)';

  @override
  String get nightPictureOrdinary => 'Standart';

  @override
  String get systemApplications => 'Sistem uygulamaları';

  @override
  String get removeFromCategory => 'Kategoriden kaldır';

  @override
  String get noRemovableCategories =>
      'Bu uygulama hiçbir bölüme elle eklenmemiş. Standart otomatik bölümlerden (Tümü, TV, TV dışı) kaldırılamaz; Gizle seçeneğini kullanın. Favoriler elle düzenlenebilir.';

  @override
  String get remoteButtonsTitle => 'Kumanda tuşlarını yeniden eşleme';

  @override
  String get remoteButtonsStart => 'Tuşları kontrol et (120 sn)';

  @override
  String get remoteButtonsStop => 'Kontrolü durdur';

  @override
  String get remoteButtonsControlsHint =>
      'Testi başlatın, ardından herhangi bir menüde veya açık uygulamada düğmelere basın. Buradan durdurun veya 120 saniye bekleyin.';

  @override
  String get remoteButtonsHint =>
      'Testten sonra rapor gösterilen yola kaydedilir ve önceki raporun yerini alır. ADB ile kopyalayın: adb pull <path>. Bazı sistem ve üretici düğmeleri hizmete iletilmeyebilir.';

  @override
  String get remoteButtonsEmpty =>
      'Henüz olay yok. Bir tuş uygulama açarsa sonucu görmek için buraya dönün.';

  @override
  String get remoteButtonsService => 'Hizmet bağlı';

  @override
  String get remoteButtonsRefresh => 'Yenile';

  @override
  String get remoteBindings => 'Tuş atamaları';

  @override
  String get remoteMappingsEnabled => 'Yeniden eşlemeyi etkinleştir';

  @override
  String get remoteMappingsAdd => 'Atama ekle';

  @override
  String get remoteMappingKey => 'Tuş';

  @override
  String get remoteMappingAction => 'Eylem';

  @override
  String get remoteMappingChooseAction => 'Eylem seç';

  @override
  String get remoteMappingNavigationGroup => 'Kumanda düğmeleri (keycode)';

  @override
  String get remoteMappingPowerTimerGroup => 'Güç ve zamanlayıcı';

  @override
  String get remotePickerNavigate => 'Gezin';

  @override
  String get remotePickerSelect => 'Seç';

  @override
  String get remoteMappingScreenSoundGroup => 'Ekran ve ses';

  @override
  String get remoteMappingAutomationGroup => 'Otomasyon';

  @override
  String get remoteMappingLiveTv => 'Canlı TV’yi aç';

  @override
  String get remoteMappingTclEpg => 'TCL TV rehberi';

  @override
  String get remoteMappingAdbCommand => 'ADB komutu';

  @override
  String get remoteMappingAdbImport => 'Dosyadan komut içe aktar';

  @override
  String get remoteMappingAdbHelp =>
      'Bir ADB shell komutu girin veya UTF-8 kodlu TXT ya da SH dosyası seçin. Atanan düğmeye bastığınızda komut bu cihazda çalışır.';

  @override
  String get remoteMappingAdbInvalid =>
      'En fazla 4096 karakterlik bir ADB komutu girin.';

  @override
  String get remoteMappingDisplaySettings => 'Ekran ayarları';

  @override
  String get remoteMappingMenu => 'Menü';

  @override
  String get remoteMappingPageUp => 'Sayfa yukarı';

  @override
  String get remoteMappingPageDown => 'Sayfa aşağı';

  @override
  String get remoteMappingCopy => 'Kopyala';

  @override
  String get remoteMappingPaste => 'Yapıştır';

  @override
  String get remoteMappingChannelUp => 'Kanal +';

  @override
  String get remoteMappingChannelDown => 'Kanal −';

  @override
  String get remoteMappingLastChannel => 'Son izlenen kanal';

  @override
  String get remoteMappingMediaPlayPause => 'Oynat / duraklat';

  @override
  String get remoteMappingMediaPlay => 'Oynat';

  @override
  String get remoteMappingMediaStop => 'Durdur';

  @override
  String get remoteMappingMediaPrevious => 'Önceki parça';

  @override
  String get remoteMappingMediaRewind => 'Geri sar';

  @override
  String get remoteMappingMediaFastForward => 'İleri sar';

  @override
  String get remoteMappingMediaRecord => 'Kaydet';

  @override
  String get remoteMappingMediaAudioTrack => 'Ses parçası';

  @override
  String get remoteMappingCaptions => 'Altyazılar';

  @override
  String get remoteMappingSoundSettings => 'Ses ayarları';

  @override
  String get remoteMappingManageAppsSettings => 'Uygulamaları yönet';

  @override
  String get remoteMappingStorageSettings => 'Depolama';

  @override
  String get remoteMappingCaptioningSettings => 'Altyazı ayarları';

  @override
  String get remoteMappingBluetoothSettings => 'Bluetooth ayarları';

  @override
  String get remoteMappingMute => 'Sesi kapat veya aç';

  @override
  String get remoteMappingNeedsAdb => 'ADB gerekli';

  @override
  String get remoteMappingLearn => 'Kumanda tuşunu algıla';

  @override
  String get remoteMappingLearnHint =>
      '30 saniye içinde ek bir tuşa basın. Gezinme, Power, sesli arama ve ses düzeyi korunur.';

  @override
  String get remoteMappingsHint =>
      'Atamalar erişilebilirlik hizmetini gerektirir. Düzenleyicide ve tanılama sırasında duraklatılır. Ana ekran, Geri, oklar ve OK gezinmeyi korur.';

  @override
  String get remoteMappingsReset => 'Atamaları sıfırla';

  @override
  String get remoteMappingsResetConfirm =>
      'Tüm atamalar silinsin ve yeniden eşleme kapatılsın mı?';

  @override
  String get remoteMappingInvalid =>
      'Kaydedilemedi. Tuşu ve hedefi kontrol edin. Webhook için HTTPS veya yerel ağda HTTP gerekir.';

  @override
  String get remoteMappingBack => 'Geri';

  @override
  String get remoteMappingProfile => 'Profil';

  @override
  String get remoteMappingChannels => 'Kanallar';

  @override
  String get remoteMappingQuickSettings => 'TCL hızlı ayarları';

  @override
  String get remoteMappingTrigger => 'Basma türü';

  @override
  String get remoteMappingPress => 'Kısa basma';

  @override
  String get remoteMappingHold => 'Basılı tutma';

  @override
  String get remoteMappingHoldHint =>
      '650 ms basılı tutun: kısa eylem olmadan bir kez çalışır. Yalnızca basılı tutma atanmışsa kısa basma hiçbir şey yapmaz.';

  @override
  String get remotePanelDescription =>
      'Hızlı ayarlar paneli, widget’larınızı diğer uygulamaların üzerinde gösterir. Kumandayla açmak için Hızlı ayarlar paneli eylemini istediğiniz bir düğmeye atayın.';

  @override
  String get remotePanel => 'Hızlı ayarlar paneli';

  @override
  String get remotePanelSettingsBackground =>
      'Ayarların arka plan rengini kullan';

  @override
  String get remotePanelPreview => 'Paneli aç';

  @override
  String get settingsHelp => 'Daha fazla bilgi';

  @override
  String get settingsHelpScroll => '▲ / ▼ — metni kaydır';

  @override
  String get panelClockStyle => 'Saat görünümü';

  @override
  String get clockPreset => 'Yazı tipi stili';

  @override
  String get clockCustom => 'Özel';

  @override
  String get clockWeight => 'Yazı kalınlığı';

  @override
  String get clockGlow => 'Metin parlaması';

  @override
  String get clockAnimate => 'Rakam animasyonu';

  @override
  String get clockBackground => 'Saat arka planı';

  @override
  String get clockRadius => 'Arka plan köşe yuvarlaklığı';

  @override
  String get dateCalendarEnabled => 'Tarihe basıldığında takvimi aç';

  @override
  String get calendarTitle => 'Takvim';

  @override
  String get dateSettings => 'Tarih ayarları';

  @override
  String get clockSharedBackground => 'Diğer nesnelerle aynı arka plan';

  @override
  String get clockDefaultBackground => 'Varsayılan arka plan';

  @override
  String get remotePanelInheritAppearance => 'Üst panel görünümünü kullan';

  @override
  String get remotePanelDisabledInLauncher =>
      'CuteLauncher ekrandayken hızlı ayarlar paneli devre dışıdır.';

  @override
  String get remoteAccessSettings => 'Erişim ayarları';

  @override
  String get remoteButtonsTest => 'Düğme testi';

  @override
  String remoteMappingDeleteConfirm(String name) {
    return '“$name” ataması silinsin mi?';
  }

  @override
  String get remoteMappingConflict =>
      'Bu düğme ve basma türü zaten atanmış. Başka bir düğme veya basma türü seçin.';

  @override
  String get cleanerTitle => 'Uygulama devre dışı bırakma yöneticisi';

  @override
  String get cleanerRefresh => 'Refresh applications';

  @override
  String get cleanerSnapshot => 'Save original state';

  @override
  String get cleanerRestore => 'Temel durumu geri yükle';

  @override
  String get cleanerSnapshotSaved => 'Original state saved';

  @override
  String get cleanerExportSnapshot => 'Export original state';

  @override
  String get cleanerSafe => 'Disable verified applications';

  @override
  String get cleanerNoSafe =>
      'Bu model ve yazılım için eşleşen sistem uygulama listesi yok.';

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
      'Devre dışı uygulama raporunu dosyaya aktar';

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
      'Temel durum ilk başarılı liste yenilemesinde bir kez oluşturulur; başlatıcıdan silinemez veya üzerine yazılamaz. Yazılıma bağlıdır. Elle kaydedilen durumlar uygulama kiplerini ad ve tarihle saklar; geri yüklenebilir, silinebilir ve dışa aktarılabilir. APK veya uygulama verisi içermezler. Geri yükleme yerel ADB gerektirir. Çökme koruması temeli otomatik geri yüklemeyi dener. Başlatıcı verilerini temizlemek veya başlatıcıyı kaldırmak kopyaları da siler; root erişimi engellenemez.';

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
  String get interfaceCalm => 'Sade';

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
  String get landscapeDemoDrizzle => 'Çiseleme';

  @override
  String get landscapeDemoDownpour => 'Sağanak';

  @override
  String get landscapeDemoSleet => 'Karla karışık yağmur';

  @override
  String get landscapeDemoLightSnow => 'Hafif kar yağışı';

  @override
  String get landscapeDemoBlizzard => 'Tipi';

  @override
  String get landscapeDemoScattered => 'Parçalı bulutlu';

  @override
  String get landscapeDemoOvercast => 'Kapalı gökyüzü';

  @override
  String get landscapeDemoThunderstorm => 'Şimşekli fırtına';

  @override
  String get landscapeDemoRainbow => 'Yağmur sonrası gökkuşağı';

  @override
  String get landscapeDemoStart => 'Demonstrate changes';

  @override
  String get landscapeDemoStop => 'Durdur';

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
  String get landscapeMotion => 'Hava durumu animasyonu';

  @override
  String get wallpaperPrecipitationHelp =>
      'Güncel hava durumuna göre yağmur ve kar gösterilir. Videolar sırasında animasyon duraklatılır. Gök gürültülü fırtınalarda şimşekler, açık gecelerde kayan yıldızlar görünür.';

  @override
  String get landscapeSunrise => 'Gün doğumu';

  @override
  String get landscapeSunset => 'Gün batımı';

  @override
  String get landscapeScheduleCurrent => 'Geçerli zamanlama';

  @override
  String get landscapeHelp =>
      'Otomatik mod kayıtlı konuma göre gün doğumu ve gün batımını cihazda hesaplar. Bu saatler kullanılamıyorsa özel zamanlama uygulanır. Seasons follow the local month and hemisphere; automatic hemisphere uses weather coordinates, then Night mode coordinates, then the Northern Hemisphere. With time of day off, the scene stays in daylight; with seasons off, it stays in summer. Weather uses current data from the selected weather source, without extra requests. Missing or stale weather shows clear skies. Clouds, precipitation and fog can be disabled independently. Motion is off by default, stops when Home is hidden, and is disabled in memory saving mode or when reduced motion is requested.';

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
  String get informationGroup => 'Saat, tarih ve hava durumu';

  @override
  String get informationSettings => 'Blok ayarları';

  @override
  String get informationAppearance => 'Blok görünümü';

  @override
  String get informationSize => 'Blok boyutu';

  @override
  String get informationPosition => 'Saat ve metin konumu';

  @override
  String get informationClockLeft => 'Saat solda, metin sağda';

  @override
  String get informationClockRight => 'Metin solda, saat sağda';

  @override
  String get informationSpacing => 'Saat ve metin aralığı';

  @override
  String get informationBackground => 'Blok arka planı';

  @override
  String get homeResetTilesHint =>
      'Bu ekrandaki tüm kutucuk ve etiketler için ortak değerler geri yüklensin mi?';

  @override
  String get homeResetLayoutHint =>
      'Bu bölümün düzeni sıfırlansın, ortak görünümü geri yüklensin ve iç boşlukları kaldırılsın mı? Uygulamalar ve sıraları korunur.';

  @override
  String get networkSummary => 'Ağ';

  @override
  String get networkConnected => 'İnternet kullanılabilir';

  @override
  String get networkOffline => 'İnternet erişimi yok';

  @override
  String get networkDisconnected => 'Bağlı değil';

  @override
  String get networkConnection => 'Bağlantı';

  @override
  String get networkSignal => 'Sinyal';

  @override
  String get networkLinkSpeed => 'Wi-Fi bağlantı hızı';

  @override
  String get networkTrafficRate => 'Cihaz trafiği · alma / gönderme';

  @override
  String get networkSystemSettings => 'Sistem ağ ayarları';

  @override
  String get networkUnavailable => 'Kullanılamıyor';

  @override
  String get networkMobile => 'Mobil ağ';

  @override
  String get networkFrequency => 'Frekans';

  @override
  String get networkWifiChannel => 'Kanal';

  @override
  String get networkMbps => 'Mbps';

  @override
  String get networkKbps => 'KB/sn';

  @override
  String get networkReadFailed => 'Ağ durumu okunamadı';

  @override
  String get clockItalic => 'İtalik';

  @override
  String get settingsWrapNavigation => 'Ayarlarda döngüsel gezinme';

  @override
  String get panelWrapNavigation => 'Panelde döngüsel gezinme';

  @override
  String get panelWrapNavigationHelp =>
      'Kenarda ok tuşu karşı tarafa geçer. Her iki tarafta ilerlemek için ok tuşunu basılı tutun.';

  @override
  String get networkReceive => 'Alma';

  @override
  String get networkSend => 'Gönderme';

  @override
  String get landscapeCelestialBodies => 'Güneş ve ay';

  @override
  String get landscapeStarRotation => 'Yıldızların dönüşü';

  @override
  String get tvPowerTitle => 'Güç yönetimi';

  @override
  String remotePowerWithConfirmation(String action) {
    return '$action (onaylı)';
  }

  @override
  String remotePowerWithoutConfirmation(String action) {
    return '$action (onaysız)';
  }

  @override
  String get tvPowerOff => 'Cihazı kapat';

  @override
  String get tvPowerReboot => 'Cihazı yeniden başlat';

  @override
  String get tvPowerOffConfirm => 'Cihaz beklemeye alınsın mı?';

  @override
  String get tvPowerRebootConfirm =>
      'Cihaz yeniden başlatılsın mı? Açık uygulamalar kapanacak.';

  @override
  String get tvPowerSent => 'Komut gönderildi';

  @override
  String get tvPowerFailed =>
      'Komut gönderilemedi. ADB veya erişilebilirliği kontrol edin.';

  @override
  String get tvPowerHelp =>
      'Uyku, CuteLauncher erişilebilirlik hizmeti veya yerel ADB ile beklemeyi açar. Kapatma ve yeniden başlatma için yerel ADB gerekir. TV kutusunda kutu kontrol edilir; TV davranışı HDMI-CEC ve yazılıma bağlıdır.';

  @override
  String get cleanerLists => 'Devre dışı bırakma listeleri';

  @override
  String get cleanerRecovery => 'Uygulama durumu yedekleri';

  @override
  String get cleanerExports => 'Raporlar';

  @override
  String get cleanerUpdating => 'Uygulama listesi güncelleniyor…';

  @override
  String get cleanerRefreshRequired => 'Önce uygulama listesini yenileyin.';

  @override
  String get cleanerPreinstalled => 'Önceden yüklenmiş uygulama';

  @override
  String get cleanerNotSystem => 'Bu bir sistem uygulaması değildir.';

  @override
  String get cleanerMinimalRisk => 'En düşük';

  @override
  String get cleanerCacheFailure => 'Liste sonraki ziyaret için kaydedilemedi.';

  @override
  String get cleanerUserApps => 'Kullanıcı uygulamaları';

  @override
  String get cleanerPreinstalledApps => 'Önceden yüklenmiş uygulamalar';

  @override
  String get cleanerSystemApps => 'Sistem uygulamaları';

  @override
  String get cleanerBaseline => 'Temel başlangıç durumu';

  @override
  String get cleanerManualStates => 'Elle kaydedilen durumları yönet';

  @override
  String get cleanerManualSave => 'Geçerli durumu kaydet';

  @override
  String get cleanerDateName => 'Tarih ve saati kullan';

  @override
  String get cleanerCustomName => 'Ad gir';

  @override
  String get cleanerStateExport => 'Kaydedilen durumu dosyaya aktar';

  @override
  String get cleanerStateRestoreHelp =>
      'Bu yazılım için kaydedilen etkinlik durumları geri yüklenir. Daha sonra kurulan uygulamalar değişmez. Eksik uygulamalar ve korunan bileşenleri devre dışı bırakma atlanır. Uygulama verileri geri yüklenmez.';

  @override
  String get cleanerCopiesHelp =>
      'Temel durum ilk başarılı liste yenilemesinde bir kez oluşturulur; başlatıcıdan silinemez veya üzerine yazılamaz. Yazılıma bağlıdır. Elle kaydedilen durumlar uygulama kiplerini ad ve tarihle saklar; geri yüklenebilir, silinebilir ve dışa aktarılabilir. APK veya uygulama verisi içermezler. Geri yükleme yerel ADB gerektirir. Çökme koruması temeli otomatik geri yüklemeyi dener. Başlatıcı verilerini temizlemek veya başlatıcıyı kaldırmak kopyaları da siler; root erişimi engellenemez.';

  @override
  String get cleanerSearch => 'Ada göre ara';

  @override
  String get cleanerCatalogUpdateRequired =>
      'Önce GitHub kataloğunu yenileyin.';

  @override
  String get cleanerNoSearchResults => 'Eşleşen kayıt yok.';

  @override
  String get cleanerAlreadyDisabled =>
      'Bu listedeki cihazda bulunan tüm uygulamalar zaten devre dışı.';

  @override
  String get cleanerAlreadyEnabled =>
      'Bu listedeki cihazda bulunan tüm uygulamalar zaten etkin.';

  @override
  String get cleanerNoInstalled =>
      'Bu listeden eşleşen bir uygulama bu cihazda yüklü değil.';

  @override
  String get cleanerListProtected =>
      'Kalan uygulamalar devre dışı bırakmaya karşı korunuyor.';

  @override
  String get cleanerSnapshotFailed =>
      'Durum kaydedilemedi. Hiçbir uygulama devre dışı bırakılmadı.';

  @override
  String get cleanerDisableAllPreinstalled =>
      'Önceden yüklenmiş tüm uygulamaları devre dışı bırak';

  @override
  String get cleanerEnableAllPreinstalled =>
      'Önceden yüklenmiş tüm uygulamaları etkinleştir';

  @override
  String get cleanerPreinstalledList => 'Önceden yüklenmiş uygulama listesi';

  @override
  String cleanerBeforeList(String listName) {
    return 'Liste uygulanmadan önce: $listName';
  }

  @override
  String get sleepTimerSettings => 'Uyku zamanlayıcısı ayarları';

  @override
  String get sleepTimerPresets => 'Zamanlayıcı aralıkları';

  @override
  String get sleepTimerDisplay => 'Zamanlayıcı etkinken göster';

  @override
  String get sleepTimerRemaining => 'Kalan süre';

  @override
  String get sleepTimerEndTime => 'Kapanma saati';

  @override
  String get sleepTimerBoth => 'Kalan süre ve kapanma saati';

  @override
  String get sleepTimerShowSeconds => 'Saniyeleri göster';

  @override
  String get sleepTimerShowOverApps =>
      'Zamanlayıcıyı uygulamaların üzerinde göster';

  @override
  String get sleepTimerOverlayHelp =>
      'Uygulamaların üzerinde göstermek için CuteLauncher erişilebilirlik hizmetini etkinleştirin.';

  @override
  String get sleepTimerCloseAfterSelection => 'Seçimden sonra bileşeni kapat';

  @override
  String get sleepTimerAdd => 'Zamanlayıcı ekle';

  @override
  String get sleepTimerEdit => 'Zamanlayıcıyı düzenle';

  @override
  String get sleepTimerHoursLabel => 'Saat';

  @override
  String get sleepTimerMinutesLabel => 'Dakika';

  @override
  String get sleepTimerSecondsLabel => 'Saniye';

  @override
  String get sleepTimerInvalidDuration =>
      'Sıfırdan büyük süre girin: saat 0–999999, dakika ve saniye 0–59.';

  @override
  String get sleepTimerDeleteConfirmation =>
      'Bu zamanlayıcı silinsin mi? Çalışan geri sayım devam eder.';

  @override
  String get sleepTimerResetConfirmation =>
      'Varsayılan zamanlayıcılar ve sıraları geri yüklensin mi? Özel zamanlayıcılar silinir. Çalışan geri sayım devam eder.';

  @override
  String get sleepTimerReorderHint =>
      'Taşımak için ◄ / ► veya OK tuşunu basılı tutun. ▲ / ▼ sırayı değiştirir ve görünür/gizli listeler arasında taşır. OK taşımayı bitirir.';

  @override
  String get sleepTimerSaveFailed => 'Zamanlayıcı ayarları kaydedilemedi.';

  @override
  String get sleepTimerVisible => 'Görünen';

  @override
  String get sleepTimerHidden => 'Gizli';

  @override
  String get sleepTimerReset => 'Zamanlayıcıları sıfırla';

  @override
  String get cleanerListSnapshotHelp =>
      'Listeyi devre dışı bırakmadan önce yalnızca seçilen uygulamalar kaydedilir. Geri yüklemek diğer uygulamaları değiştirmez. Sınır 100 elle ve otomatik kayıttır. Kayıt başarısızsa devre dışı bırakma başlamaz.';

  @override
  String get trafficSettings => 'Trafik ayarları';

  @override
  String get trafficTitle => 'Trafik';

  @override
  String get trafficReceived => 'Alınan';

  @override
  String get trafficSent => 'Gönderilen';

  @override
  String get trafficTotal => 'Toplam';

  @override
  String get stopApp => 'Durdur';

  @override
  String get restartApp => 'Yeniden başlat';

  @override
  String get appRestartLaunchFailed => 'Uygulama durduruldu ancak açılamadı.';

  @override
  String get backgroundImageFormats =>
      'Resimler: JPEG, PNG, WebP, GIF, BMP — en fazla 8 MiB, 48 megapiksel ve her kenarda 16.384 piksel.';

  @override
  String get backgroundMediaFormats =>
      'Resimler: JPEG, PNG, WebP, GIF, BMP — en fazla 8 MiB, 48 megapiksel ve her kenarda 16.384 piksel.\nVideo: MP4/M4V, WebM, MKV — en fazla 256 MiB ve 3840×2160. Kodek desteği cihaza bağlıdır; H.264 içeren MP4 önerilir. Sessiz tekrarlanır, Ana Ekran dışında duraklatılır. Videolar yedeklere dahil edilmez.';

  @override
  String get backgroundFormatError =>
      'Desteklenmeyen biçim veya bozuk dosya. Belirtilen biçimlerden geçerli bir dosya seçin.';

  @override
  String backgroundFileTooLarge(String maxMiB) {
    return 'Dosya çok büyük. En fazla $maxMiB MiB. Daha küçük bir dosya seçin.';
  }

  @override
  String get backgroundImageResolutionError =>
      'Resim çok büyük: en fazla 48 megapiksel ve her kenarda 16.384 piksel.';

  @override
  String get backgroundVideoResolutionError =>
      'Video çözünürlüğü çok yüksek. En fazla 3840×2160 (veya 2160×3840) seçin.';

  @override
  String get backgroundVideoCodecError =>
      'Cihaz videoyu oynatamadı: kodek desteklenmiyor veya dosya bozuk. H.264 içeren MP4 deneyin.';

  @override
  String get backgroundFileApplied => 'Dosya seçildi. Arka plan güncellendi.';

  @override
  String get noticePosition => 'Bildirim konumu';

  @override
  String get noticeBottomRight => 'Sağ alt';

  @override
  String get noticeBottomLeft => 'Sol alt';

  @override
  String get noticeTopRight => 'Sağ üst';

  @override
  String get noticeTopLeft => 'Sol üst';

  @override
  String get overlayAppearance => 'Uygulamaların üzerinde görünüm';

  @override
  String get overlayAppearanceTopPanel => 'Üst panel ile aynı';

  @override
  String get overlayAppearanceDark => 'Koyu';

  @override
  String get overlayWhereToShow => 'Gösterim konumu';

  @override
  String get overlayAtPanelWidget => 'Üst paneldeki bileşenin konumunda';

  @override
  String get notificationOpenFailed =>
      'Bildirim eylemi açılamadı. Artık kullanılamıyor olabilir.';

  @override
  String get adbWifiOverride => 'Yine de devre dışı bırak…';

  @override
  String get adbWifiRiskTitle => 'Riske rağmen devre dışı bırakılsın mı?';

  @override
  String get adbWifiRiskEffect =>
      'Yerleşik başlatıcı ve Google kurulum sihirbazı devre dışı bırakılacak.';

  @override
  String get adbWifiRiskLoss =>
      'Android kayıtlı Wi-Fi ağlarını silebilir. Wi-Fi bağlantısı ve kablosuz ADB kullanılamayabilir.';

  @override
  String get adbWifiRiskRecovery =>
      'Sihirbazı yeniden etkinleştirmek silinen ağları otomatik olarak geri getirmez. Wi-Fi ağına yeniden bağlanıp şifreyi girmeniz gerekir.';

  @override
  String get adbWifiRiskConsent =>
      'Yalnızca Wi-Fi şifresini biliyorsanız devam edin.';

  @override
  String get adbWifiDisable => 'Devre dışı bırak';

  @override
  String get recentAppsTitle => 'Açık uygulamalar';

  @override
  String get recentAppsPanelType => 'Panel';

  @override
  String get recentAppsAutomatic => 'Otomatik';

  @override
  String get recentAppsCustom => 'CuteLauncher paneli';

  @override
  String get recentAppsSystem => 'Yerleşik panel';

  @override
  String get recentAppsOpen => 'Paneli aç';

  @override
  String get recentAppsRefresh => 'Yenile';

  @override
  String get recentAppsCloseAll => 'Tümünü kapat';

  @override
  String get recentAppsEmpty => 'Açık görevi olan TV uygulaması yok';

  @override
  String get recentAppsUnavailable => 'Açık uygulamalar kullanılamıyor.';

  @override
  String get recentAppsAdbRequired =>
      'Açık uygulamalar panelini açmak için yerel ADB’ye bağlanın.';

  @override
  String get recentAppsAccessibilityRequired =>
      'Erişilebilirlik ayarlarında CuteLauncher hizmetini etkinleştirin.';

  @override
  String get recentAppsHelp =>
      'Yalnızca açık görevi olan TV uygulamaları gösterilir. Tümünü kapat, listedeki kullanıcı uygulamalarını durdurur. CuteLauncher açık kalır. Yeniden eşleyicide bir tuş atayın. CuteLauncher paneli ADB ve erişilebilirlik izni gerektirir.';

  @override
  String get recentAppsHomeHint =>
      'Home yalnızca uzun basmayı destekler. Kısa basma CuteLauncher’a döner. Atama başlatıcının dışında da çalışır.';

  @override
  String get sectionRulesHelp =>
      'Standart bölümler yeniden adlandırılabilir, taşınabilir veya gizlenebilir, ancak silinemez; en az biri görünür kalmalıdır. Tümü, TV ve TV dışı listeleri ada değil başlatma türüne göre doldurulur; Gizle uygulamayı üçünden de kaldırır. Favoriler ve özel bölümler elle doldurulur. Sıralama: elle, ad, kullanım sıklığı veya son açılış; görünüm bölüm bazındadır. İzlemeye devam et önerileri gösterir, gizlenebilir veya taşınabilir.';

  @override
  String get remoteMappingNamePlaceholder => 'Düğme adı';

  @override
  String get remoteMappingAssign => 'Düğme ata';

  @override
  String get remoteMappingCapture => 'Yakala';

  @override
  String remoteMappingCaptured(String key) {
    return 'Yakalanan düğme: $key';
  }

  @override
  String get remoteMappingCaptureHint =>
      'Yakala’yı seçip kumanda düğmesine basın. Yeniden yakalayabilirsiniz. Kabul etmek için Tamam’ı seçin.';

  @override
  String get remoteMappingCaptureTimeout =>
      'Düğme yakalanmadı. Yeniden deneyin.';

  @override
  String get remoteMappingCaptureFailed =>
      'Yakalanamadı. Erişilebilirlik hizmeti iznini kontrol edin.';

  @override
  String get remoteMappingServiceRequired =>
      'Erişim ayarlarında erişilebilirlik hizmetini bağlayın.';

  @override
  String get remoteMappingKeyRequired =>
      'Düğme atanmadı. Düğme ata’yı seçip yakalayın.';

  @override
  String get remoteMappingHomeHoldRequired => 'Home için Basılı tutmayı seçin.';

  @override
  String get remoteMappingAppRequired => 'Açılacak uygulamayı seçin.';

  @override
  String get remoteMappingUrlRequired =>
      'Webhook URL’si girin veya içe aktarın.';

  @override
  String get remoteMappingUrlInvalid =>
      'Geçersiz URL. Yol içeren HTTPS veya yerel HTTP kullanın; boşluk, kimlik bilgisi veya # parçası eklemeyin.';

  @override
  String get remoteMappingSaveFailed =>
      'Kaydedilemedi. Yeniden deneyin; düzenleyicideki değerler korundu.';

  @override
  String get remoteMappingDeleteFailed => 'Silinemedi. Yeniden deneyin.';

  @override
  String get remoteMappingRecents => 'Açık uygulamalar paneli';

  @override
  String get remoteMappingImport => 'Dosyadan URL içe aktar';

  @override
  String get remoteMappingImportHint =>
      'Yalnızca Webhook URL’si içeren, komut veya açıklama içermeyen UTF-8 metin dosyası seçin. Satır sonları kaldırılır.';

  @override
  String get remoteMappingImportInvalid =>
      'Dosya yalnızca geçerli bir Webhook URL’si içermelidir: HTTPS veya yerel HTTP, komut veya açıklama olmadan.';

  @override
  String get remoteMappingImportFailed =>
      'Okunamadı. En fazla 64 KB olan erişilebilir bir UTF-8 metin dosyası seçin.';

  @override
  String get vpnTitle => 'VPN';

  @override
  String get vpnSettings => 'VPN ayarları';

  @override
  String get vpnApp => 'VPN uygulaması';

  @override
  String get vpnAutomatic => 'Otomatik';

  @override
  String get vpnNone => 'Seçilmedi';

  @override
  String get vpnProfile => 'VPN profili';

  @override
  String get vpnOnlyActive => 'Yalnızca bağlıyken göster';

  @override
  String get vpnShowName => 'Uygulama adını göster';

  @override
  String get vpnColor => 'Bağlantıyı renkle vurgula';

  @override
  String get vpnNotify => 'Komut sonuçlarını bildir';

  @override
  String get vpnConnected => 'VPN bağlı';

  @override
  String get vpnDisconnected => 'VPN bağlantısı kesildi';

  @override
  String get vpnUnknown => 'VPN durumu kullanılamıyor';

  @override
  String get vpnConnect => 'Bağlan';

  @override
  String get vpnDisconnect => 'Bağlantıyı kes';

  @override
  String get vpnOpenApp => 'VPN uygulamasını aç';

  @override
  String get vpnAndroidSettings => 'Android VPN ayarları';

  @override
  String get vpnAllowControl => 'VPN kontrolüne izin ver';

  @override
  String get vpnFailed => 'VPN işlemi başarısız';

  @override
  String get vpnUnsupported =>
      'Bu istemci doğrudan kontrolü desteklemiyor. Uygulamayı açabilirsiniz.';

  @override
  String get vpnOther =>
      'Başka veya tanımlanamayan bir VPN bağlı. Kontrol kullanılamıyor.';

  @override
  String get vpnStartup => 'Cihaz başlangıcında VPN';

  @override
  String get vpnPending => 'VPN bağlantısı bekleniyor';

  @override
  String get vpnHelp =>
      'Otomatik seçim etkin VPN’i algılar ve yeniden bağlanmak için hatırlar. Uygulama ve profil algılama, bağlı yerel ADB gerektirir. AmneziaWG ve WireGuard için kontrol izni ve istemcide uzaktan kontrolün etkin olması gerekir. Happ ve MantaRay istemcide seçili profili kullanır.';

  @override
  String get vpnProfileHelp =>
      'VPN uygulamasındaki tam profil adını girin: en fazla 15 Latin harfi, rakam ve _ = + . - karakteri. El ile bağlantıda ad mevcutsa otomatik algılanır.';

  @override
  String get vpnStartupHelp =>
      'VPN, normal başlangıç işlemlerine ek olarak başlar. Önce profil ve izinleri ayarlayın. Ağ bekleme süresi sınırlıdır; etkin VPN değiştirilmez. Uyanma yalnızca başlatıcı işlemi çalışırken algılanır.';

  @override
  String get vpnStartupMethod => 'VPN başlatma yöntemi';

  @override
  String get vpnStartupClient => 'VPN uygulaması üzerinden';

  @override
  String get vpnStartupAlwaysOn => 'Android her zaman açık VPN';

  @override
  String get vpnAlwaysOnManaged =>
      'Bu VPN, Android her zaman açık moduyla yönetiliyor. Modu başlangıç veya Android ayarlarından kapatın.';

  @override
  String get vpnRestartRequired =>
      'Sistem modunu uygulamak için cihazı yeniden başlatın.';

  @override
  String get vpnAlwaysOnHelp =>
      'Yapılandırılmış istemciyi yerel TCP ADB üzerinden her zaman açık VPN olarak ayarlar. Android seçimi cihaz yeniden başlatılınca uygular. VPN dışındaki bağlantıların engellenmesi açılmaz veya değiştirilmez. Moddan çıkıldığında önceki sistem seçimi geri yüklenir.';

  @override
  String get vpnClientConfirmation => 'MantaRay penceresinde komutu onaylayın.';

  @override
  String get informationTapAction => 'Bloğa basıldığında';

  @override
  String get informationShowBoth => 'Hava durumu ve takvim';

  @override
  String get weatherTextFormat => 'Hava durumu metin biçimi';

  @override
  String get weatherTextTemperature => 'Sıcaklık';

  @override
  String get weatherTextApparent => 'Hissedilen sıcaklık';

  @override
  String get weatherTextConditions => 'Hava durumu';

  @override
  String get weatherTextHumidity => 'Nem';

  @override
  String get weatherTextLow => 'Bugünün en düşüğü';

  @override
  String get weatherTextHigh => 'Bugünün en yükseği';

  @override
  String get weatherTextLiteral => 'Özel metin';

  @override
  String get weatherTextNewline => 'Satır sonu';

  @override
  String get weatherTextBefore => 'Bloğun önünde';

  @override
  String get weatherTextAfter => 'Bloğun arkasında';

  @override
  String get weatherTextYourFormat => 'Biçiminiz';

  @override
  String get weatherTextAdd => 'Blok ekle';

  @override
  String get weatherTextMoveEarlier => 'Daha önceye taşı';

  @override
  String get weatherTextMoveLater => 'Daha sonraya taşı';

  @override
  String get weatherTextHelp =>
      'Metninizi ve kodları süslü parantezler içinde yazın veya düğmelerle imlece ekleyin. Büyük ve küçük harf ayrımı yoktur. Bir değeri çevreleyen normal parantezler veri yoksa gizlenir. Düz metin süslü parantezlerini çift yazın. Bir satır sonuna izin verilir. Harf, rakam, boşluk ve yazdırılabilir tüm simgeleri yazabilirsiniz, örneğin: () [] / : ; + − ° % ·.';

  @override
  String get weatherTextSaveError => 'Hava durumu metin biçimi kaydedilemedi.';

  @override
  String get weatherTextSampleCity => 'İstanbul';

  @override
  String weatherTextMetersPerSecond(String speed) {
    return '$speed m/sn';
  }

  @override
  String weatherFeelsLike(String temperature) {
    return 'Hissedilen $temperature';
  }

  @override
  String get weatherForecastTitle => 'Hava tahmini';

  @override
  String get weatherForecastPeriod => 'Tahmin süresi';

  @override
  String weatherForecastDays(int days) {
    return '$days gün';
  }

  @override
  String get weatherForecastView => 'Tahmin görünümü';

  @override
  String get weatherForecastCards => 'Kompakt kartlar';

  @override
  String get weatherForecastList => 'Ayrıntılı liste';

  @override
  String weatherForecastAvailable(int available, int requested) {
    return 'Mevcut günler: $available / $requested';
  }

  @override
  String get weatherForecastTvTime => 'Tahmin tarihleri cihaz saatine göre';

  @override
  String get weatherClear => 'Açık';

  @override
  String get weatherCloudy => 'Bulutlu';

  @override
  String get weatherFog => 'Sis';

  @override
  String get weatherWind => 'Rüzgâr';

  @override
  String get weatherPrecipitation => 'Yağış';

  @override
  String get showVolume => 'Ses düzeyini göster';

  @override
  String get remoteBatteryTitle => 'Kumanda pili';

  @override
  String remoteBatteryCurrent(int value) {
    return 'Mevcut şarj: %$value';
  }

  @override
  String get remoteBatteryToday => 'Bu seviye bugünden beri izleniyor';

  @override
  String remoteBatteryHeld(String duration) {
    return '$duration boyunca aynı seviyede';
  }

  @override
  String remoteBatteryDropToday(int value) {
    return 'Şarj bugün %$value azaldı';
  }

  @override
  String remoteBatteryDrop(int value, int days) {
    return 'Şarj son $days günde %$value azaldı';
  }

  @override
  String remoteBatteryWeekly(String rate) {
    return 'Ortalama tüketim: haftada %$rate';
  }

  @override
  String remoteBatteryEstimate(String duration) {
    return 'Tahmini kalan süre: $duration';
  }

  @override
  String remoteBatteryLast(int value, String date) {
    return 'Son ölçüm: %$value · $date';
  }

  @override
  String get remoteBatteryHistory => 'Şarj geçmişi';

  @override
  String remoteBatteryDays(int n) {
    return '$n gün';
  }

  @override
  String remoteBatteryWeeks(int n) {
    return '$n hafta';
  }

  @override
  String remoteBatteryMonths(int n) {
    return '$n ay';
  }

  @override
  String get remoteBatteryBluetoothPermission => 'Bluetooth erişimi';

  @override
  String get remoteBatteryDevice => 'Gösterilecek cihaz';

  @override
  String get remoteBatteryBluetoothAddress => 'Bluetooth adresi';

  @override
  String get remoteBatterySelectionFailed => 'Cihaz seçilemedi';

  @override
  String get remoteBatteryShowPercent => 'Pil yüzdesini göster';

  @override
  String get remoteBatteryColorLowCharge =>
      'Pil azaldığında widget\'ı renklendir';

  @override
  String get remoteBatteryLowThreshold => 'Düşük pil eşiği';

  @override
  String get audioStatusTitle => 'Ses düzeyi ve ses çıkışı';

  @override
  String get audioOutputTv => 'Hoparlörler';

  @override
  String get audioOutputHeadphones => 'Kulaklık';

  @override
  String get audioOutputMultiple => 'Birden fazla';

  @override
  String get audioMuted => 'Sessiz';

  @override
  String get backgroundStartupTitle => 'Arka plan uygulamaları';

  @override
  String get backgroundStartupFailed =>
      'Ayarlar yüklenemedi veya kaydedilemedi';

  @override
  String get backgroundStartupRetry => 'Yeniden dene';

  @override
  String get backgroundStartupEmpty => 'Kullanıcı uygulaması yok';

  @override
  String get backgroundStartupUnavailable =>
      'Arka planda başlatma kullanılamıyor';

  @override
  String get backgroundStartupRequested => 'Başlatma istendi';

  @override
  String get backgroundStartupHelp =>
      'cihaz açıldıktan sonra arka planda bir kez başlatılacak uygulamaları seçin. CuteLauncher bir dakika içinde açılmalıdır: ana ekran yapın veya açılışta başlatmayı etkinleştirin. Uygulamalar ana ekranın arkasında sırayla başlar; seçim anında başlatmaz. Kumanda girişi veya başlatıcıdan çıkmak kalan başlatmaları iptal eder. Uykudan uyanma yeniden başlatmaz. Uyumsuz uygulamalar seçilemez. Başlatma uygulama içi özellikleri etkinleştirmez ve sürekli çalışmayı garanti etmez. İzinleri verin ve arka plan çalışmasını uygulamada ayarlayın. Android veya cihaz yazılımı uygulamayı durdurabilir. Seçimler yalnızca bu cihazda saklanır.';

  @override
  String get backgroundStartupToggle => 'Arka planda otomatik başlatma';

  @override
  String get systemWidgetSettings => 'Sistem araç takımı ayarları';

  @override
  String get systemShowCpu => 'Panelde CPU göster';

  @override
  String get systemShowRam => 'Panelde RAM göster';

  @override
  String get systemStorage => 'Depolama: boş / toplam';

  @override
  String get systemUptime => 'Çalışma süresi (saat:dakika)';

  @override
  String get systemShowTemperature => 'Panelde CPU sıcaklığını göster';

  @override
  String get systemTemperature => 'CPU sıcaklığı';

  @override
  String get systemAvailable => 'Kullanılabilir RAM';

  @override
  String get systemHistory => 'Son saat · ortalamalar ve zirveler';

  @override
  String get systemNow => 'Şimdi';

  @override
  String get systemHourAgo => '−60 dk';

  @override
  String get systemUpdateInterval => 'Güncelleme aralığı';

  @override
  String get systemWidgetHelp =>
      'Panel görünürken değerler seçilen 1–10 saniyelik aralıkla güncellenir (varsayılan 5). Grafikler dakika ortalamalarını ve zirvelerini gösterir. Diğer uygulamalar, uyku ve okuma hataları boşluk bırakır. Geçmiş bellekte tutulur ve başlatıcı işlemi yeniden başladığında sıfırlanır. CPU ve sıcaklık aygıt yazılımına bağlıdır. Yalnızca simgeyi göstermek için tüm panel değerlerini kapatın.';

  @override
  String get slideshowBrowseFolders => 'Klasörlere göz at';

  @override
  String get slideshowEnterFolderPath => 'Klasör yolunu gir';

  @override
  String get slideshowSystemPicker => 'Harici dosya gezgininde seç';

  @override
  String get slideshowFolderPath => 'Klasör yolu';

  @override
  String get slideshowUseFolder => 'Bu klasörü kullan';

  @override
  String get slideshowParentFolder => 'Üst klasör';

  @override
  String get slideshowStoragePermission =>
      'Yerleşik dosya tarayıcısını kullanmak için Android ayarlarında dosya erişimine izin verin.';

  @override
  String get slideshowPickerUnavailable =>
      'Bu cihazda klasör seçici yok. Yerleşik tarayıcıyı kullanın veya bir yol girin.';

  @override
  String get slideshowFolderUnavailable =>
      'Klasöre erişilemiyor. Yolu, depolama bağlantısını ve dosya erişim iznini kontrol edin.';

  @override
  String get slideshowStorageHelp =>
      'Yerleşik tarayıcı cihaz ve bağlı depolamadaki klasörleri okur. Android 11 ve sonrasında tüm dosyalara, Android 9–10’da depolamaya erişim izni verin. /storage/emulated/0/Pictures gibi bir yolu elle girebilirsiniz. Dosyalar değiştirilmez.';

  @override
  String get fileBrowserTitle => 'Dosya seç';

  @override
  String get filePickerChoose => 'Dosya tarayıcısı seç';

  @override
  String get filePickerSystem => 'Harici dosya gezgini';

  @override
  String get filePickerBuiltIn => 'Yerleşik dosya tarayıcısı';

  @override
  String get fileBrowserEmpty => 'Gösterilecek öğe yok';

  @override
  String get fileBrowserUnavailable =>
      'Bu konum açılamadı. Erişimi kontrol edip tekrar deneyin.';

  @override
  String get networkAndVpnGroup => 'Ağ ve VPN';

  @override
  String get soundAndInputsGroup => 'Ses ve girişler';

  @override
  String get timerAndNightModeGroup => 'Zamanlayıcı ve gece modu';

  @override
  String get systemSettingsGroup => 'Sistem ayarları';

  @override
  String get appChannelsTitle => 'Uygulama akışları';

  @override
  String get appChannelsHelp =>
      'En fazla 16 akış seçin. Kullanılabilirlik, uygulamaların yayımladığı kanallara ve cihaz yazılımına bağlıdır. Boş akışlar gizlenir. Seçim bu cihazda saklanır.';

  @override
  String get appChannelsUnavailable =>
      'Akışlar okunamadı. TV programı erişimini kontrol edin.';

  @override
  String get appChannelsEmpty => 'Kullanılabilir uygulama akışı yok.';

  @override
  String get appChannelsLaunchFailed => 'Bu içerik açılamadı.';

  @override
  String get appChannelsSaveFailed =>
      'Seçim kaydedilemedi. En fazla 16 akış seçin.';

  @override
  String get sectionDeleteConfirm =>
      'Bu bölüm silinsin mi? Yüklü uygulamalar korunacak.';

  @override
  String get sectionDeleteFailed => 'Bölüm silinemedi. Tekrar deneyin.';

  @override
  String get appChannelsAccess => 'Uygulama akışlarına erişim';

  @override
  String get appChannelsMissing => 'Akış kullanılamıyor';

  @override
  String get wallpaperRefresh => 'Duvar kâğıdını yenile';

  @override
  String get quickActionsTitle => 'Hızlı işlemler';

  @override
  String get quickActionsSettings => 'Hızlı işlem ayarları';

  @override
  String get quickActionsEmpty => 'Menü ayarlarında komutları seçin.';

  @override
  String get quickActionsWallpaperUnavailable =>
      'Bu arka plan elle değiştirilemez.';

  @override
  String get quickActionsWallpaperFailed => 'Duvar kâğıdı yenilenemedi.';

  @override
  String get quickActionsSleep => 'Uyku';

  @override
  String get quickActionsShutdownConfirm => 'Cihaz tamamen kapatılsın mı?';

  @override
  String get quickActionsScreensaverUnavailable =>
      'Ekran koruyucu başlatılamıyor.';

  @override
  String get quickActionsPowerHelp =>
      'Uyku için CuteLauncher erişilebilirlik hizmeti veya yerel ADB gerekir. Kapatma ve yeniden başlatma için yerel ADB gerekir.';

  @override
  String get wallpaperDimmingHelp =>
      '%100 özgün karartmayı korur, %200 iki katına çıkarır. Bu, siyah katmanın opaklığı değildir.';

  @override
  String get resetLauncherSettings => 'Tüm ayarları sıfırla';

  @override
  String get resetLauncherSettingsConfirmation =>
      'Bölümler, favoriler, kumanda atamaları, bağlantılar ve uygulama depolamasındaki dosyalar dahil CuteLauncher’ın tüm ayarları ve yerel verileri silinecek. CuteLauncher kapanacak ve sonraki açılış yeni kurulum gibi olacak. Erişim izinlerinin yeniden verilmesi gerekecek. CuteLauncher depolaması dışındaki dosyalar ve diğer uygulamalar korunacak.';

  @override
  String get resetLauncherSettingsError =>
      'Ayarlar sıfırlanamadı. Tekrar deneyin.';

  @override
  String get fileBrowserCurrentFolder => 'Geçerli klasör';

  @override
  String get fileBrowserFileName => 'Dosya adı';

  @override
  String get fileBrowserNoFolders => 'Alt klasör yok';

  @override
  String get fileBrowserNoFiles => 'Uygun dosya yok';

  @override
  String get fileBrowserPartial => 'Klasörün yalnızca bir kısmı gösteriliyor';

  @override
  String get fileBrowserReadNameHint => '← Üst klasör · → Tam ad';

  @override
  String fileBrowserSavedTo(String path) {
    return 'Kaydedildi: $path';
  }

  @override
  String get backupDriveConnect => 'Google Drive bağla';

  @override
  String get discardChangesTitle => 'Değişiklikler iptal edilsin mi?';

  @override
  String get discardChangesMessage => 'Kaydedilmemiş değişiklikler kaybolacak.';

  @override
  String get backgroundFileUnavailable => 'Dosya kullanılamıyor';

  @override
  String get backupLastSuccess => 'Son başarılı işlem:';

  @override
  String get informationObjectPlacement => 'Yerleşim';

  @override
  String get informationPlacement => 'Blok yerleşimi';

  @override
  String get informationOnBackground => 'Duvar kâğıdında';

  @override
  String get informationBackgroundPosition => 'Blok konumu';

  @override
  String get informationBackgroundOffset => 'Yatay kaydırma';

  @override
  String get informationBackgroundResetOffset => 'Kaydırmayı sıfırla';

  @override
  String get informationBackgroundContentAlignment => 'Blok içi hizalama';

  @override
  String get informationBackgroundHelp =>
      'Saat, tarih ve hava durumu için üst panel, duvar kâğıdı veya gizli seçeneğini ayrı ayrı belirleyin. Duvar kâğıdı öğeleri girişe yanıt vermez ve kutucukları taşımaz. Hızlı ayarlar bağımsız kalır. Her iki seçenek de arka plandaki saat, tarih ve hava durumu bloğunun tamamına uygulanır. İlki dağların örtmesini kaldırır; ikincisi bloğu bulutların, yağışın ve sisin önüne getirir.';

  @override
  String get informationAboveLandscape => 'Manzaranın önünde';

  @override
  String get informationAboveWeather => 'Hava efektlerinin önünde';

  @override
  String get informationTime => 'Saat';

  @override
  String get informationDate => 'Tarih';

  @override
  String get backgroundInformationAppearance => 'Duvar kâğıdı görünümü';

  @override
  String onlineWallpaperFailureStage(String stage) {
    String _temp0 = intl.Intl.selectLogic(stage, {
      'initialize': 'Depolama hazırlığı',
      'metadata': 'Kaynak isteği',
      'download': 'Görsel indirme',
      'validation': 'Görsel doğrulama',
      'save': 'Duvar kâğıdı kaydetme',
      'other': 'Duvar kâğıdı kaydetme',
    });
    return '$_temp0';
  }

  @override
  String onlineWallpaperFailureReason(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'dns': 'Sunucu adresi çözümlenemedi (DNS).',
      'connection': 'Sunucuyla bağlantı kurulamadı veya sürdürülemedi.',
      'tls': 'Güvenli bağlantı veya sertifika hatası (TLS).',
      'timeout': 'İstek zaman aşımına uğradı.',
      'http': 'Sunucu bir hata döndürdü.',
      'redirect': 'Geçersiz yönlendirme veya çok fazla yönlendirme.',
      'insecureUrl': 'Güvensiz URL: giriş bilgisi içermeyen HTTPS gereklidir.',
      'tooLarge': 'Yanıt boyut sınırını aşıyor.',
      'dimensions': 'Görsel boyutları sınırı aşıyor.',
      'invalidResponse': 'Kaynak geçersiz veri döndürdü.',
      'noImage': 'Kaynak uygun yeni görsel döndürmedi.',
      'invalidImage': 'Dosya bozuk veya görsel biçimi desteklenmiyor.',
      'storage': 'Duvar kâğıdı dosyaları okunamadı veya yazılamadı.',
      'unknown': 'Bilinmeyen hata.',
      'other': 'Bilinmeyen hata.',
    });
    return '$_temp0';
  }

  @override
  String get informationPanelAppearance => 'Panel görünümü';

  @override
  String get informationData => 'Biçimler ve veriler';

  @override
  String get informationGroupingMinimum => 'En az iki öğe gerekli';

  @override
  String get screenshotSceneMode => 'Ekran görüntüsü modu';

  @override
  String get screenshotSceneHour => 'Saat';

  @override
  String get screenshotSceneMinute => 'Dakika';

  @override
  String get screenshotSceneHelp =>
      'Manzaranın ve arka plan saatinin zamanını, ayrıca manzaranın hava durumunu ayarlar. Ayarlar kapatıldıktan sonra etkin kalır. Sistem saati, hava durumu verileri ve kayıtlı ayarlar değişmez. Bu sürüm yeniden başladığında: 16:00, bulutlu.';

  @override
  String get autoLaunchWaitForInternet => 'İnterneti bekle';

  @override
  String get autoLaunchWaitForInternetHelp =>
      'Gecikmeden sonra doğrulanmış internet erişimi için en fazla 60 saniye bekler, ardından uygulamayı açar. Kumanda kullanımı veya Ana ekrandan ayrılmak açılışı iptal eder.';

  @override
  String get remoteMappingIgnore => 'Düğmeyi yok say';

  @override
  String get remoteMappingBlackScreen => 'Black Screen’i aç/kapat';

  @override
  String get remoteMappingToggleNightMode => 'Gece modunu aç veya kapat';

  @override
  String get remoteMappingToggleDiagnostics =>
      'Ayrıntılı tanılama (başlat/durdur)';

  @override
  String get remoteMappingUpdateLauncher => 'Başlatıcıyı güncelle';

  @override
  String remoteMappingUpdateFound(String version) {
    return '$version güncellemesi mevcut. Yüklemek için tekrar basın.';
  }

  @override
  String get remoteMappingScreenshot => 'Ekran görüntüsü al';

  @override
  String get remoteMappingBlackOverlay => 'Siyah ekran';

  @override
  String get remoteMappingBlackOverlayHelp =>
      'Görüntüyü gizlemek için bir kez basın. Geri getirmek için tekrar basın veya Geri tuşunu kullanın. Cihaz açık kalır.';

  @override
  String get remoteMappingTclScreenOff => 'TCL ekranını kapat';

  @override
  String get remoteMappingTclScreenOffHelp =>
      'Uyumlu TCL TV’lerde Yalnızca ses modunu açar. Android başlatmayı engellerse yerel ADB bağlantısı gerekir.';

  @override
  String get remoteMappingBlackScreenHelp =>
      'Siyah ekranı göstermek için bir kez, gizlemek için tekrar basın. jApp’in ücretli Black Screen sürümü ve diğer uygulamaların üzerinde gösterme izni gerekir.';

  @override
  String get adbHomeDependencyProtected =>
      'Devre dışı bırakma engellendi: sistem işlevi bağımlılığı bulundu veya denetlenemedi. Ayrıntılar için tanılamaya bakın.';

  @override
  String get cleanerOperationResultTitle => 'Son işlem sonucu';

  @override
  String get cleanerUnchanged => 'Değişmedi';

  @override
  String get cleanerNotAttempted => 'Denenmedi';

  @override
  String get cleanerPackageMissing => 'Uygulama yok';

  @override
  String get cleanerReadFailed => 'Durum okunamadı';

  @override
  String get cleanerJournalFailed => 'Kurtarma günlüğü kaydedilemedi';

  @override
  String get cleanerCommandFailed => 'Komut başarısız oldu';

  @override
  String get cleanerVerificationFailed => 'Yeni durum doğrulanamadı';

  @override
  String get inputsCecStateOnly => 'HDMI durumu yalnızca CEC üzerinden';

  @override
  String get inputsCecStateOnlyHelp =>
      'Ürün yazılımı yanlış port durumları bildiriyorsa açın. Yalnızca CEC verisi kullanılır; yoksa durum bilinmiyor olarak gösterilir. Tüm girişler listede kalır.';

  @override
  String get backgroundInformationOrderHint =>
      'OK veya ◄ / ► — taşımayı başlat veya bitir; ▲ / ▼ — yukarıdan aşağıya sıralamayı değiştir; Geri — bitir.';

  @override
  String get homeStyleNeedsSectionBackground =>
      'Bölüm arka plan rengini seçin.';

  @override
  String get updateWrongPackage =>
      'Bu APK başka bir uygulamaya ait. CuteLauncher güncellemesini resmi kaynaktan indirin.';

  @override
  String get updateNotNewer =>
      'İndirilen APK aynı veya daha eski bir derleme içeriyor. Yalnızca daha yeni bir derleme yüklenebilir.';

  @override
  String get updateSignersUnavailable =>
      'Android, yüklü uygulamanın veya APK’nın sertifikalarını sağlamadı. İmza doğrulanamadı; yükleme engellendi.';

  @override
  String get updateSignatureMismatch =>
      'APK imzası, yüklü CuteLauncher imzasından farklı. Güncelleme engellendi. Yüklü sürümü nereden edindiğinizi geliştiriciye bildirin.';

  @override
  String get updateInvalidFile =>
      'Android APK’yı okuyamadı: dosya eksik, boş, çok büyük veya tanınmıyor. Güncellemeyi yeniden indirin.';

  @override
  String get updateWhatsNew => 'Yenilikler';

  @override
  String get updateNotesUnavailable => 'Güncelleme notları kullanılamıyor.';

  @override
  String get updateVerificationFailed =>
      'APK doğrulanırken hata oluştu. Yükleme engellendi. Tekrar deneyin; hata tekrarlanırsa geliştiriciye tanılama raporu gönderin.';

  @override
  String get updateChecking => 'Güncellemeler denetleniyor…';

  @override
  String updateDownloading(int percent) {
    return 'Güncelleme indiriliyor… %$percent';
  }

  @override
  String get updateVerifying => 'Güncelleme dosyası doğrulanıyor…';

  @override
  String get updateReady => 'Güncelleme yüklemeye hazır';

  @override
  String get feedFormat => 'Kapak biçimi';

  @override
  String get feedFormatAuto => 'Otomatik';

  @override
  String get feedFormatLandscape => 'Yatay';

  @override
  String get feedFormatPortrait => 'Dikey';

  @override
  String get feedFormatHelp =>
      'Otomatik, uygulama verilerinden veya yüklenen ilk üç kapaktan her akış için tek bir biçim seçer ve bu cihazda hatırlar. Eşitlikte yatay kullanılır. Diğer oranlar arka plan üzerinde tam gösterilir. Biçimi elle seçebilirsiniz.';

  @override
  String get networkSpeedTitle => 'Ağ hızı';

  @override
  String get networkSpeedSettings => 'Ağ hızı ayarları';

  @override
  String get networkSpeedInterval => 'Güncelleme aralığı';

  @override
  String get networkSpeedHelp =>
      'Cihazın ağ arayüzlerindeki ortalama alma ve gönderme hızları. Bu, bağlantı hız testi değil, mevcut trafiktir. Widget gizlendiğinde, arka planda veya ekran kapalıyken ölçümler duraklar. Ölçümler yeniden başladığında, yeni bir değer alınana kadar son değer gösterilir.';

  @override
  String networkSpeedUnit(String unit) {
    return '$unit/sn';
  }

  @override
  String get customDateFormat => 'Özel biçim';

  @override
  String get customDateFormatError =>
      'Yardımdaki tarih simgelerini kullanın. Metni tek tırnak içine alın ve tırnakları kapatın.';

  @override
  String get customDateFormatHelp =>
      'd / dd — gün\nM / MM — ay numarası\nMMM / MMMM — kısa / tam ay adı\nEEE / EEEE — kısa / tam hafta günü\nyy / yyyy — yıl\nL…LLLL — bağımsız ay\nD…DDD — yılın günü; G — çağ\nAyırıcılar: boşluk, . / - ,\nMetin: \'Tarih:\'; kesme işareti: \'\'\nBüyük/küçük harf önemlidir. Saat simgeleri desteklenmez.\nÖrnek: EEEE, d. MMMM yyyy';

  @override
  String get apodWallpaper => 'NASA APOD — günün astronomi görseli';

  @override
  String get apodWallpaperHint =>
      'NASA APOD’dan günlük görsel. Video günlerinde yakın tarihli bir görsel kullanılır. Boyut ve en boy oranı değişir. Yazar bilgisi ve yayın bağlantısı burada gösterilir. Görseller ilgili hak sahiplerine aittir.';

  @override
  String get backupDriveClientImport =>
      'Client ID ve Secret değerlerini JSON’dan içe aktar';

  @override
  String get backupDriveClientImported =>
      'İstemci bilgileri içe aktarıldı. Google Drive’a bağlanın.';

  @override
  String get backupDriveClientImportFailed =>
      'Bilgiler içe aktarılamadı. Google Cloud’dan TVs and Limited Input devices için en fazla 64 KiB boyutunda bir JSON seçin.';

  @override
  String get dateFormatPreview => 'Önizleme';

  @override
  String get backupDriveConnectionStatus => 'Google Drive bağlantı durumu';

  @override
  String get backupDriveReconnect => 'Google Drive’a yeniden bağlan';

  @override
  String get syncFilesEmpty => 'Henüz eşitleme dosyası yok';

  @override
  String get syncFilesLoadFailed =>
      'Eşitleme dosyaları yüklenemedi. Depolama erişimini kontrol edin.';

  @override
  String get backupSyncNow => 'Şimdi eşitle';

  @override
  String get backupSyncAutomatic => 'Otomatik eşitleme';

  @override
  String get backupLastSync => 'Son eşitleme';

  @override
  String get backupNotSynced => 'Henüz eşitlenmedi';

  @override
  String get backupFileTitle => 'Yedek dosyası';

  @override
  String get backupSyncRefresh => 'Yenile';

  @override
  String get backupSyncRefreshFailed =>
      'Ayarlar eşitlenemedi. Depolama erişimini kontrol edip tekrar deneyin.';

  @override
  String get backupThisTv => 'Bu cihaz';

  @override
  String get backupOtherTv => 'Başka cihaz';

  @override
  String get backupTvUnknown => 'Bilinmeyen cihaz';

  @override
  String get panelTooltips => 'Tüm panellerde araç ipuçlarını göster';

  @override
  String get networkStorageTitle => 'Ağ depolaması';

  @override
  String get usbStorageTitle => 'USB sürücüler';

  @override
  String get storageScreenUnavailable => 'Depolama ayarları kullanılamıyor.';

  @override
  String get appSections => 'Uygulama bölümleri';

  @override
  String get noAppSections => 'Bu uygulama hiçbir bölümde yer almıyor.';

  @override
  String get volumeWidgetSettings => 'Ses düzeyi ayarları';

  @override
  String get volumeWidgetContent => 'Widget içeriği';

  @override
  String get volumeWidgetContentBoth => 'Ses düzeyi ve ses çıkışı';

  @override
  String get volumeWidgetContentVolume => 'Yalnızca ses düzeyi';

  @override
  String get volumeWidgetContentOutput => 'Yalnızca ses çıkışı';

  @override
  String get volumeUpdateInterval => 'Güncelleme aralığı';

  @override
  String get showVolumeOverlay => 'Ses düzeyini uygulamaların üzerinde göster';

  @override
  String get volumeOverlayHelp =>
      'CuteLauncher erişilebilirlik hizmeti etkin olmalıdır.';

  @override
  String get clockHoursColor => 'Saat rengi';

  @override
  String get clockMinutesColor => 'Dakika rengi';

  @override
  String get clockColorMode => 'Saat renk modu';

  @override
  String get clockSingleColor => 'Saat için tek renk';

  @override
  String get clockSplitColors => 'Saat için ayrı renkler';

  @override
  String get clockShowColon => 'İki nokta üst üste göster';

  @override
  String get appLaunchGroup => 'Başlatma';

  @override
  String get applicationInfoSettings => 'Uygulama bilgisi ayarları';

  @override
  String get applicationInfoCheckOnOpen => 'Açılışta durumu kontrol et';

  @override
  String get applicationInfoButtonsHint =>
      'OK — göster veya gizle · ◄ / ► — taşı';

  @override
  String get applicationInfoMovingHint => '▲ / ▼ — taşı · OK veya Geri — bitir';

  @override
  String get applicationInfoProcessHelp =>
      'Başlatıcı açılışta durumu bir kez kontrol edebilir. Durdur ve Yeniden başlat yalnızca uygulama çalışıyorsa görünür. Bu işlemler için elle kontrolü görünür bırakın veya açılışta kontrolü etkinleştirin.';

  @override
  String get applicationInfoNoActions => 'Gösterilecek işlem yok';

  @override
  String get appManagementGroup => 'Uygulamayı yönet';

  @override
  String get appCheckProcess => 'Durumu kontrol et';

  @override
  String get appProcessNotChecked => 'Durum kontrol edilmedi';

  @override
  String get appProcessRunning => 'Çalışıyor';

  @override
  String get appProcessStopped => 'Çalışmıyor';

  @override
  String get weatherCustomServer => 'Özel sunucu (Open-Meteo)';

  @override
  String get widgetsSettingsTitle => 'Widget ayarları';

  @override
  String get widgetSettings => 'Widget ayarları';

  @override
  String get weatherServerUrlImport => 'Dosyadan adres içe aktar';

  @override
  String get weatherServerUrlImportError =>
      'İçe aktarma başarısız: Yalnızca sunucunun temel HTTPS adresini içeren, en fazla 4 KB boyutunda bir UTF-8 metin dosyası seçin.';

  @override
  String get weatherImportReadError =>
      'İçe aktarılacak dosya okunamadı. Dosya erişimini kontrol edin.';

  @override
  String get weatherImportEncodingError =>
      'İçe aktarma başarısız: dosya UTF-8 değil.';

  @override
  String get weatherImportTooLargeError =>
      'İçe aktarma başarısız: dosya 4 KB sınırını aşıyor.';

  @override
  String get weatherImportSaveError =>
      'Değer kaydedilemedi. Yeniden girin veya içe aktarın.';

  @override
  String get weatherTokenInvalid => 'Geçersiz belirteç biçimi.';

  @override
  String get weatherServerUrl => 'Sunucu HTTPS adresi';

  @override
  String get weatherServerUrlHint =>
      '/v1/forecast, kimlik bilgileri, sorgu veya parça içermeyen bir temel HTTPS adresi girin.';

  @override
  String get weatherServerCoordinates => 'Koordinatları gir';

  @override
  String get weatherServerCoordinatesHint =>
      'Enlem ve boylamı virgülle ayırın, ondalık işareti olarak nokta kullanın. Örnek: 50.0, 30.0.';

  @override
  String get weatherIconPack => 'Hava durumu simge seti';

  @override
  String get weatherIconSize => 'Hava durumu simgesi boyutu';

  @override
  String get weatherIconsStandard => 'Standart';

  @override
  String get weatherIconsOutline => 'Çizgili';

  @override
  String get weatherIconsSolid => 'Dolgulu';

  @override
  String get weatherIconsDuotone => 'İki tonlu';

  @override
  String get weatherIconsPixel => 'Piksel';

  @override
  String get weatherTextColor => 'Hava durumu metin rengi';

  @override
  String get weatherIconColor => 'Hava durumu simge rengi';

  @override
  String get weatherIconFollowsText => 'Hava durumu metniyle aynı';

  @override
  String get informationDateColor => 'Tarih rengi';

  @override
  String get clockTextColor => 'Saat rengi';

  @override
  String get weatherServerToken => 'Bearer belirteci (isteğe bağlı)';

  @override
  String get weatherServerTokenImport => 'Belirteci dosyadan içe aktar';

  @override
  String get weatherServerTokenImportError =>
      'İçe aktarma başarısız: Yalnızca belirteci içeren, en fazla 4 KB boyutunda bir UTF-8 metin dosyası seçin.';

  @override
  String get weatherCheckConnection => 'Bağlantıyı denetle';

  @override
  String get weatherServerAccessError =>
      'Sunucu erişimi reddetti. Belirteci ve sunucu izinlerini denetleyin.';

  @override
  String get weatherServerParametersError =>
      'Sunucu istek parametrelerini veya koordinatları reddetti.';

  @override
  String get informationComposition => 'Nesne biçimi';

  @override
  String get informationLayout => 'Blok düzeni';

  @override
  String get informationPositionSize => 'Konum ve boyut';

  @override
  String get informationTypography => 'Yazı tipi ve rakamlar';

  @override
  String get informationColors => 'Renkler ve efektler';

  @override
  String get informationLayers => 'Arka plan katmanları';

  @override
  String get informationAvoidOverlap => 'Ayarlarla bloğun üzerini kapatma';

  @override
  String get weatherPresetBrief => 'Kısa';

  @override
  String get weatherPresetFeels => 'Hissedilen';

  @override
  String get weatherPresetDetails => 'Ayrıntılı';

  @override
  String get informationAvoidOverlapHelp =>
      'Arka plan düzenlenirken ayarlar geçici olarak bloğu en az örten tarafa geçer. İki taraf da doluysa ayrı bir önizleme gösterilir. Çıkışta normal menü tarafına dönülür.';

  @override
  String get informationProfileHelp =>
      'Panel ve arka planın biçimleri ve renkleri bağımsızdır. Hava durumu kaynağı ortaktır. Hızlı ayarlar ve tahmin üst panelin görünümünü kullanır; hızlı ayarların görünürlüğü ve gruplaması ayrı kalır.';

  @override
  String get weatherCompactLayout =>
      'Hava durumu tarihle aynı bloktayken satır sonu boşluk olarak gösterilir. Kayıtlı biçim değişmez.';

  @override
  String get weatherFormatInvalid =>
      'Bir hava durumu alanı ekleyin. En fazla 12 blok, bir satır sonu ve metin alanı başına 60 karakter kullanılabilir.';

  @override
  String get fileManagerPreference => 'Dosya seçme yöntemi';

  @override
  String get fileManagerAsk => 'Her seferinde sor';

  @override
  String get fileManagerBuiltIn => 'Yerleşik';

  @override
  String get fileManagerExternal => 'Harici';

  @override
  String get fileBrowserStartFolder => 'Başlangıç klasörü';

  @override
  String get fileBrowserStorage => 'Cihaz depolaması';

  @override
  String get fileBrowserDownloads => 'İndirilenler';

  @override
  String get fileBrowserLastFolder => 'Son açılan klasör';

  @override
  String get fileBrowserSort => 'Sıralama ölçütü';

  @override
  String get fileBrowserSortName => 'Ad';

  @override
  String get fileBrowserSortDate => 'Değiştirilme tarihi';

  @override
  String get fileBrowserSortSize => 'Boyut';

  @override
  String get fileBrowserOrder => 'Sıralama düzeni';

  @override
  String get fileBrowserAscending => 'Artan';

  @override
  String get fileBrowserDescending => 'Azalan';

  @override
  String get fileBrowserFoldersFirst => 'Klasörler her zaman önce';

  @override
  String get fileBrowserShowHidden => 'Gizli dosya ve klasörleri göster';

  @override
  String get fileBrowserShowDetails => 'Boyut ve tarihi göster';

  @override
  String get fileBrowserOptionsHelp =>
      'Önce seçili klasör veya seçilen resmin kaynak klasörü açılır. Son açılan klasör, iptalden sonra da her işlem için ayrı hatırlanır. Klasör kullanılamıyorsa cihaz depolaması veya İndirilenler açılır. Klasör geçmişi yalnızca bu cihazda tutulur.';

  @override
  String get fileBrowserSaveFailed =>
      'Dosya tarayıcısı ayarları kaydedilemedi.';

  @override
  String get settingsSectionStyle => 'Grup görünümü';

  @override
  String get settingsSectionAccentBand => 'Vurgu şeridi';

  @override
  String get settingsSectionSurface => 'Ortak yüzey';

  @override
  String get panelTextAndButtonsGroup => 'Metin ve düğmeler';

  @override
  String get settingsGroupScene => 'Sahne';

  @override
  String get settingsGroupSky => 'Gökyüzü ve hava';

  @override
  String get settingsGroupAnimation => 'Animasyon ve önizleme';

  @override
  String get settingsGroupSource => 'Kaynak';

  @override
  String get settingsGroupImageChange => 'Görsel değişimi';

  @override
  String get settingsGroupBrightness => 'Parlaklık düzeyleri';

  @override
  String get settingsGroupDisplay => 'Görüntüleme';

  @override
  String get settingsGroupCredentials => 'Bağlantı bilgileri';

  @override
  String get settingsGroupClient => 'İstemci parametreleri';

  @override
  String get settingsGroupAccount => 'Hesap bağlantısı';

  @override
  String get settingsGroupIndicators => 'Göstergeler ve mesajlar';

  @override
  String get nightModePanelFill => 'Ay simgesi için vurgu rengi';

  @override
  String get settingsGroupFocusShape => 'Odak görünümü';

  @override
  String get settingsGroupBorder => 'Kenarlık';

  @override
  String get settingsGroupMotion => 'Hareket';

  @override
  String get settingsGroupControl => 'Kontroller';

  @override
  String get settingsGroupPositionSize => 'Konum ve boyut';

  @override
  String get settingsGroupGroupsBackground => 'Gruplar ve arka plan';

  @override
  String get settingsGroupText => 'Metin';

  @override
  String get settingsGroupLayout => 'Yerleşim';

  @override
  String get settingsGroupHeadings => 'Başlıklar';

  @override
  String get settingsGroupLaunchTarget => 'Ne başlatılacak';

  @override
  String get settingsGroupLaunchTiming => 'Ne zaman başlatılacak';

  @override
  String get settingsGroupBlockPosition => 'Blok konumu';

  @override
  String get settingsGroupBlockContent => 'Blok içeriği';

  @override
  String get settingsGroupLayers => 'Görüntüleme katmanları';

  @override
  String get settingsGroupAccess => 'Erişim';

  @override
  String get settingsGroupContent => 'İçerik';

  @override
  String get settingsGroupSourcesLimits => 'Kaynaklar ve sınırlar';

  @override
  String get settingsGroupCards => 'Kartlar';

  @override
  String get settingsGroupStorage => 'Depolama';

  @override
  String get settingsGroupMode => 'Mod';

  @override
  String get settingsGroupExceptions => 'İstisnalar';

  @override
  String get settingsGroupCurrentAction => 'Geçerli işlem';

  @override
  String get settingsGroupHours => 'Çalışma saatleri';

  @override
  String get settingsGroupSourceAccess => 'Kaynak ve erişim';

  @override
  String get settingsGroupUpdate => 'Güncelleme';

  @override
  String get settingsGroupSystemCommands => 'Sistem ve komutlar';

  @override
  String get weatherTemplateWarning => 'Uyarı';

  @override
  String get weatherTemplateDescription => 'Simgesiz açıklama';

  @override
  String get weatherTemplateIcon => 'Simge';

  @override
  String get weatherTemplateBracesError =>
      'Eşleşen süslü parantezleri kontrol edin. Normal metin için parantezi iki kez yazın.';

  @override
  String get weatherTemplateUnknownError => 'Bilinmeyen kod:';

  @override
  String get weatherTemplateBreakError =>
      'Yalnızca bir satır sonuna izin verilir.';

  @override
  String get weatherTemplateValueError => 'En az bir hava durumu kodu ekleyin.';

  @override
  String get weatherTemplateLengthError =>
      'Biçim çok uzun: en fazla 2048 karakter ve 64 öğe.';

  @override
  String get sectionTitleSize => 'Bölüm başlığı boyutu';

  @override
  String get sectionTitleGap => 'Başlığın altındaki boşluk';

  @override
  String get backupSyncResume => 'Senkronizasyona devam et';

  @override
  String get backupSyncUseLocal => 'Bu cihazın ayarlarını kullan';

  @override
  String get backupSyncUseRemote => 'Depolamadaki ayarları kullan';

  @override
  String get backupSyncMergeLocal => 'Bu cihaza öncelik vererek birleştir';

  @override
  String get backupSyncMergeRemote => 'Depolamaya öncelik vererek birleştir';

  @override
  String backupSyncPreviousDate(String date) {
    return 'Bu cihazın son senkronizasyonu: $date';
  }

  @override
  String backupSyncRemoteDate(String date) {
    return 'Depolamadaki kopya: $date';
  }

  @override
  String get appPermissionsTitle => 'Uygulama izinleri';

  @override
  String get appPermissionsGrant => 'İzin ver ve etkinleştir';

  @override
  String get appPermissionsRestore => 'Devre dışı kalınca geri yükle';

  @override
  String get appPermissionsReconnect => 'Hizmeti yeniden bağla';

  @override
  String get appPermissionsDisable => 'Hizmeti ve geri yüklemeyi kapat';

  @override
  String get appPermissionsAutoStart => 'Otomatik başlatma';

  @override
  String get appPermissionsBackground => 'Arka plan etkinliği';

  @override
  String get appPermissionsPending =>
      'Geri yükleme burada izin verildikten sonra başlar.';

  @override
  String get appPermissionsRetry =>
      'Geri yükleme bekliyor. ADB bağlantısını kontrol edin; denemeler otomatiktir.';

  @override
  String get appPermissionsIdentity =>
      'Uygulama imzası değişti. Yeniden izin verin.';

  @override
  String get appPermissionsEmpty =>
      'Erişilebilirlik hizmeti olan başka uygulama yok.';

  @override
  String get appPermissionsError =>
      'İşlem tamamlanamadı. ADB bağlantısını kontrol edip durumu yenileyin. Bazı değişiklikler uygulanmış olabilir.';

  @override
  String get appPermissionsConfirm =>
      'Erişilebilirlik, otomatik başlatma ve arka plan etkinliğine izin verilip hizmet etkinleştirilsin mi? Yalnızca donanım yazılımının desteklediği işlemler uygulanır. Erişilebilirlik, arayüz olaylarını okuyabilir ve adınıza işlem yapabilir.';

  @override
  String get appPermissionsHelp =>
      'Burada izin verdiğiniz hizmetler için geri yükleme varsayılan olarak açıktır. Android ayarlarında kapatılsa bile izinleri ve hizmeti geri yükler. Geri yüklemeyi kapatmak mevcut erişimleri korur. Hizmeti kapatmak geri yüklemeyi de durdurur; otomatik başlatma ve arka plan izinleri kalır. Yeniden bağlama yalnızca bu hizmeti yeniden başlatır, uygulama hatalarını düzeltmez. ADB gereklidir; Android kontrolleri geciktirebilir. Otomatik başlatma uygulama ekranını açmaz. Durumlar son kontrolü gösterir; desteklenmeyen işlemlere izin verilmez.';

  @override
  String get weatherFieldUnsupported => 'Bu kaynak tarafından desteklenmiyor';

  @override
  String get weatherFieldMissing => 'Geçerli yanıtta veri yok';

  @override
  String get weatherCityOnly => 'Yalnızca şehir';

  @override
  String get weatherMissingAsDash => 'Eksik veriler için çizgi göster';

  @override
  String get weatherPanelAlignment => 'Üst panel hava durumu satır hizalaması';

  @override
  String get syncProtection => 'Belirteçler ve koruma';

  @override
  String get syncKey => 'Ortak eşitleme anahtarı';

  @override
  String get syncKeyShow => 'Anahtarı göster';

  @override
  String get syncKeyCreate => 'Anahtar oluştur';

  @override
  String get syncKeyInvalid => '64 karakterli onaltılık bir anahtar girin.';

  @override
  String get syncKeyHelp =>
      'Belirteçler ve hesaplar için tüm cihazlarda aynı anahtarı kullanın. Bir cihazda oluşturup diğerlerine aktarın. Anahtarı saklayın: korunan veriler onsuz okunamaz. Değiştirirken tüm cihazları güncelleyin. Android izinleri ve donanım anahtarları yerel kalır.';

  @override
  String get syncFiles => 'Eşitleme dosyaları';

  @override
  String get syncCleanup => 'Eski dosyaları temizle';

  @override
  String get syncCleanupFailed =>
      'Bazı eski dosyalar silinemedi. Temizlemeyi yeniden deneyin.';

  @override
  String get syncDeleteConfirm => 'Seçilen eşitleme dosyası silinsin mi?';

  @override
  String get syncDeleteFailed =>
      'Eşitleme dosyası silinemedi. Silme izinlerini kontrol edip tekrar deneyin.';

  @override
  String get backupAccount => 'Hesap';

  @override
  String get backupNewAccount => 'Başka hesap bağla';

  @override
  String get backupSetupWizard => 'Kurulum sihirbazı';

  @override
  String get backupSetupSummary => 'Özet';

  @override
  String get backupSetupNext => 'İleri';

  @override
  String get backupSetupBack => 'Geri';

  @override
  String get backupFirstCopy => 'İlk yedeği şimdi oluştur';

  @override
  String get backupSyncAll => 'Her şeyi eşitle';

  @override
  String get backupFirstExchange => 'İlk aktarım';

  @override
  String get backupNoRemote =>
      'Depolamada ayar yok. Bu cihaz kendi ayarlarını yükleyecek.';

  @override
  String get backupSetupStart => 'Etkinleştir';

  @override
  String get backupPassword => 'Veri şifreleme parolası';

  @override
  String get backupPasswordRepeat => 'Parolayı tekrarla';

  @override
  String get backupPasswordMismatch => 'Parolalar eşleşmiyor';

  @override
  String get backupAccountLocalHelp =>
      'Bağlı bir hesap veya aynı türden başka bir hesap kullanın. Kimlik bilgileri bu cihazda kalır. Yedekleme ve eşitleme dosyalarını ayrı yönetir.';

  @override
  String get backupPasswordOptionalHelp =>
      'İsteğe bağlı. Aktarılabilir belirteçler dahil tüm dosyayı şifreler. Parola yoksa şifreleme yapılmaz. Boş değer şifrelemeyi kapatır. Diğer cihazlar aynı parolayı kullanmalıdır.';

  @override
  String get backupYandexDisk => 'Yandex Disk';

  @override
  String get backupYandexHelp =>
      'Disk uygulama klasörüne erişimi olan bir Yandex OAuth uygulamasının Client ID ve Client Secret bilgilerini girin. Bağlanın ve kodu telefonunuzda onaylayın. Tüm cihazlarda aynı OAuth istemcisini ve hesabı kullanın.';

  @override
  String get backupYandexConnect => 'Yandex Disk bağla';

  @override
  String get backupYandexReconnect => 'Yandex Disk’a yeniden bağlan';

  @override
  String get backupYandexConnectionStatus => 'Yandex Disk bağlantı durumu';

  @override
  String get yandexCodeExpired =>
      'Yandex Disk oturum açma işlemi zaman aşımına uğradı. Yeni bir kod almak için Hesabı kontrol et ve kaydet\'i seçin.';

  @override
  String get yandexConfigurationError =>
      'Müşteri Kimliği / Müşteri Sırrı — Yandex OAuth';

  @override
  String get backupSmb => 'Samba / SMB 2–3';

  @override
  String get smbUrl => 'Klasör SMB adresi';

  @override
  String get smbUrlExample => 'Örnek: smb://192.168.1.10/Backups/CuteLauncher';

  @override
  String get smbAddressImport => 'SMB adresini dosyadan içe aktar';

  @override
  String get smbAddressImportError =>
      'SMB adresi içe aktarılamadı. Tek bir smb:// adresi içeren UTF-8 metin dosyası seçin.';

  @override
  String get smbPassword => 'Parola';

  @override
  String get smbAnonymousAccess => 'Anonim erişim';

  @override
  String get smbHelp =>
      'Mevcut bir ağ klasörü girin: smb://server/share/CuteLauncher. Klasöre erişimi olan kullanıcı adı ve parola girin; etki alanı hesabı için DOMAIN\\user kullanın. Sunucu kimlik bilgileri olmadan bağlantıya izin veriyorsa anonim erişimi açın. SMB 2 veya 3 otomatik seçilir. Yedekleme ve eşitleme için okuma, yazma ve silme izinleri gerekir.';

  @override
  String get recentRamTitle => 'RAM';

  @override
  String recentRamUsed(String used, String total, String percent) {
    return 'Kullanılan: $used / $total · %$percent';
  }

  @override
  String recentRamAvailable(String value) {
    return 'Kullanılabilir: $value';
  }

  @override
  String get recentRamUnloaded => 'Bellekten kaldırıldı';

  @override
  String get recentRamUnavailable => 'Veri yok';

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
      'Seçilen depolamada zaten eşitleme ayarları var. Bunları bu cihaza uygulamayı, bu cihazın ayarlarıyla değiştirmeyi veya birleştirmeyi seçin. Birleştirme sırasında farklılık varsa seçtiğiniz öncelik kullanılır. Aktarım, sihirbazın son adımındaki onaydan sonra başlar.';

  @override
  String get launcherSettings => 'Başlatıcı ayarları';

  @override
  String get launcherFunctions => 'Başlatıcı özellikleri';

  @override
  String get widgetsAndPanels => 'Widget’lar ve paneller';

  @override
  String get launcherDefaultAndAdb => 'Varsayılan başlatıcı ve ADB';

  @override
  String get defaultLauncherViaAdb => 'ADB ile ayarla';

  @override
  String get defaultLauncherViaAccessibility =>
      'Erişilebilirlik ile varsayılan başlatıcıyı ayarla';

  @override
  String get automationAndComfort => 'Otomasyon ve konfor';

  @override
  String get maintenanceAndBackup => 'Bakım ve yedeklemeler';

  @override
  String get performanceAndDiagnostics => 'Performans ve tanılama';

  @override
  String get nightModeAndBrightness => 'Gece modu ve parlaklık';

  @override
  String get systemAndNotifications => 'Sistem ve bildirimler';

  @override
  String get settingsGeneralGroup => 'Genel';

  @override
  String get settingsManagementGroup => 'Yedekleme ve senkronizasyon';

  @override
  String get settingsMaintenanceGroup => 'Bakım';

  @override
  String get supportDeveloper => 'Geliştiriciyi destekle';

  @override
  String get comingSoon => 'Yakında';

  @override
  String get mediaFolderSource => 'Klasörden fotoğraf veya video';

  @override
  String get mediaFolderHelp =>
      'Fotoğraflar seçilen aralık dolduğunda değişir. Video değiştirme açıkken her video aynı süre dolana kadar döngüde oynar. Kapalıyken video, oynatma bittiğinde değişir.';

  @override
  String get mediaFolderTimedVideo => 'Video değiştirme';

  @override
  String get mediaFolderNext => 'Sonraki dosya';

  @override
  String get mediaFolderError =>
      'Dosyalar açılamadı. Erişimi ve dosya biçimlerini kontrol edin.';

  @override
  String get settingsScreensaverGroup => 'Ekran koruyucu';

  @override
  String get homeSectionsGroup => 'Bölümler ve uygulamalar';

  @override
  String get homeVisualGroup => 'Görünüm';

  @override
  String get feedsAndOrder => 'Akışlar ve sıralama';

  @override
  String get visibleFeeds => 'Görünür akışlar';

  @override
  String get hiddenFeeds => 'Gizli akışlar';

  @override
  String get appChannelsOrderHint =>
      'Taşımak için ◄ / ► tuşuna basın. ▲ / ▼ sıralar veya listeler arasında taşır. OK veya Geri bitirir.';

  @override
  String get controlAndAccessGroup => 'Kontroller ve erişim';

  @override
  String get repairsAndDiagnosticsGroup => 'Düzeltmeler ve tanılama';

  @override
  String get appsAndServicesGroup => 'Uygulamalar ve hizmetler';

  @override
  String get deviceAndStatusGroup => 'Cihaz ve durum';

  @override
  String get supportProjectGroup => 'Proje desteği';

  @override
  String get deletionGroup => 'Silme';

  @override
  String get memoryOff => 'Kapalı';

  @override
  String get memoryArtworkDisk => 'Diskteki simgeler ve afişler';

  @override
  String get memoryDiskCaches => 'Disk önbellekleri';

  @override
  String get memoryClearOne => 'Temizle';

  @override
  String get memoryCacheHelp => 'Önbellekler nasıl çalışır?';

  @override
  String get memoryCacheExplanation =>
      'RAM’deki görüntüler daha hızlı açılır. Yüksek sınırlar daha fazla RAM kullanabilir. Kodu çözülen görüntüler gösterime hazırdır.\n\nDiskteki kopyalar yeniden başlatıldığında korunur. Depolama yavaşsa önbelleği kapatmayı deneyin. Kopyalar silinir ve kapakları yeniden indirmek veri kullanımını artırabilir. Özel afişler korunur.\n\nÖn yükleme yakındaki kartları hazırlar. Kaydırma takılırsa kart sayısını azaltın veya ön yüklemeyi kapatın.';

  @override
  String get memoryLimitsLocked =>
      'Bellek tasarrufu RAM ve ön yüklemeyi sınırlar. Disk sınırları değiştirilebilir.';

  @override
  String get memoryOccupied => 'Kullanılan bellek';

  @override
  String get memorySettings => 'Sınırlar ve önbellekler';

  @override
  String get memoryDecodedApps => 'Çözülmüş uygulama ve arayüz görselleri';

  @override
  String get memoryDecodedPosters => 'Çözülmüş posterler';

  @override
  String get memoryPreload => 'Posterleri önceden yükle (kart)';

  @override
  String get memoryBackgroundClear =>
      'Başlatıcıdan çıkarken RAM önbelleklerini temizle';

  @override
  String get memoryResetLimits => 'Varsayılan bellek sınırlarını geri yükle';

  @override
  String get memoryClearDisk => 'Diskteki tüm görüntü önbelleklerini temizle';

  @override
  String get memoryFreed => 'Boşaltılan alan';

  @override
  String get memoryDiskFailed =>
      'Disk önbelleği temizlenemedi. Tekrar deneyin.';

  @override
  String get memoryLimitsFailed =>
      'Bellek ayarları kaydedilemedi. Tekrar deneyin.';

  @override
  String get memoryClearRam => 'RAM önbelleklerini temizle';

  @override
  String get posterCacheRam => 'RAM’deki poster önbelleği';

  @override
  String get posterCacheDisk => 'Diskteki poster önbelleği';

  @override
  String get memoryAppChannelPosters => 'Uygulama akışı posterleri';

  @override
  String get posterCacheSaveFailed => 'Poster önbelleği sınırı kaydedilemedi.';

  @override
  String get appChannelsSectionSettings => 'Bölüm ayarları';

  @override
  String get appFeedLiveBadge => 'Canlı';

  @override
  String get appFeedShowGenre => 'Türü göster';

  @override
  String get appFeedRatingFormat => 'Puan biçimi';

  @override
  String get settingsLoadFailed => 'Ayarlar yüklenemedi.';

  @override
  String get diagnosticsReportsAndRecording => 'Raporlar ve kayıt';

  @override
  String get diagnosticsClearRecordingConfirm =>
      'Kayıt durdurulsun ve bu oturumda toplanan veriler silinsin mi?';

  @override
  String get appChannelVisible => 'Akışı göster';

  @override
  String get renameAppChannel => 'Akışı yeniden adlandır';

  @override
  String get feedAppNameInTitle => 'Akış başlığında uygulama adı';

  @override
  String get movingSectionsHint =>
      '▲ / ▼ — taşı · OK veya Geri — bitir. Bölümü gizlemek veya göstermek için liste sınırını geçin.';

  @override
  String get cuteLauncherSettings => 'CuteLauncher ayarları';

  @override
  String get hiddenSectionBadge => 'Gizli';

  @override
  String get buttonsAndFocus => 'Düğmeler ve odak';

  @override
  String get systemTiles => 'Sistem kutucukları';

  @override
  String get compatibilityGroup => 'Uyumluluk';

  @override
  String get storageDevicesGroup => 'Depolama aygıtları';

  @override
  String get overAppsGroup => 'Diğer uygulamaların üzerinde';

  @override
  String get remotePanelAssignButton => 'Paneli açmak için düğme ata';

  @override
  String get launcherChooseInAndroid => 'Android’de başlatıcı seç';

  @override
  String get openAndroidSettings => 'Android ayarlarını aç';

  @override
  String get applicationsTabAll => 'Tümü';

  @override
  String get applicationsTabSystem => 'Sistem';

  @override
  String get applicationsTabHidden => 'Gizli';

  @override
  String get fileSettingsGroup => 'Dosyalar';

  @override
  String get builtInBrowserOptions => 'Yerleşik dosya yöneticisi seçenekleri';

  @override
  String get remoteMappingsLimit =>
      'Zaten 64 düğme ataması var. Yeni bir atama eklemek için birini kaldırın.';

  @override
  String get groupTimerChoice => 'Zamanlayıcı seçimi';

  @override
  String get groupTimerDisplay => 'Zamanlayıcı görünümü';

  @override
  String get groupServiceStatus => 'Hizmet durumu';

  @override
  String get groupServiceControl => 'Hizmet denetimleri';

  @override
  String get groupFeedPosters => 'Akış posterleri';

  @override
  String get groupAppImages => 'Uygulama kutucukları';

  @override
  String get groupDecodedImages => 'Kodu çözülmüş görseller (RAM)';

  @override
  String get groupLandscapeSeasons => 'Manzara ve mevsimler';

  @override
  String get groupAllFeedScrolling => 'Tüm akışlarda başlık kaydırma';

  @override
  String get groupVpnConnection => 'VPN bağlantısı';

  @override
  String get groupVpnTiming => 'VPN başlatma zamanı';

  @override
  String get groupLowBattery => 'Düşük pil';

  @override
  String get groupCollectData => 'Veri toplama';

  @override
  String get groupResultsExport => 'Sonuçlar ve dışa aktarma';

  @override
  String get groupStorageProtection => 'Depolama ve koruma';

  @override
  String get groupAutomation => 'Otomasyon';

  @override
  String get groupOnDevice => 'Bu cihazda';

  @override
  String get groupFromList => 'Listeden';

  @override
  String get wallpaperFreeze => 'Duvar kâğıdını sabitle';

  @override
  String get wallpaperUnfreeze => 'Duvar kâğıdını serbest bırak';

  @override
  String get wallpaperDownload => 'Duvar kâğıdını indir';

  @override
  String get wallpaperDownloaded =>
      'Duvar kâğıdı İndirilenler klasörüne kaydedildi.';

  @override
  String get wallpaperDownloadFailed =>
      'Duvar kâğıdı İndirilenler klasörüne kaydedilemedi.';

  @override
  String get wallpaperFreezeFailed =>
      'Duvar kâğıdı değiştirme modu güncellenemedi.';

  @override
  String get newYearTitle => 'Yılbaşı süsleri';

  @override
  String get disableNewYearWallpaper => 'Yılbaşı duvar kâğıtlarını kapat';

  @override
  String get enableNewYearWallpaper => 'Yılbaşı duvar kâğıtlarını etkinleştir';

  @override
  String get newYearWallpaperSettings => 'Yılbaşı duvar kâğıdı ayarları';

  @override
  String get newYearYear => 'Yılbaşı';

  @override
  String get newYearUpcomingWish => 'Şimdiden mutlu yıllar!';

  @override
  String get newYearWish => 'Mutlu yıllar!';

  @override
  String get newYearIntro =>
      'Mandalinalar tatlı, kumandanız elinizin altında olsun. Sevdiklerinizle en sevdiğiniz filmi yüzüncü kez bile keyifle izleyin. Tek tartışmanız ne izleyeceğiniz olsun ve CuteLauncher ilk tuşta açsın.';

  @override
  String get newYearAppearance => 'Süsleme ayarları';

  @override
  String get newYearCountdownTitle => 'Yeni yıla kalan süre…';

  @override
  String get newYearMidnightPreview => 'Yılbaşı gece yarısını önizle';

  @override
  String get newYearWhen => 'Ne zaman etkin';

  @override
  String get newYearDates => '1 Aralık–10 Ocak';

  @override
  String get newYearAlways => 'Her zaman açık';

  @override
  String get newYearOff => 'Kapalı';

  @override
  String get newYearMotion => 'Süsleri canlandır';

  @override
  String get newYearWidgetsAndGarland => 'Widget’lar ve ışık dizisi';

  @override
  String get newYearTilesAndSections => 'Kutucuklar ve bölümler';

  @override
  String get newYearDesktop => 'Ana ekran';

  @override
  String get newYearWidgetColor => 'Widget rengi';

  @override
  String get newYearWidgets => 'Widget süsleri';

  @override
  String get newYearGarland => 'Işık dizisi';

  @override
  String get newYearPath => 'Işık düzeni';

  @override
  String get newYearTop => 'Üst kenarda';

  @override
  String get newYearFrames => 'İki çerçeve';

  @override
  String get newYearToys => 'Ağaç süsleri';

  @override
  String get newYearLeft => 'Sol takım';

  @override
  String get newYearRight => 'Sağ takım';

  @override
  String get newYearGlass => 'Nostaljik cam';

  @override
  String get newYearCrystal => 'Buz kristalleri';

  @override
  String get newYearForest => 'Orman süsleri';

  @override
  String get newYearSweets => 'Zencefilli kurabiye ve şekerler';

  @override
  String get newYearSky => 'Yıldızlı gökyüzü';

  @override
  String get newYearWood => 'Boyalı ahşap';

  @override
  String get newYearCycle => 'Sırayla';

  @override
  String get newYearSpruce => 'Çam dalları';

  @override
  String get newYearGifts => 'Ana ekranda hediyeler';

  @override
  String get newYearSnow => 'Normal duvar kâğıtlarında kar';

  @override
  String get newYearTinsel => 'Kutucukları süsle';

  @override
  String get newYearAppTiles => 'Uygulama kutucukları';

  @override
  String get newYearTileTinsel => 'Sim';

  @override
  String get newYearVelvet => 'Kadife fiyonk';

  @override
  String get newYearOpenedGift => 'Yarı açılmış hediye';

  @override
  String get newYearFrostedGlass => 'Camda kırağı';

  @override
  String get newYearTreePendant => 'Ağaç süsleri';

  @override
  String get newYearRibbonColor => 'Kurdele rengi';

  @override
  String get newYearRibbon => 'Başlık kurdeleleri';

  @override
  String get newYearPanels => 'Ayar panelleri';

  @override
  String get newYearBeads => 'Kenarda cam boncuklar';

  @override
  String get newYearDivider => 'Başlığın altında çam dalı';

  @override
  String get newYearCorner => 'Köşede toplar';

  @override
  String get newYearAccents => 'Başlık yanında ışıklar';

  @override
  String get backupCopiesTitle => 'Yedekler';

  @override
  String get backupSetupCopy => 'Yedeklemeyi ayarla';

  @override
  String get backupSetupSync => 'Eşitlemeyi ayarla';

  @override
  String get backupCreating => 'Yedek oluşturuluyor';

  @override
  String get backupExchanging => 'Eşitleniyor';

  @override
  String get backupChooseAccount => 'Hesap seç';

  @override
  String get backupCreateAccount => 'Yeni oluştur';

  @override
  String get backupSelectThis => 'Bu hesabı seç';

  @override
  String get backupAccountName => 'Hesap adı';

  @override
  String get backupDeleteAccount => 'Hesabı sil';

  @override
  String get backupLocalSettings => 'Yerel yedek ayarları';

  @override
  String get backupSetPassword => 'Parola belirle';

  @override
  String get backupChangePassword => 'Parolayı değiştir';

  @override
  String get backupRemovePassword => 'Parolayı kaldır';

  @override
  String get backupStay => 'Kal';

  @override
  String get backupDiscard => 'Değişiklikleri at';

  @override
  String get backupPasswordTitle => 'Yedek parolası';

  @override
  String get backupExchangeHint =>
      'TV ayarları depolanan ayarlarla karşılaştırılıyor.';

  @override
  String get backupCreatingHint =>
      'TV ayarları seçilen depolamaya kaydediliyor.';

  @override
  String get backupCopyOptions => 'Yedekleme ayarları';

  @override
  String get backupStorageMissing => 'Depolama ayarlanmadı';

  @override
  String get backupSetupHint => 'TV ayarları için depolama seçin.';

  @override
  String get backupAfterSetup => 'Kurulumdan sonra';

  @override
  String get backupPasswordSet => 'Ayarlı';

  @override
  String get backupPasswordUnset => 'Ayarlanmadı';

  @override
  String get backupCopyFailedTitle => 'Yedekleme başarısız';

  @override
  String get backupSyncFailedTitle => 'Eşitleme başarısız';
}
