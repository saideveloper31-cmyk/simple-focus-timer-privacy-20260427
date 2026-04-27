// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get menuHowToUse => 'Cara menggunakan';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Aplikasi Rekomendasi';

  @override
  String get cancel => 'Batal';

  @override
  String get howToUse1Title => '1. Tambahkan pencapaian';

  @override
  String get howToUse1Desc =>
      'Catat pencapaian Anda menggunakan tombol \'+\' di kanan bawah layar beranda.\nAnda dapat memilih judul, tanggal, catatan, serta foto, warna, dan bentuk trofi.';

  @override
  String get howToUse2Title => '2. Atur ulang trofi';

  @override
  String get howToUse2Desc =>
      'Anda dapat memindahkan trofi di rak ke posisi mana pun dengan \'tekan lama\' dan \'seret\'.\nAnda juga dapat mengurutkan semuanya dari \'Urutkan\' di kanan atas layar.';

  @override
  String get howToUse3Title => '3. Bagikan ke SNS';

  @override
  String get howToUse3Desc =>
      'Ketuk trofi yang dihias untuk membuka layar detail dan bagikan di 𝕏, LINE, dll.\nAnda juga dapat menyimpan dan membagikan seluruh rak sebagai gambar dari ikon kamera.';

  @override
  String get howToUse4Title => '4. Sesuaikan kategori';

  @override
  String get howToUse4Desc =>
      'Anda dapat membuat kategori asli Anda sendiri dari tombol \'Edit\' di \'Kategori\' pada layar tambah trofi.\nPilih ikon dan warna favorit Anda!';

  @override
  String get categoryWork => 'Pekerjaan';

  @override
  String get categoryPrivate => 'Pribadi';

  @override
  String get skip => 'Jeda';

  @override
  String get next => 'Mulai';

  @override
  String get appPromoOpenError => 'Tidak dapat membuka halaman toko.';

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
  String get notificationFinishedTitle => 'Timer Fokus Sederhana';

  @override
  String get notificationFinishedToBreakBody => 'Mari kita istirahat sejenak.';

  @override
  String get notificationFinishedToFocusBody =>
      'Mari mulai sesi fokus berikutnya.';

  @override
  String get appTitle => 'Timer Fokus Sederhana';
}
