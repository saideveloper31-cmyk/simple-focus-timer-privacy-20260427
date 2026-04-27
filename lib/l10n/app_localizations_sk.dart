// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get menuHowToUse => 'Ako používať';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Odporúčané aplikácie';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get howToUse1Title => '1. Pridajte úspech';

  @override
  String get howToUse1Desc =>
      'Zaznamenajte si, čo ste dosiahli alebo čo vám urobilo radosť, pomocou tlačidla „+“ v pravej dolnej časti obrazovky.\nMôžete si vybrať názov, dátum, poznámku, ako aj fotografiu a farbu a tvar trofeje.';

  @override
  String get howToUse2Title => '2. Preusporiadajte trofeje';

  @override
  String get howToUse2Desc =>
      'Trofeje zobrazené na poličke môžete presunúť na ľubovoľnú pozíciu ich „dlhým stlačením“ a „potiahnutím“.\nMôžete ich tiež zoradiť všetky naraz pomocou položky „Zoradiť“ v pravej hornej časti obrazovky.';

  @override
  String get howToUse3Title => '3. Zdieľajte na SNS';

  @override
  String get howToUse3Desc =>
      'Klepnutím na ozdobenú trofej otvorte obrazovku s podrobnosťami a zdieľajte ju na 𝕏 (predtým Twitter), LINE atď.\nMôžete tiež uložiť a zdieľať celú poličku ako obrázok pomocou ikony fotoaparátu v pravej hornej časti obrazovky.';

  @override
  String get howToUse4Title => '4. Prispôsobte kategórie';

  @override
  String get howToUse4Desc =>
      'Môžete si vytvoriť svoje vlastné originálne kategórie pomocou tlačidla „Upraviť“ v časti „Kategória“ na obrazovke pridania trofeje.\nVyberte si svoje obľúbené ikony a farby a užite si organizáciu!';

  @override
  String get categoryWork => 'Práca';

  @override
  String get categoryPrivate => 'Súkromné';

  @override
  String get skip => 'Pozastaviť';

  @override
  String get next => 'Spustiť';

  @override
  String get appPromoOpenError => 'Nepodarilo sa otvoriť stránku obchodu.';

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
  String get notificationFinishedTitle => 'Jednoduchý časovač sústredenia';

  @override
  String get notificationFinishedToBreakBody => 'Dajme si prestávku.';

  @override
  String get notificationFinishedToFocusBody =>
      'Začnime ďalšiu sústredenú reláciu.';

  @override
  String get appTitle => 'Jednoduchý časovač sústredenia';
}
