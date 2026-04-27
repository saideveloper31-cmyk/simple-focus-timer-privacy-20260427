// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get menuHowToUse => 'কিভাবে ব্যবহার করবেন';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'প্রস্তাবিত অ্যাপ';

  @override
  String get cancel => 'বাতিল করুন';

  @override
  String get howToUse1Title => '1. একটি অর্জন যোগ করুন';

  @override
  String get howToUse1Desc =>
      'উপরের স্ক্রিনের নীচে ডানদিকে \'+\' বোতামটি ব্যবহার করে আপনি কী অর্জন করেছেন বা কী আপনাকে খুশি করেছেন তা রেকর্ড করুন।\nআপনি শিরোনাম, তারিখ, মেমো, সেইসাথে একটি ফটো এবং ট্রফির রঙ এবং আকৃতি চয়ন করতে পারেন।';

  @override
  String get howToUse2Title => '2. ট্রফি পুনরায় সাজান';

  @override
  String get howToUse2Desc =>
      'আপনি শেল্ফে প্রদর্শিত ট্রফিগুলিকে \'দীর্ঘ-টিপে\' এবং \'টেনে\' এনে যেকোনো অবস্থানে নিয়ে যেতে পারেন।\nএছাড়াও আপনি পর্দার উপরের ডানদিকে \'বাছাই\' থেকে এগুলি একবারে সাজাতে পারেন৷';

  @override
  String get howToUse3Title => '3. SNS এ শেয়ার করুন';

  @override
  String get howToUse3Desc =>
      'বিশদ স্ক্রীন খুলতে একটি সজ্জিত ট্রফিতে আলতো চাপুন এবং এটি 𝕏 (পূর্বে Twitter), LINE, ইত্যাদিতে শেয়ার করুন।\nএছাড়াও আপনি উপরের স্ক্রিনের উপরের ডানদিকে থাকা ক্যামেরা আইকন থেকে সম্পূর্ণ শেল্ফটিকে একটি চিত্র হিসাবে সংরক্ষণ এবং ভাগ করতে পারেন৷';

  @override
  String get howToUse4Title => '4. বিভাগ কাস্টমাইজ করুন';

  @override
  String get howToUse4Desc =>
      'অ্যাড ট্রফি স্ক্রিনে \'ক্যাটাগরি\'-তে \'সম্পাদনা\' বোতাম থেকে আপনি আপনার নিজস্ব মূল বিভাগ তৈরি করতে পারেন।\nআপনার প্রিয় আইকন এবং রং চয়ন করুন এবং আয়োজন উপভোগ করুন!';

  @override
  String get categoryWork => 'কাজ';

  @override
  String get categoryPrivate => 'ব্যক্তিগত';

  @override
  String get skip => 'বিরতি';

  @override
  String get next => 'শুরু করুন';

  @override
  String get appPromoOpenError => 'স্টোর পৃষ্ঠা খোলা যায়নি।';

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
  String get notificationFinishedTitle => 'সহজ ফোকাস টাইমার';

  @override
  String get notificationFinishedToBreakBody => 'চলুন একটু বিরতি নেই।';

  @override
  String get notificationFinishedToFocusBody =>
      'চলুন পরের ফোকাস সেশন শুরু করি।';

  @override
  String get appTitle => 'সহজ ফোকাস টাইমার';
}
