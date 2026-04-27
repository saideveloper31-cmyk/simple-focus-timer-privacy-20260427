// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get menuHowToUse => 'Gebruiksaanwijzing';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Aanbevolen apps';

  @override
  String get cancel => 'Annuleren';

  @override
  String get howToUse1Title => '1. Voeg een prestatie toe';

  @override
  String get howToUse1Desc =>
      'Leg vast wat je hebt bereikt of waar je blij van werd met de \'+\' knop rechtsonder in het bovenste scherm.\nJe kunt de titel, datum, memo, maar ook een foto en de kleur en vorm van de trofee kiezen.';

  @override
  String get howToUse2Title => '2. Herschik trofeeën';

  @override
  String get howToUse2Desc =>
      'Je kunt de trofeeën die op de plank worden weergegeven naar elke gewenste positie verplaatsen door ze \'lang ingedrukt te houden\' en te \'slepen\'.\nJe kunt ze ook allemaal in één keer sorteren via \'Sorteren\' rechtsboven in het scherm.';

  @override
  String get howToUse3Title => '3. Deel op SNS';

  @override
  String get howToUse3Desc =>
      'Tik op een versierde trofee om het detailscherm te openen en deze te delen op 𝕏 (voorheen Twitter), LINE, enz.\nJe kunt de hele plank ook als afbeelding opslaan en delen via het camerapictogram rechtsboven in het bovenste scherm.';

  @override
  String get howToUse4Title => '4. Categorieën aanpassen';

  @override
  String get howToUse4Desc =>
      'Je kunt je eigen originele categorieën maken via de knop \'Bewerken\' in \'Categorie\' op het scherm voor het toevoegen van trofeeën.\nKies je favoriete pictogrammen en kleuren en geniet van het organiseren!';

  @override
  String get categoryWork => 'Werk';

  @override
  String get categoryPrivate => 'Privé';

  @override
  String get skip => 'Pauzeren';

  @override
  String get next => 'Start';

  @override
  String get appPromoOpenError => 'Kon de winkelpagina niet openen.';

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
  String get notificationFinishedTitle => 'Eenvoudige Focus Timer';

  @override
  String get notificationFinishedToBreakBody => 'Laten we even pauzeren.';

  @override
  String get notificationFinishedToFocusBody =>
      'Laten we de volgende focussessie starten.';

  @override
  String get appTitle => 'Eenvoudige Focus Timer';
}
