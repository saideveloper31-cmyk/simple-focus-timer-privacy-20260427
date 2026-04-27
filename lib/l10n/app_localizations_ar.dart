// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get menuHowToUse => 'كيفية الاستخدام';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'التطبيقات الموصى بها';

  @override
  String get cancel => 'يلغي';

  @override
  String get howToUse1Title => '1. أضف إنجازًا';

  @override
  String get howToUse1Desc =>
      'قم بتسجيل ما حققته أو ما جعلك سعيدًا باستخدام الزر \"+\" الموجود في أسفل يمين الشاشة العلوية.\nيمكنك اختيار العنوان والتاريخ والمذكرة وكذلك الصورة ولون وشكل الكأس.';

  @override
  String get howToUse2Title => '2. إعادة ترتيب الجوائز';

  @override
  String get howToUse2Desc =>
      'يمكنك نقل الجوائز المعروضة على الرف إلى أي موضع عن طريق \"الضغط عليها لفترة طويلة\" و\"سحبها\".\nيمكنك أيضًا فرزها جميعًا مرة واحدة من \"الفرز\" الموجود أعلى يمين الشاشة.';

  @override
  String get howToUse3Title => '3. شارك على SNS';

  @override
  String get howToUse3Desc =>
      'اضغط على كأس مزخرف لفتح شاشة التفاصيل ومشاركتها على 𝕏 (Twitter سابقًا)، LINE، وما إلى ذلك.\nيمكنك أيضًا حفظ الرف بأكمله ومشاركته كصورة من أيقونة الكاميرا الموجودة في أعلى يمين الشاشة العلوية.';

  @override
  String get howToUse4Title => '4. تخصيص الفئات';

  @override
  String get howToUse4Desc =>
      'يمكنك إنشاء فئاتك الأصلية من خلال زر \"تعديل\" في \"الفئة\" على شاشة إضافة الكأس.\nاختر الأيقونات والألوان المفضلة لديك واستمتع بالتنظيم!';

  @override
  String get categoryWork => 'عمل';

  @override
  String get categoryPrivate => 'خاص';

  @override
  String get skip => 'إيقاف مؤقت';

  @override
  String get next => 'ابدأ';

  @override
  String get appPromoOpenError => 'لا يمكن فتح صفحة المتجر.';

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
  String get notificationFinishedTitle => 'مؤقت تركيز بسيط';

  @override
  String get notificationFinishedToBreakBody => 'لنأخذ استراحة.';

  @override
  String get notificationFinishedToFocusBody => 'لنبدأ جلسة التركيز التالية.';

  @override
  String get appTitle => 'مؤقت تركيز بسيط';
}
