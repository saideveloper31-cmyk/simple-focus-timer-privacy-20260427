// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get menuHowToUse => 'استعمال کرنے کا طریقہ';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'تجویز کردہ ایپس';

  @override
  String get cancel => 'منسوخ کریں۔';

  @override
  String get howToUse1Title => '1. ایک کامیابی شامل کریں۔';

  @override
  String get howToUse1Desc =>
      'اوپری اسکرین کے نیچے دائیں جانب \'+\' بٹن کا استعمال کرتے ہوئے ریکارڈ کریں کہ آپ نے کیا حاصل کیا یا آپ کو کس چیز نے خوش کیا۔\nآپ عنوان، تاریخ، میمو کے ساتھ ساتھ ایک تصویر اور ٹرافی کا رنگ اور شکل بھی منتخب کر سکتے ہیں۔';

  @override
  String get howToUse2Title => '2. ٹرافیوں کو دوبارہ ترتیب دیں۔';

  @override
  String get howToUse2Desc =>
      'آپ شیلف پر دکھائی جانے والی ٹرافیوں کو \'لمبا دبانے\' اور \'گھسیٹ کر\' کسی بھی پوزیشن پر لے جا سکتے ہیں۔\nآپ اسکرین کے اوپری دائیں جانب \'Sort\' سے بھی ان سب کو ایک ساتھ ترتیب دے سکتے ہیں۔';

  @override
  String get howToUse3Title => '3. SNS پر اشتراک کریں۔';

  @override
  String get howToUse3Desc =>
      'تفصیلات کی اسکرین کھولنے کے لیے سجی ہوئی ٹرافی کو تھپتھپائیں اور اسے 𝕏 (سابقہ ٹویٹر)، لائن، وغیرہ پر شیئر کریں۔\nآپ اوپری اسکرین کے اوپری دائیں جانب کیمرے کے آئیکن سے پورے شیلف کو بطور تصویر محفوظ اور شیئر بھی کر سکتے ہیں۔';

  @override
  String get howToUse4Title => '4. زمرہ جات کو حسب ضرورت بنائیں';

  @override
  String get howToUse4Desc =>
      'آپ ایڈ ٹرافی اسکرین پر \'زمرہ\' میں \'ترمیم\' بٹن سے اپنی اصل کیٹیگریز بنا سکتے ہیں۔\nاپنے پسندیدہ شبیہیں اور رنگوں کا انتخاب کریں اور ترتیب دینے سے لطف اٹھائیں!';

  @override
  String get categoryWork => 'کام';

  @override
  String get categoryPrivate => 'نجی';

  @override
  String get skip => 'توقف عارضی';

  @override
  String get next => 'شروع کریں';

  @override
  String get appPromoOpenError => 'اسٹور صفحہ نہیں کھل سکا۔';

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
  String get notificationFinishedTitle => 'سادہ فوکس ٹائمر';

  @override
  String get notificationFinishedToBreakBody => 'آئیے تھوڑا وقفہ لیں۔';

  @override
  String get notificationFinishedToFocusBody =>
      'آئیے اگلا فوکس سیشن شروع کریں۔';

  @override
  String get appTitle => 'سادہ فوکس ٹائمر';
}
