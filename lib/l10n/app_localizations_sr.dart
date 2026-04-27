// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get menuHowToUse => 'Како користити';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Препоручене апликације';

  @override
  String get cancel => 'Откажи';

  @override
  String get howToUse1Title => '1. Додајте достигнуће';

  @override
  String get howToUse1Desc =>
      'Забележите шта сте постигли или шта вас је учинило срећним користећи дугме \'+\' у доњем десном углу горњег екрана.\nМожете одабрати наслов, датум, белешку, као и фотографију и боју и облик трофеја.';

  @override
  String get howToUse2Title => '2. Преуредите трофеје';

  @override
  String get howToUse2Desc =>
      'Можете да померите трофеје приказане на полици на било коју позицију тако што ћете их „дугим притиском“ и „превлачењем“.\nТакође можете их све сортирати одједном из „Сортирај“ у горњем десном углу екрана.';

  @override
  String get howToUse3Title => '3. Подели на СНС';

  @override
  String get howToUse3Desc =>
      'Додирните украшени трофеј да бисте отворили екран са детаљима и поделили га на 𝕏 (раније Твиттер), ЛИНЕ итд.\nТакође можете да сачувате и делите целу полицу као слику са иконе камере у горњем десном углу горњег екрана.';

  @override
  String get howToUse4Title => '4. Прилагодите категорије';

  @override
  String get howToUse4Desc =>
      'Можете креирати сопствене оригиналне категорије помоћу дугмета \'Измени\' у \'Категорији\' на екрану за додавање трофеја.\nИзаберите своје омиљене иконе и боје и уживајте у организовању!';

  @override
  String get categoryWork => 'Рад';

  @override
  String get categoryPrivate => 'Приватно';

  @override
  String get skip => 'Паузирај';

  @override
  String get next => 'Покрени';

  @override
  String get appPromoOpenError => 'Није могуће отворити страницу продавнице.';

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
  String get notificationFinishedTitle => 'Једноставан тајмер фокуса';

  @override
  String get notificationFinishedToBreakBody => 'Хајде да направимо паузу.';

  @override
  String get notificationFinishedToFocusBody =>
      'Хајде да започнемо следећу фокус сесију.';

  @override
  String get appTitle => 'Једноставан тајмер фокуса';
}
