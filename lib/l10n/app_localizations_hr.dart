// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get menuHowToUse => 'Kako koristiti';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Preporučene aplikacije';

  @override
  String get cancel => 'Otkazati';

  @override
  String get howToUse1Title => '1. Dodajte postignuće';

  @override
  String get howToUse1Desc =>
      'Zabilježite što ste postigli ili što vas je usrećilo pomoću gumba \'+\' u donjem desnom kutu gornjeg zaslona.\nMožete odabrati naslov, datum, bilješku, kao i fotografiju te boju i oblik trofeja.';

  @override
  String get howToUse2Title => '2. Preuredite trofeje';

  @override
  String get howToUse2Desc =>
      'Trofeje prikazane na polici možete premjestiti na bilo koji položaj tako da ih \'dugo pritisnete\' i \'povučete\'.\nTakođer ih možete sortirati sve odjednom pomoću \'Sortiraj\' u gornjem desnom kutu zaslona.';

  @override
  String get howToUse3Title => '3. Podijelite na SNS-u';

  @override
  String get howToUse3Desc =>
      'Dodirnite ukrašeni trofej da otvorite zaslon s detaljima i podijelite ga na 𝕏 (bivši Twitter), LINE itd.\nTakođer možete spremiti i podijeliti cijelu policu kao sliku pomoću ikone kamere u gornjem desnom kutu gornjeg zaslona.';

  @override
  String get howToUse4Title => '4. Prilagodite kategorije';

  @override
  String get howToUse4Desc =>
      'Možete stvoriti vlastite izvorne kategorije pomoću gumba \'Uredi\' u \'Kategorija\' na zaslonu za dodavanje trofeja.\nOdaberite svoje omiljene ikone i boje i uživajte u organiziranju!';

  @override
  String get categoryWork => 'Raditi';

  @override
  String get categoryPrivate => 'Privatno';

  @override
  String get skip => 'Pauziraj';

  @override
  String get next => 'Pokreni';

  @override
  String get appPromoOpenError => 'Nije moguće otvoriti stranicu trgovine.';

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
  String get notificationFinishedTitle => 'Jednostavni fokus timer';

  @override
  String get notificationFinishedToBreakBody => 'Uzmimo kratku pauzu.';

  @override
  String get notificationFinishedToFocusBody =>
      'Pokrenimo sljedeću fokus sesiju.';

  @override
  String get appTitle => 'Jednostavni fokus timer';
}
