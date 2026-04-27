// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get menuHowToUse => 'Hvordan bruke';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Anbefalte apper';

  @override
  String get cancel => 'Kansellere';

  @override
  String get howToUse1Title => '1. Legg til en prestasjon';

  @override
  String get howToUse1Desc =>
      'Registrer hva du oppnådde eller hva som gjorde deg glad ved å bruke \'+\'-knappen nederst til høyre på toppskjermen.\nDu kan velge tittel, dato, notat, samt et bilde og farge og form på trofeet.';

  @override
  String get howToUse2Title => '2. Omorganisere trofeer';

  @override
  String get howToUse2Desc =>
      'Du kan flytte trofeer som vises på hyllen til en hvilken som helst posisjon ved å \'trykke lenge\' og \'dra\' dem.\nDu kan også sortere dem alle samtidig fra \"Sorter\" øverst til høyre på skjermen.';

  @override
  String get howToUse3Title => '3. Del på SNS';

  @override
  String get howToUse3Desc =>
      'Trykk på et dekorert trofé for å åpne detaljskjermen og dele det på 𝕏 (tidligere Twitter), LINE, etc.\nDu kan også lagre og dele hele hyllen som et bilde fra kameraikonet øverst til høyre på toppskjermen.';

  @override
  String get howToUse4Title => '4. Tilpass kategorier';

  @override
  String get howToUse4Desc =>
      'Du kan lage dine egne originale kategorier fra \'Rediger\'-knappen i \'Kategori\' på legg til trofé-skjermen.\nVelg favorittikonene og -fargene dine og nyt å organisere!';

  @override
  String get categoryWork => 'Arbeid';

  @override
  String get categoryPrivate => 'Privat';

  @override
  String get skip => 'Pause';

  @override
  String get next => 'Start';

  @override
  String get appPromoOpenError => 'Kunne ikke åpne butikksiden.';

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
  String get notificationFinishedTitle => 'Enkel Fokus-timer';

  @override
  String get notificationFinishedToBreakBody => 'La oss ta en pause.';

  @override
  String get notificationFinishedToFocusBody => 'La oss starte neste fokusøkt.';

  @override
  String get appTitle => 'Enkel Fokus-timer';
}
