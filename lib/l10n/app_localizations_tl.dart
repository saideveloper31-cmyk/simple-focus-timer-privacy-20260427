// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tagalog (`tl`).
class AppLocalizationsTl extends AppLocalizations {
  AppLocalizationsTl([String locale = 'tl']) : super(locale);

  @override
  String get menuHowToUse => 'Paano gamitin';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Mga Inirerekomendang App';

  @override
  String get cancel => 'Kanselahin';

  @override
  String get howToUse1Title => '1. Magdagdag ng tagumpay';

  @override
  String get howToUse1Desc =>
      'Itala kung ano ang iyong nakamit o kung ano ang nakapagpasaya sa iyo gamit ang \'+\' na button sa kanang ibaba ng tuktok na screen.\nMaaari mong piliin ang pamagat, petsa, memo, pati na rin ang isang larawan at ang kulay at hugis ng tropeo.';

  @override
  String get howToUse2Title => '2. Muling ayusin ang mga tropeo';

  @override
  String get howToUse2Desc =>
      'Maaari mong ilipat ang mga tropeo na ipinapakita sa istante sa anumang posisyon sa pamamagitan ng \'pagpindot nang matagal\' at \'pag-drag\' sa kanila.\nMaaari mo ring pag-uri-uriin silang lahat nang sabay-sabay mula sa \'Pagbukud-bukurin\' sa kanang tuktok ng screen.';

  @override
  String get howToUse3Title => '3. Ibahagi sa SNS';

  @override
  String get howToUse3Desc =>
      'I-tap ang isang pinalamutian na tropeo upang buksan ang screen ng mga detalye at ibahagi ito sa 𝕏 (dating Twitter), LINE, atbp.\nMaaari mo ring i-save at ibahagi ang buong shelf bilang isang imahe mula sa icon ng camera sa kanang tuktok ng screen sa itaas.';

  @override
  String get howToUse4Title => '4. I-customize ang mga kategorya';

  @override
  String get howToUse4Desc =>
      'Maaari kang lumikha ng iyong sariling mga orihinal na kategorya mula sa pindutang \'I-edit\' sa \'Kategorya\' sa screen ng pagdaragdag ng tropeo.\nPiliin ang iyong mga paboritong icon at kulay at magsaya sa pag-aayos!';

  @override
  String get categoryWork => 'Trabaho';

  @override
  String get categoryPrivate => 'Pribado';

  @override
  String get skip => 'I-pause';

  @override
  String get next => 'Simulan';

  @override
  String get appPromoOpenError => 'Hindi mabuksan ang store page.';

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
  String get notificationFinishedTitle => 'Simpleng Focus Timer';

  @override
  String get notificationFinishedToBreakBody => 'Magpahinga muna tayo.';

  @override
  String get notificationFinishedToFocusBody =>
      'Simulan natin ang susunod na focus session.';

  @override
  String get appTitle => 'Simpleng Focus Timer';
}
