// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String get menuHowToUse => 'Kako uporabljati';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Priporočene aplikacije';

  @override
  String get cancel => 'Prekliči';

  @override
  String get howToUse1Title => '1. Dodajte dosežek';

  @override
  String get howToUse1Desc =>
      'Zabeležite, kaj ste dosegli ali kaj vas je osrečilo z uporabo gumba \'+\' v spodnjem desnem kotu zgornjega zaslona.\nIzberete lahko naslov, datum, opombo, pa tudi fotografijo ter barvo in obliko trofeje.';

  @override
  String get howToUse2Title => '2. Prerazporedite trofeje';

  @override
  String get howToUse2Desc =>
      'Trofeje, ki so prikazane na polici, lahko premaknete na kateri koli položaj z \"dolgim ​​pritiskom\" in \"vlečenjem\".\nPrav tako jih lahko razvrstite vse hkrati z možnostjo »Razvrsti« v zgornjem desnem kotu zaslona.';

  @override
  String get howToUse3Title => '3. Delite na SNS';

  @override
  String get howToUse3Desc =>
      'Dotaknite se okrašene trofeje, da odprete zaslon s podrobnostmi in jo delite na 𝕏 (prej Twitter), LINE itd.\nPrav tako lahko shranite in delite celotno polico kot sliko z ikone kamere v zgornjem desnem kotu zgornjega zaslona.';

  @override
  String get howToUse4Title => '4. Prilagodite kategorije';

  @override
  String get howToUse4Desc =>
      'Svoje izvirne kategorije lahko ustvarite z gumbom \'Uredi\' v \'Kategorija\' na zaslonu za dodajanje trofeje.\nIzberite svoje najljubše ikone in barve ter uživajte v organiziranju!';

  @override
  String get categoryWork => 'delo';

  @override
  String get categoryPrivate => 'Zasebno';

  @override
  String get skip => 'Premor';

  @override
  String get next => 'Začni';

  @override
  String get appPromoOpenError => 'Strani trgovine ni bilo mogoče odpreti.';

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
  String get notificationFinishedTitle => 'Preprost časovnik osredotočenosti';

  @override
  String get notificationFinishedToBreakBody => 'Vzemimo kratek odmor.';

  @override
  String get notificationFinishedToFocusBody =>
      'Začnimo naslednjo sejo osredotočenosti.';

  @override
  String get appTitle => 'Preprost časovnik osredotočenosti';
}
