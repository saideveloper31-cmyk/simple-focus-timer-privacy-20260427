import 'package:flutter/material.dart';

import '../../features/home/presentation/home_page.dart';
import '../../l10n/app_localizations.dart';
import '../theme/app_theme.dart';

/// スクリーンショット自動撮影時に `LOCALE` で固定するための環境変数
const String kScreenshotLocaleEnv = String.fromEnvironment(
  'LOCALE',
  defaultValue: '',
);

/// アプリ全体の MaterialApp シェル（ロケール解決・テーマのみ担当）
class MyApp extends StatelessWidget {
  const MyApp({super.key, this.overrideLocale});

  /// テストやスクショ撮影でロケールを上書きする場合に指定
  final Locale? overrideLocale;

  @override
  Widget build(BuildContext context) {
    final forcedLocale =
        kScreenshotLocaleEnv.isEmpty ? null : _parseLocale(kScreenshotLocaleEnv);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: overrideLocale ?? forcedLocale,
      localeResolutionCallback: (locale, supportedLocales) {
        if (locale == null) {
          return const Locale('en');
        }
        for (final supported in supportedLocales) {
          if (supported.languageCode == locale.languageCode &&
              (supported.countryCode == null ||
                  supported.countryCode == locale.countryCode)) {
            return supported;
          }
        }
        for (final supported in supportedLocales) {
          if (supported.languageCode == locale.languageCode) {
            return supported;
          }
        }
        return const Locale('en');
      },
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      themeMode: ThemeMode.system,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      home: const HomePage(),
    );
  }

  Locale _parseLocale(String localeText) {
    final normalized = localeText.replaceAll('-', '_');
    final parts = normalized.split('_');
    if (parts.length == 1) {
      return Locale(parts.first);
    }
    return Locale(parts.first, parts[1]);
  }
}
