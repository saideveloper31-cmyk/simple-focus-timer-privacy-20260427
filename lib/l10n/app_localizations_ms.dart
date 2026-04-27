// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get menuHowToUse => 'Cara menggunakan';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Aplikasi Disyorkan';

  @override
  String get cancel => 'Batal';

  @override
  String get howToUse1Title => '1. Tambah pencapaian';

  @override
  String get howToUse1Desc =>
      'Rakam perkara yang anda capai atau perkara yang menggembirakan anda menggunakan butang \'+\' di bahagian bawah sebelah kanan skrin atas.\nAnda boleh memilih tajuk, tarikh, memo, serta gambar dan warna serta bentuk trofi.';

  @override
  String get howToUse2Title => '2. Susun semula piala';

  @override
  String get howToUse2Desc =>
      'Anda boleh memindahkan trofi yang dipaparkan di rak ke mana-mana kedudukan dengan \'menekan lama\' dan \'menyeret\'nya.\nAnda juga boleh mengisih kesemuanya sekali gus daripada \'Isih\' di bahagian atas sebelah kanan skrin.';

  @override
  String get howToUse3Title => '3. Kongsi di SNS';

  @override
  String get howToUse3Desc =>
      'Ketik trofi yang dihias untuk membuka skrin butiran dan kongsikannya di 𝕏 (dahulunya Twitter), LINE, dsb.\nAnda juga boleh menyimpan dan berkongsi keseluruhan rak sebagai imej daripada ikon kamera di bahagian atas sebelah kanan skrin atas.';

  @override
  String get howToUse4Title => '4. Sesuaikan kategori';

  @override
  String get howToUse4Desc =>
      'Anda boleh mencipta kategori asal anda sendiri daripada butang \'Edit\' dalam \'Kategori\' pada skrin tambah trofi.\nPilih ikon dan warna kegemaran anda dan nikmati penganjuran!';

  @override
  String get categoryWork => 'Kerja';

  @override
  String get categoryPrivate => 'Persendirian';

  @override
  String get skip => 'Jeda';

  @override
  String get next => 'Mula';

  @override
  String get appPromoOpenError => 'Halaman kedai tidak dapat dibuka.';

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
  String get notificationFinishedTitle => 'Pemasa Fokus Ringkas';

  @override
  String get notificationFinishedToBreakBody => 'Mari berehat sebentar.';

  @override
  String get notificationFinishedToFocusBody =>
      'Mari mulakan sesi fokus seterusnya.';

  @override
  String get appTitle => 'Pemasa Fokus Ringkas';
}
