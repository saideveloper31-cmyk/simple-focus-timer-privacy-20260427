// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get menuHowToUse => 'نحوه استفاده';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'برنامه‌های پیشنهادی';

  @override
  String get cancel => 'لغو کنید';

  @override
  String get howToUse1Title => '1. یک دستاورد اضافه کنید';

  @override
  String get howToUse1Desc =>
      'با استفاده از دکمه \'+\' در سمت راست پایین صفحه بالا، آنچه را که به دست آورده اید یا آنچه شما را خوشحال کرده است، ضبط کنید.\nشما می توانید عنوان، تاریخ، یادداشت و همچنین یک عکس و رنگ و شکل جایزه را انتخاب کنید.';

  @override
  String get howToUse2Title => '2. مرتب سازی مجدد غنائم';

  @override
  String get howToUse2Desc =>
      'می توانید غنائم نمایش داده شده در قفسه را با \"فشار طولانی\" و \"کشیدن\" آنها به هر موقعیتی منتقل کنید.\nهمچنین می‌توانید همه آنها را به یکباره از «مرتب‌سازی» در سمت راست بالای صفحه مرتب کنید.';

  @override
  String get howToUse3Title => '۳. اشتراک‌گذاری در شبکه‌های اجتماعی';

  @override
  String get howToUse3Desc =>
      'روی یک جایزه تزئین شده ضربه بزنید تا صفحه جزئیات باز شود و آن را در 𝕏 (تویتر سابق)، LINE و غیره به اشتراک بگذارید.\nهمچنین می‌توانید کل قفسه را به‌عنوان تصویر از نماد دوربین در سمت راست بالای صفحه‌نمایش ذخیره کرده و به اشتراک بگذارید.';

  @override
  String get howToUse4Title => '4. دسته ها را سفارشی کنید';

  @override
  String get howToUse4Desc =>
      'می‌توانید دسته‌های اصلی خود را از دکمه «ویرایش» در «دسته» در صفحه افزودن جایزه ایجاد کنید.\nنمادها و رنگ های مورد علاقه خود را انتخاب کنید و از سازماندهی لذت ببرید!';

  @override
  String get categoryWork => 'کار کنید';

  @override
  String get categoryPrivate => 'خصوصی';

  @override
  String get skip => 'مکث';

  @override
  String get next => 'شروع';

  @override
  String get appPromoOpenError => 'صفحه فروشگاه باز نشد.';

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
  String get notificationFinishedTitle => 'تایمر تمرکز ساده';

  @override
  String get notificationFinishedToBreakBody => 'بیایید کمی استراحت کنیم.';

  @override
  String get notificationFinishedToFocusBody =>
      'بیایید جلسه تمرکز بعدی را شروع کنیم.';

  @override
  String get appTitle => 'تایمر تمرکز ساده';
}
