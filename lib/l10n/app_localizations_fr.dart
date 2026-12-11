// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get aerialCollection => 'Collection';

  @override
  String get aerialShuffle => 'Mélanger toutes les collections';

  @override
  String get aerialHint =>
      'Les vidéos tournent en boucle sans son. La vidéo actuelle reste disponible hors ligne. Chaque téléchargement est limité à 256 Mio.';

  @override
  String get aerialUnavailable => 'Impossible de charger une nouvelle vidéo.';

  @override
  String get aerialDownload => 'Téléchargement de la vidéo';

  @override
  String get aerialValidation => 'Vérification de la lecture';

  @override
  String get weatherWindDirection => 'Direction du vent';

  @override
  String get weatherPrecipitationProbability => 'Probabilité de précipitations';

  @override
  String get smoothRowScroll => 'Défilement fluide des rangées';

  @override
  String get rowScrollSpeed => 'Vitesse de défilement des rangées';

  @override
  String get smoothSectionScroll => 'Défilement fluide entre les sections';

  @override
  String get sectionScrollSpeed => 'Vitesse de défilement entre les sections';

  @override
  String get replaceAppLayoutPending =>
      'L’application est installée. Ses positions seront restaurées à la prochaine actualisation de la liste des applications.';

  @override
  String get replaceApp => 'Remplacer depuis un APK';

  @override
  String get replaceInSection => 'Remplacer dans la section';

  @override
  String replaceAppConfirm(String oldApp, String newApp) {
    return 'ADB supprimera $oldApp et ses données, puis installera $newApp. La nouvelle application prendra sa place dans vos sections.';
  }

  @override
  String get replaceAppInvalid =>
      'Choisissez un APK autonome compatible avec ce téléviseur.';

  @override
  String get replaceAppInstalled =>
      'L’application choisie est déjà installée. Choisissez un autre APK.';

  @override
  String get replaceAppPartial =>
      'L’ancienne application a été supprimée. L’installation n’a pas pu être confirmée. Vérifiez les applications installées et installez l’APK choisi si nécessaire.';

  @override
  String remoteMappingActionsRequired(String addAction) {
    return 'La liste des actions est vide. Sélectionnez « $addAction ».';
  }

  @override
  String get remoteDpadUp => 'Haut';

  @override
  String get remoteDpadDown => 'Bas';

  @override
  String get remoteDpadLeft => 'Gauche';

  @override
  String get remoteDpadRight => 'Droite';

  @override
  String get remoteAddAction => 'Ajouter une action';

  @override
  String get remoteRemoveAction => 'Supprimer l’action sélectionnée';

  @override
  String get remoteActionDelay => 'Pause avant l’action (secondes)';

  @override
  String get screenshotSaveFolder => 'Dossier de destination';

  @override
  String get screenshotDelay => 'Délai de capture';

  @override
  String get screenshotSettingsSaveFailed =>
      'Impossible d’enregistrer les paramètres de capture.';

  @override
  String get screenshotCaptureFailed =>
      'Impossible d’enregistrer la capture. Vérifiez la connexion ADB locale et le dossier de destination.';

  @override
  String get screenshotSettingsHelp =>
      'Prenez une capture ici ou attribuez cette action à une touche de la télécommande. Les deux options nécessitent une connexion ADB locale.';

  @override
  String get appIconPack => 'Pack d’icônes des applications';

  @override
  String get appIconPackHint =>
      'Installez un pack d’icônes compatible avec ADW, Apex ou Nova sur le téléviseur, puis rouvrez cette liste.';

  @override
  String get videoFolderSource => 'Vidéos d’un dossier';

  @override
  String get videoFolderPlayback => 'Lecture';

  @override
  String get videoFolderNext => 'Vidéo suivante';

  @override
  String get videoFolderError =>
      'Aucune vidéo lisible. Vérifiez le dossier, l’accès aux fichiers et les formats vidéo.';

  @override
  String get videoFolderHelp =>
      'Les vidéos sont lues en boucle sans son. Le tri par date commence par le dernier fichier modifié. Les sous-dossiers sont exclus. Formats : MP4/M4V, WebM et MKV. Limites : 256 Mio si la taille est connue et 3840×2160.';

  @override
  String get scrollContentLabels =>
      'Faire défiler les libellés longs des rangées';

  @override
  String get contentLabelScrollMode => 'Mode de défilement';

  @override
  String get contentLabelScrollRestart => 'Reprendre au début';

  @override
  String get contentLabelScrollLoop => 'En boucle';

  @override
  String get contentAppTileStyle => 'Source de l’apparence';

  @override
  String get contentTileOwnAppearance => 'Apparence personnalisée';

  @override
  String get contentTileCommonAppearance => 'Apparence commune';

  @override
  String get contentUseSourceLabels =>
      'Utiliser les libellés de l’apparence sélectionnée';

  @override
  String get contentLabelSelected => 'Carte sélectionnée uniquement';

  @override
  String get contentLabelAll => 'Toutes les cartes';

  @override
  String get weatherTextResetFormat => 'Réinitialiser le format';

  @override
  String get settingsReportFile => 'Fichier du rapport';

  @override
  String get homeVisibleRowsLabel => 'Lignes entièrement visibles';

  @override
  String get watchNextEmpty =>
      'Aucune carte de reprise de lecture pour le moment';

  @override
  String get inputsUnavailableStatus => 'Aucune entrée disponible';

  @override
  String get remoteButtonsNoEvents => 'Aucun événement pour le moment';

  @override
  String get informationBackgroundVerticalOffset => 'Décalage vertical';

  @override
  String get informationResetPositionSize =>
      'Réinitialiser tous les paramètres de cet écran';

  @override
  String get weatherIconsGeometric => 'Géométriques';

  @override
  String get weatherIconsCircled => 'Cerclées';

  @override
  String get informationCommonAppearance => 'Paramètres communs';

  @override
  String get informationTimeFormat => 'Format de l’heure';

  @override
  String get informationDateFormat => 'Format de la date';

  @override
  String get informationInheritPanelTypography =>
      'Hériter de l’apparence du panneau supérieur';

  @override
  String get informationResetTypography => 'Réinitialiser les paramètres';

  @override
  String get alignSectionTitles =>
      'Aligner les titres des sections sur les vignettes';

  @override
  String get homeAppName => 'Nom de l’application sur l’écran d’accueil';

  @override
  String get restoreSystemAppName => 'Rétablir le nom système';

  @override
  String get settingsScrollbar => 'Barre de défilement';

  @override
  String get settingsScrollbarHidden => 'Masquer complètement';

  @override
  String get settingsScrollbarOnScroll => 'Afficher pendant le défilement';

  @override
  String get settingsScrollbarAlways => 'Toujours afficher';

  @override
  String get volumeKeysTitle => 'Maintenir les touches de volume';

  @override
  String get volumeKeysMode => 'Mode de correction';

  @override
  String get volumeKeysAuto => 'Auto : tant que le panneau est visible';

  @override
  String get volumeKeysTimed => 'Pause temporisée';

  @override
  String get volumeKeysRepeat => 'Répétition personnalisée';

  @override
  String get volumeKeysDuration => 'Durée de la pause';

  @override
  String get volumeKeysHelp =>
      'Sur certains Android TV et Google TV, l’interception des touches par l’accessibilité perturbe la répétition du volume. Cela peut toucher toutes les applications tant que le service est activé.\n\n« Auto : tant que le panneau est visible » est le mode recommandé par défaut à l’activation du remappage. L’apparition de l’indicateur suspend le filtrage. Après le délai choisi, la fenêtre est vérifiée : la pause se prolonge tant qu’elle est visible, jusqu’à une minute. Si elle est inaccessible, un minuteur est utilisé.\n\n« Pause temporisée » rétablit le filtrage 3, 5, 10, 15 ou 30 secondes après la dernière apparition reconnue du panneau. Essayez ce mode si Auto est instable ; augmentez la durée si la pause est trop courte.\n\n« Répétition personnalisée » règle le volume jusqu’au relâchement. Le micrologiciel doit transmettre l’appui et le relâchement au service. Sans ces événements, ce mode ne peut pas aider ; des pas doubles sont aussi possibles. Changez de mode si nécessaire.\n\nPendant la pause, affectations et interception de Home sont indisponibles. Le premier appui peut ne faire qu’un pas : relâchez et recommencez pendant l’affichage. « Désactivé » rétablit le contrôle natif sans effacer les affectations. Le mode choisi reste enregistré après désactivation et réactivation.';

  @override
  String get fileStorageSettingsUnavailable =>
      'Ce micrologiciel ne propose pas d’écran d’accès à tous les fichiers. Utilisez le explorateur de fichiers externe ou installez un gestionnaire de fichiers compatible.';

  @override
  String get tileImageMode => 'Image de la tuile';

  @override
  String get tileBannerImageMode => 'Applications avec bannière';

  @override
  String get tileIconImageMode => 'Applications sans bannière';

  @override
  String get tileImageContain => 'Afficher toute l’image';

  @override
  String get tileImageCover => 'Remplir avec recadrage';

  @override
  String get tileImageEdgeColor => 'Adapter avec couleur du bord';

  @override
  String get tileImageIcon => 'Icône avec couleur du bord';

  @override
  String get tileImageModeHelp =>
      'Choisissez séparément les modes des applications avec et sans bannière. Ils s’appliquent si la forme coupe l’image ou laisse des marges vides. Affichez l’image entière, agrandissez-la proportionnellement avec recadrage ou remplissez l’espace libre avec la couleur du bord le plus proche. Le remplacement par une icône avec ses couleurs de bord est réservé aux applications avec bannière. Le réglage de taille de l’icône est conservé.';

  @override
  String get wallhavenWallpaperHint =>
      'Fonds Wallhaven aléatoires selon le thème : SFW, 16:9, Full HD ou plus. Sans compte ni clé API. Mise à jour lorsque le lanceur est ouvert ; en cas d’erreur, le fond précédent est conservé.';

  @override
  String get renderCompatibilityTitle => 'Affichage graphique compatible';

  @override
  String get renderCompatibilityAutomatic =>
      'Activé automatiquement pour cet appareil';

  @override
  String get renderCompatibilityApply => 'Appliquer et redémarrer le lanceur';

  @override
  String get renderCompatibilityFailed =>
      'Impossible de lire ou d’appliquer le réglage';

  @override
  String get renderCompatibilityHelp =>
      'Essayez ce mode si l’interface scintille avec l’assombrissement nocturne. Il est activé automatiquement sur les modèles vérifiés. Sur les autres appareils, le choix est enregistré uniquement sur cet appareil et appliqué après le redémarrage du lanceur. La charge graphique peut augmenter.';

  @override
  String get diagnosticsHubTitle => 'Diagnostics';

  @override
  String get tvCompatibilityTitle =>
      'Vérification de la compatibilité de l’appareil';

  @override
  String get tvCompatibilityRun => 'Run check';

  @override
  String get tvCompatibilityResults => 'Résultats du test de compatibilité';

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
  String get adbWifiOwnedTitle =>
      'Le Wi-Fi appartient à l’assistant de configuration';

  @override
  String get adbWifiOwned =>
      'Aucune modification : un réseau Wi-Fi enregistré a été créé par l’assistant Google. Le désactiver peut supprimer le réseau et déconnecter l’appareil.\n\n1. Assurez-vous de connaître le mot de passe Wi-Fi.\n2. Ouvrez les paramètres réseau Android, sélectionnez le réseau et choisissez Oublier le réseau.\n3. Reconnectez-vous depuis ces paramètres.\n4. Revenez dans CuteLauncher, vérifiez ADB et réessayez de désactiver le lanceur intégré.\n\nSi le message revient, laissez le lanceur intégré activé : le micrologiciel peut réattribuer le réseau à l’assistant.';

  @override
  String get adbWifiUnknown =>
      'Not changed: the owners of saved Wi-Fi networks could not be verified. Disabling the setup wizard is blocked to protect your connection. Check ADB and try again; some firmware does not provide this information.';

  @override
  String get backgroundSource => 'Source de fond';

  @override
  String get noAvailableCategories =>
      'Aucune section n\'est disponible pour ajouter cette application.';

  @override
  String get redditWallpaperTheme => 'Thème de fond d\'écran';

  @override
  String get redditThemeAll => 'Mixte';

  @override
  String get redditThemeNature => 'Nature';

  @override
  String get redditThemeSpace => 'Espace';

  @override
  String get redditThemeCity => 'Villes';

  @override
  String get redditThemeMinimal => 'Minimalisme';

  @override
  String get redditWallpaperResolution => 'Résolution minimale';

  @override
  String get redditWallpaperHint =>
      'Chaque actualisation réussie télécharge une image de paysage différente de la communauté Reddit sélectionnée. La résolution est la taille minimale de l\'original ; les images ne sont pas mises à l’échelle. L\'actualisation s\'exécute lorsque le lanceur est ouvert et reprend à votre retour. Le contenu, les vidéos et les galeries pour adultes sont ignorés. Si Reddit bloque l\'accès ou si aucune image correspondante n\'est trouvée, le fond d\'écran précédent reste.';

  @override
  String get dialogCommandDetails => 'Afficher les commandes ADB';

  @override
  String get dialogAssign => 'Attribuer';

  @override
  String get dialogApply => 'Postuler';

  @override
  String get settingsValueNotSet => 'Non défini';

  @override
  String get settingsMenuPosition => 'Position du menu Paramètres';

  @override
  String get settingsMenuLeft => 'Gauche';

  @override
  String get settingsMenuRight => 'À droite';

  @override
  String get actionCompleted => 'Action terminée';

  @override
  String get showRepositoryQrCode => 'QR code du dépôt';

  @override
  String get discussionQrCode => 'QR code de la discussion sur 4PDA';

  @override
  String get resetSections => 'Réinitialiser les paramètres de la section';

  @override
  String get resetSectionsConfirmation =>
      'Restaurer les sections par défaut ? Les sections personnalisées, les espaceurs et le contenu des favoris seront supprimés.';

  @override
  String get cardFocusMode => 'Focus sur le retour à la maison';

  @override
  String get cardFocusRemember => 'Conserver la carte sélectionnée';

  @override
  String get cardFocusFirst => 'Première carte';

  @override
  String get cardFocusSettings => 'Bouton Paramètres';

  @override
  String get aboutFlauncher => 'À propos de CuteLauncher';

  @override
  String get addCategory => 'Ajouter une catégorie';

  @override
  String get addSection => 'Ajouter une section';

  @override
  String get alphabetical => 'Alphabétique';

  @override
  String get appCardHighlightAnimation =>
      'Animation de surbrillance de la carte d\'application';

  @override
  String get appInfo => 'Infos sur l\'application';

  @override
  String get appKeyClick => 'Son de clic lors de l\'appui sur une touche';

  @override
  String get applications => 'Applications';

  @override
  String get autoHideAppBar => 'Masquer automatiquement la barre d\'état';

  @override
  String get backButtonAction => 'Action du bouton retour';

  @override
  String get category => 'Catégorie';

  @override
  String get categories => 'Catégories';

  @override
  String get columnCount => 'Nombre de colonnes';

  @override
  String get date => 'Date';

  @override
  String get dateAndTimeFormat => 'Format de la date et de l\'heure';

  @override
  String get delete => 'Supprimer';

  @override
  String get dialogOptionBackButtonActionFirstFeedCard =>
      'Première carte de la section actuelle';

  @override
  String get dialogOptionBackButtonActionSectionStartThenUp =>
      'Première carte, puis remonter section par section';

  @override
  String get dialogOptionBackButtonActionDoNothing => 'Ne rien faire';

  @override
  String get dialogOptionBackButtonActionShowScreensaver =>
      'Afficher l\'écran de veille';

  @override
  String get dialogOptionBackButtonActionShowClock => 'Afficher l\'horloge';

  @override
  String get dialogTextNoFileExplorer =>
      'Veuillez installer un explorateur de fichiers pour sélectionner une image.';

  @override
  String get dialogTitleBackButtonAction =>
      'Choisir l\'action du bouton retour';

  @override
  String disambiguateCategoryTitle(String title) {
    return '$title (Catégorie)';
  }

  @override
  String formattedDate(String dateString) {
    return 'Date formatée : $dateString';
  }

  @override
  String formattedTime(String timeString) {
    return 'Heure formatée : $timeString';
  }

  @override
  String get gradient => 'Dégradé';

  @override
  String get favoriteApps => 'Applications favorites';

  @override
  String get grid => 'Grille';

  @override
  String get height => 'Hauteur';

  @override
  String get hide => 'Masquer';

  @override
  String get hiddenApplications => 'Applications masquées';

  @override
  String get launcherSections => 'Sections';

  @override
  String get layout => 'Disposition';

  @override
  String get loading => 'Chargement';

  @override
  String get manual => 'Manuel';

  @override
  String get modifySection => 'Modifier la section';

  @override
  String get mustNotBeEmpty => 'Ne doit pas être vide';

  @override
  String get name => 'Nom';

  @override
  String get newSection => 'Nouvelle section';

  @override
  String get noDateFormatSpecified => 'Aucun format de date spécifié';

  @override
  String get noTimeFormatSpecified => 'Aucun format d\'heure spécifié';

  @override
  String get nonTvApplications => 'Applications non TV';

  @override
  String get open => 'Ouvrir';

  @override
  String get orSelectFormatSpecifiers =>
      'Ou sélectionner les spécificateurs de format';

  @override
  String get openImage => 'Choisir un fichier';

  @override
  String get picture => 'Image ou vidéo locale';

  @override
  String removeFrom(String name) {
    return 'Retirer de $name';
  }

  @override
  String get renameCategory => 'Renommer la catégorie';

  @override
  String get reorder => 'Réorganiser';

  @override
  String get row => 'Ligne';

  @override
  String get rowHeight => 'Hauteur de ligne';

  @override
  String get save => 'Enregistrer';

  @override
  String get spacer => 'Espace';

  @override
  String get spacerMaxHeightRequirement =>
      'Doit être supérieur à 0 et inférieur ou égal à 500';

  @override
  String get statusBar => 'Barre d\'état';

  @override
  String get settings => 'Paramètres';

  @override
  String get show => 'Afficher';

  @override
  String get showCategoryTitles => 'Afficher les titres des catégories';

  @override
  String get themes => 'Thèmes';

  @override
  String get hideHighlightOutlineOnHomescreen =>
      'Masquer le contour de surbrillance sur l\'écran d\'accueil';

  @override
  String get appSelectorTransitionAnimation =>
      'Animation de transition du sélecteur d\'application';

  @override
  String get sort => 'Trier';

  @override
  String get systemSettings => 'Paramètres système';

  @override
  String textAboutDialog(String repoUrl) {
    return 'CuteLauncher — Kirill Shchetinnikov. Based on LTvLauncher (LeanBitLab) and FLauncher (Étienne Fesser). GNU GPLv3. $repoUrl';
  }

  @override
  String get textEmptyCategory =>
      'Cette section est vide. Appuyez sur OK pour gérer les sections.';

  @override
  String get time => 'Heure';

  @override
  String get titleStatusBarSettingsPage =>
      'Choisir ce qu\'il faut afficher dans la barre d\'état';

  @override
  String get tvApplications => 'Applications TV';

  @override
  String get type => 'Taper';

  @override
  String get typeInTheDateFormat => 'Saisir le format de date';

  @override
  String get typeInTheHourFormat => 'Saisir le format de l\'heure';

  @override
  String get uninstall => 'Désinstaller';

  @override
  String get wallpaper => 'Fond d\'écran';

  @override
  String get withEllipsisAddTo => 'Ajouter à...';

  @override
  String get timeBasedWallpaper => 'Image de jour/nuit';

  @override
  String get pickDayWallpaper => 'Choisir l’image de jour';

  @override
  String get pickNightWallpaper => 'Choisir l’image de nuit';

  @override
  String get accessibility => 'Accessibilité';

  @override
  String get defaultLauncherIsDefault =>
      'CuteLauncher est le lanceur par défaut';

  @override
  String get defaultLauncherNotDefault =>
      'CuteLauncher n\'est pas le lanceur par défaut';

  @override
  String get setAsDefaultLauncher => 'Définir comme lanceur par défaut';

  @override
  String get defaultLauncherDescription =>
      'Lorsqu\'il est défini comme lanceur par défaut, le bouton Accueil reviendra toujours à CuteLauncher. L’appareil démarrera également directement sur CuteLauncher.';

  @override
  String get inputs => 'Entrées';

  @override
  String get inputsUnavailableHint =>
      'Cet appareil ne fournit aucune entrée disponible. Le commutateur est désactivé et l\'icône est masquée. Sur un boîtier TV, cette option ne contrôle pas les entrées HDMI du téléviseur connecté.';

  @override
  String get inputSources => 'Sources d\'entrée';

  @override
  String get backupAndRestore => 'Sauvegarde et restauration';

  @override
  String get exportBackup => 'Exporter vers un fichier';

  @override
  String get importBackup => 'Importer depuis un fichier';

  @override
  String exportSuccess(String path) {
    return 'Sauvegarde exportée avec succès vers $path';
  }

  @override
  String get importSuccess => 'Sauvegarde importée avec succès';

  @override
  String get importConfirm =>
      'Restaurer cette sauvegarde ? Sa disposition remplacera la disposition actuelle. Les réglages absents ou non valides peuvent reprendre leur valeur par défaut.';

  @override
  String get importError =>
      'Impossible de restaurer les paramètres à partir de la sauvegarde. Vérifiez le fichier et réessayez.';

  @override
  String exportError(String error) {
    return 'Échec de l\'exportation de la sauvegarde : $error';
  }

  @override
  String get shareBackup => 'Partager la sauvegarde';

  @override
  String get shareBackupDescription =>
      'Partager la sauvegarde avec d\'autres appareils sur le réseau local';

  @override
  String get stopSharing => 'Arrêter le partage';

  @override
  String get localNetworkSharingActive =>
      'Le partage sur le réseau local est actif !';

  @override
  String get localNetworkSharingInstructions =>
      'Connectez un autre appareil au même réseau Wi-Fi et ouvrez l\'URL suivante dans un navigateur Web :';

  @override
  String get localNetworkSharingDetails =>
      'Ici, vous pouvez télécharger les paramètres/disposition de votre appareil ou importer un fichier de sauvegarde vers cet appareil.';

  @override
  String failedToStartServer(String error) {
    return 'Échec du démarrage du serveur de partage : $error';
  }

  @override
  String get notificationBell => 'Cloche de notification';

  @override
  String get autoHideNotificationBell =>
      'Masquer automatiquement la cloche de notification';

  @override
  String get continueWatching => 'Continuer à regarder';

  @override
  String get showContinueWatchingOnHome =>
      'Afficher Continuer à regarder sur l\'accueil';

  @override
  String get permissionDeniedContinueWatching =>
      'Autorisation requise pour afficher Continuer à regarder';

  @override
  String get interface => 'Interface';

  @override
  String get system => 'Système';

  @override
  String get accentColor => 'Couleur d\'accentuation';

  @override
  String get miscellaneous => 'Divers';

  @override
  String get brightnessScheduler => 'Planificateur de luminosité';

  @override
  String get screensaverSettings => 'Paramètres de l\'écran de veille';

  @override
  String get screensaverClockStyle => 'Style d\'horloge de l\'écran de veille';

  @override
  String get dataUsagePeriod => 'Période d\'utilisation des données';

  @override
  String get notificationAccess => 'Accès aux notifications';

  @override
  String get granted => 'Accordé';

  @override
  String get permissionRequired => 'Autorisation requise';

  @override
  String get systemWidePopupAlert =>
      'Alerte contextuelle à l\'échelle du système';

  @override
  String get overlayPermissionRequired =>
      'Autorisation de superposition requise';

  @override
  String get enabled => 'Activé';

  @override
  String get disabled => 'Désactivé';

  @override
  String get showAppNamesBelowIcons =>
      'Afficher les noms des applications sous les icônes';

  @override
  String get dataUsage => 'Utilisation des données';

  @override
  String get networkIndicator => 'Indicateur réseau';

  @override
  String get homeButtonFix => 'Correction du bouton Accueil (Google TV)';

  @override
  String get startOnBoot => 'Lancer à l’allumage de l’appareil';

  @override
  String get appLanguage => 'Langue';

  @override
  String get systemDefault => 'Système par défaut';

  @override
  String get english => 'Anglais';

  @override
  String get spanish => 'Espagnol';

  @override
  String get ukrainian => 'Ukrainien';

  @override
  String get chinese => 'Chinois';

  @override
  String get french => 'Français';

  @override
  String get german => 'Allemand';

  @override
  String get japanese => 'Japonais';

  @override
  String get portuguese => 'Portugais';

  @override
  String get russian => 'Russe';

  @override
  String get italian => 'Italien';

  @override
  String get hindi => 'hindi';

  @override
  String get korean => 'Coréen';

  @override
  String get arabic => 'Arabe';

  @override
  String get turkish => 'Turc';

  @override
  String get hidePersistentNotifications =>
      'Masquer les notifications persistantes';

  @override
  String get hidePersistentNotificationsDesc =>
      'Masquer les notifications des services d\'arrière-plan et du système';

  @override
  String get blockedNotificationApps => 'Applications bloquées';

  @override
  String get blockAppNotifications => 'Bloquer les notifications';

  @override
  String get unblockAppNotifications => 'Débloquer les notifications';

  @override
  String get noBlockedApps => 'Aucune application bloquée';

  @override
  String get persistentNotification => 'Persistante';

  @override
  String get unblockAll => 'Tout débloquer';

  @override
  String get weather => 'Météo';

  @override
  String get showWeatherWarnings => 'Afficher les alertes météo et pluie';

  @override
  String get temperatureUnit => 'Unité de température';

  @override
  String get celsius => 'Celsius (°C)';

  @override
  String get fahrenheit => 'Fahrenheit (°F)';

  @override
  String get breezyWeatherSetupHint =>
      'Installez Breezy Weather et activez le \'Partage local des données\' / \'Gadgetbridge\' dans ses paramètres pour afficher la météo et les alertes de pluie.';

  @override
  String get displayAndScreensaver => 'Affichage et écran de veille';

  @override
  String get notifications => 'Notifications';

  @override
  String get continueWatchingDescription =>
      'Afficher les films et séries récemment regardés sur l\'écran d\'accueil';

  @override
  String get continueWatchingPermissionDesc =>
      'Une autorisation spéciale est requise pour lire l\'historique de lecture des applications TV :';

  @override
  String get requestPermission => 'Demander l\'autorisation';

  @override
  String get dismiss => 'Ignorer';

  @override
  String get openApp => 'Ouvrir';

  @override
  String get notificationOptions => 'Options de notification';

  @override
  String get noBlockedAppsDesc =>
      'Toutes les applications sont actuellement autorisées à afficher des notifications';

  @override
  String get notificationsAllowed => 'Notifications autorisées';

  @override
  String get notificationsBlocked => 'Notifications bloquées';

  @override
  String get dpadDismissHint => 'Gauche: Ignorer • OK: Options';

  @override
  String get watchNextDeleteError =>
      'Impossible de supprimer l\'élément de Continuer à regarder. Essayer à nouveau.';

  @override
  String get hideLauncherTile =>
      'Masquer CuteLauncher dans la grille des applications';

  @override
  String get hideAndroidSettingsTile =>
      'Masquer les paramètres Android dans les vignettes de l\'application';

  @override
  String get animateTileReordering => 'Réorganisation des vignettes animées';

  @override
  String get imageInputRejected =>
      'Cette image est endommagée ou trop grande (maximum 8 MiB et 48 mégapixels). Choisissez une autre image.';

  @override
  String get memoryAdvanced => 'Diagnostic avancé';

  @override
  String get memoryLauncherTitle => 'Mémoire de CuteLauncher';

  @override
  String get memoryUsage => 'Utilisation de la mémoire';

  @override
  String memoryChange(String delta) {
    return '$delta depuis la mesure précédente';
  }

  @override
  String get memoryCacheFiles => 'Fichiers image en mémoire';

  @override
  String memoryCacheEntries(int count) {
    return 'Éléments : $count';
  }

  @override
  String memoryCacheResult(String before, String after) {
    return 'Caches d’images : $before → $after';
  }

  @override
  String get memoryStale =>
      'Mise à jour impossible. La mesure précédente est affichée.';

  @override
  String get memoryTechnical => 'Détails techniques';

  @override
  String get memoryObserve => 'Suivi de la mémoire';

  @override
  String get memoryObserveStart => 'Observer pendant 1 minute';

  @override
  String get memoryObserveStop => 'Arrêter le suivi';

  @override
  String get memoryObserveRunning => 'Enregistrement · jusqu’à 1 minute';

  @override
  String get memoryObserveFinished => 'Enregistrement arrêté';

  @override
  String get memoryObserveEmpty => 'Aucune mesure enregistrée';

  @override
  String memorySeconds(num seconds) {
    final intl.NumberFormat secondsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String secondsString = secondsNumberFormat.format(seconds);

    return '$secondsString s';
  }

  @override
  String get memoryReadingHelp => 'Comprendre les mesures';

  @override
  String get memorySaverHelp => 'Effets du mode économie';

  @override
  String get memorySaveFailed =>
      'Impossible d’enregistrer le mode économie. Réessayez.';

  @override
  String get memoryTitle => 'Mémoire';

  @override
  String get memoryRefresh => 'Mémoire de mesure';

  @override
  String get memoryMeasuring => 'Mesurer…';

  @override
  String get memoryClear => 'Effacer les caches d\'images';

  @override
  String get memorySaver => 'Économie de mémoire';

  @override
  String get memorySaverDescription =>
      'Mode d\'économie de mémoire :\n\n• Réduit les caches d\'images et la fenêtre de préchargement des affiches.\n• Désactive le flou d\'arrière-plan des carreaux, des panneaux et du papier peint, ainsi que les pulsations des contours.\n• Limite les ombres sur les tuiles floues.\n• Efface les caches lorsque l\'application passe en arrière-plan.\n• Après 6 secondes en arrière-plan, l’écran d’accueil est libéré de la mémoire. Les tuiles se rechargent à votre retour.\n\nCes effets ne sont pas disponibles dans les paramètres lorsque la sauvegarde de la mémoire est activée. Leurs valeurs enregistrées reviennent lorsque le mode est désactivé. Les images peuvent se recharger plus souvent.';

  @override
  String get memoryPss => 'Partage de processus (PSS)';

  @override
  String get memoryRss => 'Mémoire de processus résidente (RSS)';

  @override
  String get memoryEncodedCache => 'Fichiers images mis en cache';

  @override
  String get memoryDecodedCache => 'Images décodées en cache';

  @override
  String get memoryUnavailable => 'Indisponible';

  @override
  String get memoryUnit => 'MiB';

  @override
  String get memoryMeasuredAt => 'Mesuré à';

  @override
  String get memoryExplanation =>
      'PSS et RSS se chevauchent : ne les additionnez pas. Les tailles de cache font partie de la mémoire de l\'application et ne décrivent pas toute la mémoire détenue par les images actives. La suppression des caches conserve vos paramètres et vos fichiers ; les images se chargent à nouveau si nécessaire. Android peut renvoyer de la mémoire ultérieurement. RSS vient ici du noyau et PSS de Android ; ils peuvent prendre en compte la mémoire graphique différemment.';

  @override
  String get memoryRecommendations =>
      'Pour moins de mémoire, activez la sauvegarde, affichez moins de cartes Continuer à regarder et utilisez des fonds d\'écran plus petits ou un dégradé.';

  @override
  String get memoryMeasurementFailed =>
      'La mesure du processus n\'est pas disponible. Les informations du cache sont toujours affichées.';

  @override
  String get addToCategory => 'Ajouter à la catégorie';

  @override
  String get addToFavorites => 'Ajouter aux favoris';

  @override
  String get removeFromFavorites => 'Supprimer des favoris';

  @override
  String get setCustomBanner => 'Définir une bannière personnalisée';

  @override
  String get clearCustomBanner => 'Effacer la bannière personnalisée';

  @override
  String get bannerSetFailed =>
      'Impossible de définir la bannière. Vérifiez l\'accès à l\'image et sélectionnez à nouveau le fichier.';

  @override
  String get bannerClearFailed =>
      'Impossible de supprimer la bannière personnalisée. Essayer à nouveau.';

  @override
  String get grantUsagePermission => 'Accorder une autorisation d\'utilisation';

  @override
  String get removeFromContinueWatching => 'Supprimer de Continuer à regarder';

  @override
  String hideAllFromApp(String appName) {
    return 'Tout masquer de $appName';
  }

  @override
  String get playResume => 'Jouer / Reprendre';

  @override
  String openNamedApp(String appName) {
    return 'Ouvrir $appName';
  }

  @override
  String get selectedAccent => 'Accent sélectionné';

  @override
  String get homeButtonFixHint =>
      'Si vous utilisez Google TV, activez « Correction du bouton Accueil » sous Paramètres d\'accessibilité pour que le bouton Accueil ouvre ce lanceur.';

  @override
  String get accessibilityPermission => 'Autorisation d\'accessibilité';

  @override
  String get shareFailed => 'Échec du partage';

  @override
  String shareBackupError(String error) {
    return 'Échec du partage de la sauvegarde : $error';
  }

  @override
  String get exportComplete => 'Succès à l’exportation';

  @override
  String get exportFailed =>
      'Impossible d\'enregistrer la sauvegarde. Vérifiez l\'accès aux dossiers et le stockage disponible.';

  @override
  String backupLoadError(String error) {
    return 'Erreur lors du chargement des sauvegardes : $error';
  }

  @override
  String get noBackupFiles => 'Aucun fichier de sauvegarde trouvé.';

  @override
  String get importComplete => 'Succès de l\'importation';

  @override
  String get importFailed => 'Échec de l\'importation';

  @override
  String get importAction => 'Importer';

  @override
  String get continueWatchingApps => 'Continuer à regarder des applications';

  @override
  String get blockedContinueWatching => 'Bloqué pour continuer à regarder';

  @override
  String get allAppsCanContinueWatching =>
      'Toutes les applications prises en charge peuvent afficher des éléments dans Continuer à regarder.';

  @override
  String get unblockApp => 'Débloquer';

  @override
  String get unblockAllApps => 'Débloquer toutes les applications';

  @override
  String get appsWithContinueWatching =>
      'Applications avec Continuer à regarder';

  @override
  String get watchNextAppsHint =>
      'Applications proposant actuellement des éléments Watch Next sur votre écran d\'accueil';

  @override
  String get noWatchNextApps =>
      'Aucune application ne propose actuellement d\'éléments Continuer à regarder.\nLorsque des applications prises en charge (telles que SmartTube ou des services de streaming) ajoutent des éléments, ils apparaîtront ici.';

  @override
  String get allInstalledApps => 'Toutes les applications installées';

  @override
  String get blockWatchNextHint =>
      'Désactivez cette option pour empêcher toute application d\'ajouter des éléments à Continuer à regarder.';

  @override
  String get cardSize => 'Taille de la carte';

  @override
  String get maximumItems => 'Articles maximum';

  @override
  String get playbackProgressBar => 'Barre de progression de la lecture';

  @override
  String get playbackPercentage => 'Pourcentage de lecture';

  @override
  String get episodeVideoDetails => 'Détails de l\'épisode et de la vidéo';

  @override
  String get restoreHiddenPrograms => 'Restaurer les programmes cachés';

  @override
  String get allHiddenProgramsRestored =>
      'Tous les programmes cachés restaurés';

  @override
  String get watchNextAccessAdb => 'Regarder l\'accès suivant (ADB requis)';

  @override
  String get supportLtvLauncher => 'Prise en charge LTvLauncher';

  @override
  String get scanToDonate =>
      'Scannez avec l\'appareil photo de votre téléphone pour faire un don :';

  @override
  String get openInBrowser => 'Ouvrir dans le navigateur';

  @override
  String get close => 'Fermer';

  @override
  String get launcherAuthor => 'CuteLauncher par Kirill Shchetinnikov';

  @override
  String get launcherCredits =>
      'Lanceur Android TV basé sur LTvLauncher de LeanBitLab et FLauncher de Étienne Fesser. Sous licence GNU GPLv3.';

  @override
  String get projectCredits => 'Projet et crédits';

  @override
  String get launcherRepository => 'Référentiel CuteLauncher';

  @override
  String get originalProject => 'Projet original : LTvLauncher';

  @override
  String get noInputsDetected => 'Aucune entrée détectée';

  @override
  String get reorderSectionsHint =>
      '▲ / ▼ — choisir une section · OK — ouvrir · ◄ / ► — la déplacer';

  @override
  String get customName => 'Nom personnalisé';

  @override
  String get mostUsed => 'Fréquence de lancement';

  @override
  String get lastUsed => 'Dernière utilisation';

  @override
  String get clearAll => 'Tout effacer';

  @override
  String get allCaughtUp => 'Tous rattrapés !';

  @override
  String get notificationAccessAdb => 'Accès aux notifications (ADB requis)';

  @override
  String get openAppInfo => 'Ouvrir les informations sur l\'application';

  @override
  String get overlayPermission => 'Autorisation de superposition';

  @override
  String get clockMinimal => 'Minime';

  @override
  String get clockMinimalDescription => 'Police fine et élégante (par défaut)';

  @override
  String get clockBold => 'Audacieux';

  @override
  String get clockBoldDescription => 'Police épaisse et très visible';

  @override
  String get clockRetro => 'Rétro';

  @override
  String get clockRetroDescription => 'Style de terminal rétro monospace';

  @override
  String get clockElegant => 'Élégant';

  @override
  String get clockElegantDescription => 'Police à empattement classique';

  @override
  String get clockNeon => 'Néon';

  @override
  String get clockNeonDescription => 'Style ultra fin et éclatant';

  @override
  String get clockPixel => 'Pixels';

  @override
  String get clockPixelDescription =>
      'Audacieux, monospace, sensation d\'arcade';

  @override
  String get clockDigital => 'Numérique';

  @override
  String get clockDigitalDescription => 'Affichage propre à espacement fixe';

  @override
  String get themeDefault => 'Par défaut';

  @override
  String get themePremium => 'Prime';

  @override
  String get themeClassic => 'Classique';

  @override
  String get themeCapsule => 'Capsule';

  @override
  String get cancel => 'Annuler';

  @override
  String get actionCancelled => 'Action annulée';

  @override
  String get ok => 'D\'accord';

  @override
  String get accessibilityGuide =>
      'Ouvrez les paramètres de l’appareil manuellement, puis Accessibilité → CuteLauncher Home Button Fix et activez le service. L\'emplacement et le nom de ce menu dépendent du fabricant de votre appareil.';

  @override
  String get notificationPermissionGuide =>
      'Les paramètres d\'accès aux notifications n\'ont pas pu être ouverts sur cet appareil. Autoriser les notifications sortantes dans App Info ne donne pas accès aux notifications d\'autres applications.\n\nConnectez votre appareil via ADB et exécutez :';

  @override
  String get overlayPermissionGuide =>
      'Les paramètres d\'autorisation de superposition n\'ont pas pu être ouverts automatiquement.\n\nPour activer les fenêtres contextuelles sur d\'autres applications, connectez votre appareil via ADB et exécutez :';

  @override
  String get watchNextPermissionGuide =>
      'Pour lire Continuer à regarder des cartes d\'autres applications, Android TV nécessite READ_WRITE_WATCH_NEXT_PROGRAMS.\n\nConnectez votre appareil via ADB et exécutez :';

  @override
  String get watchNextAccess => 'Continuer à regarder l\'accès';

  @override
  String itemsCount(int count) {
    return 'Articles $count';
  }

  @override
  String displayUpToItems(int count) {
    return 'Afficher jusqu\'à $count éléments récents';
  }

  @override
  String get unlimitedItems => 'Illimité';

  @override
  String get allAvailableItems => 'Afficher tous les articles disponibles';

  @override
  String get defaultOption => 'Par défaut';

  @override
  String get manage => 'Gérer';

  @override
  String blockedCount(int count) {
    return '$count bloqué';
  }

  @override
  String hiddenCount(int count) {
    return '$count caché';
  }

  @override
  String blockedWatchNextCount(int count) {
    return 'Bloqué pour continuer à regarder ($count)';
  }

  @override
  String get sizeExtraSmall => 'Très petit';

  @override
  String get sizeVerySmall => 'Très petit';

  @override
  String get sizeSmall => 'Petit';

  @override
  String get sizeCompact => 'Compacte';

  @override
  String get sizeMediumSmall => 'Moyen Petit';

  @override
  String get sizeMedium => 'Moyen';

  @override
  String get sizeStandardDefault => 'Standard (par défaut)';

  @override
  String get sizeMediumLarge => 'Moyen Grand';

  @override
  String get sizeLarge => 'Grand';

  @override
  String get sizeVeryLarge => 'Très grand';

  @override
  String get sizeExtraLarge => 'Très grand';

  @override
  String get sizeHuge => 'Énorme';

  @override
  String get tvApps => 'Applications télévisées';

  @override
  String get nonTvApps => 'Applications non télévisées';

  @override
  String get moviesShows => 'Films et émissions';

  @override
  String get music => 'Musique';

  @override
  String get games => 'Jeux';

  @override
  String get entertainment => 'Divertissement';

  @override
  String get liveTv => 'Télévision en direct';

  @override
  String get sports => 'Sport';

  @override
  String get news => 'Actualités';

  @override
  String get tools => 'Outils';

  @override
  String get favorites => 'Favoris';

  @override
  String get customSectionName => 'Personnalisé...';

  @override
  String get selectSectionName => 'Sélectionnez un nom';

  @override
  String get weeklyUsage => 'Hebdomadaire :';

  @override
  String get monthlyUsage => 'Mensuel :';

  @override
  String get dailyUsage => 'Quotidiennement :';

  @override
  String get appError => 'Quelque chose s\'est mal passé';

  @override
  String get weatherRain => 'Pluie';

  @override
  String get weatherSnow => 'Neige';

  @override
  String get weatherStorm => 'Tempête';

  @override
  String get weatherToday => 'aujourd\'hui';

  @override
  String get weatherTomorrow => 'demain';

  @override
  String weatherOnDay(String day) {
    return 'sur $day';
  }

  @override
  String weatherWarning(String probability, String condition, String day) {
    return '$probability$condition $day';
  }

  @override
  String get backupShareTitle => 'Sauvegarde CuteLauncher';

  @override
  String get noApplicationsFound => 'Aucune application trouvée';

  @override
  String get invalidDateFormat => 'Format invalide';

  @override
  String get selectDateFormats => 'Sélectionnez les formats ci-dessous';

  @override
  String activeItemsCount(int count) {
    return '$count article(s) actif(s)';
  }

  @override
  String get colorPurple => 'Violet';

  @override
  String get colorTeal => 'Sarcelle';

  @override
  String get colorBlue => 'Bleu';

  @override
  String get colorOrange => 'Orange';

  @override
  String get colorPink => 'Rose';

  @override
  String get colorGreen => 'Vert';

  @override
  String get colorWhite => 'Blanc';

  @override
  String get colorYellow => 'Jaune';

  @override
  String get colorRed => 'Rouge';

  @override
  String get colorCyan => 'Cyan';

  @override
  String get colorIndigo => 'Indigo';

  @override
  String get colorLime => 'Chaux';

  @override
  String get colorAmber => 'Ambre';

  @override
  String get colorRose => 'Rose';

  @override
  String get colorIceBlue => 'Bleu glacier';

  @override
  String get memoryFeatures => 'Mémoire par fonctionnalité (caches)';

  @override
  String get memoryAppIcons => 'Icônes d\'application (RAM)';

  @override
  String get memoryAppBanners => 'Bannières d\'applications (RAM)';

  @override
  String get memoryWatchNextPosters => 'Continuer à regarder les affiches';

  @override
  String get memoryOtherCaches => 'Autres caches d\'images codées';

  @override
  String get memoryFeaturesExplanation =>
      'Il s\'agit d\'octets d\'image conservés, déjà inclus dans le total du cache codé. Zéro signifie qu\'aucun octet n\'est conservé dans ce cache, et non que la fonctionnalité n\'utilise aucune mémoire. Les fonds d\'écran et les images affichées partagent le cache décodé ci-dessus ; les images actives peuvent se trouver à l’extérieur. La météo, les notifications, les objets Dart et le moteur ne peuvent pas être divisés par fonctionnalité ici. Les graphiques d\'interface partagée sont signalés ci-dessus par Android et déjà inclus dans PSS. Leur mémoire fait partie du processus total. N\'ajoutez pas ces valeurs qui se chevauchent.';

  @override
  String get memoryGraphics => 'Graphiques d\'interface (inclus dans PSS)';

  @override
  String get categoryVisible => 'Afficher la catégorie';

  @override
  String get hiddenCategories => 'Catégories masquées';

  @override
  String get visibleCategories => 'Catégories visibles';

  @override
  String get backupSavedToSelectedLocation =>
      'Sauvegarde enregistrée à l\'emplacement sélectionné';

  @override
  String get tileHorizontalGap => 'Espacement horizontal';

  @override
  String get tileVerticalGap => 'Espacement vertical';

  @override
  String get tileShadow => 'Ombre';

  @override
  String get tileCornerRadius => 'Arrondi des coins';

  @override
  String get tileIconScale => 'Taille de l\'icône';

  @override
  String get tileBackgroundColor => 'Fond de tuile';

  @override
  String get tileLabelSize => 'Taille de l\'étiquette';

  @override
  String get resetAppearance => 'Réinitialiser l\'apparence';

  @override
  String get tileAppearance => 'Aspect du carrelage';

  @override
  String get tileLabelColor => 'Couleur de l\'étiquette';

  @override
  String get tilePreviewName => 'Exemple d\'application';

  @override
  String get tileProportions => 'Proportions des carreaux';

  @override
  String get tileLarge => 'Grand';

  @override
  String get tileLabelBelow => 'Sous la tuile';

  @override
  String get tileLabelInside => 'À l\'intérieur du carreau';

  @override
  String get tileFocusScale => 'Agrandir';

  @override
  String get tileMedium => 'Moyen';

  @override
  String get tileFocusBorder => 'Aucun mouvement';

  @override
  String get tileSize => 'Taille des carreaux';

  @override
  String get tileCompact => 'Compacte';

  @override
  String get tileLabelPosition => 'Position de l\'étiquette';

  @override
  String get tileFocusEffect => 'Effet de mise au point';

  @override
  String get tileFocusStrength => 'Intensité des reflets';

  @override
  String get panelIndependent => 'Paramètres personnalisés';

  @override
  String get panelAppearance => 'Style du panneau supérieur';

  @override
  String get panelBackground => 'Fond du panneau';

  @override
  String get blurPerformanceHint =>
      'Le flou peut réduire la fluidité. Il est désactivé lorsque la sauvegarde de la mémoire est activée.';

  @override
  String get tileBlur => 'Flou derrière les carreaux';

  @override
  String get panelBlur => 'Flou derrière le panneau supérieur';

  @override
  String get panelShared => 'Comme des panneaux';

  @override
  String get weatherMinutes => 'min';

  @override
  String get weatherOpenMeteoCredit =>
      'Météo : Open-Meteo (open-meteo.com), CC BY 4.0. API gratuit pour une utilisation non commerciale.';

  @override
  String get weatherRateLimit =>
      'Limite de requêtes atteinte. Essayez plus tard.';

  @override
  String get weatherYandexCredit =>
      'Météo : Météo Yandex (yandex.ru/pogoda). L\'accès dépend de votre forfait API.';

  @override
  String get yandexWeather => 'Météo Yandex (REST)';

  @override
  String get weatherAuthorizationError =>
      'Le fournisseur météo a rejeté la demande. Vérifiez la clé API et accédez au service sélectionné.';

  @override
  String get weatherYandexHint =>
      'Nécessite une clé avec accès aux prévisions REST. Une clé pour un autre plan Yandex peut ne pas fonctionner.';

  @override
  String get weatherSource => 'Source météo';

  @override
  String get weatherInterval => 'Intervalle de mise à jour';

  @override
  String get weatherLongitude => 'Longitude (-180 à 180)';

  @override
  String get weatherKeyRequired => 'Ajoutez une clé Yandex API.';

  @override
  String get weatherLocationName => 'Nom de la ville (facultatif)';

  @override
  String get weatherLocation => 'Emplacement';

  @override
  String get weatherApiKey => 'Clé Yandex API';

  @override
  String get weatherInvalidResponse =>
      'La source météo a renvoyé des données non valides.';

  @override
  String get weatherUnavailable =>
      'La météo n\'est pas disponible. Les données précédemment reçues sont conservées si elles sont disponibles. Les tentatives sont limitées à une fois toutes les 5 minutes.';

  @override
  String get weatherStale => 'Météo précédente';

  @override
  String get weatherLatitude => 'Latitude (-90 à 90)';

  @override
  String get weatherCoordinatesError =>
      'Choisissez une ville, saisissez les coordonnées ou détectez la position automatiquement.';

  @override
  String get weatherRefresh => 'Actualiser la météo';

  @override
  String get weatherKeyPrivate =>
      'Stocké uniquement sur cet appareil, exclu des sauvegardes. Une entrée vide supprime la clé.';

  @override
  String get weatherUpdated => 'Mis à jour';

  @override
  String get onlineWallpaperError =>
      'Impossible de charger cette image. Le fond d’écran précédent est conservé. Sélectionnez « Actualiser le fond » pour réessayer le téléchargement.';

  @override
  String get onlineWallpaperHint =>
      'La dernière image reste disponible hors connexion (jusqu’à 8 MiB).';

  @override
  String get onlineWallpaperHours => 'h';

  @override
  String get onlineWallpaperInterval => 'Intervalle de téléchargement';

  @override
  String get onlineWallpaper => 'Fond d\'écran en ligne';

  @override
  String get onlineWallpaperUrlError =>
      'Entrez une image HTTPS directe URL sans informations de connexion.';

  @override
  String get onlineWallpaperEnabled => 'Utiliser un fond d\'écran en ligne';

  @override
  String get onlineWallpaperSource => 'Source des images';

  @override
  String get bingWallpaper => 'Bing image du jour';

  @override
  String get onlineWallpaperUrlSource => 'URL HTTPS directe';

  @override
  String get updatePlayOnly =>
      'Cette installation reçoit des mises à jour via Google Play.';

  @override
  String get updateCheck => 'Vérifiez maintenant';

  @override
  String get updateInstalled => 'Installé';

  @override
  String get updateDownloadInstall => 'Téléchargez et installez';

  @override
  String get updateNoRelease =>
      'Aucune version compatible plus récente n’est disponible.';

  @override
  String get updateIncompatible =>
      'Le APK ne correspond pas à cette application, ce certificat ou une version plus récente. L\'installation a été bloquée.';

  @override
  String get updateError =>
      'Impossible de vérifier, télécharger ou ouvrir le programme d\'installation. Réessayez plus tard.';

  @override
  String get updateAvailable => 'Mise à jour disponible';

  @override
  String get appUpdates => 'Mises à jour des applications';

  @override
  String get updatePermission =>
      'Autorisez l\'installation à partir de cette application dans les paramètres Android, revenez ici et appuyez à nouveau sur Installer.';

  @override
  String get updateInstall => 'Installer la mise à jour téléchargée';

  @override
  String get updateHint =>
      'Source : GitHub / KirillShchetinnikov/CuteLauncher-Releases. Des vérifications automatiques s\'exécutent lorsque le lanceur est ouvert. Le téléchargement commence lorsque vous le choisissez ; Android vous demande de confirmer l\'installation. Vos données sont conservées.';

  @override
  String get updateAutomatic => 'Vérifiez automatiquement une fois par jour';

  @override
  String get allApplications => 'Toutes les candidatures';

  @override
  String get adbAccessibility => 'Activer la correction du bouton d\'accueil';

  @override
  String get adbAuthorization =>
      'Approuvez l’autorisation ADB sur l’appareil, puis réessayez.';

  @override
  String get adbChangeConfirm =>
      'Appliquer ce paramètre système via ADB ? L\'application Home précédente est enregistrée avant de la modifier ; les autres services d’accessibilité sont préservés.';

  @override
  String get adbCheck => 'Vérifier la connexion';

  @override
  String get adbDenied =>
      'Le système n\'a pas autorisé ni confirmé ce changement.';

  @override
  String get adbDisable => 'Désactiver le lanceur précédent';

  @override
  String get adbDisableConfirm =>
      'Désactiver le lanceur précédent enregistré ? Cela nécessite que CuteLauncher soit l\'application Accueil actuelle. Restaurez-le avec l\'action de récupération dans cette configuration.';

  @override
  String get adbHint =>
      'Prototype pour cet appareil uniquement (127.0.0.1). Activez TCP ADB dans les options du développeur, entrez son port et approuvez la demande d\'autorisation sur l’appareil. Le débogage sans fil avec un code d\'appairage n\'est pas encore pris en charge. La clé privée reste sur cet appareil, en dehors des sauvegardes.';

  @override
  String get adbHome => 'Faites de CuteLauncher l\'application Maison';

  @override
  String get adbInvalid => 'Saisissez un port compris entre 1024 et 65535.';

  @override
  String get adbNoRecovery =>
      'La restauration n\'est pas disponible : aucun autre état de lanceur ou de service enregistré n\'a été trouvé.';

  @override
  String get remoteSeparateAdbSession =>
      'Session ADB distincte pour chaque action';

  @override
  String get adbPersistentBackgroundSession =>
      'Session persistante pour les commandes en arrière-plan';

  @override
  String get adbPersistentManualSession =>
      'Session persistante pour les actions manuelles';

  @override
  String get adbGeneralSessionHelp =>
      'Les commandes en arrière-plan et les actions manuelles utilisent des connexions ADB distinctes. Activez l’option correspondante pour maintenir sa connexion ouverte après la première requête réussie. Désactivez-la pour ouvrir une nouvelle connexion à chaque opération.';

  @override
  String get adbPort => 'Port TCP ADB';

  @override
  String get adbReady => 'Accès ADB confirmé.';

  @override
  String get adbRootWarning =>
      'CuteLauncher est connecté à ADB avec les droits root. Laisser le débogage ADB en mode root est dangereux.';

  @override
  String get adbRestore => 'Restaurer le lanceur précédent';

  @override
  String get adbSuccess => 'Modification appliquée et vérifiée.';

  @override
  String get adbTitle => 'Configuration du ADB';

  @override
  String get adbUnavailable =>
      'Impossible de se connecter. Vérifiez TCP ADB, le port et l\'invite d\'autorisation.';

  @override
  String get nightModeScheduled => 'Utiliser le calendrier';

  @override
  String get nightModeTitle => 'Mode nuit';

  @override
  String get nightModeScope =>
      'Une autorisation de superposition est nécessaire pour atténuer d\'autres applications. Sans cela, la gradation fonctionne à l\'intérieur du CuteLauncher. Le filtre TCL ne nécessite aucune autorisation de superposition. Au-dessus de 80 % d\'opacité, Android peut bloquer la saisie tactile dans d\'autres applications ; Les touches de la télécommande fonctionnent toujours.';

  @override
  String get nightModeEnd => 'Fin';

  @override
  String get nightModeStart => 'Commencer';

  @override
  String get nightModeDim => 'Gradation';

  @override
  String get nightModeWarmth => 'Filtre chaud';

  @override
  String get nightModeScheduleHint =>
      'Utilise l’heure locale de l’appareil. Les périodes de nuit sont prises en charge. Des heures de début et de fin égales désactivent le filtre programmé.';

  @override
  String get nightModeEnabled => 'Activer le mode nuit';

  @override
  String get nightModePermission =>
      'Autoriser l\'affichage sur d\'autres applications';

  @override
  String get nightModePermissionGranted =>
      'Affichage sur d\'autres applications autorisé';

  @override
  String get backupDownloadsFailed =>
      'Impossible d\'enregistrer la sauvegarde dans les téléchargements.';

  @override
  String get backupSaveDownloads =>
      'Enregistrer la sauvegarde dans les téléchargements';

  @override
  String get adbRestoreAccessibility => 'Restaurer l’accès à l’accessibilité';

  @override
  String get nightModeAdbConfirm =>
      'Autoriser CuteLauncher à s\'afficher sur d\'autres applications à l\'aide du ADB local ? Activez d\'abord le débogage TCP et autorisez la connexion. Utilise le port enregistré dans l\'assistant ADB, ou 5555.';

  @override
  String get nightModeAdbPermission => 'Accorder l\'autorisation via ADB';

  @override
  String get nightModeNotificationsHint =>
      'La notification vous permet de désactiver le filtre en dehors de CuteLauncher. Sans cela, utilisez ce menu.';

  @override
  String get nightModeNotificationsAllowed =>
      'Notification en mode nuit autorisée';

  @override
  String get nightModeNotifications => 'Autoriser la notification en mode nuit';

  @override
  String get categoryLastVisibleHint =>
      'Au moins une catégorie doit rester visible.';

  @override
  String get diagnosticsClear => 'Effacer les diagnostics de session';

  @override
  String get diagnosticsReady => 'Rapport prêt';

  @override
  String get diagnosticsCreate => 'Créer un rapport';

  @override
  String get diagnosticsOperations => 'Opérations enregistrées';

  @override
  String get diagnosticsCopied => 'Rapport copié';

  @override
  String get diagnosticsSharingNotice =>
      'Envoyez le fichier de diagnostic uniquement à l’auteur de CuteLauncher, par message privé. Le fichier contient des informations sur l’appareil, le système et le fonctionnement de CuteLauncher.\n\nLe rapport détaillé contient aussi la liste des applications installées, leurs versions et leur état, ainsi que le nom, le contenu et l’ordre des sections.';

  @override
  String get diagnosticsStartRecording => 'Démarrer le diagnostic étendu';

  @override
  String get diagnosticsFinishRecording =>
      'Terminer l’enregistrement et créer le rapport';

  @override
  String get diagnosticsStopRecording => 'Arrêter l’enregistrement';

  @override
  String get diagnosticsCreateExtended => 'Créer le rapport étendu';

  @override
  String get diagnosticsRecordingActive => 'Enregistrement étendu en cours';

  @override
  String get diagnosticsRecordingStopped => 'Enregistrement terminé';

  @override
  String get diagnosticsExtendedReady => 'Rapport étendu prêt';

  @override
  String get diagnosticsRecordingFailed =>
      'Impossible de démarrer l’enregistrement étendu.';

  @override
  String get diagnosticsHint =>
      'Le rapport de base contient les informations sur l’appareil, les autorisations, les paramètres et jusqu’aux 20 dernières opérations. Pour un rapport détaillé, lancez le diagnostic étendu, reproduisez le problème, puis revenez ici. L’enregistrement dure au maximum 10 minutes. Le rapport étendu comprend des journaux détaillés, les résultats de compatibilité, les applications et les sections. Rien n’est envoyé automatiquement.';

  @override
  String get diagnosticsTitle => 'Diagnostic d\'erreur';

  @override
  String get diagnosticsCopyFailed => 'Impossible de copier le rapport.';

  @override
  String get diagnosticsCopy => 'Copier le rapport';

  @override
  String get diagnosticsCreating => 'Création du rapport…';

  @override
  String get tclBlueLightTitle => 'Filtre de lumière bleue TCL';

  @override
  String get tclBlueLightError =>
      'Impossible de lire ou de vérifier le paramètre de filtre TCL. Actualisez son état et réessayez.';

  @override
  String get tclBlueLightUnsupported =>
      'L\'interface du filtre TCL n\'est pas disponible sur cet appareil.';

  @override
  String get tclBlueLightRefresh => 'Actualiser l\'état du filtre TCL';

  @override
  String get tclBlueLightHint =>
      'Contrôle le filtre de protection de la santé oculaire intégré du téléviseur. Il peut également suivre le planning du mode nuit.';

  @override
  String get nightSolarSchedule => 'Coucher et lever de soleil';

  @override
  String get nightNextStart => 'Prochain démarrage';

  @override
  String get nightScheduleTimeHint =>
      'Les horaires utilisent le fuseau horaire de l’appareil. Les compensations négatives sont plus précoces ; les compensations positives sont plus tardives.';

  @override
  String get nightTemperature => 'Température de couleur du filtre';

  @override
  String get nightScheduleSettings => 'Paramètres de planification';

  @override
  String get nightCityName => 'Nom de la ville';

  @override
  String get nightSkipUntilNext =>
      'Désactivez le mode nuit jusqu\'au prochain coucher de soleil';

  @override
  String get nightSunriseOffset => 'Fin par rapport au lever du soleil';

  @override
  String get nightEnableUntilMorning =>
      'Activer le mode nuit jusqu\'au prochain lever du soleil';

  @override
  String get nightPermissions => 'Autorisations';

  @override
  String get nightTclSchedule => 'Inclure le filtre TCL dans le calendrier';

  @override
  String get nightSearchCity => 'Rechercher';

  @override
  String get nightRefreshSun => 'Rafraîchir le lever et le coucher du soleil';

  @override
  String get nightSolarUnavailable =>
      'Choisissez une ville et rafraîchissez les heures d\'ensoleillement. Si le lever ou le coucher du soleil n\'est pas disponible, le programme solaire s\'interrompt.';

  @override
  String get nightSunsetOffset => 'Commencer par rapport au coucher du soleil';

  @override
  String get nightCityHint =>
      'Choisissez votre ville au lieu d\'accorder l\'accès à la localisation. Les coordonnées sélectionnées sont envoyées à Sunrise-Sunset.org, ou GeoNames comme solution de secours, pour récupérer les heures d\'ensoleillement.';

  @override
  String get nightResumeSchedule => 'Retour au planning';

  @override
  String get nightScheduleSource => 'Type d\'horaire';

  @override
  String get nightSolarCached =>
      'Utilisation des heures d\'ensoleillement mises en cache ; L\'actualisation Internet réessayera automatiquement.';

  @override
  String get nightTclScheduleHint =>
      'Utilise le même programme lorsque le mode nuit est activé. Les modifications manuelles apportées au filtre TCL durent jusqu\'à la prochaine transition planifiée. Aucune autorisation de superposition n’est nécessaire.';

  @override
  String get nightRefreshPermission => 'Actualiser l\'état de l\'autorisation';

  @override
  String get nightCityNotFound => 'Aucune ville trouvée. Essayez un autre nom.';

  @override
  String get nightNoOffset => 'Pas de décalage';

  @override
  String get nightManualSchedule => 'Horaire personnalisé';

  @override
  String get nightChooseCity => 'Choisir la ville';

  @override
  String get nightPermissionUnknown =>
      'L\'état de l\'autorisation de superposition est inconnu';

  @override
  String get nightNextEnd => 'Fin suivante';

  @override
  String get nightTemporaryOff =>
      'Gradation temporairement désactivée jusqu\'à';

  @override
  String get nightCitySearchFailed =>
      'Impossible de rechercher des villes. Vérifiez votre connexion Internet.';

  @override
  String get nightSolarAttribution =>
      'Les heures de lever et de coucher du soleil proviennent de Sunrise-Sunset.org, ou de GeoNames en cas d’échec. Hors ligne, l’appareil calcule les heures manquantes.';

  @override
  String get nightTemporaryOn => 'Allumage temporaire jusqu\'à ce que';

  @override
  String get homeScreen => 'Écran d\'accueil';

  @override
  String get appearanceSettings => 'Apparence';

  @override
  String get generalSettings => 'Avancé';

  @override
  String get advancedSettings => 'Avancé';

  @override
  String get controlAndStartup => 'Lanceur et commandes de l’appareil';

  @override
  String get sectionsAndOrder => 'Sections et ordre';

  @override
  String get topPanel => 'Panneau supérieur';

  @override
  String get tileStyle => 'Style de carrelage';

  @override
  String get tilesAndLabels => 'Carreaux et étiquettes';

  @override
  String get highlightAndAnimation => 'Mise en lumière et animation';

  @override
  String get androidTvSettings => 'Paramètres Android TV';

  @override
  String get weatherSettings => 'Paramètres météo';

  @override
  String get showHighlightOutline => 'Afficher le contour des surbrillance';

  @override
  String get resetTilesAndPanel =>
      'Réinitialiser les paramètres des vignettes et des panneaux';

  @override
  String get resetTilesAndPanelHint =>
      'Réinitialiser les paramètres supplémentaires des vignettes, des étiquettes, des surbrillance et du panneau supérieur ? Le papier peint, la couleur d’accentuation, le style de carrelage et la visibilité des étiquettes sont préservés.';

  @override
  String get panelAppearanceSettings => 'Apparence du panneau supérieur';

  @override
  String get panelSharedHint =>
      'Modifiez l\'apparence dans les paramètres des vignettes.';

  @override
  String get effectsCompatibilityHint =>
      'Aspect supplémentaire : le contour est toujours visible et ne pulse pas. Le style dimensionnel n’a pas de contour hérité ; le classique ne pulse pas. L\'intensité affecte l\'échelle et l\'ombre ; la mise à l’échelle est limitée en espace.';

  @override
  String get sizeAndLayout => 'Taille et disposition';

  @override
  String get labelsGroup => 'Étiquettes';

  @override
  String get surfaceGroup => 'Surface';

  @override
  String get clockAndDateGroup => 'Horloge et date';

  @override
  String get networkAndTrafficGroup => 'Réseau et trafic';

  @override
  String get buttonsGroup => 'Boutons';

  @override
  String get notificationAppsHint =>
      'Sélectionnez les applications dont les notifications doivent être bloquées. Un interrupteur activé signifie que les notifications sont bloquées. La liste reste alphabétique.';

  @override
  String get notificationPanelLink => 'Apparence du panneau supérieur';

  @override
  String get overlayAccessAdb => 'Afficher sur d\'autres applications (ADB)';

  @override
  String get tileStyleModern => 'Moderne';

  @override
  String get tileStyleVolume => 'Dimensionnel';

  @override
  String get showTime => 'Afficher l\'heure';

  @override
  String get showDate => 'Afficher la date';

  @override
  String get showWeather => 'Afficher la météo';

  @override
  String get showNetwork => 'Afficher l\'état du réseau';

  @override
  String get showTraffic => 'Afficher le trafic';

  @override
  String get scheduledBrightness => 'Luminosité programmée';

  @override
  String get followTileStyle => 'Suivre le style';

  @override
  String get androidTvSettingsHint =>
      'Ouvrez les paramètres du système de l’appareil';

  @override
  String get autoHideTopPanel => 'Masquer automatiquement le panneau';

  @override
  String get showSectionTitles => 'Afficher les titres des sections';

  @override
  String get usageDaily => 'Quotidiennement';

  @override
  String get usageWeekly => 'Hebdomadaire';

  @override
  String get usageMonthly => 'Mensuel';

  @override
  String get onlineWallpaperAddress => 'Adresse de l\'image (HTTPS)';

  @override
  String get watchNextAppLimits => 'Limites par application';

  @override
  String get watchNextAppLimitsHint =>
      'Les limites de source s’appliquent avant la limite globale. Unlimited ne conserve que la limite globale ; le contenu caché reste caché.';

  @override
  String get rememberCategoryFocus => 'Rappelez-vous la dernière carte ciblée';

  @override
  String get automaticBackups => 'Sauvegarde et synchronisation des paramètres';

  @override
  String get automaticBackupsHint =>
      'Copies quotidiennes des paramètres, des fonds d\'écran et des bannières pendant que le lanceur est actif. Une copie manquée s\'exécute après le retour au lanceur. Stocké en privé sur cet appareil, jusqu\'à 256 MiB au total ; la suppression de l\'application ou de ses données les supprime. Conservez également une sauvegarde externe.';

  @override
  String get automaticBackupsEnabled => 'Sauvegarde automatique quotidienne';

  @override
  String get automaticBackupsKeep => 'Copies à conserver';

  @override
  String get automaticBackupCreateNow =>
      'Créez un point de restauration maintenant';

  @override
  String get automaticBackupFailed =>
      'L\'opération de sauvegarde a échoué. Vérifiez l\'espace libre et réessayez.';

  @override
  String get restorePoints => 'Points de restauration';

  @override
  String get noRestorePoints => 'Pas encore de points de restauration';

  @override
  String get updatePrereleases => 'Installer les préversions';

  @override
  String get topPanelObjectsTitle => 'Éléments du panneau supérieur';

  @override
  String get quickPanelObjectsTitle => 'Éléments des réglages rapides';

  @override
  String get topPanelObjects => 'Éléments et ordre';

  @override
  String get panelTextBackground => 'Fond de texte et de bouton';

  @override
  String get panelTextBackgroundColor =>
      'Couleur d’arrière-plan du texte et des boutons';

  @override
  String get panelTextColor => 'Couleur du texte et des boutons';

  @override
  String get panelTextSize => 'Taille du texte et des boutons';

  @override
  String get panelHeight => 'Hauteur du panneau';

  @override
  String get panelFont => 'Police du texte';

  @override
  String get fontSans => 'Sans empattements';

  @override
  String get fontSerif => 'Serif';

  @override
  String get fontMono => 'Monospace';

  @override
  String get fontCondensed => 'Condensé';

  @override
  String get trafficPermissionGranted =>
      'Accès aux statistiques de trafic accordé';

  @override
  String get background => 'Contexte';

  @override
  String get backgroundParameters => 'Réglages de la source';

  @override
  String get resetAppearanceHint =>
      'Réinitialiser l\'arrière-plan, l\'accent, les vignettes, les étiquettes, la mise en surbrillance et l\'animation ?';

  @override
  String get wallpaperDimming => 'Intensité de l’assombrissement';

  @override
  String get wallpaperPlacement => 'Emplacement';

  @override
  String get wallpaperVideoPlayer => 'Lecteur vidéo';

  @override
  String get wallpaperDisplay => 'Affichage du papier peint';

  @override
  String get wallpaperContain => 'Afficher l\'image entière';

  @override
  String get wallpaperBlurred => 'Sur une copie floue';

  @override
  String get wallpaperCover => 'Remplir l\'écran';

  @override
  String get wallpaperBrightness => 'Luminosité du papier peint';

  @override
  String get wallpaperSaturation => 'Saturation';

  @override
  String get categoryPadding => 'Remplissage de catégorie';

  @override
  String get categoryLight => 'Lumière';

  @override
  String get categoryBlue => 'Bleu';

  @override
  String get categoryPurple => 'Violet';

  @override
  String get categoryAllRows => 'Tout';

  @override
  String get categoryTeal => 'Sarcelle';

  @override
  String get categoryMaxRows => 'Lignes de grille visibles';

  @override
  String get categoryDark => 'Sombre';

  @override
  String get categoryAppearance => 'Apparition de la catégorie';

  @override
  String get categoryBackground => 'Contexte de la catégorie';

  @override
  String get categoryTransparent => 'Transparente';

  @override
  String get slideshowInterval => 'Changer l\'intervalle';

  @override
  String get slideshowFolderSelected =>
      'Accès aux dossiers enregistré sur cet appareil.';

  @override
  String get slideshowRandom => 'Ordre aléatoire';

  @override
  String get wallpaperSlideshow => 'Diaporama de dossiers';

  @override
  String get slideshowNext => 'Image suivante';

  @override
  String get slideshowFolderRequired =>
      'Choisissez un dossier pour démarrer le diaporama.';

  @override
  String get slideshowHint =>
      'Jusqu\'à 1 000 images et 4 000 entrées de dossier ; fichiers jusqu\'à 8 MiB. Les fichiers corrompus sont ignorés et la dernière bonne image est conservée. Les modifications s\'arrêtent en arrière-plan. Choisissez à nouveau le dossier après la restauration sur un autre appareil.';

  @override
  String get slideshowSeconds => 's';

  @override
  String get slideshowError =>
      'Impossible de lire les images. Choisissez un dossier accessible contenant des images valides.';

  @override
  String get slideshowFolder => 'Choisir un dossier';

  @override
  String get slideshowRecursive => 'Inclure les sous-dossiers';

  @override
  String get weatherSourceKeyRequired =>
      'Ajoutez une clé API pour cette source météo.';

  @override
  String get weatherOpenWeatherCredit =>
      'Météo : OpenWeather (openweathermap.org). Les valeurs quotidiennes résument les périodes de prévision de trois heures disponibles.';

  @override
  String get weatherOpenWeatherHint =>
      'Utilisez votre clé pour la météo actuelle et les prévisions sur 5 jours/3 heures. Chaque mise à jour effectue deux requêtes ; l’accès et les limites dépendent de votre forfait.';

  @override
  String get weatherOpenWeatherKey => 'Clé OpenWeather API';

  @override
  String get mediaPause => 'Pause';

  @override
  String get showNowPlaying => 'Afficher En cours de lecture sur Accueil';

  @override
  String get nowPlayingAccessHint =>
      'Les contrôles multimédia nécessitent un accès aux notifications pour CuteLauncher. Seules les actions fournies par le joueur sont affichées.';

  @override
  String get nowPlaying => 'Je joue en ce moment';

  @override
  String get mediaNext => 'Piste suivante';

  @override
  String get mediaPlay => 'CV';

  @override
  String get mediaControlError =>
      'Le joueur n\'est pas disponible ou n\'a pas accepté cette action.';

  @override
  String get nightUsageAccess => 'Autoriser l\'accès à l\'utilisation';

  @override
  String get nightExcludedAppsHint =>
      'La superposition et le filtre TCL programmé s\'arrêtent dans les applications sélectionnées. L\'accès à l\'utilisation est requis ; sans cela, les exclusions ne peuvent pas être appliquées.';

  @override
  String get nightExcludedApps => 'Applications exclues';

  @override
  String get adbPairPort => 'Port d\'appariement';

  @override
  String get adbPairOverlayHint =>
      'Ouvrez le débogage sans fil et associez-le au code d\'appairage. Gardez la boîte de dialogue du code système ouverte. Ce formulaire devient actif après 30 secondes. Entrez les deux ports et le code affiché par Android.';

  @override
  String get adbOverlaySettings =>
      'Reprenez le contrôle sur Paramètres pendant 30 secondes';

  @override
  String get adbTlsHint =>
      'Utilisez le débogage sans fil dans les options du développeur. L\'appairage et la connexion ont des ports différents. Si votre micrologiciel n\'a pas d\'écran de code d\'appairage ou bloque les fenêtres de superposition, utilisez plutôt TCP/RSA. Toutes les connexions restent locales sur cet appareil.';

  @override
  String get adbPaired =>
      'Jumelé. Vérifiez la connexion à l\'aide du port de connexion de débogage sans fil.';

  @override
  String get adbTransport => 'Méthode de connexion';

  @override
  String get adbPairCode => 'Code à six chiffres';

  @override
  String get adbOverlayRequired =>
      'La saisie du code dans les paramètres nécessite l\'autorisation de s\'afficher sur d\'autres applications.';

  @override
  String get adbOverlayPermission =>
      'Autoriser l\'affichage sur d\'autres applications';

  @override
  String get adbTlsUnsupported =>
      'Ce micrologiciel ne peut pas ouvrir l\'écran Paramètres requis ou la superposition de couplage. Utilisez TCP/RSA.';

  @override
  String get adbConnectPort => 'Port de connexion';

  @override
  String get adbTls => 'TLS/code de couplage';

  @override
  String get adbTcp => 'TCP/RSA';

  @override
  String get adbPairingFailed =>
      'Le couplage a échoué. Vérifiez le code et le port d\'appairage, laissez la boîte de dialogue du code Android ouverte et réessayez.';

  @override
  String get adbTlsDisabled =>
      'Le débogage sans fil est désactivé ou son état est indisponible. Activez-le dans les options du développeur.';

  @override
  String get adbPairOverlay => 'Entrez le code d\'appairage dans Paramètres';

  @override
  String get adbPair => 'Paire';

  @override
  String get adbDeveloperSettings => 'Ouvrir les options du développeur';

  @override
  String get adbTwoWindowsHint =>
      'Si ce firmware prend en charge deux fenêtres, laissez la boîte de dialogue de couplage du système ouverte à côté de CuteLauncher et entrez son code ici. L\'appairage direct est disponible uniquement lorsque les deux fenêtres sont ouvertes.';

  @override
  String get adbTwoWindows => 'Ouvrez les paramètres dans une deuxième fenêtre';

  @override
  String get autoLaunchBoot => 'Après le démarrage de l’appareil';

  @override
  String get autoLaunchOff => 'Désactivé';

  @override
  String get autoLaunchTitle => 'Démarrage automatique';

  @override
  String get autoLaunchDelay => 'Retard de lancement';

  @override
  String get autoLaunchHdmi => 'Basculer vers une entrée HDMI sélectionnée';

  @override
  String get autoLaunchWake => 'Après le réveil';

  @override
  String get autoLaunchHint =>
      'Choisissez une application ou une entrée HDMI à ouvrir après le démarrage ou le réveil de l’appareil. Définissez l\'événement et le délai ci-dessous. L\'action s\'exécute une fois lorsque Android affiche CuteLauncher. Toute saisie à distance ou sortie de l’écran d’accueil annule l’attente. Vous pouvez ensuite modifier librement les entrées du HDMI. Définissez CuteLauncher comme lanceur par défaut ou activez Démarrer au démarrage si nécessaire. La détection de réveil nécessite que CuteLauncher continue de fonctionner.';

  @override
  String autoLaunchSeconds(int seconds) {
    return '$seconds secondes';
  }

  @override
  String get autoLaunchApp => 'Ouvrir une application sélectionnée';

  @override
  String get autoLaunchTarget => 'Objectif de lancement';

  @override
  String get autoLaunchUnavailable =>
      'La cible n\'est pas disponible ou le firmware ne permet pas cette action.';

  @override
  String get autoLaunchCancelled => 'Lancement retardé annulé.';

  @override
  String get syncTitle => 'Paramètres d\'échange';

  @override
  String get syncHint =>
      'Enregistrez un fichier de paramètres, transférez-le sur un autre appareil et ouvrez-le là. Échangez le fichier pour mettre les deux appareils à jour. L’interface, le style de vignette et les préférences d’affichage sont partagés. Les applications, sections, fichiers de fond d\'écran, autorisations, HOME, règles de lancement et secrets restent sur cet appareil. Il s\'agit d\'un échange manuel ; aucun compte ou connexion réseau en arrière-plan n’est utilisé.';

  @override
  String get syncExport => 'Enregistrer les modifications dans un fichier';

  @override
  String get syncImport => 'Ouvrir les modifications depuis un autre appareil';

  @override
  String get syncSaved => 'Fichier d\'échange de paramètres enregistré.';

  @override
  String get syncFailed =>
      'Impossible d\'échanger les paramètres. Aucune importation partielle n\'est conservée. Vérifiez le fichier ou ouvrez-le à nouveau si les paramètres ont été modifiés lors de l\'examen.';

  @override
  String get syncPreviewHint =>
      'Examinez les modifications avant de postuler. En cas de conflits, sélectionnez chaque ligne pour choisir ce périphérique ou le fichier. La conservation de cet appareil est sélectionnée dans un premier temps. Annuler laisse les paramètres inchangés.';

  @override
  String get syncNoChanges =>
      'Pas de nouveaux paramètres. Postulez pour reconnaître l’historique partagé.';

  @override
  String syncLocalValue(String value) {
    return 'Cet appareil : $value';
  }

  @override
  String syncFileValue(String value) {
    return 'À partir du fichier : $value';
  }

  @override
  String get syncKeepLocal => 'Conflit : conserver cet appareil';

  @override
  String get syncUseFile => 'Conflit : utiliser le fichier';

  @override
  String get syncApply => 'Appliquer les modifications révisées';

  @override
  String get syncApplied =>
      'Paramètres échangés. Enregistrez un nouveau fichier pour renvoyer le résultat.';

  @override
  String syncStyleParameters(int count) {
    return 'Style personnalisé : $count paramètres (différences ci-dessous)';
  }

  @override
  String get cloudBackups => 'Sauvegardes cloud';

  @override
  String get cloudHelp =>
      'WebDAV / Nextcloud. Saisissez l\'adresse HTTPS d\'un dossier existant et un mot de passe d\'application. Les transferts sont manuels ; ce dossier stocke la dernière copie.';

  @override
  String get cloudUrl => 'Adresse du dossier HTTPS';

  @override
  String get cloudUser => 'Nom d\'utilisateur';

  @override
  String get cloudPassword => 'Mot de passe de l\'application';

  @override
  String get cloudConnect => 'Vérifier et sauvegarder le compte';

  @override
  String get cloudCheck => 'Vérifier la connexion';

  @override
  String get cloudDisconnect => 'Déconnecter le compte';

  @override
  String get cloudDisconnectConfirm =>
      'Supprimer ce compte de l’appareil ? Les copies dans le cloud resteront.';

  @override
  String get cloudUpload => 'Enregistrer une copie dans le cloud';

  @override
  String get cloudDownload => 'Restaurer depuis le cloud';

  @override
  String get cloudUploadConfirm =>
      'Remplacer cutelauncher_backup.json dans ce dossier par les paramètres et données actuels ?';

  @override
  String get cloudSuccess => 'Terminé';

  @override
  String get cloudConfigurationError =>
      'Vérifiez l\'adresse du dossier HTTPS, le nom d\'utilisateur et le mot de passe de l\'application.';

  @override
  String get cloudAuthorizationError =>
      'Accès refusé. Vérifiez les autorisations de votre compte et de votre dossier.';

  @override
  String get cloudMissingError =>
      'Le dossier ou la sauvegarde est introuvable.';

  @override
  String get cloudUnsupportedError =>
      'Cette adresse ne prend pas en charge les opérations WebDAV requises. Les redirections ne sont pas suivies ; entrez l’adresse finale du dossier.';

  @override
  String get cloudNetworkError =>
      'La connexion a échoué ou a expiré. Réessayez lorsque le réseau est disponible.';

  @override
  String get cloudFailed =>
      'Impossible de terminer l\'action de sauvegarde. Vérifiez l\'accès au stockage et réessayez.';

  @override
  String get cloudStorageError =>
      'Le stockage du compte n\'est pas disponible. Déconnectez-vous et configurez à nouveau le compte.';

  @override
  String get adbPermissionChecking => 'Vérification de l\'accès…';

  @override
  String get adbPermissionConnected =>
      'ADB connecté · accorder l\'autorisation';

  @override
  String get adbPermissionDisconnected =>
      'ADB déconnecté · établir la connexion';

  @override
  String get adbSetupIntro =>
      'Activez le débogage et le réseau ADB dans les paramètres pour les développeurs de l’appareil, puis faites confiance à CuteLauncher. Toutes les actions ADB sont à vos propres risques.';

  @override
  String get adbOpenConnectionSettings =>
      'Ouvrir les paramètres de connexion ADB';

  @override
  String get adbConnectionBlock => 'Connexion ADB';

  @override
  String get adbNotChecked => 'Connexion non vérifiée';

  @override
  String get adbApplied => 'Déjà postulé';

  @override
  String get adbNotApplied => 'Pas encore appliqué';

  @override
  String get adbDefaultBlock => 'Lanceur par défaut';

  @override
  String get adbSystemDefault =>
      'Paramètres du lanceur par défaut du système ouvert';

  @override
  String get adbAssignDefault =>
      'Définir CuteLauncher comme lanceur par défaut via ADB';

  @override
  String get adbRestoreDefault =>
      'Restaurer le lanceur par défaut précédent via ADB';

  @override
  String get adbDefaultHint =>
      'Utilisez ADB si le menu système ne parvient pas à définir le lanceur par défaut.';

  @override
  String get adbBuiltinHint =>
      'Si vous désactivez le lanceur intégré, certaines touches de la télécommande et certains menus de l’appareil propres au fabricant peuvent cesser de fonctionner. Réactivez le lanceur intégré pour annuler cette modification.';

  @override
  String get adbHomeBlock => 'Bouton d\'accueil et démarrage';

  @override
  String get adbEnableService =>
      'Activer le service d\'accessibilité CuteLauncher via ADB';

  @override
  String get adbHomeOverride => 'Remplacer le bouton Accueil';

  @override
  String get adbHomeOptional =>
      'Si le lanceur intégré est désactivé, le remplacement de l\'accueil et le lancement au démarrage de l’appareil sont facultatifs.';

  @override
  String get adbEnableBuiltin => 'Activer le lanceur intégré via ADB';

  @override
  String get adbDisableBuiltin => 'Désactiver le lanceur intégré via ADB';

  @override
  String get adbNoBuiltin =>
      'Aucun lanceur Google TV / Android TV intégré trouvé.';

  @override
  String get adbChanged =>
      'L\'état a changé. Vérifiez la connexion et confirmez à nouveau l\'action.';

  @override
  String get adbEffectHome =>
      'CuteLauncher demandera à Android de le définir comme lanceur par défaut, puis vérifiera le résultat. Le lanceur actuel sera enregistré pour pouvoir le restaurer.';

  @override
  String get adbEffectRestore =>
      'Le lanceur précédent sera activé et défini par défaut. S\'il n\'est pas disponible ou n\'est pas enregistré, le premier autre lanceur disponible est sélectionné. Cela ne désactive pas la correction du bouton d\'accueil.';

  @override
  String get adbEffectDisable =>
      'L\'application de lancement intégrée sera désactivée pour l\'utilisateur de l’appareil. Les menus et les boutons de l’appareil peuvent cesser de fonctionner. L\'application n\'est pas désinstallée.';

  @override
  String get adbRecoveryHomeDisable =>
      'L\'intégralité de l\'assistant de configuration de Google TV, y compris son écran d\'accueil de récupération, sera également désactivée afin que CuteLauncher puisse devenir le lanceur par défaut. Les fonctionnalités de l\'assistant d\'installation ne seront pas disponibles jusqu\'à la restauration. Les états d\'origine des deux packages seront enregistrés pour la restauration.';

  @override
  String get adbRecoveryHomeRestore =>
      'L\'assistant de configuration du Google TV reviendra également à son état enregistré.';

  @override
  String get adbDisableHomeUnavailable =>
      'Un autre écran d\'accueil a une priorité plus élevée. Il ne peut pas être désactivé en toute sécurité par ce lanceur.';

  @override
  String get adbEffectEnable =>
      'Le lanceur intégré sera restauré à son état enregistré ou activé si aucun état n\'a été enregistré. Le système peut le sélectionner à nouveau comme lanceur par défaut.';

  @override
  String get adbEffectAccessibility =>
      'Le service d’accessibilité CuteLauncher sera activé. Il peut recevoir des événements Home ; l\'interception est contrôlée par un interrupteur séparé. Les autres services sont conservés.';

  @override
  String get adbEffectAccessibilityRestore =>
      'Le service CuteLauncher reviendra à son état avant l\'octroi de l\'accès à ADB. Les autres services d’accessibilité sont conservés.';

  @override
  String get adbEffectOverlay =>
      'CuteLauncher sera autorisé à afficher des fenêtres sur d\'autres applications, y compris le filtre de nuit.';

  @override
  String get adbEffectNotifications =>
      'CuteLauncher recevra un accès aux notifications via son propre service d\'écoute.';

  @override
  String get adbEffectWatchNext =>
      'CuteLauncher aura accès à Continuer à regarder les données.';

  @override
  String get adbEffectUsage =>
      'CuteLauncher recevra un accès aux statistiques d\'utilisation pour la détection du trafic et des applications de premier plan.';

  @override
  String get adbEffectWriteSettings =>
      'CuteLauncher sera autorisé à modifier les paramètres de luminosité du système.';

  @override
  String get adbNoAvailableLauncher =>
      'Aucun autre lanceur installé n\'a été trouvé. La restauration n\'est pas disponible.';

  @override
  String get adbUnsupported =>
      'Indisponible sur cet appareil : aucune commande ADB prise en charge.';

  @override
  String get adbHomeUnchanged =>
      'Android a conservé le lanceur actuel. Pour ouvrir CuteLauncher avec le bouton Accueil, configurez Home Button Fix.';

  @override
  String get nightBatteryExempt => 'CuteLauncher est exempté d\'optimisation';

  @override
  String get nightBatteryHint =>
      'Peut aider le planning à s\'exécuter en arrière-plan. Ne garantit pas que le processus survivra à la veille.';

  @override
  String get nightBatteryOptimized => 'CuteLauncher est sujet à optimisation';

  @override
  String get nightBatteryTitle => 'Optimisation de la batterie';

  @override
  String get nightBatteryUnavailable =>
      'Les paramètres système ne sont pas disponibles sur ce micrologiciel ou l\'accès a été refusé.';

  @override
  String get nightBatteryUnknown => 'Statut d\'exonération inconnu';

  @override
  String get nightBatteryOpenApps => 'Ouvrir les paramètres des applications';

  @override
  String get nightBatteryGuide =>
      '1. Dans les paramètres des applications, ouvrez Accès spécial aux applications.\n2. Sélectionnez Optimisation de la batterie (parfois Économiseur d\'énergie).\n3. Recherchez CuteLauncher ; sélectionnez Toutes les applications si nécessaire.\n4. Désactivez l\'optimisation ou sélectionnez Sans restriction.\nLes noms des menus et leur disponibilité dépendent du micrologiciel de l’appareil.';

  @override
  String get updateNotifications => 'Afficher les notifications de mise à jour';

  @override
  String get diagnosticsSave => 'Enregistrer le rapport dans un fichier';

  @override
  String get diagnosticsSaved => 'Rapport enregistré';

  @override
  String get diagnosticsSaveFailed =>
      'Impossible d\'enregistrer le rapport. Vérifiez le gestionnaire de fichiers et le dossier de destination.';

  @override
  String get memoryCacheSize => 'Taille du cache d\'images';

  @override
  String get memoryProcess => 'Mémoire d\'application';

  @override
  String get memoryImages => 'Caches d\'images';

  @override
  String get diagnosticsExportOpened =>
      'Choisissez un dossier dans le gestionnaire de fichiers et enregistrez le rapport.';

  @override
  String get adbDisableService =>
      'Désactiver le service d\'accessibilité CuteLauncher via ADB';

  @override
  String get adbDefaultSettings => 'Paramètres du lanceur par défaut';

  @override
  String get adbHomeSettings => 'Paramètres du bouton d\'accueil';

  @override
  String get adbAccessibilitySettings =>
      'Ouvrir les paramètres d\'accessibilité';

  @override
  String get adbAccessibilityGuide =>
      'Activez le service CuteLauncher dans les paramètres Android, puis revenez au lanceur.';

  @override
  String get adbEffectAccessibilityDisable =>
      'Le service CuteLauncher sera désactivé. L\'interception à domicile s\'arrêtera. Les autres services d’accessibilité sont conservés.';

  @override
  String get backupAutoEnabled => 'Sauvegarde automatique';

  @override
  String get backupClientId => 'Identifiant client';

  @override
  String get backupClientSecret => 'Secret client';

  @override
  String get backupCloudImportConfirm =>
      'Tous les paramètres locaux, catégories et images seront remplacés par des données cloud. Continuer?';

  @override
  String get backupConfigured => 'Configuré';

  @override
  String get backupConfigureConnection => 'Configurer la connexion';

  @override
  String get backupCheckingConnection => 'Vérification de la connexion…';

  @override
  String get backupConnectionVerified => 'Vérification de la connexion réussie';

  @override
  String get backupConnectionCheckFailed =>
      'Impossible de vérifier la connexion.';

  @override
  String get backupConnection => 'Paramètres de connexion';

  @override
  String get backupCreated => 'Créé';

  @override
  String get backupDaily => 'Quotidiennement';

  @override
  String get backupDriveHelp =>
      'Sélectionnez Connecter Google Drive et confirmez le code sur votre téléphone. Les sauvegardes sont visibles dans le dossier CuteLauncher de Google Drive, où vous pouvez les télécharger ou les supprimer. Conservez les noms de fichiers inchangés pour la restauration dans l\'application. Reconnectez-vous après la mise à niveau à partir des sauvegardes cachées ; les anciennes sauvegardes ne sont pas migrées automatiquement.';

  @override
  String get backupFrequency => 'Fréquence de sauvegarde';

  @override
  String get backupHourly => 'Horaire';

  @override
  String get backupLocal => 'Copies locales';

  @override
  String get backupMinutes => 'min';

  @override
  String get backupMode => 'Mode';

  @override
  String get backupNever => 'Pas encore de sauvegarde';

  @override
  String get backupNotConfigured => 'Non configuré';

  @override
  String get backupOptions => 'Options de sauvegarde';

  @override
  String get backupSaveMode => 'Sauvegarde automatique';

  @override
  String get backupScope => 'Sauvegarde sur tous les appareils';

  @override
  String get backupSyncScope => 'Synchronisation entre les appareils';

  @override
  String get backupSeparate => 'Séparé pour chaque appareil';

  @override
  String get backupShared => 'Mêmes paramètres pour tous les appareils';

  @override
  String get backupStorage => 'Stockage';

  @override
  String get backupSyncHelp =>
      'Téléchargez les données et téléchargez les modifications. Le dernier changement gagne les conflits. Les horloges des appareils doivent être correctes. La synchronisation s\'exécute lorsque le lanceur est ouvert.';

  @override
  String get backupSyncLimit => 'Ne vérifiez pas plus souvent que';

  @override
  String get backupSyncMode => 'Synchronisation des paramètres';

  @override
  String get backupSyncOptions => 'Options de synchronisation';

  @override
  String get backupTime => 'Temps de sauvegarde';

  @override
  String get backupWeekday => 'Jour de la semaine';

  @override
  String get backupWeekly => 'Hebdomadaire';

  @override
  String get backupGoogleDrive => 'Google Drive';

  @override
  String get backupLocalHelp =>
      'Les copies locales sont supprimées avec l\'application ou ses données. Conservez également une copie à l’extérieur de l’appareil.';

  @override
  String get panelObjectOrder => 'Ordre des objets';

  @override
  String get panelInformationGroup => 'Informations';

  @override
  String get panelOrderHint =>
      '◄ / ► commence ou termine le déplacement ; ▲ / ▼ change l’ordre et passe de l’autre côté à la limite des groupes ; OK / Retour termine.';

  @override
  String get panelTextBackgroundTransparency =>
      'Transparence de l’arrière-plan du texte et des boutons';

  @override
  String get weatherCityHint =>
      'Saisissez le nom de la ville en anglais, par exemple Moscou.';

  @override
  String get weatherCityNotFound =>
      'Impossible d’identifier la ville. Sélectionnez-la dans les paramètres de localisation.';

  @override
  String get weatherLocationAutomatic => 'Obtenez automatiquement';

  @override
  String get weatherLocationAutomaticHint =>
      'Obtenez les coordonnées de l\'appareil. Une autorisation de localisation est requise.';

  @override
  String get weatherLocationManual => 'Entrez manuellement';

  @override
  String get manualLocationInput => 'Mode de saisie';

  @override
  String get manualLocationCity => 'Ville';

  @override
  String get manualLocationCoordinates => 'Coordonnées';

  @override
  String get weatherLocationPermissionDenied =>
      'Autorisez l\'accès à la localisation dans les paramètres Android et réessayez.';

  @override
  String get weatherLocationUnavailable =>
      'Impossible d\'obtenir les coordonnées. Vérifiez les paramètres de localisation du Android ou saisissez une ville manuellement.';

  @override
  String get nightFilterSettings => 'Paramètres de filtre';

  @override
  String get nightScheduleMenu => 'Calendrier';

  @override
  String get nightScheduleInactive => 'L\'horaire est désactivé';

  @override
  String get nightLocation => 'Emplacement';

  @override
  String get nightLocationAutomatic => 'Obtenez automatiquement';

  @override
  String get nightLocationManual => 'Entrez manuellement';

  @override
  String get nightLocationFailed =>
      'Emplacement indisponible. Vérifiez les paramètres d’autorisation et d’emplacement du système.';

  @override
  String get nightCitySearchHint =>
      'Saisissez le nom de la ville. Vous pouvez ajouter la région ou le pays après une virgule.';

  @override
  String get nightOverlayBrief =>
      'Permet au filtre d\'apparaître sur d\'autres applications.';

  @override
  String get weatherGetLocation => 'Obtenir l\'emplacement';

  @override
  String get backupLastCreated => 'La dernière sauvegarde a été créée :';

  @override
  String get backupManagement => 'Gérer les sauvegardes';

  @override
  String get backupCopyList => 'Liste de sauvegarde';

  @override
  String get backupRefreshCopyList => 'Actualiser la liste de sauvegarde';

  @override
  String get backupCreateNow => 'Créez une nouvelle sauvegarde maintenant';

  @override
  String get backupFolderPath => 'Dossier de sauvegarde';

  @override
  String get backupPrivateFolder => 'Dossier de candidature privé';

  @override
  String get backupRestoreCopy => 'Restaurer cette sauvegarde';

  @override
  String get backupDeleteConfirm => 'Supprimer la sauvegarde sélectionnée ?';

  @override
  String get blockedAppsGroup => 'Applications bloquées';

  @override
  String get notificationSettingsButton => 'Paramètres de notification';

  @override
  String get hidePersistentNotificationsHint =>
      'Masquez les notifications persistantes dans la liste et sur d\'autres applications.';

  @override
  String get nightTransitionTime => 'Temps de transition';

  @override
  String get brightnessSolar => 'Utiliser la programmation du mode nuit';

  @override
  String get brightnessAfterSunrise => 'Après le lever du soleil';

  @override
  String get brightnessAfterSunset => 'Après le coucher du soleil';

  @override
  String get brightnessTransitionTime => 'Temps de transition de luminosité';

  @override
  String get brightnessSolarUnavailable =>
      'La programmation du mode nuit n\'est pas disponible. Vérifiez ses horaires et son emplacement.';

  @override
  String get persistentNotificationCannotDelete =>
      'Cette notification persistante ne peut pas être supprimée. Vous pouvez seulement le bloquer.';

  @override
  String get diagnosticsCreateFailed =>
      'Impossible de créer le rapport de diagnostic. Essayer à nouveau.';

  @override
  String get backupListFailed =>
      'Impossible de charger la liste de sauvegarde. Vérifiez l\'accès au stockage sélectionné.';

  @override
  String get updateInstallerFailed =>
      'Impossible d\'ouvrir le programme d\'installation de la mise à jour. Réessayez et vérifiez que le programme d\'installation de Android est disponible.';

  @override
  String get backupFolderFailed =>
      'Impossible de sélectionner ou d\'enregistrer le dossier de sauvegarde. Choisissez un dossier accessible et réessayez.';

  @override
  String get updateDownloadFailed =>
      'Impossible de télécharger la mise à jour. Vérifiez votre connexion Internet et le stockage disponible.';

  @override
  String get backupDeleteFailed =>
      'Impossible de supprimer la sauvegarde. Vérifiez les autorisations de suppression et réessayez.';

  @override
  String get updateCheckFailed =>
      'Impossible de vérifier les mises à jour. Vérifiez votre connexion Internet et réessayez.';

  @override
  String get backupCreateFailed =>
      'Impossible de créer la sauvegarde. Vérifiez l’accès au stockage et l’espace disponible.';

  @override
  String get wallpaperChangeFailed =>
      'Impossible de changer le fond d\'écran. Vérifiez l\'accès au fichier et réessayez.';

  @override
  String get backupDownloadsFolder => 'Téléchargements / CuteLauncher';

  @override
  String get backupChooseFolder =>
      'Choisissez un dossier dans le gestionnaire de fichiers';

  @override
  String get backupFolderPickerUnavailable =>
      'Aucun sélecteur de dossier n\'est disponible sur cet appareil. Choisissez Téléchargements / CuteLauncher ou le dossier interne de l\'application.';

  @override
  String get driveConfigurationError =>
      'Les informations d’identification Google Drive sont manquantes ou non valides. Entrez l\'ID client et le secret client de votre client TV OAuth.';

  @override
  String get driveCodeExpired =>
      'Le délai de connexion à Google Drive a expiré. Sélectionnez Vérifier et enregistrer le compte pour obtenir un nouveau code.';

  @override
  String get brightnessAfterNightStart => 'La nuit';

  @override
  String get brightnessAfterNightEnd => 'Jour';

  @override
  String get backupSyncSettings => 'Paramètres à synchroniser';

  @override
  String get backupSyncHomeGroup =>
      'Écran d\'accueil, sections et applications';

  @override
  String get backupSyncAppearanceGroup =>
      'Apparence, fonds d\'écran et bannières';

  @override
  String get backupSyncDisplayGroup =>
      'Mode nuit, luminosité et économiseur d\'écran';

  @override
  String get backupSyncControlsGroup => 'Lanceur et commandes de l’appareil';

  @override
  String get backupSyncGeneralGroup =>
      'Langue, mises à jour et autres paramètres';

  @override
  String get backupSyncGroupsHelp =>
      'Les blocs désactivés restent sur cet appareil. Choisissez les blocs séparément sur chaque appareil.';

  @override
  String get backupSyncGroupsFailed =>
      'Impossible d\'enregistrer la sélection des paramètres pour la synchronisation. Essayer à nouveau.';

  @override
  String get tileLayoutMode => 'Disposition des tuiles';

  @override
  String get tileLayoutAuto => 'Automatique par taille de tuile';

  @override
  String get tileLayoutColumns => 'Nombre de colonnes fixe';

  @override
  String get tileLayoutRows => 'Nombre de lignes fixe';

  @override
  String get tileRowCount => 'Nombre de lignes';

  @override
  String get useGlobalTileSettings => 'Utiliser les paramètres globaux';

  @override
  String get centerSelection => 'Poste de sélection';

  @override
  String get selectionBottom => 'En bas';

  @override
  String get selectionLower => 'Milieu inférieur';

  @override
  String get selectionCenter => 'Centre';

  @override
  String get selectionUpper => 'Milieu supérieur';

  @override
  String get selectionTop => 'Haut';

  @override
  String get settingsStyle => 'Style des paramètres';

  @override
  String get tileFocusEnlargement => 'Agrandissement de la mise au point';

  @override
  String get tileFocusShadowStrength => 'Force de l\'ombre';

  @override
  String get tileFocusLift => 'Ascenseur';

  @override
  String get tileFocusLiftHeight => 'Hauteur de levage';

  @override
  String get tileFocusBorderColor => 'Couleur de la bordure de mise au point';

  @override
  String get tileFocusAccentColor => 'Couleur d\'accentuation';

  @override
  String get tileFocusDynamicColor => 'Couleurs dynamiques';

  @override
  String get tileSizeFromColumns =>
      'La taille des carreaux est déterminée par le nombre de colonnes et la largeur des sections.';

  @override
  String get resetSectionToGlobal =>
      'Réinitialiser les paramètres aux valeurs partagées';

  @override
  String get resetSectionToGlobalHint =>
      'Restaurer les titres, les icônes et l\'arrière-plan des sections partagées et réinitialiser le remplissage ?';

  @override
  String get resetStyleSection => 'Réinitialiser cette section';

  @override
  String get resetStyleSectionHint =>
      'Restaurer les paramètres par défaut pour cette section uniquement ?';

  @override
  String get notificationStyle => 'Style de notification';

  @override
  String get styleBackgroundColor => 'Couleur de fond';

  @override
  String get styleTransparency => 'Transparence de l\'arrière-plan';

  @override
  String get styleTextSize => 'Taille du texte';

  @override
  String get styleTextColor => 'Couleur du texte';

  @override
  String get noticeSize => 'Taille des notifications';

  @override
  String get noticeStylePreview => 'Aperçu des notifications';

  @override
  String get backupSyncHomeOptions => 'Comportement et options générales';

  @override
  String get backupSyncBackground => 'Arrière-plan et bannières personnalisées';

  @override
  String get backupSyncTiles => 'Style de vignette, de menu et de notification';

  @override
  String get backupSyncWeatherSource => 'Origine et localisation';

  @override
  String get backupSyncWeatherDisplay =>
      'Affichage météo et unités de température';

  @override
  String get backupSyncNotificationSettings =>
      'Affichage des notifications et filtres';

  @override
  String get backupSyncOther => 'Autres paramètres';

  @override
  String get tileFocusBorderStyle => 'Style de bordure';

  @override
  String get tileFocusOutline => 'Aperçu';

  @override
  String get tileFocusGlow => 'Lueur';

  @override
  String get tileFocusNoBorder => 'Pas de frontière';

  @override
  String get tileShowFocusShadow => 'Afficher l\'ombre';

  @override
  String get homeLayoutRow => 'Rangée horizontale';

  @override
  String get homeLayoutRows => 'Plusieurs lignes';

  @override
  String get homeLayoutGrid => 'Grille';

  @override
  String get homeCardCount => 'Cartes visibles partout';

  @override
  String get homeAuto => 'Automatique';

  @override
  String get homeFree => 'Défilement libre';

  @override
  String get homeAnchored => 'Section ancrée';

  @override
  String get homeScrollMode => 'Défilement des sections';

  @override
  String get homeSectionPosition => 'Poste de section active';

  @override
  String get homeLabelMode => 'Étiquettes d\'application';

  @override
  String get homeLabelNone => 'Pas d\'étiquettes';

  @override
  String get homeLabelSelected => 'Application sélectionnée uniquement';

  @override
  String get homeLabelAll => 'Toutes les candidatures';

  @override
  String get homeInherited => 'Valeur héritée';

  @override
  String get homeOwnReset => 'Rétablir les réglages communs';

  @override
  String get homeParameters => 'Comportement de l’accueil';

  @override
  String get homeSectionStyle => 'Apparition de la section';

  @override
  String get homeSectionGap => 'Espace entre les sections';

  @override
  String get homeSectionIcons => 'Icônes de section';

  @override
  String get sectionTitleIcon => 'Icône du titre de section';

  @override
  String get sectionIconPhotos => 'Photos';

  @override
  String get sectionIconFolder => 'Dossier';

  @override
  String get sectionIconReading => 'Lecture';

  @override
  String get sectionIconKids => 'Pour enfants';

  @override
  String get sectionIconSmartHome => 'Maison connectée';

  @override
  String get sectionIconTravel => 'Voyages';

  @override
  String get sectionIconPodcasts => 'Podcasts';

  @override
  String get homeInactiveTransparency => 'Transparence des sections inactives';

  @override
  String get homeFadeInactiveFeeds =>
      'Appliquer aussi la transparence aux flux inactifs';

  @override
  String get homeResetSection => 'Restaurer l\'apparence de la section héritée';

  @override
  String get homeCalculatedSize =>
      'La taille est calculée à partir du nombre de cartes';

  @override
  String homeGapLimited(int gap) {
    return 'L\'espacement est limité à $gap pour conserver le nombre de cartes sélectionné.';
  }

  @override
  String get homeResetLayout => 'Réinitialiser la disposition des sections';

  @override
  String homeVisibleRows(int count) {
    return 'Lignes entièrement visibles : $count';
  }

  @override
  String get homeStylePartial =>
      'S\'applique uniquement aux sections qui héritent de cette valeur et la prennent en charge dans leur présentation actuelle.';

  @override
  String get homeStyleUnavailable =>
      'Indisponible dans les paramètres de la section actuelle. Vérifiez la mise en page et les remplacements locaux.';

  @override
  String get homeStyleNeedsRows =>
      'Disponible pour plusieurs lignes ou une grille.';

  @override
  String get homeStyleNeedsLabels =>
      'Permettez aux étiquettes de modifier leur taille et leur couleur.';

  @override
  String get homeStyleNeedsAllLabels =>
      'La position s\'applique uniquement aux étiquettes de toutes les cartes. Le titre sélectionné reste en dessous de la section.';

  @override
  String get homeStyleNeedsScale =>
      'Sélectionnez l’effet de mise au point d’agrandissement.';

  @override
  String get homeStyleNeedsLift =>
      'Sélectionnez l’effet de mise au point lift.';

  @override
  String get homeStyleNeedsBorder =>
      'Activez d\'abord un contour ou une lueur.';

  @override
  String get homeStyleNeedsTitle =>
      'Activez le titre de la section pour afficher son icône.';

  @override
  String get homeStyleEconomy =>
      'Désactivé par sauvegarde de la mémoire. La valeur enregistrée est conservée.';

  @override
  String get homeStyleOpaque =>
      'Augmentez la transparence de l’arrière-plan des vignettes pour voir le flou.';

  @override
  String get homeStyleOverridden =>
      'Les sections visibles utilisent leurs propres valeurs. Choisissez « Utiliser global » dans une section pour appliquer ce paramètre.';

  @override
  String get homeStyleIconHint =>
      'La taille de l’icône affecte les cartes comportant une icône d’application. Les bannières TV remplissent la carte de manière indépendante.';

  @override
  String get homeStyleShadowHint =>
      'L\'économie de mémoire limite l\'ombre des cartes inactives à 4. L\'ombre de mise au point est configurée séparément.';

  @override
  String get homeStyleTransparent =>
      'À 100 % de transparence, la couleur de fond de la vignette est invisible. Réduisez la transparence du fond pour la voir.';

  @override
  String get homeStyleSingleColumn =>
      'Une grille à une seule colonne ne comporte aucun espace horizontal.';

  @override
  String get homeStyleAutoOnly =>
      'La taille change uniquement dans les sections avec un nombre de cartes automatique qui hérite de la taille globale.';

  @override
  String get sleepTimerThirtySeconds => '30 secondes (essai)';

  @override
  String get sleepTimer => 'Minuterie de mise en veille';

  @override
  String sleepTimerMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String sleepTimerHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures',
      one: '1 heure',
    );
    return '$_temp0';
  }

  @override
  String get sleepTimerHourAndHalf => '1,5 heures';

  @override
  String get sleepTimerAllowExact => 'Autoriser des minuteries précises';

  @override
  String get sleepTimerExactRequired =>
      'Autorisez des minuteries précises dans les paramètres Android, puis sélectionnez à nouveau une durée.';

  @override
  String get sleepTimerAccessRequired =>
      'Activez l\'accessibilité au CuteLauncher ou connectez le ADB local dans Paramètres → Autre → ADB.';

  @override
  String get sleepTimerFailed =>
      'Impossible de régler ou de terminer la minuterie de mise en veille. Vérifiez l\'accessibilité et le ADB local.';

  @override
  String get nightIgnoreHdmiInputs => 'Ignorer les entrées HDMI';

  @override
  String get nightIgnoreHdmiInputsHint =>
      'Mettez le filtre de nuit en pause tout en regardant HDMI. L\'accès à l\'utilisation est requis ; la détection d’entrée dépend du micrologiciel de l’appareil.';

  @override
  String get inputsSettings => 'Paramètres d\'entrée';

  @override
  String get inputsUseCecNames => 'Utiliser les noms d\'appareil de CEC';

  @override
  String get inputsNamesHint =>
      'Priorité du nom : votre nom dans CuteLauncher → CEC (si activé) → nom des paramètres Android → nom d\'entrée standard.';

  @override
  String get inputNameHint => 'Laisser vide pour un nom automatique';

  @override
  String get inputsSaveFailed =>
      'Impossible d\'enregistrer les paramètres d\'entrée';

  @override
  String get inputIcon => 'Icône de saisie';

  @override
  String get inputIconTv => 'Télévision';

  @override
  String get inputIconGame => 'Console de jeu';

  @override
  String get inputIconComputer => 'Ordinateur';

  @override
  String get inputIconReceiver => 'Récepteur';

  @override
  String get inputIconDisc => 'Lecteur de disque';

  @override
  String get inputIconStream => 'Appareil de diffusion en continu';

  @override
  String get nightInputExclusions => 'Exclusions d\'entrée';

  @override
  String get nightSelectInputs => 'Sélectionnez les entrées à ignorer';

  @override
  String get nightNoInputsSelected =>
      'Aucune entrée sélectionnée. Le filtre s\'appliquera à chaque entrée.';

  @override
  String get nightPictureExclusions => 'Exclusions du mode Image';

  @override
  String get nightPictureExclusionsHint =>
      'Sélectionnez les modes qui mettent en pause la gradation, la superposition chaude et le filtre TCL lié. L\'horaire est conservé. La détection a été vérifiée sur TCL ; l’accès à l’utilisation n’est pas requis.';

  @override
  String get nightPictureUnavailable =>
      'Le mode image actuel n\'est pas disponible sur ce firmware. Votre sélection est enregistrée ; les exclusions s’appliquent uniquement lorsque la détection réussit.';

  @override
  String get nightPictureCurrent => 'Mode actuel';

  @override
  String get nightPictureRefresh => 'Actualiser le mode actuel';

  @override
  String get nightPictureCode => 'Code de mode';

  @override
  String get nightPictureStandard => 'Norme';

  @override
  String get nightPictureDynamic => 'Dynamique';

  @override
  String get nightPictureMovie => 'Film';

  @override
  String get nightPictureSport => 'Sport';

  @override
  String get nightPictureIntelligent => 'Intelligent';

  @override
  String get nightPictureBright => 'Lumineux (Dolby Vision)';

  @override
  String get nightPictureOrdinary => 'Norme';

  @override
  String get systemApplications => 'Applications système';

  @override
  String get removeFromCategory => 'Supprimer de la catégorie';

  @override
  String get noRemovableCategories =>
      'Cette application n’a été ajoutée manuellement à aucune section. Impossible de la retirer des sections automatiques standard (Toutes, TV, Hors TV) ; utilisez Masquer. Les favoris se modifient manuellement.';

  @override
  String get remoteButtonsTitle => 'Réaffectation des boutons de télécommande';

  @override
  String get remoteButtonsStart => 'Tester les boutons (120 s)';

  @override
  String get remoteButtonsStop => 'Arrêter le test';

  @override
  String get remoteButtonsControlsHint =>
      'Démarrez le test, puis appuyez sur les boutons dans un menu ou une application ouverte. Arrêtez-le ici ou attendez 120 secondes.';

  @override
  String get remoteButtonsHint =>
      'Après le test, le rapport est enregistré au chemin affiché et remplace le précédent. Copiez-le avec ADB : adb pull <path>. Certains boutons système ou du fabricant peuvent être inaccessibles au service.';

  @override
  String get remoteButtonsEmpty =>
      'Aucun événement. Si un bouton ouvre une application, revenez ici pour voir le résultat.';

  @override
  String get remoteButtonsService => 'Service connecté';

  @override
  String get remoteButtonsRefresh => 'Actualiser';

  @override
  String get remoteBindings => 'Affectations des boutons';

  @override
  String get remoteMappingsEnabled => 'Activer la réaffectation';

  @override
  String get remoteMappingsAdd => 'Ajouter une affectation';

  @override
  String get remoteMappingKey => 'Bouton';

  @override
  String get remoteMappingAction => 'Action';

  @override
  String get remoteMappingChooseAction => 'Choisir une action';

  @override
  String get remoteMappingNavigationGroup =>
      'Touches de la télécommande (keycode)';

  @override
  String get remoteMappingPowerTimerGroup => 'Alimentation et minuterie';

  @override
  String get remotePickerNavigate => 'Naviguer';

  @override
  String get remotePickerSelect => 'Sélectionner';

  @override
  String get remoteMappingScreenSoundGroup => 'Écran et son';

  @override
  String get remoteMappingAutomationGroup => 'Automatisation';

  @override
  String get remoteMappingLiveTv => 'Ouvrir la TV en direct';

  @override
  String get remoteMappingTclEpg => 'Guide TV TCL';

  @override
  String get remoteMappingAdbCommand => 'Commande ADB';

  @override
  String get remoteMappingAdbImport =>
      'Importer une commande depuis un fichier';

  @override
  String get remoteMappingAdbHelp =>
      'Saisissez une commande ADB shell ou choisissez un fichier TXT ou SH en UTF-8. La commande s’exécute sur cet appareil lorsque vous appuyez sur le bouton attribué.';

  @override
  String get remoteMappingAdbInvalid =>
      'Saisissez une commande ADB de 4 096 caractères maximum.';

  @override
  String get remoteMappingDisplaySettings => 'Paramètres d’affichage';

  @override
  String get remoteMappingMenu => 'Menu';

  @override
  String get remoteMappingPageUp => 'Page précédente';

  @override
  String get remoteMappingPageDown => 'Page suivante';

  @override
  String get remoteMappingCopy => 'Copier';

  @override
  String get remoteMappingPaste => 'Coller';

  @override
  String get remoteMappingChannelUp => 'Chaîne +';

  @override
  String get remoteMappingChannelDown => 'Chaîne −';

  @override
  String get remoteMappingLastChannel => 'Dernière chaîne regardée';

  @override
  String get remoteMappingMediaPlayPause => 'Lecture / pause';

  @override
  String get remoteMappingMediaPlay => 'Lire';

  @override
  String get remoteMappingMediaStop => 'Arrêter';

  @override
  String get remoteMappingMediaPrevious => 'Piste précédente';

  @override
  String get remoteMappingMediaRewind => 'Retour rapide';

  @override
  String get remoteMappingMediaFastForward => 'Avance rapide';

  @override
  String get remoteMappingMediaRecord => 'Enregistrer';

  @override
  String get remoteMappingMediaAudioTrack => 'Piste audio';

  @override
  String get remoteMappingCaptions => 'Sous-titres';

  @override
  String get remoteMappingSoundSettings => 'Paramètres du son';

  @override
  String get remoteMappingManageAppsSettings => 'Gérer les applications';

  @override
  String get remoteMappingStorageSettings => 'Stockage';

  @override
  String get remoteMappingCaptioningSettings => 'Paramètres des sous-titres';

  @override
  String get remoteMappingBluetoothSettings => 'Paramètres Bluetooth';

  @override
  String get remoteMappingMute => 'Couper ou rétablir le son';

  @override
  String get remoteMappingNeedsAdb => 'ADB requis';

  @override
  String get remoteMappingLearn => 'Détecter un bouton';

  @override
  String get remoteMappingLearnHint =>
      'Appuyez sur un bouton supplémentaire sous 30 secondes. Navigation, Power, recherche vocale et volume sont protégés.';

  @override
  String get remoteMappingsHint =>
      'Les affectations nécessitent le service d’accessibilité. Elles sont suspendues dans l’éditeur et pendant le diagnostic. Accueil, Retour, flèches et OK conservent leur navigation.';

  @override
  String get remoteMappingsReset => 'Réinitialiser les affectations';

  @override
  String get remoteMappingsResetConfirm =>
      'Supprimer toutes les affectations et désactiver la réaffectation ?';

  @override
  String get remoteMappingInvalid =>
      'Enregistrement impossible. Vérifiez le bouton et la cible. Les webhooks nécessitent HTTPS ou HTTP sur le réseau local.';

  @override
  String get remoteMappingBack => 'Retour';

  @override
  String get remoteMappingProfile => 'Profil';

  @override
  String get remoteMappingChannels => 'Chaînes';

  @override
  String get remoteMappingQuickSettings => 'Réglages rapides TCL';

  @override
  String get remoteMappingTrigger => 'Type d’appui';

  @override
  String get remoteMappingPress => 'Appui court';

  @override
  String get remoteMappingHold => 'Appui long';

  @override
  String get remoteMappingHoldHint =>
      'Maintenir 650 ms : une seule action, sans appui court. Si seul l’appui long est affecté, un appui court ne fait rien.';

  @override
  String get remotePanelDescription =>
      'Le panneau de réglages rapides affiche vos widgets par-dessus les autres applications. Pour l’ouvrir avec la télécommande, attribuez l’action « Panneau de réglages rapides » à la touche de votre choix.';

  @override
  String get remotePanel => 'Panneau de réglages rapides';

  @override
  String get remotePanelSettingsBackground =>
      'Utiliser la couleur de fond des paramètres';

  @override
  String get remotePanelPreview => 'Ouvrir le panneau';

  @override
  String get settingsHelp => 'En savoir plus';

  @override
  String get settingsHelpScroll => '▲ / ▼ — faire défiler le texte';

  @override
  String get panelClockStyle => 'Apparence de l’horloge';

  @override
  String get clockPreset => 'Style de police';

  @override
  String get clockCustom => 'Personnalisé';

  @override
  String get clockWeight => 'Épaisseur de police';

  @override
  String get clockGlow => 'Lueur du texte';

  @override
  String get clockAnimate => 'Animer les chiffres';

  @override
  String get clockBackground => 'Fond de l’horloge';

  @override
  String get clockRadius => 'Arrondi du fond';

  @override
  String get dateCalendarEnabled =>
      'Ouvrir le calendrier en appuyant sur la date';

  @override
  String get calendarTitle => 'Calendrier';

  @override
  String get dateSettings => 'Réglages de la date';

  @override
  String get clockSharedBackground => 'Même fond que les autres objets';

  @override
  String get clockDefaultBackground => 'Fond par défaut';

  @override
  String get remotePanelInheritAppearance =>
      'Utiliser l’apparence du panneau supérieur';

  @override
  String get remotePanelDisabledInLauncher =>
      'Le panneau de réglages rapides est désactivé lorsque CuteLauncher est affiché.';

  @override
  String get remoteAccessSettings => 'Configurer l’accès';

  @override
  String get remoteButtonsTest => 'Test des boutons';

  @override
  String remoteMappingDeleteConfirm(String name) {
    return 'Supprimer l’affectation « $name » ?';
  }

  @override
  String get remoteMappingConflict =>
      'Ce bouton et ce type d’appui sont déjà attribués. Choisissez un autre bouton ou type d’appui.';

  @override
  String get cleanerTitle => 'Gestionnaire de désactivation des applications';

  @override
  String get cleanerRefresh => 'Refresh applications';

  @override
  String get cleanerSnapshot => 'Save original state';

  @override
  String get cleanerRestore => 'Restaurer l’état de base';

  @override
  String get cleanerSnapshotSaved => 'Original state saved';

  @override
  String get cleanerExportSnapshot => 'Export original state';

  @override
  String get cleanerSafe => 'Disable verified applications';

  @override
  String get cleanerNoSafe =>
      'Aucune liste système pour ce modèle et ce micrologiciel.';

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
      'Exporter le rapport des applications désactivées';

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
      'L’état de base est créé une seule fois lors de la première actualisation réussie. Le lanceur ne peut ni le supprimer ni l’écraser. Il dépend du micrologiciel. Les états manuels enregistrent les modes des applications avec un nom et une date et peuvent être restaurés, supprimés ou exportés. Ils ne contiennent ni APK ni données. La restauration nécessite ADB local. La protection contre les plantages tente de rétablir l’état de base automatiquement. Effacer les données ou désinstaller le lanceur supprime aussi les copies ; l’accès root ne peut pas être empêché.';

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
  String get interfaceCalm => 'Sobre';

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
  String get landscapeDemoDrizzle => 'Bruine';

  @override
  String get landscapeDemoDownpour => 'Pluie battante';

  @override
  String get landscapeDemoSleet => 'Pluie et neige mêlées';

  @override
  String get landscapeDemoLightSnow => 'Faible chute de neige';

  @override
  String get landscapeDemoBlizzard => 'Tempête de neige';

  @override
  String get landscapeDemoScattered => 'Nuages épars';

  @override
  String get landscapeDemoOvercast => 'Ciel couvert';

  @override
  String get landscapeDemoThunderstorm => 'Orage avec éclairs';

  @override
  String get landscapeDemoRainbow => 'Arc-en-ciel après la pluie';

  @override
  String get landscapeDemoStart => 'Demonstrate changes';

  @override
  String get landscapeDemoStop => 'Arrêter';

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
  String get landscapeMotion => 'Animer la météo';

  @override
  String get wallpaperPrecipitationHelp =>
      'Afficher la pluie et la neige selon la météo actuelle. L’animation se met en pause pendant les vidéos. Des éclairs apparaissent pendant les orages et des étoiles filantes par nuit claire.';

  @override
  String get landscapeSunrise => 'Lever du soleil';

  @override
  String get landscapeSunset => 'Coucher du soleil';

  @override
  String get landscapeScheduleCurrent => 'Planning utilisé';

  @override
  String get landscapeHelp =>
      'Le mode automatique calcule le lever et le coucher du soleil sur l’appareil à partir du lieu enregistré. Il utilise le planning personnalisé quand ces horaires sont indisponibles. Seasons follow the local month and hemisphere; automatic hemisphere uses weather coordinates, then Night mode coordinates, then the Northern Hemisphere. With time of day off, the scene stays in daylight; with seasons off, it stays in summer. Weather uses current data from the selected weather source, without extra requests. Missing or stale weather shows clear skies. Clouds, precipitation and fog can be disabled independently. Motion is off by default, stops when Home is hidden, and is disabled in memory saving mode or when reduced motion is requested.';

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
  String get informationGroup => 'Horloge, date et météo';

  @override
  String get informationSettings => 'Paramètres du bloc';

  @override
  String get informationAppearance => 'Apparence du bloc';

  @override
  String get informationSize => 'Taille du bloc';

  @override
  String get informationPosition => 'Position de l’horloge et du texte';

  @override
  String get informationClockLeft => 'Horloge à gauche, texte à droite';

  @override
  String get informationClockRight => 'Texte à gauche, horloge à droite';

  @override
  String get informationSpacing => 'Espace entre l’horloge et le texte';

  @override
  String get informationBackground => 'Fond du bloc';

  @override
  String get homeResetTilesHint =>
      'Rétablir les valeurs communes de toutes les tuiles et étiquettes de cet écran ?';

  @override
  String get homeResetLayoutHint =>
      'Réinitialiser la disposition de cette section, rétablir son apparence commune et remettre les marges internes à zéro ? Les applications et leur ordre seront conservés.';

  @override
  String get networkSummary => 'Réseau';

  @override
  String get networkConnected => 'Internet disponible';

  @override
  String get networkOffline => 'Pas d’accès à Internet';

  @override
  String get networkDisconnected => 'Déconnecté';

  @override
  String get networkConnection => 'Connexion';

  @override
  String get networkSignal => 'Signal';

  @override
  String get networkLinkSpeed => 'Débit de liaison Wi-Fi';

  @override
  String get networkTrafficRate => 'Trafic de l’appareil · réception / envoi';

  @override
  String get networkSystemSettings => 'Paramètres réseau du système';

  @override
  String get networkUnavailable => 'Indisponible';

  @override
  String get networkMobile => 'Réseau mobile';

  @override
  String get networkFrequency => 'Fréquence';

  @override
  String get networkWifiChannel => 'Canal';

  @override
  String get networkMbps => 'Mbit/s';

  @override
  String get networkKbps => 'Ko/s';

  @override
  String get networkReadFailed => 'Impossible de lire l’état du réseau';

  @override
  String get clockItalic => 'Italique';

  @override
  String get settingsWrapNavigation =>
      'Navigation en boucle dans les paramètres';

  @override
  String get panelWrapNavigation => 'Navigation circulaire du panneau';

  @override
  String get panelWrapNavigationHelp =>
      'Aux extrémités, les flèches passent au côté opposé. Maintenez une flèche pour continuer à parcourir les deux côtés.';

  @override
  String get networkReceive => 'Réception';

  @override
  String get networkSend => 'Envoi';

  @override
  String get landscapeCelestialBodies => 'Soleil et lune';

  @override
  String get landscapeStarRotation => 'Rotation des étoiles';

  @override
  String get tvPowerTitle => 'Gestion de l’alimentation';

  @override
  String remotePowerWithConfirmation(String action) {
    return '$action (avec confirmation)';
  }

  @override
  String remotePowerWithoutConfirmation(String action) {
    return '$action (sans confirmation)';
  }

  @override
  String get tvPowerOff => 'Éteindre l’appareil';

  @override
  String get tvPowerReboot => 'Redémarrer l’appareil';

  @override
  String get tvPowerOffConfirm => 'Mettre l’appareil en veille ?';

  @override
  String get tvPowerRebootConfirm =>
      'Redémarrer l’appareil ? Les applications ouvertes seront fermées.';

  @override
  String get tvPowerSent => 'Commande envoyée';

  @override
  String get tvPowerFailed =>
      'Échec de l’envoi. Vérifiez ADB ou l’accessibilité.';

  @override
  String get tvPowerHelp =>
      'La mise en veille s’effectue via l’accessibilité CuteLauncher ou ADB local. L’arrêt et le redémarrage nécessitent ADB local. Sur un boîtier TV, la commande contrôle le boîtier ; le téléviseur dépend de HDMI-CEC et du micrologiciel.';

  @override
  String get cleanerLists => 'Listes de désactivation';

  @override
  String get cleanerRecovery => 'Sauvegardes de l’état des applications';

  @override
  String get cleanerExports => 'Rapports';

  @override
  String get cleanerUpdating => 'Mise à jour de la liste des applications…';

  @override
  String get cleanerRefreshRequired =>
      'Actualisez d’abord la liste des applications.';

  @override
  String get cleanerPreinstalled => 'Application préinstallée';

  @override
  String get cleanerNotSystem => 'Ce n’est pas une application système.';

  @override
  String get cleanerMinimalRisk => 'Minimal';

  @override
  String get cleanerCacheFailure =>
      'Impossible de conserver la liste pour la prochaine visite.';

  @override
  String get cleanerUserApps => 'Applications utilisateur';

  @override
  String get cleanerPreinstalledApps => 'Applications préinstallées';

  @override
  String get cleanerSystemApps => 'Applications système';

  @override
  String get cleanerBaseline => 'État initial de base';

  @override
  String get cleanerManualStates => 'Gérer les états manuels';

  @override
  String get cleanerManualSave => 'Enregistrer l’état actuel';

  @override
  String get cleanerDateName => 'Utiliser la date et l’heure';

  @override
  String get cleanerCustomName => 'Saisir un nom';

  @override
  String get cleanerStateExport => 'Exporter l’état enregistré';

  @override
  String get cleanerStateRestoreHelp =>
      'Les états d’activation enregistrés pour ce micrologiciel seront restaurés. Les applications installées ensuite resteront inchangées. Les applications absentes et la désactivation des composants protégés seront ignorées. Les données ne sont pas restaurées.';

  @override
  String get cleanerCopiesHelp =>
      'L’état de base est créé une seule fois lors de la première actualisation réussie. Le lanceur ne peut ni le supprimer ni l’écraser. Il dépend du micrologiciel. Les états manuels enregistrent les modes des applications avec un nom et une date et peuvent être restaurés, supprimés ou exportés. Ils ne contiennent ni APK ni données. La restauration nécessite ADB local. La protection contre les plantages tente de rétablir l’état de base automatiquement. Effacer les données ou désinstaller le lanceur supprime aussi les copies ; l’accès root ne peut pas être empêché.';

  @override
  String get cleanerSearch => 'Rechercher par nom';

  @override
  String get cleanerCatalogUpdateRequired =>
      'Actualisez d’abord le catalogue depuis GitHub.';

  @override
  String get cleanerNoSearchResults => 'Aucune entrée correspondante.';

  @override
  String get cleanerAlreadyDisabled =>
      'Toutes les applications de cette liste présentes sur cet appareil sont déjà désactivées.';

  @override
  String get cleanerAlreadyEnabled =>
      'Toutes les applications de cette liste présentes sur cet appareil sont déjà activées.';

  @override
  String get cleanerNoInstalled =>
      'Aucune application correspondante de cette liste n’est installée sur cet appareil.';

  @override
  String get cleanerListProtected =>
      'Les applications restantes sont protégées contre la désactivation.';

  @override
  String get cleanerSnapshotFailed =>
      'Impossible d’enregistrer l’état. Aucune application n’a été désactivée.';

  @override
  String get cleanerDisableAllPreinstalled =>
      'Désactiver toutes les applications préinstallées';

  @override
  String get cleanerEnableAllPreinstalled =>
      'Activer toutes les applications préinstallées';

  @override
  String get cleanerPreinstalledList => 'Liste des applications préinstallées';

  @override
  String cleanerBeforeList(String listName) {
    return 'Avant d’appliquer la liste : $listName';
  }

  @override
  String get sleepTimerSettings => 'Réglages de la minuterie de veille';

  @override
  String get sleepTimerPresets => 'Durées du minuteur';

  @override
  String get sleepTimerDisplay => 'Affichage pendant la minuterie';

  @override
  String get sleepTimerRemaining => 'Temps restant';

  @override
  String get sleepTimerEndTime => 'Heure de mise en veille';

  @override
  String get sleepTimerBoth => 'Temps restant et heure de veille';

  @override
  String get sleepTimerShowSeconds => 'Afficher les secondes';

  @override
  String get sleepTimerShowOverApps =>
      'Afficher le minuteur par-dessus les applis';

  @override
  String get sleepTimerOverlayHelp =>
      'Activez le service d’accessibilité de CuteLauncher pour l’afficher par-dessus les applis.';

  @override
  String get sleepTimerCloseAfterSelection => 'Fermer le widget après le choix';

  @override
  String get sleepTimerAdd => 'Ajouter une minuterie';

  @override
  String get sleepTimerEdit => 'Modifier la minuterie';

  @override
  String get sleepTimerHoursLabel => 'Heures';

  @override
  String get sleepTimerMinutesLabel => 'Minutes';

  @override
  String get sleepTimerSecondsLabel => 'Secondes';

  @override
  String get sleepTimerInvalidDuration =>
      'Saisissez une durée positive : heures 0–999999, minutes et secondes 0–59.';

  @override
  String get sleepTimerDeleteConfirmation =>
      'Supprimer cette minuterie ? Le compte à rebours en cours continuera.';

  @override
  String get sleepTimerResetConfirmation =>
      'Rétablir les minuteries et leur ordre par défaut ? Les minuteries personnelles seront supprimées. Le compte à rebours en cours continuera.';

  @override
  String get sleepTimerReorderHint =>
      '◄ / ► ou maintien de OK pour déplacer. ▲ / ▼ changent l’ordre et déplacent les minuteries entre les listes visibles et masquées. OK termine le déplacement.';

  @override
  String get sleepTimerSaveFailed =>
      'Impossible d’enregistrer les réglages de la minuterie.';

  @override
  String get sleepTimerVisible => 'Affichées';

  @override
  String get sleepTimerHidden => 'Masquées';

  @override
  String get sleepTimerReset => 'Réinitialiser les minuteries';

  @override
  String get cleanerListSnapshotHelp =>
      'La désactivation d’une liste enregistre uniquement les applications sélectionnées. Leur restauration laisse les autres inchangées. La limite est de 100 états manuels et automatiques. Sans enregistrement, la désactivation ne commence pas.';

  @override
  String get trafficSettings => 'Réglages du trafic';

  @override
  String get trafficTitle => 'Trafic';

  @override
  String get trafficReceived => 'Reçu';

  @override
  String get trafficSent => 'Envoyé';

  @override
  String get trafficTotal => 'Total';

  @override
  String get stopApp => 'Arrêter';

  @override
  String get restartApp => 'Redémarrer';

  @override
  String get appRestartLaunchFailed =>
      'L’application a été arrêtée, mais n’a pas pu être ouverte.';

  @override
  String get backgroundImageFormats =>
      'Images : JPEG, PNG, WebP, GIF, BMP — jusqu’à 8 Mio, 48 mégapixels et 16 384 pixels par côté.';

  @override
  String get backgroundMediaFormats =>
      'Images : JPEG, PNG, WebP, GIF, BMP — jusqu’à 8 Mio, 48 mégapixels et 16 384 pixels par côté.\nVidéos : MP4/M4V, WebM, MKV — jusqu’à 256 Mio et 3840×2160. Les codecs dépendent de l’appareil ; MP4 avec H.264 est conseillé. Lecture en boucle sans son, en pause hors de l’accueil. Vidéos exclues des sauvegardes.';

  @override
  String get backgroundFormatError =>
      'Format non pris en charge ou fichier endommagé. Choisissez un fichier valide dans un format indiqué.';

  @override
  String backgroundFileTooLarge(String maxMiB) {
    return 'Fichier trop volumineux. Maximum : $maxMiB Mio. Choisissez un fichier plus petit.';
  }

  @override
  String get backgroundImageResolutionError =>
      'Image trop grande : jusqu’à 48 mégapixels et 16 384 pixels par côté.';

  @override
  String get backgroundVideoResolutionError =>
      'Résolution vidéo trop élevée. Choisissez jusqu’à 3840×2160 (ou 2160×3840).';

  @override
  String get backgroundVideoCodecError =>
      'L’appareil ne peut pas lire cette vidéo : codec non pris en charge ou fichier endommagé. Essayez MP4 avec H.264.';

  @override
  String get backgroundFileApplied =>
      'Fichier sélectionné. Arrière-plan mis à jour.';

  @override
  String get noticePosition => 'Position des notifications';

  @override
  String get noticeBottomRight => 'En bas à droite';

  @override
  String get noticeBottomLeft => 'En bas à gauche';

  @override
  String get noticeTopRight => 'En haut à droite';

  @override
  String get noticeTopLeft => 'En haut à gauche';

  @override
  String get overlayAppearance => 'Apparence au-dessus des applications';

  @override
  String get overlayAppearanceTopPanel => 'Comme dans le panneau supérieur';

  @override
  String get overlayAppearanceDark => 'Sombre';

  @override
  String get overlayWhereToShow => 'Emplacement d’affichage';

  @override
  String get overlayAtPanelWidget =>
      'À l’emplacement du widget dans le panneau supérieur';

  @override
  String get notificationOpenFailed =>
      'Impossible d’ouvrir l’action de la notification. Elle n’est peut-être plus disponible.';

  @override
  String get adbWifiOverride => 'Désactiver quand même…';

  @override
  String get adbWifiRiskTitle => 'Désactiver malgré le risque ?';

  @override
  String get adbWifiRiskEffect =>
      'Le lanceur intégré et l’assistant de configuration Google seront désactivés.';

  @override
  String get adbWifiRiskLoss =>
      'Android peut supprimer les réseaux Wi-Fi enregistrés. Le Wi-Fi et ADB sans fil peuvent devenir indisponibles.';

  @override
  String get adbWifiRiskRecovery =>
      'Réactiver l’assistant ne restaurera pas automatiquement les réseaux supprimés. Il faudra se reconnecter au Wi-Fi et saisir le mot de passe.';

  @override
  String get adbWifiRiskConsent =>
      'Continuez uniquement si vous connaissez le mot de passe Wi-Fi.';

  @override
  String get adbWifiDisable => 'Désactiver';

  @override
  String get recentAppsTitle => 'Applications ouvertes';

  @override
  String get recentAppsPanelType => 'Panneau';

  @override
  String get recentAppsAutomatic => 'Automatique';

  @override
  String get recentAppsCustom => 'Panneau CuteLauncher';

  @override
  String get recentAppsSystem => 'Panneau intégré';

  @override
  String get recentAppsOpen => 'Ouvrir le panneau';

  @override
  String get recentAppsRefresh => 'Actualiser';

  @override
  String get recentAppsCloseAll => 'Tout fermer';

  @override
  String get recentAppsEmpty =>
      'Aucune application TV avec des tâches ouvertes';

  @override
  String get recentAppsUnavailable =>
      'Les applications ouvertes sont indisponibles.';

  @override
  String get recentAppsAdbRequired =>
      'Connectez ADB local pour ouvrir le panneau des applications ouvertes.';

  @override
  String get recentAppsAccessibilityRequired =>
      'Activez le service CuteLauncher dans les paramètres d’accessibilité.';

  @override
  String get recentAppsHelp =>
      'Seules les applications TV avec des tâches ouvertes sont affichées. « Tout fermer » arrête les applications utilisateur de cette liste. CuteLauncher reste ouvert. Affectez un bouton dans le remappeur. Le panneau CuteLauncher nécessite ADB et l’accessibilité.';

  @override
  String get recentAppsHomeHint =>
      'Home permet uniquement un appui long. Un appui court revient à CuteLauncher. L’affectation fonctionne aussi hors du lanceur.';

  @override
  String get sectionRulesHelp =>
      'Les sections standard peuvent être renommées, déplacées ou masquées, mais pas supprimées ; au moins une doit rester visible. Toutes, TV et Hors TV sont remplies selon le type de lancement, pas le nom ; Masquer retire l’application des trois listes. Les favoris et sections personnelles se remplissent manuellement. Tri : manuel, nom, fréquence ou dernier lancement ; apparence par section. Continuer à regarder affiche les recommandations et peut être masqué ou déplacé.';

  @override
  String get remoteMappingNamePlaceholder => 'Nom du bouton';

  @override
  String get remoteMappingAssign => 'Attribuer un bouton';

  @override
  String get remoteMappingCapture => 'Capturer';

  @override
  String remoteMappingCaptured(String key) {
    return 'Bouton capturé : $key';
  }

  @override
  String get remoteMappingCaptureHint =>
      'Choisissez Capturer puis appuyez sur le bouton. Vous pouvez recommencer. Validez avec OK.';

  @override
  String get remoteMappingCaptureTimeout => 'Aucun bouton capturé. Réessayez.';

  @override
  String get remoteMappingCaptureFailed =>
      'Capture impossible. Vérifiez le service d’accessibilité.';

  @override
  String get remoteMappingServiceRequired =>
      'Connectez le service d’accessibilité dans les paramètres d’accès.';

  @override
  String get remoteMappingKeyRequired =>
      'Aucun bouton attribué. Choisissez Attribuer un bouton et capturez-le.';

  @override
  String get remoteMappingHomeHoldRequired =>
      'Choisissez Appui long pour Home.';

  @override
  String get remoteMappingAppRequired => 'Choisissez une application à ouvrir.';

  @override
  String get remoteMappingUrlRequired =>
      'Saisissez ou importez une URL de webhook.';

  @override
  String get remoteMappingUrlInvalid =>
      'URL incorrecte. Utilisez HTTPS ou HTTP local avec chemin, sans espaces, identifiants ni fragment #.';

  @override
  String get remoteMappingSaveFailed =>
      'Enregistrement impossible. Réessayez ; les valeurs sont conservées.';

  @override
  String get remoteMappingDeleteFailed => 'Suppression impossible. Réessayez.';

  @override
  String get remoteMappingRecents => 'Panneau des applications ouvertes';

  @override
  String get remoteMappingImport => 'Importer une URL depuis un fichier';

  @override
  String get remoteMappingImportHint =>
      'Choisissez un fichier UTF-8 contenant uniquement l’URL du webhook, sans commandes ni explications. Les sauts de ligne sont supprimés.';

  @override
  String get remoteMappingImportInvalid =>
      'Le fichier doit contenir uniquement une URL de webhook valide : HTTPS ou HTTP local, sans commandes ni explications.';

  @override
  String get remoteMappingImportFailed =>
      'Lecture impossible. Choisissez un fichier UTF-8 accessible de 64 Ko maximum.';

  @override
  String get vpnTitle => 'VPN';

  @override
  String get vpnSettings => 'Paramètres VPN';

  @override
  String get vpnApp => 'Application VPN';

  @override
  String get vpnAutomatic => 'Automatique';

  @override
  String get vpnNone => 'Non sélectionné';

  @override
  String get vpnProfile => 'Profil VPN';

  @override
  String get vpnOnlyActive => 'Afficher uniquement si connecté';

  @override
  String get vpnShowName => 'Afficher le nom de l’application';

  @override
  String get vpnColor => 'Colorer la connexion active';

  @override
  String get vpnNotify => 'Notifier les résultats des commandes';

  @override
  String get vpnConnected => 'VPN connecté';

  @override
  String get vpnDisconnected => 'VPN déconnecté';

  @override
  String get vpnUnknown => 'État du VPN indisponible';

  @override
  String get vpnConnect => 'Connecter';

  @override
  String get vpnDisconnect => 'Déconnecter';

  @override
  String get vpnOpenApp => 'Ouvrir l’application VPN';

  @override
  String get vpnAndroidSettings => 'Paramètres VPN Android';

  @override
  String get vpnAllowControl => 'Autoriser le contrôle du VPN';

  @override
  String get vpnFailed => 'Échec de l’action VPN';

  @override
  String get vpnUnsupported =>
      'Ce client ne permet pas le contrôle direct. Vous pouvez ouvrir l’application.';

  @override
  String get vpnOther =>
      'Un autre VPN ou un VPN non identifié est connecté. Contrôle indisponible.';

  @override
  String get vpnStartup => 'VPN au démarrage de l’appareil';

  @override
  String get vpnPending => 'Connexion VPN en attente';

  @override
  String get vpnHelp =>
      'Le mode automatique détecte le VPN actif et le mémorise pour la reconnexion. La détection de l’application et du profil nécessite ADB local connecté. AmneziaWG et WireGuard nécessitent l’autorisation et le contrôle à distance activé dans le client. Happ et MantaRay utilisent le profil choisi dans le client.';

  @override
  String get vpnProfileHelp =>
      'Saisissez le nom exact du profil de l’application VPN : jusqu’à 15 lettres latines, chiffres et _ = + . -. Le nom est détecté lors d’une connexion manuelle si disponible.';

  @override
  String get vpnStartupHelp =>
      'Le VPN démarre en complément des actions de démarrage normales. Configurez d’abord le profil et les autorisations. L’attente du réseau est limitée ; un VPN actif n’est pas remplacé. Le réveil est détecté uniquement tant que le processus du lanceur fonctionne.';

  @override
  String get vpnStartupMethod => 'Méthode de démarrage VPN';

  @override
  String get vpnStartupClient => 'Via l’application VPN';

  @override
  String get vpnStartupAlwaysOn => 'VPN permanent Android';

  @override
  String get vpnAlwaysOnManaged =>
      'Android gère ce VPN en mode permanent. Désactivez ce mode dans les paramètres de démarrage ou Android.';

  @override
  String get vpnRestartRequired =>
      'Redémarrez l’appareil pour appliquer le mode système.';

  @override
  String get vpnAlwaysOnHelp =>
      'Désigne un client configuré comme VPN permanent via ADB TCP local. Android applique le choix après le redémarrage de l’appareil. Le blocage des connexions sans VPN n’est ni activé ni modifié. Quitter ce mode rétablit le choix système précédent.';

  @override
  String get vpnClientConfirmation =>
      'Confirmez la commande dans la fenêtre MantaRay.';

  @override
  String get informationTapAction => 'À l’appui sur le bloc';

  @override
  String get informationShowBoth => 'Météo et calendrier';

  @override
  String get weatherTextFormat => 'Format du texte météo';

  @override
  String get weatherTextTemperature => 'Température';

  @override
  String get weatherTextApparent => 'Ressenti';

  @override
  String get weatherTextConditions => 'Conditions';

  @override
  String get weatherTextHumidity => 'Humidité';

  @override
  String get weatherTextLow => 'Minimum du jour';

  @override
  String get weatherTextHigh => 'Maximum du jour';

  @override
  String get weatherTextLiteral => 'Texte personnalisé';

  @override
  String get weatherTextNewline => 'Saut de ligne';

  @override
  String get weatherTextBefore => 'Avant le bloc';

  @override
  String get weatherTextAfter => 'Après le bloc';

  @override
  String get weatherTextYourFormat => 'Votre format';

  @override
  String get weatherTextAdd => 'Ajouter un bloc';

  @override
  String get weatherTextMoveEarlier => 'Déplacer avant';

  @override
  String get weatherTextMoveLater => 'Déplacer après';

  @override
  String get weatherTextHelp =>
      'Saisissez du texte et des codes entre accolades, ou insérez-les au curseur avec les boutons. La casse est ignorée. Les parenthèses autour d’une valeur disparaissent si les données manquent. Doublez les accolades littérales. Un saut de ligne est autorisé. Vous pouvez saisir des lettres, chiffres, espaces et tout symbole imprimable, par exemple : () [] / : ; + − ° % ·.';

  @override
  String get weatherTextSaveError =>
      'Impossible d’enregistrer le format du texte météo.';

  @override
  String get weatherTextSampleCity => 'Paris';

  @override
  String weatherTextMetersPerSecond(String speed) {
    return '$speed m/s';
  }

  @override
  String weatherFeelsLike(String temperature) {
    return 'Ressenti $temperature';
  }

  @override
  String get weatherForecastTitle => 'Prévisions météo';

  @override
  String get weatherForecastPeriod => 'Période des prévisions';

  @override
  String weatherForecastDays(int days) {
    return '$days jours';
  }

  @override
  String get weatherForecastView => 'Affichage des prévisions';

  @override
  String get weatherForecastCards => 'Cartes compactes';

  @override
  String get weatherForecastList => 'Liste détaillée';

  @override
  String weatherForecastAvailable(int available, int requested) {
    return 'Jours disponibles : $available sur $requested';
  }

  @override
  String get weatherForecastTvTime => 'Dates selon l’heure de l’appareil';

  @override
  String get weatherClear => 'Dégagé';

  @override
  String get weatherCloudy => 'Nuageux';

  @override
  String get weatherFog => 'Brouillard';

  @override
  String get weatherWind => 'Vent';

  @override
  String get weatherPrecipitation => 'Précipitations';

  @override
  String get showVolume => 'Afficher le volume';

  @override
  String get remoteBatteryTitle => 'Batterie de la télécommande';

  @override
  String remoteBatteryCurrent(int value) {
    return 'Charge actuelle : $value%';
  }

  @override
  String get remoteBatteryToday => 'Ce niveau est suivi depuis aujourd’hui';

  @override
  String remoteBatteryHeld(String duration) {
    return 'Niveau stable depuis $duration';
  }

  @override
  String remoteBatteryDropToday(int value) {
    return 'Baisse de $value% aujourd’hui';
  }

  @override
  String remoteBatteryDrop(int value, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
    );
    return 'Baisse de $value% en $_temp0';
  }

  @override
  String remoteBatteryWeekly(String rate) {
    return 'Consommation moyenne : $rate% par semaine';
  }

  @override
  String remoteBatteryEstimate(String duration) {
    return 'Autonomie estimée : $duration';
  }

  @override
  String remoteBatteryLast(int value, String date) {
    return 'Dernière mesure : $value% · $date';
  }

  @override
  String get remoteBatteryHistory => 'Historique de charge';

  @override
  String remoteBatteryDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jours',
      one: '$n jour',
    );
    return '$_temp0';
  }

  @override
  String remoteBatteryWeeks(int n) {
    return '$n sem.';
  }

  @override
  String remoteBatteryMonths(int n) {
    return '$n mois';
  }

  @override
  String get remoteBatteryBluetoothPermission => 'Accès Bluetooth';

  @override
  String get remoteBatteryDevice => 'Appareil à afficher';

  @override
  String get remoteBatteryBluetoothAddress => 'Adresse Bluetooth';

  @override
  String get remoteBatterySelectionFailed =>
      'Impossible de sélectionner l’appareil';

  @override
  String get remoteBatteryShowPercent => 'Afficher le pourcentage de batterie';

  @override
  String get remoteBatteryColorLowCharge =>
      'Colorer le widget lorsque la batterie est faible';

  @override
  String get remoteBatteryLowThreshold => 'Seuil de batterie faible';

  @override
  String get audioStatusTitle => 'Volume et sortie audio';

  @override
  String get audioOutputTv => 'Haut-parleurs';

  @override
  String get audioOutputHeadphones => 'Casque';

  @override
  String get audioOutputMultiple => 'Plusieurs';

  @override
  String get audioMuted => 'Son coupé';

  @override
  String get backgroundStartupTitle => 'Applications en arrière-plan';

  @override
  String get backgroundStartupFailed =>
      'Impossible de charger ou enregistrer les réglages';

  @override
  String get backgroundStartupRetry => 'Réessayer';

  @override
  String get backgroundStartupEmpty => 'Aucune application utilisateur';

  @override
  String get backgroundStartupUnavailable =>
      'Démarrage en arrière-plan indisponible';

  @override
  String get backgroundStartupRequested => 'Démarrage demandé';

  @override
  String get backgroundStartupHelp =>
      'Cochez les applications à lancer une fois en arrière-plan au démarrage de l’appareil. CuteLauncher doit apparaître dans la minute : définissez-le comme écran d’accueil ou activez son démarrage automatique. Les applications démarrent successivement derrière l’accueil ; les cocher ne les lance pas immédiatement. Une action sur la télécommande ou quitter le lanceur annule les lancements restants. La sortie de veille ne les relance pas. Les applications incompatibles ne peuvent pas être cochées. Le lancement n’active aucune fonction interne et ne garantit pas un fonctionnement permanent. Accordez les autorisations et configurez l’arrière-plan dans chaque application. Android ou l’appareil peut l’arrêter. La sélection reste sur cet appareil.';

  @override
  String get backgroundStartupToggle => 'Démarrage automatique en arrière-plan';

  @override
  String get systemWidgetSettings => 'Réglages du widget Système';

  @override
  String get systemShowCpu => 'Afficher le CPU dans le panneau';

  @override
  String get systemShowRam => 'Afficher la RAM dans le panneau';

  @override
  String get systemStorage => 'Stockage : libre / total';

  @override
  String get systemUptime => 'Durée de fonctionnement (heures:minutes)';

  @override
  String get systemShowTemperature =>
      'Afficher la température du CPU dans le panneau';

  @override
  String get systemTemperature => 'Température du CPU';

  @override
  String get systemAvailable => 'RAM disponible';

  @override
  String get systemHistory => 'Dernière heure · moyennes et pics';

  @override
  String get systemNow => 'Maintenant';

  @override
  String get systemHourAgo => '−60 min';

  @override
  String get systemUpdateInterval => 'Intervalle d’actualisation';

  @override
  String get systemWidgetHelp =>
      'Les valeurs sont actualisées selon l’intervalle choisi de 1 à 10 secondes (5 par défaut) lorsque le panneau est visible. Les graphiques montrent les moyennes et pics par minute. Les autres applications, la veille et les erreurs de lecture créent des interruptions. L’historique reste en mémoire et est effacé au redémarrage du processus du lanceur. Le CPU et la température dépendent du micrologiciel. Désactivez toutes les valeurs du panneau pour afficher uniquement l’icône.';

  @override
  String get slideshowBrowseFolders => 'Parcourir les dossiers';

  @override
  String get slideshowEnterFolderPath => 'Saisir le chemin du dossier';

  @override
  String get slideshowSystemPicker =>
      'Choisir dans le explorateur de fichiers externe';

  @override
  String get slideshowFolderPath => 'Chemin du dossier';

  @override
  String get slideshowUseFolder => 'Utiliser ce dossier';

  @override
  String get slideshowParentFolder => 'Dossier parent';

  @override
  String get slideshowStoragePermission =>
      'Autorisez l’accès aux fichiers dans les paramètres Android pour utiliser l’explorateur intégré.';

  @override
  String get slideshowPickerUnavailable =>
      'Cet appareil n’a pas de sélecteur de dossiers. Utilisez le navigateur intégré ou saisissez un chemin.';

  @override
  String get slideshowFolderUnavailable =>
      'Dossier indisponible. Vérifiez le chemin, le support et l’autorisation d’accès.';

  @override
  String get slideshowStorageHelp =>
      'Le navigateur intégré lit les dossiers de l’appareil et des supports connectés. Android 11 ou ultérieur : autorisez l’accès à tous les fichiers ; Android 9–10 : au stockage. Saisie manuelle possible, par exemple /storage/emulated/0/Pictures. Les fichiers ne sont pas modifiés.';

  @override
  String get fileBrowserTitle => 'Choisir un fichier';

  @override
  String get filePickerChoose => 'Choisir un explorateur de fichiers';

  @override
  String get filePickerSystem => 'Explorateur de fichiers externe';

  @override
  String get filePickerBuiltIn => 'Explorateur de fichiers intégré';

  @override
  String get fileBrowserEmpty => 'Aucun élément à afficher';

  @override
  String get fileBrowserUnavailable =>
      'Impossible d’ouvrir cet emplacement. Vérifiez l’accès et réessayez.';

  @override
  String get networkAndVpnGroup => 'Réseau et VPN';

  @override
  String get soundAndInputsGroup => 'Son et entrées';

  @override
  String get timerAndNightModeGroup => 'Minuterie et mode nuit';

  @override
  String get systemSettingsGroup => 'Paramètres système';

  @override
  String get appChannelsTitle => 'Flux des applications';

  @override
  String get appChannelsHelp =>
      'Choisissez jusqu’à 16 flux. La disponibilité dépend des chaînes publiées par les applications et du micrologiciel de l’appareil. Les flux vides sont masqués. La sélection reste sur cet appareil.';

  @override
  String get appChannelsUnavailable =>
      'Impossible de lire les flux. Vérifiez l’accès aux programmes TV.';

  @override
  String get appChannelsEmpty => 'Aucun flux disponible.';

  @override
  String get appChannelsLaunchFailed => 'Impossible d’ouvrir ce contenu.';

  @override
  String get appChannelsSaveFailed =>
      'Impossible d’enregistrer la sélection. Choisissez jusqu’à 16 flux.';

  @override
  String get sectionDeleteConfirm =>
      'Supprimer cette section ? Les applications installées seront conservées.';

  @override
  String get sectionDeleteFailed =>
      'Impossible de supprimer la section. Réessayez.';

  @override
  String get appChannelsAccess => 'Accès aux flux des applications';

  @override
  String get appChannelsMissing => 'Flux indisponible';

  @override
  String get wallpaperRefresh => 'Actualiser le fond';

  @override
  String get quickActionsTitle => 'Actions rapides';

  @override
  String get quickActionsSettings => 'Paramètres des actions rapides';

  @override
  String get quickActionsEmpty =>
      'Choisissez les commandes dans les paramètres du menu.';

  @override
  String get quickActionsWallpaperUnavailable =>
      'Ce fond ne peut pas être changé manuellement.';

  @override
  String get quickActionsWallpaperFailed => 'Impossible d’actualiser le fond.';

  @override
  String get quickActionsSleep => 'Veille';

  @override
  String get quickActionsShutdownConfirm =>
      'Éteindre complètement l’appareil ?';

  @override
  String get quickActionsScreensaverUnavailable =>
      'Impossible de lancer l’écran de veille.';

  @override
  String get quickActionsPowerHelp =>
      'La mise en veille nécessite le service d’accessibilité de CuteLauncher ou ADB local. L’arrêt et le redémarrage nécessitent ADB local.';

  @override
  String get wallpaperDimmingHelp =>
      '100 % conserve l’assombrissement d’origine, 200 % le double. Ce n’est pas l’opacité d’un voile noir.';

  @override
  String get resetLauncherSettings => 'Réinitialiser tous les paramètres';

  @override
  String get resetLauncherSettingsConfirmation =>
      'Tous les paramètres et données locales de CuteLauncher seront supprimés : sections, favoris, affectations des touches, connexions et fichiers du stockage de l’application. CuteLauncher se fermera et redémarrera comme après une nouvelle installation. Les accès devront être accordés à nouveau. Les fichiers externes au stockage de CuteLauncher et les autres applications seront conservés.';

  @override
  String get resetLauncherSettingsError =>
      'Impossible de terminer la réinitialisation. Réessayez.';

  @override
  String get fileBrowserCurrentFolder => 'Dossier actuel';

  @override
  String get fileBrowserFileName => 'Nom du fichier';

  @override
  String get fileBrowserNoFolders => 'Aucun sous-dossier';

  @override
  String get fileBrowserNoFiles => 'Aucun fichier compatible';

  @override
  String get fileBrowserPartial => 'Une partie du dossier est affichée';

  @override
  String get fileBrowserReadNameHint => '← Dossier parent · → Nom complet';

  @override
  String fileBrowserSavedTo(String path) {
    return 'Enregistré : $path';
  }

  @override
  String get backupDriveConnect => 'Connecter Google Drive';

  @override
  String get discardChangesTitle => 'Abandonner les modifications ?';

  @override
  String get discardChangesMessage =>
      'Les modifications non enregistrées seront perdues.';

  @override
  String get backgroundFileUnavailable => 'Fichier indisponible';

  @override
  String get backupLastSuccess => 'Dernière action réussie :';

  @override
  String get informationObjectPlacement => 'Emplacement';

  @override
  String get informationPlacement => 'Emplacement du bloc';

  @override
  String get informationOnBackground => 'Sur le fond';

  @override
  String get informationBackgroundPosition => 'Position du bloc';

  @override
  String get informationBackgroundOffset => 'Décalage horizontal';

  @override
  String get informationBackgroundResetOffset => 'Réinitialiser le décalage';

  @override
  String get informationBackgroundContentAlignment => 'Alignement dans le bloc';

  @override
  String get informationBackgroundHelp =>
      'Choisissez séparément panneau supérieur, fond ou masqué pour l’horloge, la date et la météo. Les éléments du fond ne répondent pas aux commandes et ne déplacent pas les tuiles. Les réglages rapides restent indépendants. Les deux options concernent tout le bloc en arrière-plan : heure, date et météo. La première supprime le masquage par les montagnes ; la seconde place le bloc au-dessus des nuages, des précipitations et du brouillard.';

  @override
  String get informationAboveLandscape => 'Au-dessus du paysage';

  @override
  String get informationAboveWeather => 'Au-dessus des effets météo';

  @override
  String get informationTime => 'Horloge';

  @override
  String get informationDate => 'Date';

  @override
  String get backgroundInformationAppearance => 'Apparence sur le fond';

  @override
  String onlineWallpaperFailureStage(String stage) {
    String _temp0 = intl.Intl.selectLogic(stage, {
      'initialize': 'Préparation du stockage',
      'metadata': 'Requête à la source',
      'download': 'Téléchargement de l’image',
      'validation': 'Vérification de l’image',
      'save': 'Enregistrement du fond',
      'other': 'Enregistrement du fond',
    });
    return '$_temp0';
  }

  @override
  String onlineWallpaperFailureReason(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'dns': 'Impossible de résoudre l’adresse du serveur (DNS).',
      'connection':
          'Impossible d’établir ou de maintenir la connexion au serveur.',
      'tls': 'Erreur de connexion sécurisée ou de certificat (TLS).',
      'timeout': 'Le délai de la requête a expiré.',
      'http': 'Le serveur a renvoyé une erreur.',
      'redirect': 'Redirection incorrecte ou trop de redirections.',
      'insecureUrl': 'URL non sécurisée : HTTPS sans identifiants est requis.',
      'tooLarge': 'La réponse dépasse la taille autorisée.',
      'dimensions': 'Les dimensions de l’image dépassent la limite.',
      'invalidResponse': 'La source a renvoyé des données incorrectes.',
      'noImage': 'La source n’a fourni aucune nouvelle image adaptée.',
      'invalidImage': 'Le fichier est corrompu ou le format d’image n’est pas pris en charge.',
      'storage': 'Impossible de lire ou d’écrire les fichiers du fond.',
      'unknown': 'Erreur inconnue.',
      'other': 'Erreur inconnue.',
    });
    return '$_temp0';
  }

  @override
  String get informationPanelAppearance => 'Apparence du panneau';

  @override
  String get informationData => 'Formats et données';

  @override
  String get informationGroupingMinimum =>
      'Au moins deux éléments sont nécessaires';

  @override
  String get screenshotSceneMode => 'Mode capture';

  @override
  String get screenshotSceneHour => 'Heures';

  @override
  String get screenshotSceneMinute => 'Minutes';

  @override
  String get screenshotSceneHelp =>
      'Règle l’heure du paysage et de l’horloge du fond, ainsi que la météo du paysage. Reste actif après fermeture des paramètres. Ne modifie pas l’heure système, les données météo ni les paramètres enregistrés. Au redémarrage de cette version : 16:00, nuageux.';

  @override
  String get autoLaunchWaitForInternet => 'Attendre Internet';

  @override
  String get autoLaunchWaitForInternetHelp =>
      'Après le délai, attendre jusqu’à 60 secondes un accès Internet confirmé, puis lancer l’application. Utiliser la télécommande ou quitter l’accueil annule le lancement.';

  @override
  String get remoteMappingIgnore => 'Ignorer le bouton';

  @override
  String get remoteMappingBlackScreen => 'Basculer Black Screen';

  @override
  String get remoteMappingToggleNightMode =>
      'Activer ou désactiver le mode nuit';

  @override
  String get remoteMappingToggleDiagnostics =>
      'Diagnostic étendu (démarrer/arrêter)';

  @override
  String get remoteMappingUpdateLauncher => 'Mettre à jour le lanceur';

  @override
  String remoteMappingUpdateFound(String version) {
    return 'La mise à jour $version est disponible. Appuyez de nouveau pour l’installer.';
  }

  @override
  String get remoteMappingScreenshot => 'Faire une capture d’écran';

  @override
  String get remoteMappingBlackOverlay => 'Écran noir';

  @override
  String get remoteMappingBlackOverlayHelp =>
      'Appuyez une fois pour masquer l’image. Appuyez de nouveau ou sur Retour pour la réafficher. L’appareil reste allumé.';

  @override
  String get remoteMappingTclScreenOff => 'Éteindre l’écran TCL';

  @override
  String get remoteMappingTclScreenOffHelp =>
      'Active le mode Audio uniquement sur les téléviseurs TCL compatibles. Si Android bloque le lancement, une connexion ADB locale est nécessaire.';

  @override
  String get remoteMappingBlackScreenHelp =>
      'Appuyez une fois pour afficher l’écran noir et une seconde fois pour le masquer. La version payante de Black Screen par jApp et l’autorisation d’affichage par-dessus les autres applications sont nécessaires.';

  @override
  String get adbHomeDependencyProtected =>
      'Désactivation bloquée : une dépendance système a été détectée ou sa vérification est indisponible. Consultez le diagnostic.';

  @override
  String get cleanerOperationResultTitle => 'Résultat de la dernière opération';

  @override
  String get cleanerUnchanged => 'Inchangé';

  @override
  String get cleanerNotAttempted => 'Non effectué';

  @override
  String get cleanerPackageMissing => 'Application absente';

  @override
  String get cleanerReadFailed => 'Lecture de l’état impossible';

  @override
  String get cleanerJournalFailed =>
      'Enregistrement du journal de restauration impossible';

  @override
  String get cleanerCommandFailed => 'La commande a échoué';

  @override
  String get cleanerVerificationFailed => 'Le nouvel état n’a pas été confirmé';

  @override
  String get inputsCecStateOnly => 'État HDMI via CEC uniquement';

  @override
  String get inputsCecStateOnlyHelp =>
      'Activez si le micrologiciel indique des états de ports incorrects. Seules les données CEC sont utilisées ; sans elles, l’état est inconnu. Toutes les entrées restent affichées.';

  @override
  String get backgroundInformationOrderHint =>
      'OK ou ◄ / ► : commencer ou terminer le déplacement ; ▲ / ▼ : changer l’ordre de haut en bas ; Retour : terminer.';

  @override
  String get homeStyleNeedsSectionBackground =>
      'Choisissez une couleur de fond pour la section.';

  @override
  String get updateWrongPackage =>
      'Cet APK appartient à une autre application. Téléchargez une mise à jour de CuteLauncher depuis la source officielle.';

  @override
  String get updateNotNewer =>
      'L’APK téléchargé contient la même compilation ou une plus ancienne. Seule une compilation plus récente peut être installée.';

  @override
  String get updateSignersUnavailable =>
      'Android n’a pas fourni les certificats de l’application installée ou de l’APK. La signature n’a pas pu être vérifiée ; installation bloquée.';

  @override
  String get updateSignatureMismatch =>
      'La signature de l’APK diffère de celle de CuteLauncher installé. Mise à jour bloquée. Indiquez à l’auteur la provenance de la version installée.';

  @override
  String get updateInvalidFile =>
      'Android n’a pas pu lire l’APK : fichier absent, vide, trop volumineux ou non reconnu. Téléchargez à nouveau la mise à jour.';

  @override
  String get updateWhatsNew => 'Nouveautés';

  @override
  String get updateNotesUnavailable =>
      'Les notes de mise à jour sont indisponibles.';

  @override
  String get updateVerificationFailed =>
      'Une erreur est survenue lors de la vérification de l’APK. Installation bloquée. Réessayez ; si elle persiste, envoyez un rapport de diagnostic à l’auteur.';

  @override
  String get updateChecking => 'Recherche de mises à jour…';

  @override
  String updateDownloading(int percent) {
    return 'Téléchargement de la mise à jour… $percent %';
  }

  @override
  String get updateVerifying => 'Vérification du fichier de mise à jour…';

  @override
  String get updateReady => 'Mise à jour prête à être installée';

  @override
  String get feedFormat => 'Format des affiches';

  @override
  String get feedFormatAuto => 'Automatique';

  @override
  String get feedFormatLandscape => 'Paysage';

  @override
  String get feedFormatPortrait => 'Portrait';

  @override
  String get feedFormatHelp =>
      'Automatique choisit un format par flux selon les données de l’application ou les trois premières affiches chargées et le mémorise sur cet appareil. En cas d’égalité, le paysage est choisi. Les autres proportions sont affichées en entier sur un fond. Le format peut être choisi manuellement.';

  @override
  String get networkSpeedTitle => 'Débit réseau';

  @override
  String get networkSpeedSettings => 'Paramètres du débit réseau';

  @override
  String get networkSpeedInterval => 'Intervalle de mise à jour';

  @override
  String get networkSpeedHelp =>
      'Débits moyens de réception et d’envoi sur les interfaces réseau de l’appareil. Il s’agit du trafic actuel, pas d’un test de connexion. Les relevés s’arrêtent lorsque le widget est masqué, en arrière-plan ou écran éteint. À la reprise des relevés, la dernière valeur reste affichée jusqu’à la suivante.';

  @override
  String networkSpeedUnit(String unit) {
    return '$unit/s';
  }

  @override
  String get customDateFormat => 'Format personnalisé';

  @override
  String get customDateFormatError =>
      'Utilisez les symboles de date de l’aide. Entourez le texte d’apostrophes et fermez-les.';

  @override
  String get customDateFormatHelp =>
      'd / dd — jour\nM / MM — numéro du mois\nMMM / MMMM — mois abrégé / complet\nEEE / EEEE — jour de semaine abrégé / complet\nyy / yyyy — année\nL…LLLL — mois indépendant\nD…DDD — jour de l’année ; G — ère\nSéparateurs : espace, . / - ,\nTexte : \'Date:\' ; apostrophe : \'\'\nLa casse compte. Les symboles d’heure ne sont pas acceptés.\nExemple : EEEE, d. MMMM yyyy';

  @override
  String get apodWallpaper => 'NASA APOD — image astronomique du jour';

  @override
  String get apodWallpaperHint =>
      'Image quotidienne de NASA APOD. Les jours avec une vidéo, une image récente est utilisée. Les dimensions et proportions varient. Les crédits et le lien de publication figurent ici. Les images appartiennent à leurs ayants droit.';

  @override
  String get backupDriveClientImport =>
      'Importer Client ID et Secret depuis JSON';

  @override
  String get backupDriveClientImported =>
      'Données du client importées. Connectez Google Drive.';

  @override
  String get backupDriveClientImportFailed =>
      'Impossible d’importer les données. Choisissez un fichier JSON Google Cloud pour TVs and Limited Input devices de 64 Kio maximum.';

  @override
  String get dateFormatPreview => 'Aperçu';

  @override
  String get backupDriveConnectionStatus => 'État de connexion à Google Drive';

  @override
  String get backupDriveReconnect => 'Reconnecter Google Drive';

  @override
  String get syncFilesEmpty => 'Aucun fichier de synchronisation';

  @override
  String get syncFilesLoadFailed =>
      'Impossible de charger les fichiers de synchronisation. Vérifiez l’accès au stockage.';

  @override
  String get backupSyncNow => 'Synchroniser maintenant';

  @override
  String get backupSyncAutomatic => 'Synchronisation automatique';

  @override
  String get backupLastSync => 'Dernière synchronisation';

  @override
  String get backupNotSynced => 'Aucune synchronisation';

  @override
  String get backupFileTitle => 'Fichier de sauvegarde';

  @override
  String get backupSyncRefresh => 'Actualiser';

  @override
  String get backupSyncRefreshFailed =>
      'Impossible de synchroniser les paramètres. Vérifiez l’accès au stockage et réessayez.';

  @override
  String get backupThisTv => 'Cet appareil';

  @override
  String get backupOtherTv => 'Autre appareil';

  @override
  String get backupTvUnknown => 'Appareil inconnu';

  @override
  String get panelTooltips => 'Afficher les infobulles dans tous les panneaux';

  @override
  String get networkStorageTitle => 'Stockage réseau';

  @override
  String get usbStorageTitle => 'Lecteurs USB';

  @override
  String get storageScreenUnavailable =>
      'Les paramètres de stockage sont indisponibles.';

  @override
  String get appSections => 'Sections de l’application';

  @override
  String get noAppSections =>
      'Cette application ne figure dans aucune section.';

  @override
  String get volumeWidgetSettings => 'Paramètres du volume';

  @override
  String get volumeWidgetContent => 'Contenu du widget';

  @override
  String get volumeWidgetContentBoth => 'Volume et sortie audio';

  @override
  String get volumeWidgetContentVolume => 'Volume uniquement';

  @override
  String get volumeWidgetContentOutput => 'Sortie audio uniquement';

  @override
  String get volumeUpdateInterval => 'Intervalle d’actualisation';

  @override
  String get showVolumeOverlay => 'Afficher le volume par-dessus les applis';

  @override
  String get volumeOverlayHelp =>
      'Le service d’accessibilité de CuteLauncher doit être activé.';

  @override
  String get clockHoursColor => 'Couleur des heures';

  @override
  String get clockMinutesColor => 'Couleur des minutes';

  @override
  String get clockColorMode => 'Mode de couleur de l’horloge';

  @override
  String get clockSingleColor => 'Une couleur pour l’horloge';

  @override
  String get clockSplitColors => 'Couleurs distinctes pour l’horloge';

  @override
  String get clockShowColon => 'Afficher les deux-points';

  @override
  String get appLaunchGroup => 'Lancement';

  @override
  String get applicationInfoSettings =>
      'Paramètres des informations de l’application';

  @override
  String get applicationInfoCheckOnOpen => 'Vérifier l’état à l’ouverture';

  @override
  String get applicationInfoButtonsHint =>
      'OK — afficher ou masquer · ◄ / ► — déplacer';

  @override
  String get applicationInfoMovingHint =>
      '▲ / ▼ — déplacer · OK ou Retour — terminer';

  @override
  String get applicationInfoProcessHelp =>
      'Le lanceur peut vérifier l’état une fois à l’ouverture. Arrêter et Redémarrer apparaissent uniquement si l’application est en cours d’exécution. Laissez la vérification manuelle visible ou activez la vérification à l’ouverture.';

  @override
  String get applicationInfoNoActions => 'Aucune action à afficher';

  @override
  String get appManagementGroup => 'Gérer l’application';

  @override
  String get appCheckProcess => 'Vérifier l’état';

  @override
  String get appProcessNotChecked => 'État non vérifié';

  @override
  String get appProcessRunning => 'En cours d’exécution';

  @override
  String get appProcessStopped => 'Non exécutée';

  @override
  String get weatherCustomServer => 'Serveur personnalisé (Open-Meteo)';

  @override
  String get widgetsSettingsTitle => 'Paramètres des widgets';

  @override
  String get widgetSettings => 'Paramètres du widget';

  @override
  String get weatherServerUrlImport => 'Importer une adresse depuis un fichier';

  @override
  String get weatherServerUrlImportError =>
      'Échec de l’importation : Choisissez un fichier texte UTF-8 de 4 Ko maximum contenant uniquement l’adresse HTTPS de base du serveur.';

  @override
  String get weatherImportReadError =>
      'Impossible de lire le fichier à importer. Vérifiez l’accès au fichier.';

  @override
  String get weatherImportEncodingError =>
      'Échec de l’importation : le fichier n’est pas en UTF-8.';

  @override
  String get weatherImportTooLargeError =>
      'Échec de l’importation : le fichier dépasse 4 Ko.';

  @override
  String get weatherImportSaveError =>
      'Impossible d’enregistrer la valeur. Saisissez-la ou importez-la à nouveau.';

  @override
  String get weatherTokenInvalid => 'Format de jeton non valide.';

  @override
  String get weatherServerUrl => 'Adresse HTTPS du serveur';

  @override
  String get weatherServerUrlHint =>
      'Saisissez une URL HTTPS de base sans /v1/forecast, identifiants, requête ni fragment.';

  @override
  String get weatherServerCoordinates => 'Saisir les coordonnées';

  @override
  String get weatherServerCoordinatesHint =>
      'Saisissez la latitude et la longitude séparées par une virgule, avec un point décimal. Exemple : 50.0, 30.0.';

  @override
  String get weatherIconPack => 'Jeu d’icônes météo';

  @override
  String get weatherIconSize => 'Taille des icônes météo';

  @override
  String get weatherIconsStandard => 'Standard';

  @override
  String get weatherIconsOutline => 'Contours';

  @override
  String get weatherIconsSolid => 'Pleines';

  @override
  String get weatherIconsDuotone => 'Deux tons';

  @override
  String get weatherIconsPixel => 'Pixels';

  @override
  String get weatherTextColor => 'Couleur du texte météo';

  @override
  String get weatherIconColor => 'Couleur des icônes météo';

  @override
  String get weatherIconFollowsText => 'Comme le texte météo';

  @override
  String get informationDateColor => 'Couleur de la date';

  @override
  String get clockTextColor => 'Couleur de l’horloge';

  @override
  String get weatherServerToken => 'Jeton Bearer (facultatif)';

  @override
  String get weatherServerTokenImport => 'Importer le jeton depuis un fichier';

  @override
  String get weatherServerTokenImportError =>
      'Échec de l’importation : Choisissez un fichier texte UTF-8 de 4 Ko maximum contenant uniquement le jeton.';

  @override
  String get weatherCheckConnection => 'Vérifier la connexion';

  @override
  String get weatherServerAccessError =>
      'Le serveur a refusé l’accès. Vérifiez le jeton et les droits d’accès.';

  @override
  String get weatherServerParametersError =>
      'Le serveur a rejeté les paramètres de la requête ou les coordonnées.';

  @override
  String get informationComposition => 'Format des objets';

  @override
  String get informationLayout => 'Disposition du bloc';

  @override
  String get informationPositionSize => 'Position et taille';

  @override
  String get informationTypography => 'Police et chiffres';

  @override
  String get informationColors => 'Couleurs et effets';

  @override
  String get informationLayers => 'Calques du fond';

  @override
  String get informationAvoidOverlap =>
      'Ne pas masquer le bloc par les réglages';

  @override
  String get weatherPresetBrief => 'Bref';

  @override
  String get weatherPresetFeels => 'Ressenti';

  @override
  String get weatherPresetDetails => 'Détaillé';

  @override
  String get informationAvoidOverlapHelp =>
      'Pendant la modification du fond, les réglages passent temporairement du côté qui masque le moins le bloc. Un aperçu séparé apparaît si aucun côté n’est libre. Le côté habituel est rétabli à la sortie.';

  @override
  String get informationProfileHelp =>
      'Les formats et couleurs du panneau et du fond sont indépendants. La source météo est commune. Les réglages rapides et les prévisions reprennent l’apparence du panneau supérieur ; leur visibilité et leur regroupement restent distincts.';

  @override
  String get weatherCompactLayout =>
      'Lorsque la météo partage un bloc avec la date, le saut de ligne apparaît comme une espace. Le format enregistré ne change pas.';

  @override
  String get weatherFormatInvalid =>
      'Ajoutez un champ météo. Maximum : 12 blocs, un saut de ligne et 60 caractères par champ de texte.';

  @override
  String get fileManagerPreference => 'Mode de sélection des fichiers';

  @override
  String get fileManagerAsk => 'Demander à chaque fois';

  @override
  String get fileManagerBuiltIn => 'Intégré';

  @override
  String get fileManagerExternal => 'Externe';

  @override
  String get fileBrowserStartFolder => 'Dossier initial';

  @override
  String get fileBrowserStorage => 'Stockage de l’appareil';

  @override
  String get fileBrowserDownloads => 'Téléchargements';

  @override
  String get fileBrowserLastFolder => 'Dernier dossier ouvert';

  @override
  String get fileBrowserSort => 'Trier par';

  @override
  String get fileBrowserSortName => 'Nom';

  @override
  String get fileBrowserSortDate => 'Date de modification';

  @override
  String get fileBrowserSortSize => 'Taille';

  @override
  String get fileBrowserOrder => 'Ordre de tri';

  @override
  String get fileBrowserAscending => 'Croissant';

  @override
  String get fileBrowserDescending => 'Décroissant';

  @override
  String get fileBrowserFoldersFirst => 'Dossiers toujours en premier';

  @override
  String get fileBrowserShowHidden =>
      'Afficher les fichiers et dossiers cachés';

  @override
  String get fileBrowserShowDetails => 'Afficher la taille et la date';

  @override
  String get fileBrowserOptionsHelp =>
      'Le dossier sélectionné ou le dossier d’origine de l’image choisie s’ouvre en premier. Le dernier dossier ouvert est mémorisé séparément pour chaque action, même après une annulation. Si un dossier est indisponible, le stockage de l’appareil ou Téléchargements s’ouvre. L’historique des dossiers reste sur cet appareil.';

  @override
  String get fileBrowserSaveFailed =>
      'Impossible d’enregistrer les réglages de l’explorateur.';

  @override
  String get settingsSectionStyle => 'Apparence des groupes';

  @override
  String get settingsSectionAccentBand => 'Bande d\'accentuation';

  @override
  String get settingsSectionSurface => 'Surface commune';

  @override
  String get panelTextAndButtonsGroup => 'Texte et boutons';

  @override
  String get settingsGroupScene => 'Scène';

  @override
  String get settingsGroupSky => 'Ciel et météo';

  @override
  String get settingsGroupAnimation => 'Animation et aperçu';

  @override
  String get settingsGroupSource => 'Source';

  @override
  String get settingsGroupImageChange => 'Changement des images';

  @override
  String get settingsGroupBrightness => 'Niveaux de luminosité';

  @override
  String get settingsGroupDisplay => 'Affichage';

  @override
  String get settingsGroupCredentials => 'Données de connexion';

  @override
  String get settingsGroupClient => 'Paramètres du client';

  @override
  String get settingsGroupAccount => 'Connexion du compte';

  @override
  String get settingsGroupIndicators => 'Indicateurs et messages';

  @override
  String get nightModePanelFill => 'Couleur d\'accentuation pour la lune';

  @override
  String get settingsGroupFocusShape => 'Apparence du focus';

  @override
  String get settingsGroupBorder => 'Bordure';

  @override
  String get settingsGroupMotion => 'Mouvement';

  @override
  String get settingsGroupControl => 'Commandes';

  @override
  String get settingsGroupPositionSize => 'Position et taille';

  @override
  String get settingsGroupGroupsBackground => 'Groupes et arrière-plan';

  @override
  String get settingsGroupText => 'Texte';

  @override
  String get settingsGroupLayout => 'Disposition';

  @override
  String get settingsGroupHeadings => 'Titres';

  @override
  String get settingsGroupLaunchTarget => 'Éléments à lancer';

  @override
  String get settingsGroupLaunchTiming => 'Moment du lancement';

  @override
  String get settingsGroupBlockPosition => 'Position du bloc';

  @override
  String get settingsGroupBlockContent => 'Contenu du bloc';

  @override
  String get settingsGroupLayers => 'Calques d’affichage';

  @override
  String get settingsGroupAccess => 'Accès';

  @override
  String get settingsGroupContent => 'Contenu';

  @override
  String get settingsGroupSourcesLimits => 'Sources et limites';

  @override
  String get settingsGroupCards => 'Cartes';

  @override
  String get settingsGroupStorage => 'Stockage';

  @override
  String get settingsGroupMode => 'Mode';

  @override
  String get settingsGroupExceptions => 'Exceptions';

  @override
  String get settingsGroupCurrentAction => 'Action en cours';

  @override
  String get settingsGroupHours => 'Horaires de fonctionnement';

  @override
  String get settingsGroupSourceAccess => 'Source et accès';

  @override
  String get settingsGroupUpdate => 'Actualisation';

  @override
  String get settingsGroupSystemCommands => 'Système et commandes';

  @override
  String get weatherTemplateWarning => 'Alerte';

  @override
  String get weatherTemplateDescription => 'Description sans icône';

  @override
  String get weatherTemplateIcon => 'Icône';

  @override
  String get weatherTemplateBracesError =>
      'Vérifiez les accolades appariées. Doublez une accolade pour l’afficher comme texte.';

  @override
  String get weatherTemplateUnknownError => 'Code inconnu :';

  @override
  String get weatherTemplateBreakError => 'Un seul saut de ligne est autorisé.';

  @override
  String get weatherTemplateValueError => 'Ajoutez au moins un code météo.';

  @override
  String get weatherTemplateLengthError =>
      'Le format est trop long : 2048 caractères et 64 éléments maximum.';

  @override
  String get sectionTitleSize => 'Taille du titre de section';

  @override
  String get sectionTitleGap => 'Espace sous le titre';

  @override
  String get backupSyncResume => 'Reprendre la synchronisation';

  @override
  String get backupSyncUseLocal => 'Utiliser les réglages de cet appareil';

  @override
  String get backupSyncUseRemote => 'Utiliser les réglages du stockage';

  @override
  String get backupSyncMergeLocal => 'Fusionner en privilégiant cet appareil';

  @override
  String get backupSyncMergeRemote => 'Fusionner en privilégiant le stockage';

  @override
  String backupSyncPreviousDate(String date) {
    return 'Dernière synchronisation de cet appareil : $date';
  }

  @override
  String backupSyncRemoteDate(String date) {
    return 'Copie dans le stockage : $date';
  }

  @override
  String get appPermissionsTitle => 'Autorisations des applications';

  @override
  String get appPermissionsGrant => 'Autoriser et activer';

  @override
  String get appPermissionsRestore => 'Rétablir après désactivation';

  @override
  String get appPermissionsReconnect => 'Reconnecter le service';

  @override
  String get appPermissionsDisable =>
      'Désactiver le service et le rétablissement';

  @override
  String get appPermissionsAutoStart => 'Démarrage automatique';

  @override
  String get appPermissionsBackground => 'Activité en arrière-plan';

  @override
  String get appPermissionsPending =>
      'Le rétablissement commencera après votre autorisation ici.';

  @override
  String get appPermissionsRetry =>
      'Rétablissement en attente. Vérifiez ADB ; les tentatives sont automatiques.';

  @override
  String get appPermissionsIdentity =>
      'La signature de l’application a changé. Autorisez à nouveau l’accès.';

  @override
  String get appPermissionsEmpty =>
      'Aucune autre application avec un service d’accessibilité.';

  @override
  String get appPermissionsError =>
      'Impossible de terminer. Vérifiez ADB et actualisez l’état. Certaines modifications peuvent avoir été appliquées.';

  @override
  String get appPermissionsConfirm =>
      'Autoriser l’accessibilité, le démarrage automatique et l’activité en arrière-plan, puis activer le service ? Seules les actions prises en charge par le micrologiciel sont appliquées. L’accessibilité peut lire les événements de l’interface et agir en votre nom.';

  @override
  String get appPermissionsHelp =>
      'Le rétablissement est activé par défaut pour les services autorisés ici. Il restaure les autorisations et l’activation, même après une désactivation dans Android. Désactiver le rétablissement conserve les accès actuels. Désactiver le service arrête aussi le rétablissement ; les droits de démarrage et d’arrière-plan restent. La reconnexion redémarre uniquement ce service sans corriger les bugs. ADB est requis ; Android peut retarder les vérifications. Le démarrage automatique n’ouvre pas l’écran de l’application. Les états reflètent la dernière vérification ; les opérations non prises en charge ne sont pas autorisées.';

  @override
  String get weatherFieldUnsupported => 'Non pris en charge par cette source';

  @override
  String get weatherFieldMissing => 'Aucune donnée dans la réponse actuelle';

  @override
  String get weatherCityOnly => 'Ville uniquement';

  @override
  String get weatherMissingAsDash => 'Tirets pour les données manquantes';

  @override
  String get weatherPanelAlignment => 'Alignement météo du panneau supérieur';

  @override
  String get syncProtection => 'Jetons et protection';

  @override
  String get syncKey => 'Clé de synchronisation partagée';

  @override
  String get syncKeyShow => 'Afficher la clé';

  @override
  String get syncKeyCreate => 'Créer une clé';

  @override
  String get syncKeyInvalid =>
      'Saisissez une clé hexadécimale de 64 caractères.';

  @override
  String get syncKeyHelp =>
      'Utilisez la même clé sur tous les appareils pour les jetons et comptes. Créez-la sur un appareil et transférez-la aux autres. Conservez-la : sans elle, les données protégées sont illisibles. En cas de changement, mettez à jour tous les appareils. Les autorisations Android et clés matérielles restent locales.';

  @override
  String get syncFiles => 'Fichiers de synchronisation';

  @override
  String get syncCleanup => 'Nettoyer les anciens fichiers';

  @override
  String get syncCleanupFailed =>
      'Certains anciens fichiers n’ont pas pu être supprimés. Réessayez le nettoyage.';

  @override
  String get syncDeleteConfirm =>
      'Supprimer le fichier de synchronisation sélectionné ?';

  @override
  String get syncDeleteFailed =>
      'Impossible de supprimer le fichier de synchronisation. Vérifiez les autorisations de suppression et réessayez.';

  @override
  String get backupAccount => 'Compte';

  @override
  String get backupNewAccount => 'Connecter un autre compte';

  @override
  String get backupSetupWizard => 'Assistant de configuration';

  @override
  String get backupSetupSummary => 'Résumé';

  @override
  String get backupSetupNext => 'Suivant';

  @override
  String get backupSetupBack => 'Retour';

  @override
  String get backupFirstCopy => 'Créer la première sauvegarde maintenant';

  @override
  String get backupSyncAll => 'Tout synchroniser';

  @override
  String get backupFirstExchange => 'Premier échange';

  @override
  String get backupNoRemote =>
      'Aucun réglage dans le stockage. Cet appareil enverra ses réglages.';

  @override
  String get backupSetupStart => 'Activer';

  @override
  String get backupPassword => 'Mot de passe de chiffrement des données';

  @override
  String get backupPasswordRepeat => 'Répéter le mot de passe';

  @override
  String get backupPasswordMismatch => 'Les mots de passe ne correspondent pas';

  @override
  String get backupAccountLocalHelp =>
      'Utilisez un compte connecté ou un autre du même type. Les identifiants restent sur cet appareil. Sauvegarde et synchronisation gèrent leurs fichiers séparément.';

  @override
  String get backupPasswordOptionalHelp =>
      'Facultatif. Chiffre le fichier entier, y compris les jetons transférables. Sans mot de passe, le fichier reste non chiffré. Une valeur vide désactive le chiffrement. Les autres appareils doivent utiliser le même mot de passe.';

  @override
  String get backupYandexDisk => 'Yandex Disk';

  @override
  String get backupYandexHelp =>
      'Saisissez le Client ID et le Client Secret d’une application Yandex OAuth ayant accès à son dossier sur Disk. Connectez-vous et confirmez le code sur votre téléphone. Utilisez le même client OAuth et le même compte sur tous les appareils.';

  @override
  String get backupYandexConnect => 'Connecter Yandex Disk';

  @override
  String get backupYandexReconnect => 'Reconnecter Yandex Disk';

  @override
  String get backupYandexConnectionStatus => 'État de connexion à Yandex Disk';

  @override
  String get yandexCodeExpired =>
      'Le délai de connexion à Yandex Disk a expiré. Sélectionnez Vérifier et enregistrer le compte pour obtenir un nouveau code.';

  @override
  String get yandexConfigurationError =>
      'Identifiant client / Secret client — Yandex OAuth';

  @override
  String get backupSmb => 'Samba / SMB 2–3';

  @override
  String get smbUrl => 'Adresse du dossier SMB';

  @override
  String get smbUrlExample =>
      'Exemple : smb://192.168.1.10/Backups/CuteLauncher';

  @override
  String get smbAddressImport => 'Importer une adresse SMB depuis un fichier';

  @override
  String get smbAddressImportError =>
      'Impossible d’importer l’adresse SMB. Choisissez un fichier texte UTF-8 contenant une seule adresse smb://.';

  @override
  String get smbPassword => 'Mot de passe';

  @override
  String get smbAnonymousAccess => 'Accès anonyme';

  @override
  String get smbHelp =>
      'Indiquez un dossier réseau existant : smb://server/share/CuteLauncher. Saisissez un identifiant et un mot de passe autorisés ; utilisez DOMAIN\\user pour un compte de domaine. Activez l’accès anonyme si le serveur accepte les connexions sans identifiants. SMB 2 ou 3 est choisi automatiquement. Sauvegarde et synchronisation nécessitent les droits de lecture, écriture et suppression.';

  @override
  String get recentRamTitle => 'Mémoire vive';

  @override
  String recentRamUsed(String used, String total, String percent) {
    return 'Utilisée : $used sur $total · $percent %';
  }

  @override
  String recentRamAvailable(String value) {
    return 'Disponible : $value';
  }

  @override
  String get recentRamUnloaded => 'Déchargée de la mémoire';

  @override
  String get recentRamUnavailable => 'Aucune donnée';

  @override
  String recentRamMiB(String value) {
    return '$value Mio';
  }

  @override
  String recentRamGiB(String value) {
    return '$value Gio';
  }

  @override
  String recentRamApp(String value) {
    return '≈ $value';
  }

  @override
  String get backupExistingSettingsHelp =>
      'Le stockage sélectionné contient déjà des paramètres de synchronisation. Choisissez de les appliquer à cet appareil, de les remplacer par ses paramètres ou de les fusionner. En cas de différences lors de la fusion, la priorité choisie sera utilisée. L’échange commencera après confirmation à la dernière étape de l’assistant.';

  @override
  String get launcherSettings => 'Paramètres du lanceur';

  @override
  String get launcherFunctions => 'Fonctions du lanceur';

  @override
  String get widgetsAndPanels => 'Widgets et panneaux';

  @override
  String get launcherDefaultAndAdb => 'Lanceur par défaut et ADB';

  @override
  String get defaultLauncherViaAdb => 'Définir via ADB';

  @override
  String get defaultLauncherViaAccessibility =>
      'Définir le lanceur par défaut via l’accessibilité';

  @override
  String get automationAndComfort => 'Automatisation et confort';

  @override
  String get maintenanceAndBackup => 'Maintenance et sauvegardes';

  @override
  String get performanceAndDiagnostics => 'Performances et diagnostic';

  @override
  String get nightModeAndBrightness => 'Mode nuit et luminosité';

  @override
  String get systemAndNotifications => 'Système et notifications';

  @override
  String get settingsGeneralGroup => 'Général';

  @override
  String get settingsManagementGroup => 'Sauvegardes et synchronisation';

  @override
  String get settingsMaintenanceGroup => 'Maintenance';

  @override
  String get supportDeveloper => 'Soutenir le développeur';

  @override
  String get comingSoon => 'Bientôt disponible';

  @override
  String get mediaFolderSource => 'Photos ou vidéos d’un dossier';

  @override
  String get mediaFolderHelp =>
      'Les photos changent à l’intervalle choisi. Activez « Rotation des vidéos » pour lire chaque vidéo en boucle pendant ce même intervalle. Si l’option est désactivée, les vidéos changent à la fin de la lecture.';

  @override
  String get mediaFolderTimedVideo => 'Rotation des vidéos';

  @override
  String get mediaFolderNext => 'Fichier suivant';

  @override
  String get mediaFolderError =>
      'Impossible d’ouvrir les fichiers. Vérifiez les accès et les formats.';

  @override
  String get settingsScreensaverGroup => 'Écran de veille';

  @override
  String get homeSectionsGroup => 'Sections et applications';

  @override
  String get homeVisualGroup => 'Apparence';

  @override
  String get feedsAndOrder => 'Flux et ordre';

  @override
  String get visibleFeeds => 'Flux visibles';

  @override
  String get hiddenFeeds => 'Flux masqués';

  @override
  String get appChannelsOrderHint =>
      '◄ / ► lance le déplacement. ▲ / ▼ change l’ordre ou déplace entre les listes. OK ou Retour termine.';

  @override
  String get controlAndAccessGroup => 'Commandes et accès';

  @override
  String get repairsAndDiagnosticsGroup => 'Corrections et diagnostic';

  @override
  String get appsAndServicesGroup => 'Applications et services';

  @override
  String get deviceAndStatusGroup => 'Appareil et état';

  @override
  String get supportProjectGroup => 'Soutien au projet';

  @override
  String get deletionGroup => 'Suppression';

  @override
  String get memoryOff => 'Désactivé';

  @override
  String get memoryArtworkDisk => 'Icônes et bannières sur disque';

  @override
  String get memoryDiskCaches => 'Caches sur disque';

  @override
  String get memoryClearOne => 'Vider';

  @override
  String get memoryCacheHelp => 'Fonctionnement des caches';

  @override
  String get memoryCacheExplanation =>
      'Les images en RAM sont plus rapides à afficher. Une limite élevée peut utiliser plus de RAM. Les images décodées sont prêtes à afficher.\n\nLes copies sur disque survivent au redémarrage. Si le stockage est lent, essayez de désactiver le cache. Les copies seront supprimées et le rechargement des affiches peut consommer plus de données. Vos bannières sont conservées.\n\nLe préchargement prépare les fiches voisines. Si le défilement saccade, réduisez leur nombre ou désactivez le préchargement.';

  @override
  String get memoryLimitsLocked =>
      'Le mode économie limite la RAM et le préchargement. Les limites du disque restent modifiables.';

  @override
  String get memoryOccupied => 'Mémoire utilisée';

  @override
  String get memorySettings => 'Limites et caches';

  @override
  String get memoryDecodedApps =>
      'Images décodées des applications et de l’interface';

  @override
  String get memoryDecodedPosters => 'Affiches décodées';

  @override
  String get memoryPreload => 'Préchargement des affiches (cartes)';

  @override
  String get memoryBackgroundClear =>
      'Vider les caches RAM en quittant le lanceur';

  @override
  String get memoryResetLimits => 'Rétablir les limites par défaut';

  @override
  String get memoryClearDisk => 'Vider tous les caches d’images sur disque';

  @override
  String get memoryFreed => 'Espace libéré';

  @override
  String get memoryDiskFailed =>
      'Impossible de vider le cache disque. Réessayez.';

  @override
  String get memoryLimitsFailed =>
      'Impossible d’enregistrer les réglages de mémoire. Réessayez.';

  @override
  String get memoryClearRam => 'Vider les caches RAM';

  @override
  String get posterCacheRam => 'Cache des affiches en mémoire (RAM)';

  @override
  String get posterCacheDisk => 'Cache des affiches sur disque';

  @override
  String get memoryAppChannelPosters => 'Affiches des flux d’applications';

  @override
  String get posterCacheSaveFailed =>
      'Impossible d’enregistrer la limite du cache des affiches.';

  @override
  String get appChannelsSectionSettings => 'Paramètres de la section';

  @override
  String get appFeedLiveBadge => 'En direct';

  @override
  String get appFeedShowGenre => 'Afficher le genre';

  @override
  String get appFeedRatingFormat => 'Format de la note';

  @override
  String get settingsLoadFailed => 'Impossible de charger les réglages.';

  @override
  String get diagnosticsReportsAndRecording => 'Rapports et enregistrement';

  @override
  String get diagnosticsClearRecordingConfirm =>
      'Arrêter l’enregistrement et supprimer les données recueillies pendant cette session ?';

  @override
  String get appChannelVisible => 'Afficher le flux';

  @override
  String get renameAppChannel => 'Renommer le flux';

  @override
  String get feedAppNameInTitle => 'Nom de l’application dans le titre du flux';

  @override
  String get movingSectionsHint =>
      '▲ / ▼ — déplacer · OK ou Retour — terminer. Franchissez la limite de la liste pour masquer ou afficher la section.';

  @override
  String get cuteLauncherSettings => 'Paramètres de CuteLauncher';

  @override
  String get hiddenSectionBadge => 'Masquée';

  @override
  String get buttonsAndFocus => 'Boutons et focus';

  @override
  String get systemTiles => 'Tuiles système';

  @override
  String get compatibilityGroup => 'Compatibilité';

  @override
  String get storageDevicesGroup => 'Périphériques de stockage';

  @override
  String get overAppsGroup => 'Par-dessus les applications';

  @override
  String get remotePanelAssignButton =>
      'Attribuer un bouton pour ouvrir le panneau';

  @override
  String get launcherChooseInAndroid => 'Choisir le lanceur dans Android';

  @override
  String get openAndroidSettings => 'Ouvrir les paramètres Android';

  @override
  String get applicationsTabAll => 'Toutes';

  @override
  String get applicationsTabSystem => 'Système';

  @override
  String get applicationsTabHidden => 'Masquées';

  @override
  String get fileSettingsGroup => 'Fichiers';

  @override
  String get builtInBrowserOptions =>
      'Options du gestionnaire de fichiers intégré';

  @override
  String get remoteMappingsLimit =>
      'Les 64 affectations de boutons sont utilisées. Supprimez-en une pour en ajouter une autre.';

  @override
  String get groupTimerChoice => 'Choix du minuteur';

  @override
  String get groupTimerDisplay => 'Affichage du minuteur';

  @override
  String get groupServiceStatus => 'État du service';

  @override
  String get groupServiceControl => 'Commandes du service';

  @override
  String get groupFeedPosters => 'Affiches des flux';

  @override
  String get groupAppImages => 'Tuiles des applications';

  @override
  String get groupDecodedImages => 'Images décodées (RAM)';

  @override
  String get groupLandscapeSeasons => 'Paysage et saisons';

  @override
  String get groupAllFeedScrolling =>
      'Défilement des titres dans tous les flux';

  @override
  String get groupVpnConnection => 'Connexion VPN';

  @override
  String get groupVpnTiming => 'Quand lancer le VPN';

  @override
  String get groupLowBattery => 'Batterie faible';

  @override
  String get groupCollectData => 'Collecte de données';

  @override
  String get groupResultsExport => 'Résultats et exportation';

  @override
  String get groupStorageProtection => 'Stockage et protection';

  @override
  String get groupAutomation => 'Automatisation';

  @override
  String get groupOnDevice => 'Sur cet appareil';

  @override
  String get groupFromList => 'Depuis une liste';

  @override
  String get wallpaperFreeze => 'Figer le fond d’écran';

  @override
  String get wallpaperUnfreeze => 'Réactiver la rotation';

  @override
  String get wallpaperDownload => 'Télécharger le fond d’écran';

  @override
  String get wallpaperDownloaded =>
      'Le fond d’écran a été enregistré dans Téléchargements.';

  @override
  String get wallpaperDownloadFailed =>
      'Impossible d’enregistrer le fond d’écran dans Téléchargements.';

  @override
  String get wallpaperFreezeFailed =>
      'Impossible de modifier la rotation du fond d’écran.';

  @override
  String get newYearTitle => 'Décorations du Nouvel An';

  @override
  String get disableNewYearWallpaper =>
      'Désactiver les fonds d’écran du Nouvel An';

  @override
  String get enableNewYearWallpaper => 'Activer les fonds d’écran du Nouvel An';

  @override
  String get newYearWallpaperSettings =>
      'Réglages des fonds d’écran du Nouvel An';

  @override
  String get newYearYear => 'Nouvel An';

  @override
  String get newYearUpcomingWish => 'Bon réveillon et belle année à venir !';

  @override
  String get newYearWish => 'Bonne année !';

  @override
  String get newYearIntro =>
      'Des mandarines sucrées, la télécommande à portée de main et vos proches pour revoir vos films préférés. Que votre seul débat soit le choix du film, et que CuteLauncher le lance du premier coup.';

  @override
  String get newYearAppearance => 'Réglages du décor';

  @override
  String get newYearCountdownTitle => 'Avant le Nouvel An…';

  @override
  String get newYearMidnightPreview => 'Voir un aperçu du passage au Nouvel An';

  @override
  String get newYearWhen => 'Période';

  @override
  String get newYearDates => 'Du 1er décembre au 10 janvier';

  @override
  String get newYearAlways => 'Toujours activé';

  @override
  String get newYearOff => 'Désactivé';

  @override
  String get newYearMotion => 'Animer les décorations';

  @override
  String get newYearWidgetsAndGarland => 'Widgets et guirlande';

  @override
  String get newYearTilesAndSections => 'Tuiles et sections';

  @override
  String get newYearDesktop => 'Écran d’accueil';

  @override
  String get newYearWidgetColor => 'Couleur des widgets';

  @override
  String get newYearWidgets => 'Décorer les widgets';

  @override
  String get newYearGarland => 'Guirlande lumineuse';

  @override
  String get newYearPath => 'Disposition';

  @override
  String get newYearTop => 'En haut';

  @override
  String get newYearFrames => 'Deux contours';

  @override
  String get newYearToys => 'Décorations du sapin';

  @override
  String get newYearLeft => 'Ensemble à gauche';

  @override
  String get newYearRight => 'Ensemble à droite';

  @override
  String get newYearGlass => 'Verre ancien';

  @override
  String get newYearCrystal => 'Cristaux de glace';

  @override
  String get newYearForest => 'Décorations de la forêt';

  @override
  String get newYearSweets => 'Pain d’épices et bonbons';

  @override
  String get newYearSky => 'Ciel étoilé';

  @override
  String get newYearWood => 'Bois peint';

  @override
  String get newYearCycle => 'En alternance';

  @override
  String get newYearSpruce => 'Branches de sapin';

  @override
  String get newYearGifts => 'Cadeaux sur l’accueil';

  @override
  String get newYearSnow => 'Neige sur les fonds non adaptatifs';

  @override
  String get newYearTinsel => 'Décorer les tuiles';

  @override
  String get newYearAppTiles => 'Tuiles des applications';

  @override
  String get newYearTileTinsel => 'Guirlande scintillante';

  @override
  String get newYearVelvet => 'Nœud en velours';

  @override
  String get newYearOpenedGift => 'Cadeau entrouvert';

  @override
  String get newYearFrostedGlass => 'Givre sur la vitre';

  @override
  String get newYearTreePendant => 'Décorations suspendues';

  @override
  String get newYearRibbonColor => 'Couleur des rubans';

  @override
  String get newYearRibbon => 'Rubans des titres';

  @override
  String get newYearPanels => 'Panneaux de réglages';

  @override
  String get newYearBeads => 'Perles de verre sur les bords';

  @override
  String get newYearDivider => 'Branche sous le titre';

  @override
  String get newYearCorner => 'Boules dans le coin';

  @override
  String get newYearAccents => 'Lumières près des titres';

  @override
  String get backupCopiesTitle => 'Sauvegardes';

  @override
  String get backupSetupCopy => 'Configurer les sauvegardes';

  @override
  String get backupSetupSync => 'Configurer la synchronisation';

  @override
  String get backupCreating => 'Sauvegarde en cours';

  @override
  String get backupExchanging => 'Synchronisation';

  @override
  String get backupChooseAccount => 'Choisir un compte';

  @override
  String get backupCreateAccount => 'Créer un compte';

  @override
  String get backupSelectThis => 'Utiliser ce compte';

  @override
  String get backupAccountName => 'Nom du compte';

  @override
  String get backupDeleteAccount => 'Supprimer le compte';

  @override
  String get backupLocalSettings => 'Réglages des sauvegardes locales';

  @override
  String get backupSetPassword => 'Définir un mot de passe';

  @override
  String get backupChangePassword => 'Modifier le mot de passe';

  @override
  String get backupRemovePassword => 'Retirer le mot de passe';

  @override
  String get backupStay => 'Rester';

  @override
  String get backupDiscard => 'Abandonner les modifications';

  @override
  String get backupPasswordTitle => 'Mot de passe des sauvegardes';

  @override
  String get backupExchangeHint =>
      'Comparaison des réglages du téléviseur avec ceux du stockage.';

  @override
  String get backupCreatingHint =>
      'Enregistrement des réglages dans le stockage choisi.';

  @override
  String get backupCopyOptions => 'Réglages de sauvegarde';

  @override
  String get backupStorageMissing => 'Stockage non configuré';

  @override
  String get backupSetupHint =>
      'Choisissez où enregistrer les réglages du téléviseur.';

  @override
  String get backupAfterSetup => 'Après configuration';

  @override
  String get backupPasswordSet => 'Défini';

  @override
  String get backupPasswordUnset => 'Non défini';

  @override
  String get backupCopyFailedTitle => 'Échec de la sauvegarde';

  @override
  String get backupSyncFailedTitle => 'Échec de la synchronisation';
}
