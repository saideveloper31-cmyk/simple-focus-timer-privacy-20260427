import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:daily_focus_timer/core/ads/ad_setup.dart';
import 'package:daily_focus_timer/l10n/app_localizations.dart';
import 'package:daily_focus_timer/main.dart' as app;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('全対応言語でキャッチコピーが省略されない', (WidgetTester tester) async {
    // スマホ最小クラスを想定した幅で検証し、実運用に近い条件で途切れを検知する。
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(320, 690);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    for (final locale in AppLocalizations.supportedLocales) {
      await tester.pumpWidget(
        ProviderScope(child: app.MyApp(overrideLocale: locale)),
      );
      await tester.pumpAndSettle();

      final context = tester.element(find.byType(Scaffold));
      final l10n = AppLocalizations.of(context)!;
      final catchcopy = l10n.screenshotCatchcopy;
      final catchcopyFinder = find.text(catchcopy);
      if (AdSetup.showScreenshotCatchcopy) {
        expect(
          catchcopyFinder,
          findsOneWidget,
          reason: 'UIテスト時にキャッチコピー表示が見つかりません: $locale',
        );

        expect(
          tester
              .renderObject<RenderParagraph>(catchcopyFinder)
              .didExceedMaxLines,
          isFalse,
          reason: 'UIテスト時にキャッチコピーが省略されています: $locale / "$catchcopy"',
        );
      } else {
        expect(
          catchcopyFinder,
          findsNothing,
          reason: '通常起動ではキャッチコピーは非表示である必要があります: $locale',
        );
      }
    }
  });

  testWidgets('アラビア語ロケールでRTLと主要文言レイアウトが崩れない', (WidgetTester tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(320, 690);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const ProviderScope(child: app.MyApp(overrideLocale: Locale('ar'))),
    );
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(Scaffold));
    final l10n = AppLocalizations.of(context)!;
    expect(Directionality.of(context), TextDirection.rtl);

    final textsToCheck = <String>[
      if (AdSetup.showScreenshotCatchcopy) l10n.screenshotCatchcopy,
      l10n.categoryWork,
      l10n.categoryPrivate,
    ];

    for (final text in textsToCheck) {
      final finder = find.text(text);
      expect(finder, findsOneWidget, reason: '文言が表示されていません: "$text"');
      expect(
        tester.renderObject<RenderParagraph>(finder).didExceedMaxLines,
        isFalse,
        reason: 'アラビア語で文言が省略されています: "$text"',
      );
    }
  });

  testWidgets('アラビア語ロケールでDrawer内文言が表示崩れしない', (WidgetTester tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(320, 690);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const ProviderScope(child: app.MyApp(overrideLocale: Locale('ar'))),
    );
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(Scaffold));
    final l10n = AppLocalizations.of(context)!;

    tester.state<ScaffoldState>(find.byType(Scaffold)).openEndDrawer();
    await tester.pumpAndSettle();

    final drawerTexts = <String>[l10n.menuSettings, l10n.menuRecommendedApps];
    for (final text in drawerTexts) {
      final finder = find.text(text);
      expect(finder, findsOneWidget);
      expect(
        tester.renderObject<RenderParagraph>(finder).didExceedMaxLines,
        isFalse,
        reason: 'Drawer内文言が省略されています: "$text"',
      );
    }
  });

  testWidgets('アラビア語ロケールでタブレット幅でも主要文言が崩れない', (WidgetTester tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1024, 1366);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const ProviderScope(child: app.MyApp(overrideLocale: Locale('ar'))),
    );
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(Scaffold));
    final l10n = AppLocalizations.of(context)!;
    final textsToCheck = <String>[
      if (AdSetup.showScreenshotCatchcopy) l10n.screenshotCatchcopy,
      l10n.categoryWork,
      l10n.categoryPrivate,
    ];

    for (final text in textsToCheck) {
      final finder = find.text(text);
      expect(finder, findsOneWidget, reason: 'タブレット幅で文言が表示されていません: "$text"');
      expect(
        tester.renderObject<RenderParagraph>(finder).didExceedMaxLines,
        isFalse,
        reason: 'タブレット幅で文言が省略されています: "$text"',
      );
    }
  });

  testWidgets('設定シートで主要ラベルが表示される', (WidgetTester tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const ProviderScope(child: app.MyApp(overrideLocale: Locale('en'))),
    );
    await tester.pumpAndSettle();

    tester.state<ScaffoldState>(find.byType(Scaffold)).openEndDrawer();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    final labels = <String>[
      'Settings',
      'Enable notifications',
      'Keep running in background',
      'Ambient sound',
    ];
    for (final label in labels) {
      expect(find.text(label), findsOneWidget);
    }
  });

  testWidgets('アラビア語で設定シートの主要文言が崩れない', (WidgetTester tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(320, 690);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const ProviderScope(child: app.MyApp(overrideLocale: Locale('ar'))),
    );
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(Scaffold));
    final l10n = AppLocalizations.of(context)!;
    expect(Directionality.of(context), TextDirection.rtl);

    tester.state<ScaffoldState>(find.byType(Scaffold)).openEndDrawer();
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.menuSettings));
    await tester.pumpAndSettle();

    final settingsTexts = <String>[
      l10n.settingsTitle,
      l10n.settingsEnableNotifications,
      l10n.settingsEnableBackground,
      l10n.settingsEnableAmbientSound,
    ];

    for (final text in settingsTexts) {
      final finder = find.text(text);
      expect(finder, findsOneWidget, reason: '設定シート文言が表示されていません: "$text"');
      expect(
        tester.renderObject<RenderParagraph>(finder).didExceedMaxLines,
        isFalse,
        reason: '設定シート文言が省略されています: "$text"',
      );
    }
  });

  testWidgets('小画面でも設定シート最下部トグルまで到達して操作できる', (WidgetTester tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(320, 568);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const ProviderScope(child: app.MyApp(overrideLocale: Locale('en'))),
    );
    await tester.pumpAndSettle();

    tester.state<ScaffoldState>(find.byType(Scaffold)).openEndDrawer();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    final scrollableFinder = find.byType(Scrollable).last;
    final ambientFinder = find.text('Ambient sound');

    await tester.scrollUntilVisible(
      ambientFinder,
      120,
      scrollable: scrollableFinder,
    );
    await tester.pumpAndSettle();
    expect(ambientFinder, findsOneWidget);

    final switchFinder = find
        .ancestor(of: ambientFinder, matching: find.byType(SwitchListTile))
        .first;
    final tile = tester.widget<SwitchListTile>(switchFinder);
    expect(tile.onChanged, isNotNull);
    final thumbFinder = find.descendant(
      of: switchFinder,
      matching: find.byType(Switch),
    );
    await tester.tap(thumbFinder);
    await tester.pumpAndSettle();
    expect(ambientFinder, findsOneWidget);
  });

  testWidgets('設定シートにプリセット候補が表示される', (WidgetTester tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const ProviderScope(child: app.MyApp(overrideLocale: Locale('en'))),
    );
    await tester.pumpAndSettle();

    tester.state<ScaffoldState>(find.byType(Scaffold)).openEndDrawer();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Focus duration: 25 min'), findsOneWidget);
    expect(find.widgetWithText(ChoiceChip, '25 / 5'), findsOneWidget);
    expect(find.widgetWithText(ChoiceChip, '50 / 10'), findsOneWidget);
    expect(find.widgetWithText(ChoiceChip, '15 / 3'), findsOneWidget);

    await tester.drag(find.byType(BottomSheet), const Offset(0, 400));
    await tester.pumpAndSettle();
  });

  testWidgets('設定シートの3トグルが表示され操作可能', (WidgetTester tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(320, 690);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const ProviderScope(child: app.MyApp(overrideLocale: Locale('en'))),
    );
    await tester.pumpAndSettle();

    tester.state<ScaffoldState>(find.byType(Scaffold)).openEndDrawer();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    final listFinder = find.byType(Scrollable).last;
    final labels = <String>[
      'Enable notifications',
      'Keep running in background',
      'Ambient sound',
    ];

    for (final label in labels) {
      final labelFinder = find.text(label);
      await tester.scrollUntilVisible(labelFinder, 100, scrollable: listFinder);
      await tester.pumpAndSettle();
      expect(labelFinder, findsOneWidget);

      final tileFinder = find
          .ancestor(of: labelFinder, matching: find.byType(SwitchListTile))
          .first;
      final tile = tester.widget<SwitchListTile>(tileFinder);
      expect(tile.onChanged, isNotNull);
    }
  });

  testWidgets('保存済みトグル設定が初期表示に反映される', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({
      'timer.focusMinutes': 25,
      'timer.breakMinutes': 5,
      'timer.notificationsEnabled': false,
      'timer.ambientSoundEnabled': true,
      'timer.backgroundModeEnabled': false,
    });

    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(320, 690);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const ProviderScope(child: app.MyApp(overrideLocale: Locale('en'))),
    );
    await tester.pumpAndSettle();

    tester.state<ScaffoldState>(find.byType(Scaffold)).openEndDrawer();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    final listFinder = find.byType(Scrollable).last;
    final notificationsFinder = find.text('Enable notifications');
    final backgroundFinder = find.text('Keep running in background');
    final ambientFinder = find.text('Ambient sound');

    await tester.scrollUntilVisible(
      notificationsFinder,
      100,
      scrollable: listFinder,
    );
    await tester.pumpAndSettle();

    SwitchListTile tileFor(Finder labelFinder) {
      final tileFinder = find
          .ancestor(of: labelFinder, matching: find.byType(SwitchListTile))
          .first;
      return tester.widget<SwitchListTile>(tileFinder);
    }

    expect(tileFor(notificationsFinder).value, isFalse);
    expect(tileFor(backgroundFinder).value, isFalse);
    expect(tileFor(ambientFinder).value, isTrue);
  });
}
