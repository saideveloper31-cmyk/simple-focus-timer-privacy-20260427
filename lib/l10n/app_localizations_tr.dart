// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get menuHowToUse => 'Nasıl kullanılır?';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Onerilen Uygulamalar';

  @override
  String get cancel => 'İptal';

  @override
  String get howToUse1Title => '1. Bir başarı ekleyin';

  @override
  String get howToUse1Desc =>
      'Üst ekranın sağ alt kısmındaki \'+\' düğmesini kullanarak neyi başardığınızı veya sizi neyin mutlu ettiğini kaydedin.\nKupanın başlığını, tarihini, notunu, fotoğrafını ve rengini ve şeklini seçebilirsiniz.';

  @override
  String get howToUse2Title => '2. Kupaları yeniden düzenleyin';

  @override
  String get howToUse2Desc =>
      'Rafta görüntülenen kupaları \'uzun basarak\' ve \'sürükleyerek\' herhangi bir konuma taşıyabilirsiniz.\nBunların hepsini ekranın sağ üst köşesindeki \'Sırala\' bölümünden de tek seferde sıralayabilirsiniz.';

  @override
  String get howToUse3Title => '3. SNS\'de paylaş';

  @override
  String get howToUse3Desc =>
      'Dekore edilmiş bir kupaya dokunarak ayrıntılar ekranını açın ve bu kupayı (eski adıyla Twitter), SATIR vb. yerlerde paylaşın.\nAyrıca, tüm rafı üst ekranın sağ üst köşesindeki kamera simgesinden görüntü olarak kaydedebilir ve paylaşabilirsiniz.';

  @override
  String get howToUse4Title => '4. Kategorileri özelleştirin';

  @override
  String get howToUse4Desc =>
      'Kupa ekle ekranında yer alan \'Kategori\' kısmındaki \'Düzenle\' butonundan kendi orijinal kategorilerinizi oluşturabilirsiniz.\nEn sevdiğiniz simgeleri ve renkleri seçin ve düzenlemenin keyfini çıkarın!';

  @override
  String get categoryWork => 'Çalışma';

  @override
  String get categoryPrivate => 'Özel';

  @override
  String get skip => 'Duraklat';

  @override
  String get next => 'Başlat';

  @override
  String get appPromoOpenError => 'Magaza sayfasi acilamadi.';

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
  String get notificationFinishedTitle => 'Basit Odak Zamanlayıcı';

  @override
  String get notificationFinishedToBreakBody => 'Hadi kısa bir mola verelim.';

  @override
  String get notificationFinishedToFocusBody =>
      'Hadi bir sonraki odak oturumunu başlatalım.';

  @override
  String get appTitle => 'Basit Odak Zamanlayıcı';
}
