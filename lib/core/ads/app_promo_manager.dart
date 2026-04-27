import 'dart:io';

import 'package:url_launcher/url_launcher.dart';

/// 自社アプリのクロスプロモーション用に、ストアの開発者ページを開く。
class AppPromoManager {
  AppPromoManager._();

  /// Google Play の開発者 ID（公開ストア URL `.../dev?id=` 用）
  static const String playDeveloperId = '7476363731126086384';

  /// App Store の開発者ページ（日本向けストア）
  static final Uri _iosDeveloperUri = Uri.parse(
    'https://apps.apple.com/jp/developer/yui-sakamoto/id1856050474',
  );

  static final Uri _androidDeveloperUri = Uri.parse(
    'https://play.google.com/store/apps/dev?id=$playDeveloperId',
  );

  /// OS に応じて開発者の全アプリ一覧（ストアページ）を外部ブラウザ／ストアアプリで開く。
  static Future<bool> openDeveloperAppsPage() async {
    final uri = Platform.isIOS ? _iosDeveloperUri : _androidDeveloperUri;
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      return launched;
    } on Exception {
      return false;
    }
  }
}
