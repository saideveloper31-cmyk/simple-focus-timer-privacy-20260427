// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get menuHowToUse => 'Användning';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Rekommenderade appar';

  @override
  String get cancel => 'Avbryt';

  @override
  String get howToUse1Title => '1. Lägg till en prestation';

  @override
  String get howToUse1Desc =>
      'Spela in vad du uppnådde eller vad som gjorde dig lycklig med hjälp av \"+\" -knappen längst ner till höger på den övre skärmen.\nDu kan välja titel, datum, PM, samt ett foto och troféens färg och form.';

  @override
  String get howToUse2Title => '2. Ordna om troféer';

  @override
  String get howToUse2Desc =>
      'Du kan flytta troféer som visas på hyllan till valfri position genom att \"trycka länge\" och \"dra\" dem.\nDu kan också sortera dem alla på en gång från \"Sortera\" längst upp till höger på skärmen.';

  @override
  String get howToUse3Title => '3. Dela på SNS';

  @override
  String get howToUse3Desc =>
      'Tryck på en dekorerad trofé för att öppna detaljeringsskärmen och dela den på (tidigare Twitter), LINJE, etc.\nDu kan också spara och dela hela hyllan som en bild från kameraikonen längst upp till höger på den övre skärmen.';

  @override
  String get howToUse4Title => '4. Anpassa kategorier';

  @override
  String get howToUse4Desc =>
      'Du kan skapa dina egna originalkategorier från knappen \"Redigera\" i \"Kategori\" på skärmen Lägg till trofé.\nVälj dina favoritikoner och färger och njut av att organisera!';

  @override
  String get categoryWork => 'Jobbet';

  @override
  String get categoryPrivate => 'Eget';

  @override
  String get skip => 'Pausa';

  @override
  String get next => 'Starta';

  @override
  String get appPromoOpenError => 'Kunde inte öppna butikssidan.';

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
  String get notificationFinishedToBreakBody => 'Låt oss ta en paus.';

  @override
  String get notificationFinishedToFocusBody =>
      'Låt oss starta nästa fokussession.';

  @override
  String get appTitle => 'Enkel Fokus-timer';
}
