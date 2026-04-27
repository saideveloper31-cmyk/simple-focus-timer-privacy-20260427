// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kazakh (`kk`).
class AppLocalizationsKk extends AppLocalizations {
  AppLocalizationsKk([String locale = 'kk']) : super(locale);

  @override
  String get menuHowToUse => 'Қалай пайдалануға болады';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Ұсынылатын қолданбалар';

  @override
  String get cancel => 'Болдырмау';

  @override
  String get howToUse1Title => '1. Жетістікті қосыңыз';

  @override
  String get howToUse1Desc =>
      'Жоғарғы экранның төменгі оң жағындағы \'+\' түймесін пайдаланып, қол жеткізген нәрселеріңізді немесе сізді қуантқан нәрсені жазып алыңыз.\nТрофейдің тақырыбын, күнін, жадынамасын, сонымен қатар фотосуретті және түсі мен пішінін таңдауға болады.';

  @override
  String get howToUse2Title => '2. Трофейлерді қайта реттеңіз';

  @override
  String get howToUse2Desc =>
      'Сөреде көрсетілген жүлделерді «ұзақ басып» және «сүйреп апару» арқылы кез келген орынға жылжытуға болады.\nЭкранның жоғарғы оң жағындағы \"Сұрыптау\" арқылы олардың барлығын бірден сұрыптауға болады.';

  @override
  String get howToUse3Title => '3. SNS арқылы бөлісіңіз';

  @override
  String get howToUse3Desc =>
      'Мәліметтер экранын ашу және оны 𝕏 (бұрынғы Twitter), LINE және т.б. бөлісу үшін безендірілген кубокты түртіңіз.\nСондай-ақ, жоғарғы экранның жоғарғы оң жағындағы камера белгішесі арқылы бүкіл сөрені сурет ретінде сақтауға және ортақ пайдалануға болады.';

  @override
  String get howToUse4Title => '4. Санаттарды теңшеу';

  @override
  String get howToUse4Desc =>
      'Трофей қосу экранындағы \"Санат\" ішіндегі \"Өңдеу\" түймешігінен өзіңіздің түпнұсқа санаттарыңызды жасауға болады.\nТаңдаулы белгішелер мен түстерді таңдап, ұйымдастырудан ләззат алыңыз!';

  @override
  String get categoryWork => 'Жұмыс';

  @override
  String get categoryPrivate => 'Жеке';

  @override
  String get skip => 'Үзіліс';

  @override
  String get next => 'Бастау';

  @override
  String get appPromoOpenError => 'Дүкен бетін ашу мүмкін болмады.';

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
  String get notificationFinishedTitle => 'Қарапайым фокус таймері';

  @override
  String get notificationFinishedToBreakBody => 'Кішкене үзіліс жасайық.';

  @override
  String get notificationFinishedToFocusBody =>
      'Келесі фокус сессиясын бастайық.';

  @override
  String get appTitle => 'Қарапайым фокус таймері';
}
