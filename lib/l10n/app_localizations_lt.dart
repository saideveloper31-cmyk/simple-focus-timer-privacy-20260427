// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lithuanian (`lt`).
class AppLocalizationsLt extends AppLocalizations {
  AppLocalizationsLt([String locale = 'lt']) : super(locale);

  @override
  String get menuHowToUse => 'Kaip vartoti';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Rekomenduojamos programos';

  @override
  String get cancel => 'Atšaukti';

  @override
  String get howToUse1Title => '1. Pridėkite pasiekimą';

  @override
  String get howToUse1Desc =>
      'Įrašykite, ką pasiekėte arba kas jus nudžiugino, naudodami mygtuką „+“, esantį apatiniame dešiniajame viršutinio ekrano kampe.\nGalite pasirinkti pavadinimą, datą, atmintinę, taip pat nuotrauką ir trofėjaus spalvą bei formą.';

  @override
  String get howToUse2Title => '2. Pertvarkykite trofėjus';

  @override
  String get howToUse2Desc =>
      'Lentynoje rodomus trofėjus galite perkelti į bet kurią vietą, „ilgai paspausdami“ ir „vilkdami“ juos.\nTaip pat galite rūšiuoti juos visus iš karto iš „Rūšiuoti“ ekrano viršuje, dešinėje.';

  @override
  String get howToUse3Title => '3. Bendrinti SNS';

  @override
  String get howToUse3Desc =>
      'Palieskite papuoštą trofėjų, kad atidarytumėte išsamios informacijos ekraną ir bendrintumėte jį 👍 (anksčiau Twitter), LINE ir kt.\nTaip pat galite išsaugoti ir bendrinti visą lentyną kaip vaizdą naudodami fotoaparato piktogramą viršutinio ekrano viršuje, dešinėje.';

  @override
  String get howToUse4Title => '4. Tinkinkite kategorijas';

  @override
  String get howToUse4Desc =>
      'Galite sukurti savo originalias kategorijas spustelėję mygtuką „Redaguoti“, esantį „Kategorija“ trofėjų pridėjimo ekrane.\nPasirinkite mėgstamas piktogramas ir spalvas ir mėgaukitės tvarkymu!';

  @override
  String get categoryWork => 'Darbas';

  @override
  String get categoryPrivate => 'Privatus';

  @override
  String get skip => 'Pristabdyti';

  @override
  String get next => 'Pradėti';

  @override
  String get appPromoOpenError => 'Nepavyko atidaryti parduotuvės puslapio.';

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
  String get notificationFinishedTitle => 'Paprastas susikaupimo laikmatis';

  @override
  String get notificationFinishedToBreakBody => 'Padarykime pertrauką.';

  @override
  String get notificationFinishedToFocusBody =>
      'Pradėkime kitą susikaupimo sesiją.';

  @override
  String get appTitle => 'Paprastas susikaupimo laikmatis';
}
