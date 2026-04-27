// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Macedonian (`mk`).
class AppLocalizationsMk extends AppLocalizations {
  AppLocalizationsMk([String locale = 'mk']) : super(locale);

  @override
  String get menuHowToUse => 'Како да се користи';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Препорачани апликации';

  @override
  String get cancel => 'Откажи';

  @override
  String get howToUse1Title => '1. Додадете достигнување';

  @override
  String get howToUse1Desc =>
      'Снимете што сте постигнале или што ве направило среќни користејќи го копчето „+“ во долниот десен агол на горниот екран.\nМожете да изберете наслов, датум, белешка, како и фотографија и боја и облик на трофејот.';

  @override
  String get howToUse2Title => '2. Преуредете ги трофеите';

  @override
  String get howToUse2Desc =>
      'Можете да ги преместите трофеите прикажани на полицата на која било позиција со „долго притискање“ и „влечење“.\nМожете исто така да ги сортирате сите одеднаш од „Сортирај“ во горниот десен агол на екранот.';

  @override
  String get howToUse3Title => '3. Споделете на SNS';

  @override
  String get howToUse3Desc =>
      'Допрете украсен трофеј за да го отворите екранот со детали и да го споделите на 𝕏 (порано Twitter), LINE, итн.\nМожете исто така да ја зачувате и споделувате целата полица како слика од иконата на камерата во горниот десен агол на горниот екран.';

  @override
  String get howToUse4Title => '4. Прилагодете ги категориите';

  @override
  String get howToUse4Desc =>
      'Можете да креирате свои оригинални категории од копчето „Уреди“ во „Категорија“ на екранот за додавање трофеј.\nИзберете ги вашите омилени икони и бои и уживајте во организирањето!';

  @override
  String get categoryWork => 'Работа';

  @override
  String get categoryPrivate => 'Приватен';

  @override
  String get skip => 'Пауза';

  @override
  String get next => 'Почни';

  @override
  String get appPromoOpenError =>
      'Не може да се отвори страницата за продавница.';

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
  String get notificationFinishedTitle => 'Едноставен тајмер за фокус';

  @override
  String get notificationFinishedToBreakBody => 'Да направиме кратка пауза.';

  @override
  String get notificationFinishedToFocusBody =>
      'Да ја започнеме следната сесија за фокус.';

  @override
  String get appTitle => 'Едноставен тајмер за фокус';
}
