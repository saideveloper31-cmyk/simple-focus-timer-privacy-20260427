import 'dart:ui';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../l10n/app_localizations.dart';

class TimerNotificationService {
  TimerNotificationService._();
  static final instance = TimerNotificationService._();

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    );
    await _plugin.initialize(settings: settings);
    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
    await _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true, sound: true);
    _initialized = true;
  }

  Future<void> showRunning({
    required int remainingSeconds,
    required bool isFocusPhase,
  }) async {
    final l10n = await _resolveL10n();
    await _plugin.show(
      id: 7001,
      title: isFocusPhase
          ? l10n.notificationRunningFocusTitle
          : l10n.notificationRunningBreakTitle,
      body: l10n.notificationRunningBody(_format(remainingSeconds)),
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'timer_running_channel',
          'Timer Running',
          channelDescription: 'Shows running timer state',
          importance: Importance.low,
          priority: Priority.low,
          ongoing: true,
          onlyAlertOnce: true,
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: false,
          presentBadge: false,
          presentSound: false,
        ),
      ),
    );
  }

  Future<void> showFinished({required bool nextIsBreakPhase}) async {
    final l10n = await _resolveL10n();
    await _plugin.show(
      id: 7002,
      title: l10n.notificationFinishedTitle,
      body: nextIsBreakPhase
          ? l10n.notificationFinishedToBreakBody
          : l10n.notificationFinishedToFocusBody,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'timer_finished_channel',
          'Timer Finished',
          channelDescription: 'Completion notification',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(
          // ロック画面中の振動を抑えるため、完了通知はサイレントで表示する。
          presentAlert: true,
          presentBadge: true,
          presentSound: false,
        ),
      ),
    );
  }

  Future<void> clearRunning() async {
    await _plugin.cancel(id: 7001);
  }

  String _format(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  Future<AppLocalizations> _resolveL10n() async {
    final locale = PlatformDispatcher.instance.locale;
    final supported = AppLocalizations.supportedLocales;

    Locale resolved = const Locale('en');
    for (final candidate in supported) {
      if (candidate.languageCode == locale.languageCode &&
          (candidate.countryCode == null ||
              candidate.countryCode == locale.countryCode)) {
        resolved = candidate;
        break;
      }
    }

    if (resolved.languageCode == 'en' && locale.languageCode != 'en') {
      for (final candidate in supported) {
        if (candidate.languageCode == locale.languageCode) {
          resolved = candidate;
          break;
        }
      }
    }

    return AppLocalizations.delegate.load(resolved);
  }
}
