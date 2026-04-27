// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Albanian (`sq`).
class AppLocalizationsSq extends AppLocalizations {
  AppLocalizationsSq([String locale = 'sq']) : super(locale);

  @override
  String get menuHowToUse => 'Si të përdorni';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Aplikacionet e rekomanduara';

  @override
  String get cancel => 'Anulo';

  @override
  String get howToUse1Title => '1. Shtoni një arritje';

  @override
  String get howToUse1Desc =>
      'Regjistroni atë që keni arritur ose çfarë ju ka bërë të lumtur duke përdorur butonin \'+\' në fund të djathtë të ekranit të sipërm.\nJu mund të zgjidhni titullin, datën, shënimin, si dhe një foto dhe ngjyrën dhe formën e trofeut.';

  @override
  String get howToUse2Title => '2. Riorganizoni trofetë';

  @override
  String get howToUse2Desc =>
      'Ju mund t\'i zhvendosni trofetë e shfaqur në raft në çdo pozicion duke \'shtypur gjatë\' dhe \'zvarritur\' ato.\nJu gjithashtu mund t\'i renditni të gjitha në të njëjtën kohë nga \'Sort\' në krye të djathtë të ekranit.';

  @override
  String get howToUse3Title => '3. Ndani në SNS';

  @override
  String get howToUse3Desc =>
      'Prekni një trofe të dekoruar për të hapur ekranin e detajeve dhe për ta shpërndarë atë në 𝕏 (dikur Twitter), LINE, etj.\nJu gjithashtu mund të ruani dhe ndani të gjithë raftin si imazh nga ikona e kamerës në krye të djathtë të ekranit të sipërm.';

  @override
  String get howToUse4Title => '4. Personalizo kategoritë';

  @override
  String get howToUse4Desc =>
      'Ju mund të krijoni kategoritë tuaja origjinale nga butoni \'Ndrysho\' në \'Kategori\' në ekranin e shtimit të trofeut.\nZgjidhni ikonat dhe ngjyrat tuaja të preferuara dhe shijoni organizimin!';

  @override
  String get categoryWork => 'Puna';

  @override
  String get categoryPrivate => 'Privat';

  @override
  String get skip => 'Pauzo';

  @override
  String get next => 'Fillo';

  @override
  String get appPromoOpenError => 'Faqja e dyqanit nuk mund të hapej.';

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
  String get notificationFinishedTitle => 'Kohëmatës i thjeshtë për fokus';

  @override
  String get notificationFinishedToBreakBody => 'Le të bëjmë një pushim.';

  @override
  String get notificationFinishedToFocusBody =>
      'Le të nisim seancën tjetër të fokusit.';

  @override
  String get appTitle => 'Kohëmatës i thjeshtë për fokus';
}
