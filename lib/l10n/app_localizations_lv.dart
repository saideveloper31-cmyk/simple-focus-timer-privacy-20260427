// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Latvian (`lv`).
class AppLocalizationsLv extends AppLocalizations {
  AppLocalizationsLv([String locale = 'lv']) : super(locale);

  @override
  String get menuHowToUse => 'Kā lietot';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Ieteicamās lietotnes';

  @override
  String get cancel => 'Atcelt';

  @override
  String get howToUse1Title => '1. Pievienojiet sasniegumu';

  @override
  String get howToUse1Desc =>
      'Ierakstiet sasniegto vai to, kas jūs iepriecināja, izmantojot pogu “+” augšējā ekrāna apakšējā labajā stūrī.\nJūs varat izvēlēties trofejas nosaukumu, datumu, piezīmi, kā arī fotoattēlu un krāsu un formu.';

  @override
  String get howToUse2Title => '2. Pārkārtojiet trofejas';

  @override
  String get howToUse2Desc =>
      'Plauktā izliktās trofejas var pārvietot uz jebkuru pozīciju, \'ilgi nospiežot\' un \'velkot\' tās.\nVarat arī kārtot tos visus uzreiz ekrāna augšējā labajā stūrī sadaļā Kārtot.';

  @override
  String get howToUse3Title => '3. Kopīgojiet pakalpojumā SNS';

  @override
  String get howToUse3Desc =>
      'Pieskarieties dekorētai trofejai, lai atvērtu detalizētas informācijas ekrānu un kopīgotu to pakalpojumos 𝕏 (iepriekš Twitter), LINE utt.\nVarat arī saglabāt un kopīgot visu plauktu kā attēlu, izmantojot kameras ikonu augšējā ekrāna augšējā labajā stūrī.';

  @override
  String get howToUse4Title => '4. Pielāgojiet kategorijas';

  @override
  String get howToUse4Desc =>
      'Varat izveidot savas sākotnējās kategorijas, noklikšķinot uz pogas Rediģēt sadaļā Kategorija trofejas pievienošanas ekrānā.\nIzvēlieties savas iecienītākās ikonas un krāsas un izbaudiet organizēšanu!';

  @override
  String get categoryWork => 'Darbs';

  @override
  String get categoryPrivate => 'Privāts';

  @override
  String get skip => 'Pauzēt';

  @override
  String get next => 'Sākt';

  @override
  String get appPromoOpenError => 'Nevarēja atvērt veikala lapu.';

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
  String get notificationFinishedTitle => 'Vienkāršs fokusa taimeris';

  @override
  String get notificationFinishedToBreakBody => 'Paņemsim nelielu pauzi.';

  @override
  String get notificationFinishedToFocusBody => 'Sāksim nākamo fokusa sesiju.';

  @override
  String get appTitle => 'Vienkāršs fokusa taimeris';
}
