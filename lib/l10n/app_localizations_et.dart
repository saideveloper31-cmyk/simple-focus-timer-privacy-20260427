// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String get menuHowToUse => 'Kuidas kasutada';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Soovitatavad rakendused';

  @override
  String get cancel => 'Tühista';

  @override
  String get howToUse1Title => '1. Lisage saavutus';

  @override
  String get howToUse1Desc =>
      'Salvestage saavutatu või see, mis teid õnnelikuks tegi, kasutades ülemise ekraani paremas alanurgas olevat nuppu +.\nSaate valida tiitli, kuupäeva, memo, aga ka foto ning karika värvi ja kuju.';

  @override
  String get howToUse2Title => '2. Korraldage trofeed ümber';

  @override
  String get howToUse2Desc =>
      'Riiulil kuvatud trofeed saate neid pikalt vajutades ja lohistades igasse kohta liigutada.\nSamuti saate neid kõiki korraga sortida ekraani paremas ülanurgas olevas jaotises „Sordi”.';

  @override
  String get howToUse3Title => '3. Jagage SNS-is';

  @override
  String get howToUse3Desc =>
      'Puudutage kaunistatud karikat, et avada üksikasjade ekraan ja jagada seda teenuses 𝕏 (endine Twitter), LINE jne.\nSamuti saate kogu riiulit pildina salvestada ja jagada ülemise ekraani paremas ülanurgas oleva kaameraikooni abil.';

  @override
  String get howToUse4Title => '4. Kohandage kategooriaid';

  @override
  String get howToUse4Desc =>
      'Saate luua oma algsed kategooriad trofee lisamise ekraanil jaotises \"Kategooria\" oleva nupu \"Muuda\" abil.\nValige oma lemmikikoonid ja -värvid ning nautige korraldamist!';

  @override
  String get categoryWork => 'Töö';

  @override
  String get categoryPrivate => 'Privaatne';

  @override
  String get skip => 'Paus';

  @override
  String get next => 'Alusta';

  @override
  String get appPromoOpenError => 'Poe lehte ei saanud avada.';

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
  String get notificationFinishedTitle => 'Lihtne keskendumistaimer';

  @override
  String get notificationFinishedToBreakBody => 'Teeme pausi.';

  @override
  String get notificationFinishedToFocusBody =>
      'Alustame järgmist keskendumisseanssi.';

  @override
  String get appTitle => 'Lihtne keskendumistaimer';
}
