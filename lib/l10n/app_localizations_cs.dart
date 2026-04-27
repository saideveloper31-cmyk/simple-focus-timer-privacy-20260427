// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get menuHowToUse => 'Jak užívat';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Doporučené aplikace';

  @override
  String get cancel => 'Zrušit';

  @override
  String get howToUse1Title => '1. Přidat úspěch';

  @override
  String get howToUse1Desc =>
      'Zaznamenejte, čeho jste dosáhli nebo co vás potěšilo, pomocí tlačítka „+“ v pravém dolním rohu horní obrazovky.\nMůžete si vybrat název, datum, poznámku, stejně jako fotografii a barvu a tvar trofeje.';

  @override
  String get howToUse2Title => '2. Uspořádejte trofeje';

  @override
  String get howToUse2Desc =>
      'Trofeje zobrazené na polici můžete přesunout do libovolné polohy „dlouhým stisknutím“ a „přetažením“.\nMůžete je také třídit najednou z „Seřadit“ v pravém horním rohu obrazovky.';

  @override
  String get howToUse3Title => '3. Sdílet na SNS';

  @override
  String get howToUse3Desc =>
      'Klepnutím na vyzdobenou trofej otevřete obrazovku s podrobnostmi a sdílejte ji na adrese (dříve Twitter), ŘÁDKU ATD.\nMůžete také uložit a sdílet celou polici jako obrázek z ikony kamery v pravém horním rohu horní obrazovky.';

  @override
  String get howToUse4Title => '4. Přizpůsobení kategorií';

  @override
  String get howToUse4Desc =>
      'Vlastní originální kategorie si můžete vytvořit pomocí tlačítka „Upravit“ v části „Kategorie“ na obrazovce přidání trofeje.\nVyberte si své oblíbené ikony a barvy a užijte si organizování!';

  @override
  String get categoryWork => 'práce';

  @override
  String get categoryPrivate => 'Soukromý';

  @override
  String get skip => 'Pozastavit';

  @override
  String get next => 'Spustit';

  @override
  String get appPromoOpenError => 'Stránku obchodu se nepodařilo otevřít.';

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
  String get notificationFinishedTitle => 'Jednoduchý časovač soustředění';

  @override
  String get notificationFinishedToBreakBody => 'Dejme si přestávku.';

  @override
  String get notificationFinishedToFocusBody =>
      'Spusťme další soustředěnou relaci.';

  @override
  String get appTitle => 'Jednoduchý časovač soustředění';
}
