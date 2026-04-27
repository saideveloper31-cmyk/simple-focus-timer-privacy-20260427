// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get menuHowToUse => 'Sådan bruges';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Anbefalede apps';

  @override
  String get cancel => 'Ophæve';

  @override
  String get howToUse1Title => '1. Tilføj en præstation';

  @override
  String get howToUse1Desc =>
      'Optag, hvad du opnåede, eller hvad der gjorde dig glad ved at bruge \'+\'-knappen nederst til højre på den øverste skærm.\nDu kan vælge titel, dato, notat samt et foto og trofæets farve og form.';

  @override
  String get howToUse2Title => '2. Omarranger trofæer';

  @override
  String get howToUse2Desc =>
      'Du kan flytte trofæer vist på hylden til en hvilken som helst position ved at \'trykke længe\' og \'trække\' dem.\nDu kan også sortere dem alle på én gang fra \'Sorter\' øverst til højre på skærmen.';

  @override
  String get howToUse3Title => '3. Del på SNS';

  @override
  String get howToUse3Desc =>
      'Tryk på et dekoreret trofæ for at åbne detaljeskærmen og dele det på 𝕏 (tidligere Twitter), LINE osv.\nDu kan også gemme og dele hele hylden som et billede fra kameraikonet øverst til højre på den øverste skærm.';

  @override
  String get howToUse4Title => '4. Tilpas kategorier';

  @override
  String get howToUse4Desc =>
      'Du kan oprette dine egne originale kategorier fra knappen \'Rediger\' i \'Kategori\' på skærmen Tilføj trofæ.\nVælg dine yndlingsikoner og -farver og nyd at organisere!';

  @override
  String get categoryWork => 'Arbejde';

  @override
  String get categoryPrivate => 'Privat';

  @override
  String get skip => 'Pause';

  @override
  String get next => 'Start';

  @override
  String get appPromoOpenError => 'Kunne ikke åbne butikssiden.';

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
  String get notificationFinishedTitle => 'Simpel Fokus-timer';

  @override
  String get notificationFinishedToBreakBody => 'Lad os tage en pause.';

  @override
  String get notificationFinishedToFocusBody =>
      'Lad os starte den næste fokussession.';

  @override
  String get appTitle => 'Simpel Fokus-timer';
}
