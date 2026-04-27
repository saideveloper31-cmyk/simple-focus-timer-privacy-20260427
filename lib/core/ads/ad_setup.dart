import 'dart:io';

import 'package:flutter/foundation.dart';

/// 広告IDの一元管理クラス
class AdSetup {
  const AdSetup._();

  static final DateTime _appLaunchAt = DateTime.now();
  static const Duration _fullScreenAdInitialDelay = Duration(seconds: 30);

  /// true: Google提供のテストIDを使用 / false: 下記の本番IDを使用
  ///
  /// Debug/Profile はテスト広告、Release は本番広告を自動選択する。
  static bool get isTest => !kReleaseMode;

  /// スクリーンショット自動撮影モードかどうか
  ///
  /// `--dart-define=IS_UI_TEST=true` の時に true になります。
  /// テスト時は広告ロードを止めるために使います。
  static const bool isUiTest = String.fromEnvironment('IS_UI_TEST') == 'true';
  static const bool showScreenshotCatchcopy =
      String.fromEnvironment('SHOW_SCREENSHOT_CATCHCOPY') == 'true';
  static const bool enableDebugLogs = bool.fromEnvironment(
    'ADS_DEBUG_LOG',
    defaultValue: false,
  );

  static bool get canShowFullScreenAd {
    final elapsed = DateTime.now().difference(_appLaunchAt);
    return elapsed >= _fullScreenAdInitialDelay;
  }

  static void debugLog(String message) {
    if (!enableDebugLogs) {
      return;
    }
    // ignore: avoid_print
    print('[ADS] $message');
  }

  /// バナー広告ユニットID（AppBar直下の常設バナー）
  static String get bannerAdUnitId {
    if (isTest) {
      return Platform.isAndroid
          ? 'ca-app-pub-3940256099942544/9214589741'
          : 'ca-app-pub-3940256099942544/2435281174';
    }
    // TODO: 本番運用時は実際のAdMobバナーIDに置き換える
    return Platform.isAndroid
        ? 'ca-app-pub-xxxxxxxxxxxxxxxx/banner_android'
        : 'ca-app-pub-8853065265411043/2738094572';
  }

  /// リワード広告ユニットID（視聴完了で報酬付与）
  static String get rewardedAdUnitId {
    if (isTest) {
      return Platform.isAndroid
          ? 'ca-app-pub-3940256099942544/5224354917'
          : 'ca-app-pub-3940256099942544/1712485313';
    }
    // TODO: 本番運用時は実際のAdMobリワードIDに置き換える
    return Platform.isAndroid
        ? 'ca-app-pub-xxxxxxxxxxxxxxxx/rewarded_android'
        : 'ca-app-pub-xxxxxxxxxxxxxxxx/rewarded_ios';
  }
}
