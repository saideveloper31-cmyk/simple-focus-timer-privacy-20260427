// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get menuHowToUse => 'Kuinka käyttää';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Suositellut sovellukset';

  @override
  String get cancel => 'Peruuttaa';

  @override
  String get howToUse1Title => '1. Lisää saavutus';

  @override
  String get howToUse1Desc =>
      'Tallenna saavutuksesi tai mikä teki sinut onnelliseksi käyttämällä +-painiketta ylänäytön oikeassa alakulmassa.\nVoit valita palkinnon otsikon, päivämäärän, muistion sekä valokuvan sekä värin ja muodon.';

  @override
  String get howToUse2Title => '2. Järjestä palkinnot uudelleen';

  @override
  String get howToUse2Desc =>
      'Voit siirtää hyllyllä näkyviä palkintoja mihin tahansa asentoon painamalla niitä pitkään ja vetämällä niitä.\nVoit myös lajitella ne kaikki kerralla näytön oikeassa yläkulmassa olevasta Lajittele-kohdasta.';

  @override
  String get howToUse3Title => '3. Jaa SNS:ssä';

  @override
  String get howToUse3Desc =>
      'Napauta koristeltua pokaalia avataksesi tietoruudun ja jakaaksesi sen 𝕏 (entinen Twitter), LINE-palvelussa jne.\nVoit myös tallentaa ja jakaa koko hyllyn kuvana ylänäytön oikeassa yläkulmassa olevasta kamerakuvakkeesta.';

  @override
  String get howToUse4Title => '4. Muokkaa luokkia';

  @override
  String get howToUse4Desc =>
      'Voit luoda omia alkuperäisiä luokkiasi \"Muokkaa\"-painikkeella \'Category\'-kohdassa Lisää pokaali -näytössä.\nValitse suosikkikuvakkeet ja -värit ja nauti järjestämisestä!';

  @override
  String get categoryWork => 'Työ';

  @override
  String get categoryPrivate => 'Yksityinen';

  @override
  String get skip => 'Tauko';

  @override
  String get next => 'Aloita';

  @override
  String get appPromoOpenError => 'Kauppasivua ei voitu avata.';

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
  String get notificationFinishedTitle => 'Yksinkertainen keskittymisajastin';

  @override
  String get notificationFinishedToBreakBody => 'Pidetään tauko.';

  @override
  String get notificationFinishedToFocusBody =>
      'Aloitetaan seuraava keskittymisjakso.';

  @override
  String get appTitle => 'Yksinkertainen keskittymisajastin';
}
