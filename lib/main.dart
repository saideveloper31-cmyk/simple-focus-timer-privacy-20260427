import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'core/ads/ad_setup.dart';
import 'core/app/app_widget.dart';
import 'core/services/timer_notification_service.dart';

/// 統合テスト等が `package:daily_focus_timer/main.dart` 経由で [MyApp] を参照できるようにする
export 'core/app/app_widget.dart' show MyApp;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await TimerNotificationService.instance.initialize();

  if (!AdSetup.isUiTest) {
    await MobileAds.instance.initialize();
  }

  runApp(const ProviderScope(child: MyApp()));
}
