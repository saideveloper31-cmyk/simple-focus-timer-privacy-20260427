// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Afrikaans (`af`).
class AppLocalizationsAf extends AppLocalizations {
  AppLocalizationsAf([String locale = 'af']) : super(locale);

  @override
  String get menuHowToUse => 'Hoe om te gebruik';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Aanbevole toepassings';

  @override
  String get cancel => 'Kanselleer';

  @override
  String get howToUse1Title => '1. Voeg \'n prestasie by';

  @override
  String get howToUse1Desc =>
      'Teken op wat jy bereik het of wat jou gelukkig gemaak het deur die \'+\'-knoppie regs onder op die boonste skerm te gebruik.\nJy kan die titel, datum, memo, sowel as \'n foto en die kleur en vorm van die trofee kies.';

  @override
  String get howToUse2Title => '2. Herrangskik trofeë';

  @override
  String get howToUse2Desc =>
      'Jy kan trofeë wat op die rak vertoon word na enige posisie skuif deur dit te \'langdruk\' en \'sleep\'.\nJy kan hulle ook almal op een slag sorteer vanaf \'Sorteer\' regs bo op die skerm.';

  @override
  String get howToUse3Title => '3. Deel op SNS';

  @override
  String get howToUse3Desc =>
      'Tik \'n versierde trofee om die besonderhedeskerm oop te maak en deel dit op 𝕏 (voorheen Twitter), LINE, ens.\nJy kan ook die hele rak as \'n prent stoor en deel vanaf die kamera-ikoon regs bo op die boonste skerm.';

  @override
  String get howToUse4Title => '4. Pas kategorieë aan';

  @override
  String get howToUse4Desc =>
      'Jy kan jou eie oorspronklike kategorieë skep vanaf die \'Redigeer\'-knoppie in \'Kategorie\' op die trofee-byvoegskerm.\nKies jou gunsteling ikone en kleure en geniet dit om te organiseer!';

  @override
  String get categoryWork => 'Werk';

  @override
  String get categoryPrivate => 'Privaat';

  @override
  String get skip => 'Pouse';

  @override
  String get next => 'Begin';

  @override
  String get appPromoOpenError => 'Kon nie die winkelbladsy oopmaak nie.';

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
  String get notificationFinishedTitle => 'Eenvoudige Fokus Tydhouer';

  @override
  String get notificationFinishedToBreakBody => 'Kom ons neem ’n pouse.';

  @override
  String get notificationFinishedToFocusBody =>
      'Kom ons begin die volgende fokus-sessie.';

  @override
  String get appTitle => 'Eenvoudige Fokus Tydhouer';
}
