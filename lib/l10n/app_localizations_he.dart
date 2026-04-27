// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get menuHowToUse => 'כיצד להשתמש';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'אפליקציות מומלצות';

  @override
  String get cancel => 'לְבַטֵל';

  @override
  String get howToUse1Title => '1. הוסף הישג';

  @override
  String get howToUse1Desc =>
      'הקלט מה השגת או מה שימח אותך באמצעות כפתור \'+\' בפינה השמאלית התחתונה של המסך העליון.\nאתה יכול לבחור את הכותרת, התאריך, התזכיר, כמו גם תמונה ואת הצבע והצורה של הגביע.';

  @override
  String get howToUse2Title => '2. סידור גביעים מחדש';

  @override
  String get howToUse2Desc =>
      'אתה יכול להעביר גביעים המוצגים על המדף לכל מיקום על ידי \'לחיצה ארוכה\' ו\'גרירה\' שלהם.\nאתה יכול גם למיין את כולם בבת אחת מ\'מיין\' בפינה השמאלית העליונה של המסך.';

  @override
  String get howToUse3Title => '3. שתפו ב-SNS';

  @override
  String get howToUse3Desc =>
      'הקש על גביע מעוטר כדי לפתוח את מסך הפרטים ולשתף אותו ב- 𝕏 (לשעבר טוויטר), LINE וכו\'.\nניתן גם לשמור ולשתף את כל המדף כתמונה מסמל המצלמה בפינה השמאלית העליונה של המסך העליון.';

  @override
  String get howToUse4Title => '4. התאם אישית קטגוריות';

  @override
  String get howToUse4Desc =>
      'אתה יכול ליצור קטגוריות מקוריות משלך מהלחצן \'ערוך\' ב\'קטגוריה\' במסך הוספת הגביע.\nבחר את הסמלים והצבעים המועדפים עליך ותהנה מהארגון!';

  @override
  String get categoryWork => 'עֲבוֹדָה';

  @override
  String get categoryPrivate => 'פְּרָטִי';

  @override
  String get skip => 'השהה';

  @override
  String get next => 'התחל';

  @override
  String get appPromoOpenError => 'לא ניתן היה לפתוח את עמוד החנות.';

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
  String get notificationFinishedTitle => 'טיימר ריכוז פשוט';

  @override
  String get notificationFinishedToBreakBody => 'בואו ניקח הפסקה.';

  @override
  String get notificationFinishedToFocusBody => 'בואו נתחיל את סשן הריכוז הבא.';

  @override
  String get appTitle => 'טיימר ריכוז פשוט';
}
