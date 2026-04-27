// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get menuHowToUse => 'Як використовувати';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Рекомендовані застосунки';

  @override
  String get cancel => 'Скасувати';

  @override
  String get howToUse1Title => '1. Додайте досягнення';

  @override
  String get howToUse1Desc =>
      'Запишіть, чого ви досягли або що зробило вас щасливим, натиснувши кнопку «+» у нижньому правому куті верхнього екрана.\nВи можете вибрати назву, дату, пам \'ятку, а також фотографію, колір і форму трофея.';

  @override
  String get howToUse2Title => '2. Перестановка трофеїв';

  @override
  String get howToUse2Desc =>
      'Ви можете переміщувати трофеї, що відображаються на полиці, в будь-яке положення, «довго натискаючи» та «перетягуючи» їх.\nВи також можете відсортувати їх усі відразу в розділі \"Сортування\" у верхньому правому куті екрана.';

  @override
  String get howToUse3Title => '3. Поділитися в SNS';

  @override
  String get howToUse3Desc =>
      'Торкніться прикрашеного трофея, щоб відкрити екран подробиць і поділитися ним у Twitter, LINE тощо.\nВи також можете зберегти та поділитися всією полицею як зображенням зі значка камери у верхньому правому куті верхнього екрана.';

  @override
  String get howToUse4Title => '4. Налаштування категорій';

  @override
  String get howToUse4Desc =>
      'Ви можете створити власні оригінальні категорії за допомогою кнопки «Редагувати» в розділі «Категорія» на екрані додавання призу.\nВиберіть улюблені іконки та кольори та насолоджуйтеся організацією!';

  @override
  String get categoryWork => 'роботи';

  @override
  String get categoryPrivate => 'Приватні';

  @override
  String get skip => 'Пауза';

  @override
  String get next => 'Почати';

  @override
  String get appPromoOpenError => 'Не вдалося відкрити сторінку магазину.';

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
  String get notificationFinishedTitle => 'Простий таймер фокусу';

  @override
  String get notificationFinishedToBreakBody => 'Зробімо перерву.';

  @override
  String get notificationFinishedToFocusBody =>
      'Розпочнімо наступну сесію фокусу.';

  @override
  String get appTitle => 'Простий таймер фокусу';
}
