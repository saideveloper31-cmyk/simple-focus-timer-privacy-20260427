// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Basque (`eu`).
class AppLocalizationsEu extends AppLocalizations {
  AppLocalizationsEu([String locale = 'eu']) : super(locale);

  @override
  String get menuHowToUse => 'Nola erabili';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Gomendatutako aplikazioak';

  @override
  String get cancel => 'Utzi';

  @override
  String get howToUse1Title => '1. Gehitu lorpen bat';

  @override
  String get howToUse1Desc =>
      'Grabatu zer lortu duzun edo zoriontsu egin zaituen \'+\' botoia erabiliz goiko pantailaren beheko eskuinaldean.\nIzenburua, data, memoria, argazki bat eta garaikurren kolorea eta forma aukeratu ditzakezu.';

  @override
  String get howToUse2Title => '2. Garaikurrak berrantolatu';

  @override
  String get howToUse2Desc =>
      'Apalategian bistaratzen diren garaikurrak edozein posiziotara eraman ditzakezu \'luze sakatuz\' eta \'arrastatuz\'.\nGuztiak aldi berean ordena ditzakezu pantailaren goiko eskuineko \'Ordenatu\'-tik.';

  @override
  String get howToUse3Title => '3. Partekatu SNSn';

  @override
  String get howToUse3Desc =>
      'Sakatu apaindutako garaikurra xehetasunen pantaila irekitzeko eta partekatzeko 𝕏 (lehen Twitter), LINE, etab.\nApalategi osoa irudi gisa gorde eta parteka dezakezu goiko pantailaren goiko eskuineko kameraren ikonotik.';

  @override
  String get howToUse4Title => '4. Pertsonalizatu kategoriak';

  @override
  String get howToUse4Desc =>
      'Zure jatorrizko kategoriak sor ditzakezu \"Editatu\" botoian \"Kategoria\" gehitzeko garaikurra pantailan.\nAukeratu zure ikono eta kolore gogokoenak eta gozatu antolatzen!';

  @override
  String get categoryWork => 'Lana';

  @override
  String get categoryPrivate => 'Pribatua';

  @override
  String get skip => 'Pausatu';

  @override
  String get next => 'Hasi';

  @override
  String get appPromoOpenError => 'Ezin izan da denda orria ireki.';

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
  String get notificationFinishedTitle => 'Foku kronometro sinplea';

  @override
  String get notificationFinishedToBreakBody =>
      'Har dezagun atseden txiki bat.';

  @override
  String get notificationFinishedToFocusBody =>
      'Has dezagun hurrengo foku saioa.';

  @override
  String get appTitle => 'Foku kronometro sinplea';
}
