// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get menuHowToUse => 'Как использовать';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Рекомендуемые приложения';

  @override
  String get cancel => 'Отмена';

  @override
  String get howToUse1Title => '1. Добавить достижение';

  @override
  String get howToUse1Desc =>
      'Запишите, чего вы достигли или что вас порадовало, используя кнопку «+» в правом нижнем углу верхнего экрана.\nВы можете выбрать название, дату, памятку, а также фотографию, цвет и форму трофея.';

  @override
  String get howToUse2Title => '2. Переставить трофеи';

  @override
  String get howToUse2Desc =>
      'Вы можете переместить трофеи, отображаемые на полке, в любое положение, «длительно нажимая» и «перетаскивая» их.\nВы также можете отсортировать их все сразу с помощью «Сортировать» в правом верхнем углу экрана.';

  @override
  String get howToUse3Title => '3. Поделиться в социальных сетях';

  @override
  String get howToUse3Desc =>
      'Коснитесь украшенного трофея, чтобы открыть экран подробностей и поделиться им в 𝕏 (ранее Twitter), LINE и т. д.\nВы также можете сохранить и поделиться всей полкой в виде изображения с помощью значка камеры в правом верхнем углу главного экрана.';

  @override
  String get howToUse4Title => '4. Настройте категории';

  @override
  String get howToUse4Desc =>
      'Вы можете создать свои собственные оригинальные категории, нажав кнопку «Изменить» в разделе «Категория» на экране добавления трофеев.\nВыберите свои любимые значки и цвета и наслаждайтесь организацией!';

  @override
  String get categoryWork => 'Работа';

  @override
  String get categoryPrivate => 'Частный';

  @override
  String get skip => 'Пауза';

  @override
  String get next => 'Начать';

  @override
  String get appPromoOpenError => 'Не удалось открыть страницу магазина.';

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
  String get notificationFinishedTitle => 'Простой таймер фокуса';

  @override
  String get notificationFinishedToBreakBody => 'Давайте сделаем перерыв.';

  @override
  String get notificationFinishedToFocusBody =>
      'Давайте начнем следующую сессию концентрации.';

  @override
  String get appTitle => 'Простой таймер фокуса';
}
