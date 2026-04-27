// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get menuHowToUse => 'Cách sử dụng';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Ứng dụng được đề xuất';

  @override
  String get cancel => 'Hủy bỏ';

  @override
  String get howToUse1Title => '1. Thêm thành tích';

  @override
  String get howToUse1Desc =>
      'Ghi lại những gì bạn đã đạt được hoặc điều khiến bạn hài lòng bằng cách sử dụng nút \'+\' ở dưới cùng bên phải của màn hình trên cùng.\nBạn có thể chọn tiêu đề, ngày tháng, bản ghi nhớ cũng như ảnh cũng như màu sắc và hình dạng của chiếc cúp.';

  @override
  String get howToUse2Title => '2. Sắp xếp lại cúp';

  @override
  String get howToUse2Desc =>
      'Bạn có thể di chuyển các danh hiệu trưng bày trên kệ tới bất kỳ vị trí nào bằng cách “nhấn và kéo” chúng.\nBạn cũng có thể sắp xếp tất cả chúng cùng một lúc từ \'Sắp xếp\' ở phía trên bên phải màn hình.';

  @override
  String get howToUse3Title => '3. Chia sẻ trên SNS';

  @override
  String get howToUse3Desc =>
      'Nhấn vào chiếc cúp được trang trí để mở màn hình chi tiết và chia sẻ nó trên 𝕏 (trước đây là Twitter), LINE, v.v.\nBạn cũng có thể lưu và chia sẻ toàn bộ kệ dưới dạng hình ảnh từ biểu tượng camera ở phía trên bên phải màn hình trên cùng.';

  @override
  String get howToUse4Title => '4. Tùy chỉnh danh mục';

  @override
  String get howToUse4Desc =>
      'Bạn có thể tạo các danh mục ban đầu của riêng mình từ nút \'Chỉnh sửa\' trong \'Danh mục\' trên màn hình thêm cúp.\nChọn biểu tượng và màu sắc yêu thích của bạn và tận hưởng việc sắp xếp!';

  @override
  String get categoryWork => 'Công việc';

  @override
  String get categoryPrivate => 'Riêng tư';

  @override
  String get skip => 'Tạm dừng';

  @override
  String get next => 'Bắt đầu';

  @override
  String get appPromoOpenError => 'Không thể mở trang cửa hàng.';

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
  String get notificationFinishedTitle => 'Hẹn giờ tập trung đơn giản';

  @override
  String get notificationFinishedToBreakBody => 'Hãy nghỉ ngơi một chút.';

  @override
  String get notificationFinishedToFocusBody =>
      'Hãy bắt đầu phiên tập trung tiếp theo.';

  @override
  String get appTitle => 'Hẹn giờ tập trung đơn giản';
}
