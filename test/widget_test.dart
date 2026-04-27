import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:daily_focus_timer/l10n/app_localizations.dart';

void main() {
  testWidgets('英語ロケールで AppLocalizations が解決できる', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Builder(
          builder: (context) {
            final l10n = AppLocalizations.of(context)!;
            return Scaffold(
              body: Text(l10n.appTitle, key: const Key('title')),
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('title')), findsOneWidget);
    expect(find.text('Simple Focus Timer'), findsOneWidget);
  });
}
