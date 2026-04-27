// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get menuHowToUse => 'Mod de utilizare';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Aplicații recomandate';

  @override
  String get cancel => 'Anulează';

  @override
  String get howToUse1Title => '1. Adaugă o realizare';

  @override
  String get howToUse1Desc =>
      'Înregistrează ce ai realizat sau ce te-a mulțumit folosind butonul „+” din partea dreaptă jos a ecranului de sus.\nPuteți alege titlul, data, nota, precum și o fotografie și culoarea și forma trofeului.';

  @override
  String get howToUse2Title => '2. Rearanjați trofeele';

  @override
  String get howToUse2Desc =>
      'Puteți muta trofeele afișate pe raft în orice poziție prin „presare lungă” și „tragere” a acestora.\nDe asemenea, le puteți sorta pe toate simultan din „Sortare” din partea dreaptă sus a ecranului.';

  @override
  String get howToUse3Title => '3. Distribuie pe SNS';

  @override
  String get howToUse3Desc =>
      'Atingeți un trofeu decorat pentru a deschide ecranul cu detalii și pentru a-l partaja pe „” (anterior Twitter), pe LINIE ETC.\nDe asemenea, puteți salva și partaja întregul raft ca imagine din pictograma camerei din partea dreaptă sus a ecranului de sus.';

  @override
  String get howToUse4Title => '4. Personalizați categoriile';

  @override
  String get howToUse4Desc =>
      'Îți poți crea propriile categorii originale din butonul „Editează” din „Categorie” de pe ecranul de adăugare a trofeului.\nAlegeți pictogramele și culorile preferate și bucurați-vă de organizare!';

  @override
  String get categoryWork => 'Muncă';

  @override
  String get categoryPrivate => 'Privat';

  @override
  String get skip => 'Pauză';

  @override
  String get next => 'Pornește';

  @override
  String get appPromoOpenError => 'Pagina magazinului nu a putut fi deschisă.';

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
  String get notificationFinishedTitle => 'Cronometru simplu de concentrare';

  @override
  String get notificationFinishedToBreakBody => 'Hai să luăm o pauză.';

  @override
  String get notificationFinishedToFocusBody =>
      'Hai să începem următoarea sesiune de concentrare.';

  @override
  String get appTitle => 'Cronometru simplu de concentrare';
}
