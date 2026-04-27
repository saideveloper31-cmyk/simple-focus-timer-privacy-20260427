import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

// プロジェクト名変更後も壊れないよう、相対importで参照する。
import 'package:daily_focus_timer/main.dart' as app;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  const String deviceName = String.fromEnvironment(
    'DEVICE_NAME',
    defaultValue: 'UnknownDevice',
  );
  const String targetFastlaneLocale = String.fromEnvironment(
    'LOCALE',
    defaultValue: 'en-US',
  );

  String getAppLocale(String fastlaneLocale) {
    switch (fastlaneLocale) {
      case 'en-US':
        return 'en';
      case 'zh-Hans':
        return 'zh';
      case 'zh-Hant':
        return 'zh_TW';
      case 'de-DE':
        return 'de';
      case 'es-ES':
        return 'es';
      case 'pt-BR':
        return 'pt';
      case 'fr-FR':
        return 'fr';
      case 'tr-TR':
        return 'tr';
      case 'it-IT':
        return 'it';
      case 'pl-PL':
        return 'pl';
      case 'nl-NL':
        return 'nl';
      default:
        return fastlaneLocale;
    }
  }

  Future<void> pumpUntilFound(
    WidgetTester tester,
    Finder finder, {
    Duration timeout = const Duration(seconds: 5),
    Duration step = const Duration(milliseconds: 80),
  }) async {
    final end = DateTime.now().add(timeout);
    while (DateTime.now().isBefore(end)) {
      await tester.pump(step);
      if (finder.evaluate().isNotEmpty) {
        return;
      }
    }
    // 最後に一度だけ状態を見える化して落とす
    expect(finder, findsWidgets);
  }

  testWidgets('スクリーンショット撮影 - $targetFastlaneLocale', (tester) async {
    final localeStr = getAppLocale(targetFastlaneLocale);
    final parts = localeStr.split('_');
    final locale = parts.length > 1
        ? Locale(parts[0], parts[1])
        : Locale(parts[0]);

    await tester.pumpWidget(
      ProviderScope(
        child: app.MyApp(overrideLocale: locale),
      ),
    );
    // pumpAndSettle は環境により時間が伸びるので、必要なWidgetが出たら先へ進む
    await pumpUntilFound(tester, find.byType(LinearProgressIndicator));
    await pumpUntilFound(tester, find.byIcon(Icons.play_circle_fill_rounded));

    await binding.convertFlutterSurfaceToImage();
    await tester.pump(const Duration(milliseconds: 120));

    final prefix = '$targetFastlaneLocale/${deviceName}_';
    await binding.takeScreenshot('${prefix}01_home');

    // 2枚目: 使い方シート
    await tester.tap(find.byKey(const ValueKey('uiTestOpenHowToButton')));
    await tester.pumpAndSettle();
    await pumpUntilFound(tester, find.byKey(const ValueKey('howToSheet')));
    await binding.takeScreenshot('${prefix}02_how_to_use');
    await tester.tapAt(const Offset(20, 20)); // シート外タップで閉じる
    await tester.pumpAndSettle();

    // 3枚目: 設定シート
    await tester.tap(find.byKey(const ValueKey('uiTestOpenSettingsButton')));
    await tester.pumpAndSettle();
    await pumpUntilFound(tester, find.byKey(const ValueKey('settingsSheet')));
    await binding.takeScreenshot('${prefix}03_settings');
  });
}
