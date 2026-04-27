// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get menuHowToUse => '使用方法';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => '推荐应用';

  @override
  String get cancel => '取消';

  @override
  String get howToUse1Title => '1. 添加成就';

  @override
  String get howToUse1Desc =>
      '使用主屏幕右下角的 \'+\' 按钮记录您取得的成就或让您高兴的事情。\n您可以选择标题、日期、备注以及照片和奖杯的颜色与形状。';

  @override
  String get howToUse2Title => '2. 重新排列奖杯';

  @override
  String get howToUse2Desc =>
      '您可以通过“长按”并“拖动”来将架子上的奖杯移动到任何位置。\n您还可以通过屏幕右上角的“排序”一次性对它们进行排序。';

  @override
  String get howToUse3Title => '3. 分享到社交网络';

  @override
  String get howToUse3Desc =>
      '点击装饰好的奖杯打开详细信息屏幕，并将其分享到 𝕏（原Twitter）、LINE等。\n您还可以通过主屏幕右上角的相机图标将整个架子保存并分享为图像。';

  @override
  String get howToUse4Title => '4. 自定义类别';

  @override
  String get howToUse4Desc =>
      '您可以在添加奖杯屏幕上的“类别”中通过“编辑”按钮创建您自己的原创类别。\n选择您最喜欢的图标和颜色，享受整理的乐趣！';

  @override
  String get categoryWork => '工作';

  @override
  String get categoryPrivate => '私人';

  @override
  String get skip => '暂停';

  @override
  String get next => '开始';

  @override
  String get appPromoOpenError => '无法打开商店页面。';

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
  String get notificationFinishedTitle => '简约专注计时器';

  @override
  String get notificationFinishedToBreakBody => '休息一下吧。';

  @override
  String get notificationFinishedToFocusBody => '开始下一轮专注吧。';

  @override
  String get appTitle => '简约专注计时器';
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

  @override
  String get menuHowToUse => '使用方法';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => '推薦應用';

  @override
  String get cancel => '取消';

  @override
  String get howToUse1Title => '1. 添加成就';

  @override
  String get howToUse1Desc =>
      '使用主螢幕右下角的 \'+\' 按鈕記錄您取得的成就或讓您高興的事情。\n您可以選擇標題、日期、備註以及照片和獎杯的顏色與形狀。';

  @override
  String get howToUse2Title => '2. 重新排列獎杯';

  @override
  String get howToUse2Desc =>
      '您可以通過“長按”並“拖動”來將架子上的獎杯移動到任何位置。\n您還可以通過螢幕右上角的“排序”一次性對它們進行排序。';

  @override
  String get howToUse3Title => '3. 分享到社交網絡';

  @override
  String get howToUse3Desc =>
      '點擊裝飾好的獎杯打開詳細信息螢幕，並將其分享到 𝕏（原Twitter）、LINE等。\n您還可以通過主螢幕右上角的相機圖示將整個架子儲存並分享為圖像。';

  @override
  String get howToUse4Title => '4. 自定義類別';

  @override
  String get howToUse4Desc =>
      '您可以在添加獎杯螢幕上的“類別”中通過“編輯”按鈕創建您自己的原創類別。\n選擇您最喜歡的圖示和顏色，享受整理的樂趣！';

  @override
  String get categoryWork => '工作';

  @override
  String get categoryPrivate => '私人';

  @override
  String get skip => '暫停';

  @override
  String get next => '開始';

  @override
  String get appPromoOpenError => '無法開啟商店頁面。';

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
  String get notificationFinishedTitle => '簡約專注計時器';

  @override
  String get notificationFinishedToBreakBody => '來休息一下吧。';

  @override
  String get notificationFinishedToFocusBody => '開始下一輪專注吧。';

  @override
  String get appTitle => '簡約專注計時器';
}
