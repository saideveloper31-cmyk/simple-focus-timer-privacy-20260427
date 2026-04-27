// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get menuHowToUse => 'Anleitung';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Empfohlene Apps';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get howToUse1Title => '1. Einen Erfolg hinzufügen';

  @override
  String get howToUse1Desc =>
      'Halten Sie fest, was Sie erreicht haben oder was Sie glücklich gemacht hat, indem Sie die \'+\'-Taste unten rechts auf dem Startbildschirm verwenden.\nSie können den Titel, das Datum, eine Notiz sowie ein Foto und die Farbe und Form der Trophäe auswählen.';

  @override
  String get howToUse2Title => '2. Trophäen neu anordnen';

  @override
  String get howToUse2Desc =>
      'Sie können Trophäen im Regal verschieben, indem Sie sie \'lange drücken\' und \'ziehen\'.\nSie können sie auch alle auf einmal über \'Sortieren\' oben rechts auf dem Bildschirm sortieren.';

  @override
  String get howToUse3Title => '3. Auf SNS teilen';

  @override
  String get howToUse3Desc =>
      'Tippen Sie auf eine dekorierte Trophäe, um den Detailbildschirm zu öffnen und sie auf 𝕏 (ehemals Twitter), LINE usw. zu teilen.\nSie können das gesamte Regal auch als Bild über das Kamerasymbol oben rechts auf dem Startbildschirm speichern und teilen.';

  @override
  String get howToUse4Title => '4. Kategorien anpassen';

  @override
  String get howToUse4Desc =>
      'Sie können über die Schaltfläche \'Bearbeiten\' unter \'Kategorie\' im Bildschirm zum Hinzufügen von Trophäen Ihre eigenen Originalkategorien erstellen.\nWählen Sie Ihre Lieblingssymbole und -farben und viel Spaß beim Organisieren!';

  @override
  String get categoryWork => 'Arbeit';

  @override
  String get categoryPrivate => 'Privat';

  @override
  String get skip => 'Pausieren';

  @override
  String get next => 'Starten';

  @override
  String get appPromoOpenError =>
      'Die Store-Seite konnte nicht geöffnet werden.';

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
  String get notificationFinishedTitle => 'Einfacher Fokus-Timer';

  @override
  String get notificationFinishedToBreakBody => 'Lass uns eine Pause machen.';

  @override
  String get notificationFinishedToFocusBody =>
      'Lass uns die nächste Fokus-Session starten.';

  @override
  String get appTitle => 'Einfacher Fokus-Timer';
}
