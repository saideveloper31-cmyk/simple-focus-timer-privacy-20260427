// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get menuHowToUse => 'Comment utiliser';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Applications recommandées';

  @override
  String get cancel => 'Annuler';

  @override
  String get howToUse1Title => '1. Ajouter une réalisation';

  @override
  String get howToUse1Desc =>
      'Enregistrez ce que vous avez accompli ou ce qui vous a rendu heureux en utilisant le bouton « + » en bas à droite de l\'écran supérieur.\nVous pouvez choisir le titre, la date, le mémo, ainsi qu\'une photo ainsi que la couleur et la forme du trophée.';

  @override
  String get howToUse2Title => '2. Réorganiser les trophées';

  @override
  String get howToUse2Desc =>
      'Vous pouvez déplacer les trophées affichés sur l\'étagère vers n\'importe quelle position en les « appuyant longuement » et en les « faisant glisser ».\nVous pouvez également les trier tous en même temps depuis « Trier » en haut à droite de l\'écran.';

  @override
  String get howToUse3Title => '3. Partager sur SNS';

  @override
  String get howToUse3Desc =>
      'Appuyez sur un trophée décoré pour ouvrir l\'écran de détails et partagez-le sur 𝕏 (anciennement Twitter), LINE, etc.\nVous pouvez également enregistrer et partager l\'intégralité de l\'étagère sous forme d\'image à partir de l\'icône de l\'appareil photo en haut à droite de l\'écran supérieur.';

  @override
  String get howToUse4Title => '4. Personnaliser les catégories';

  @override
  String get howToUse4Desc =>
      'Vous pouvez créer vos propres catégories originales à partir du bouton « Modifier » dans « Catégorie » sur l\'écran d\'ajout de trophée.\nChoisissez vos icônes et couleurs préférées et amusez-vous à organiser !';

  @override
  String get categoryWork => 'Travail';

  @override
  String get categoryPrivate => 'Privé';

  @override
  String get skip => 'Mettre en pause';

  @override
  String get next => 'Démarrer';

  @override
  String get appPromoOpenError => 'Impossible d\'ouvrir la page du magasin.';

  @override
  String get screenshotCatchcopy => '集中と休憩を、ひとつのタイマーでシンプルに。';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsPreset255 => '25 / 5';

  @override
  String get settingsPreset5010 => '50 / 10';

  @override
  String get settingsPreset153 => '15 / 3';

  @override
  String settingsFocusMinutes(int minutes) {
    return 'Focus duration: $minutes min';
  }

  @override
  String settingsBreakMinutes(int minutes) {
    return 'Break duration: $minutes min';
  }

  @override
  String get settingsEnableNotifications => 'Enable notifications';

  @override
  String get settingsEnableBackground => 'Keep running in background';

  @override
  String get settingsEnableAmbientSound => 'Ambient sound';

  @override
  String get settingsHourglassAppearance => 'Hourglass appearance';

  @override
  String get settingsHourglassClassic => 'Classic';

  @override
  String get settingsHourglassModern => 'Modern';

  @override
  String get settingsTimerAppearance => 'Timer appearance';

  @override
  String get settingsTimerDigital => 'Digital';

  @override
  String get settingsTimerRing => 'Ring';

  @override
  String get notificationRunningFocusTitle => 'Focus Session';

  @override
  String get notificationRunningBreakTitle => 'Break Session';

  @override
  String notificationRunningBody(String time) {
    return 'Remaining $time';
  }

  @override
  String get notificationFinishedTitle => 'Minuteur de Concentration Simple';

  @override
  String get notificationFinishedToBreakBody => 'Prenons une pause.';

  @override
  String get notificationFinishedToFocusBody =>
      'Commençons la prochaine session de concentration.';

  @override
  String get appTitle => 'Minuteur de Concentration Simple';
}
