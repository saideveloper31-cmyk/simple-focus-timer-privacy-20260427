// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get menuHowToUse => 'Как да използвате';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Препоръчани приложения';

  @override
  String get cancel => 'Отказ';

  @override
  String get howToUse1Title => '1. Добавете постижение';

  @override
  String get howToUse1Desc =>
      'Запишете какво сте постигнали или какво ви е направило щастливи, като използвате бутона „+“ в долния десен ъгъл на горния екран.\nМожете да изберете заглавие, дата, бележка, както и снимка, както и цвета и формата на трофея.';

  @override
  String get howToUse2Title => '2. Пренаредете трофеите';

  @override
  String get howToUse2Desc =>
      'Можете да местите трофеите, показани на рафта, на всяка позиция, като ги „натискате продължително“ и ги „плъзгате“.\nМожете също да ги сортирате всички наведнъж от „Сортиране“ в горния десен ъгъл на екрана.';

  @override
  String get howToUse3Title => '3. Споделете в SNS';

  @override
  String get howToUse3Desc =>
      'Докоснете декориран трофей, за да отворите екрана с подробности и да го споделите в 𝕏 (по-рано Twitter), LINE и др.\nМожете също да запазите и споделите целия рафт като изображение от иконата на камера в горния десен ъгъл на горния екран.';

  @override
  String get howToUse4Title => '4. Персонализирайте категориите';

  @override
  String get howToUse4Desc =>
      'Можете да създадете свои собствени оригинални категории от бутона „Редактиране“ в „Категория“ на екрана за добавяне на трофей.\nИзберете любимите си икони и цветове и се насладете на организирането!';

  @override
  String get categoryWork => 'работа';

  @override
  String get categoryPrivate => 'Частно';

  @override
  String get skip => 'Пауза';

  @override
  String get next => 'Старт';

  @override
  String get appPromoOpenError =>
      'Страницата на магазина не можа да се отвори.';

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
  String get notificationFinishedTitle => 'Опростен таймер за фокус';

  @override
  String get notificationFinishedToBreakBody => 'Нека си вземем почивка.';

  @override
  String get notificationFinishedToFocusBody =>
      'Нека започнем следващата сесия за фокус.';

  @override
  String get appTitle => 'Опростен таймер за фокус';
}
