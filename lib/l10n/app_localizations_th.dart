// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get menuHowToUse => 'วิธีใช้';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'แอพที่แนะนำ';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get howToUse1Title => '1. เพิ่มความสำเร็จ';

  @override
  String get howToUse1Desc =>
      'บันทึกสิ่งที่คุณประสบความสำเร็จหรืออะไรที่ทำให้คุณมีความสุขโดยใช้ปุ่ม \'+\' ที่ด้านล่างขวาของหน้าจอด้านบน\nคุณสามารถเลือกชื่อ วันที่ บันทึก รวมถึงรูปถ่าย ตลอดจนสีและรูปร่างของถ้วยรางวัลได้';

  @override
  String get howToUse2Title => '2. จัดเรียงถ้วยรางวัลใหม่';

  @override
  String get howToUse2Desc =>
      'คุณสามารถย้ายถ้วยรางวัลที่แสดงบนชั้นวางไปยังตำแหน่งใดก็ได้โดย \'กดค้างไว้\' และ \'ลาก\' ถ้วยรางวัลเหล่านั้น\nคุณยังสามารถจัดเรียงทั้งหมดพร้อมกันได้จาก \"จัดเรียง\" ที่มุมขวาบนของหน้าจอ';

  @override
  String get howToUse3Title => '3. แชร์บน SNS';

  @override
  String get howToUse3Desc =>
      'แตะถ้วยรางวัลที่ตกแต่งแล้วเพื่อเปิดหน้าจอรายละเอียดและแชร์บน 𝕏 (เดิมคือ Twitter), LINE ฯลฯ\nคุณยังสามารถบันทึกและแชร์ชั้นวางทั้งหมดเป็นรูปภาพได้จากไอคอนกล้องที่มุมขวาบนของหน้าจอด้านบน';

  @override
  String get howToUse4Title => '4. ปรับแต่งหมวดหมู่';

  @override
  String get howToUse4Desc =>
      'คุณสามารถสร้างหมวดหมู่ดั้งเดิมของคุณเองได้จากปุ่ม \'แก้ไข\' ใน \'หมวดหมู่\' บนหน้าจอเพิ่มถ้วยรางวัล\nเลือกไอคอนและสีที่คุณชื่นชอบแล้วสนุกกับการจัดระเบียบ!';

  @override
  String get categoryWork => 'งาน';

  @override
  String get categoryPrivate => 'ส่วนตัว';

  @override
  String get skip => 'หยุดชั่วคราว';

  @override
  String get next => 'เริ่ม';

  @override
  String get appPromoOpenError => 'ไม่สามารถเปิดหน้าร้านได้';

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
  String get notificationFinishedTitle => 'ตัวจับเวลาโฟกัสแบบเรียบง่าย';

  @override
  String get notificationFinishedToBreakBody => 'พักสักครู่กันเถอะ';

  @override
  String get notificationFinishedToFocusBody => 'มาเริ่มช่วงโฟกัสถัดไปกันเถอะ';

  @override
  String get appTitle => 'ตัวจับเวลาโฟกัสแบบเรียบง่าย';
}
