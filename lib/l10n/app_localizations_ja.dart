// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get menuHowToUse => '使い方';

  @override
  String get menuSettings => '設定';

  @override
  String get menuRecommendedApps => 'おすすめアプリ';

  @override
  String get cancel => 'キャンセル';

  @override
  String get howToUse1Title => '1. 集中モードを選ぶ';

  @override
  String get howToUse1Desc =>
      'タイマー上部の切替で「仕事（集中）」と「プライベート（休憩）」を選択します。\n選択したモードに応じて時間が自動で設定されます。';

  @override
  String get howToUse2Title => '2. タイマーを開始する';

  @override
  String get howToUse2Desc =>
      '再生ボタンを押すとカウントダウンが始まります。\n進捗バーで現在のセッション進行を確認できます。';

  @override
  String get howToUse3Title => '3. 一時停止・再開する';

  @override
  String get howToUse3Desc =>
      '途中で中断したいときは一時停止し、再度押して再開できます。\n短い離席や割り込みにも柔軟に対応できます。';

  @override
  String get howToUse4Title => '4. リセットして次セットへ';

  @override
  String get howToUse4Desc =>
      'リセットボタンで現在モードを初期時間に戻せます。\n1セット終了後はモードを切り替えて集中と休憩を繰り返しましょう。';

  @override
  String get categoryWork => '仕事';

  @override
  String get categoryPrivate => 'プライベート';

  @override
  String get skip => '中断';

  @override
  String get next => '開始';

  @override
  String get appPromoOpenError => 'ストアのページを開けませんでした。';

  @override
  String get screenshotCatchcopy => '集中と休憩を、ひとつのタイマーでシンプルに。';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsPreset255 => '25 / 5';

  @override
  String get settingsPreset5010 => '50 / 10';

  @override
  String get settingsPreset153 => '15 / 3';

  @override
  String settingsFocusMinutes(int minutes) {
    return '集中時間: $minutes分';
  }

  @override
  String settingsBreakMinutes(int minutes) {
    return '休憩時間: $minutes分';
  }

  @override
  String get settingsEnableNotifications => '通知を有効化';

  @override
  String get settingsEnableBackground => 'バックグラウンド継続';

  @override
  String get settingsEnableAmbientSound => '環境音';

  @override
  String get settingsHourglassAppearance => '砂時計の見た目';

  @override
  String get settingsHourglassClassic => 'クラシック';

  @override
  String get settingsHourglassModern => 'モダン';

  @override
  String get settingsTimerAppearance => 'タイマーの見た目';

  @override
  String get settingsTimerDigital => 'デジタル';

  @override
  String get settingsTimerRing => 'リング';

  @override
  String get notificationRunningFocusTitle => '集中中';

  @override
  String get notificationRunningBreakTitle => '休憩中';

  @override
  String notificationRunningBody(String time) {
    return '残り $time';
  }

  @override
  String get notificationFinishedTitle => 'シンプル集中タイマー';

  @override
  String get notificationFinishedToBreakBody => '休憩を始めましょう。';

  @override
  String get notificationFinishedToFocusBody => '次の集中を始めましょう。';

  @override
  String get appTitle => 'シンプル集中タイマー';
}
