// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get menuHowToUse => 'Hogyan kell használni';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Ajanlott alkalmazasok';

  @override
  String get cancel => 'Mégse';

  @override
  String get howToUse1Title => '1. Adjon hozzá egy kitüntetést';

  @override
  String get howToUse1Desc =>
      'A felső képernyő jobb alsó sarkában található „+” gomb segítségével rögzítse, mit ért el, vagy mi tett boldoggá.\nKiválaszthatja a trófea címét, dátumát, feljegyzését, valamint fényképét, színét és formáját.';

  @override
  String get howToUse2Title => '2. Rendezd át a trófeákat';

  @override
  String get howToUse2Desc =>
      'A polcon kihelyezett trófeákat tetszőleges pozícióba mozgathatja „hosszú lenyomással” és „húzással”.\nEgyszerre is rendezheti őket a képernyő jobb felső sarkában található „Rendezés” menüpontban.';

  @override
  String get howToUse3Title => '3. Oszd meg az SNS-en';

  @override
  String get howToUse3Desc =>
      'Koppintson egy díszített trófeára a részletek képernyőjének megnyitásához, és ossza meg a 𝕏 (korábban Twitter), LINE stb.\nA teljes polcot képként is mentheti és megoszthatja a felső képernyő jobb felső sarkában található kameraikon segítségével.';

  @override
  String get howToUse4Title => '4. A kategóriák testreszabása';

  @override
  String get howToUse4Desc =>
      'Létrehozhatja saját eredeti kategóriáit a trófea hozzáadása képernyőn található „Kategória” menü „Szerkesztés” gombjával.\nVálassza ki kedvenc ikonjait és színeit, és élvezze a rendszerezést!';

  @override
  String get categoryWork => 'Munka';

  @override
  String get categoryPrivate => 'Magán';

  @override
  String get skip => 'Szünet';

  @override
  String get next => 'Indítás';

  @override
  String get appPromoOpenError => 'Nem sikerult megnyitni az aruhaz oldalat.';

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
  String get notificationFinishedTitle => 'Egyszerű fókusz időzítő';

  @override
  String get notificationFinishedToBreakBody => 'Tartsunk egy kis szünetet.';

  @override
  String get notificationFinishedToFocusBody =>
      'Kezdjük el a következő fókusz szakaszt.';

  @override
  String get appTitle => 'Egyszerű fókusz időzítő';
}
