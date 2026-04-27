// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class AppLocalizationsUz extends AppLocalizations {
  AppLocalizationsUz([String locale = 'uz']) : super(locale);

  @override
  String get menuHowToUse => 'Qanday foydalanish kerak';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Tavsiya etilgan ilovalar';

  @override
  String get cancel => 'Bekor qilish';

  @override
  String get howToUse1Title => '1. Yutuq qo\'shing';

  @override
  String get howToUse1Desc =>
      'Yuqori ekranning pastki o\'ng tomonidagi \"+\" tugmasi yordamida erishgan narsalaringizni yoki sizni nima xursand qilganini yozib oling.\nSiz kubokning sarlavhasi, sanasi, eslatmasi, shuningdek fotosurati va rangi va shaklini tanlashingiz mumkin.';

  @override
  String get howToUse2Title => '2. Kuboklarni qayta tartiblash';

  @override
  String get howToUse2Desc =>
      'Siz javonda ko\'rsatilgan kuboklarni \"uzoq bosib\" va \"surash\" orqali istalgan joyga ko\'chirishingiz mumkin.\nSiz ularni bir vaqtning o\'zida ekranning yuqori o\'ng tomonidagi “Sartlash” orqali saralashingiz mumkin.';

  @override
  String get howToUse3Title => '3. SNS orqali ulashing';

  @override
  String get howToUse3Desc =>
      'Tafsilotlar ekranini ochish va uni 𝕏 (ilgari Twitter), LINE va hokazolarda baham ko‘rish uchun bezatilgan kubokni bosing.\nShuningdek, yuqori ekranning yuqori o‘ng tomonidagi kamera belgisidan butun javonni tasvir sifatida saqlashingiz va baham ko‘rishingiz mumkin.';

  @override
  String get howToUse4Title => '4. Kategoriyalarni moslashtiring';

  @override
  String get howToUse4Desc =>
      'Kubok qoʻshish ekranidagi “Kategoriya”dagi “Tahrirlash” tugmasidan oʻzingizning original toifalaringizni yaratishingiz mumkin.\nSevimli piktogramma va ranglaringizni tanlang va tartibga solishdan zavqlaning!';

  @override
  String get categoryWork => 'Ish';

  @override
  String get categoryPrivate => 'Shaxsiy';

  @override
  String get skip => 'Pauza';

  @override
  String get next => 'Boshlash';

  @override
  String get appPromoOpenError => 'Doʻkon sahifasini ochib boʻlmadi.';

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
  String get notificationFinishedTitle => 'Oddiy fokus taymeri';

  @override
  String get notificationFinishedToBreakBody =>
      'Keling, biroz tanaffus qilamiz.';

  @override
  String get notificationFinishedToFocusBody =>
      'Keyingi fokus sessiyasini boshlaymiz.';

  @override
  String get appTitle => 'Oddiy fokus taymeri';
}
