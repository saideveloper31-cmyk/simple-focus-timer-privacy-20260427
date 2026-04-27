// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get menuHowToUse => 'How to use';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuRecommendedApps => 'Recommended Apps';

  @override
  String get cancel => 'Cancel';

  @override
  String get howToUse1Title => '1. Choose a focus mode';

  @override
  String get howToUse1Desc =>
      'Use the switcher to choose Work (focus) or Private (break).\nThe timer duration is automatically set based on the selected mode.';

  @override
  String get howToUse2Title => '2. Start the timer';

  @override
  String get howToUse2Desc =>
      'Press play to start the countdown.\nUse the progress bar to check the current session status.';

  @override
  String get howToUse3Title => '3. Pause and resume';

  @override
  String get howToUse3Desc =>
      'Pause when you need a quick break, then resume anytime.\nThis keeps your session flexible without losing track.';

  @override
  String get howToUse4Title => '4. Reset for the next round';

  @override
  String get howToUse4Desc =>
      'Use reset to return the selected mode to its default time.\nSwitch modes and repeat focus and break cycles smoothly.';

  @override
  String get categoryWork => 'Work';

  @override
  String get categoryPrivate => 'Private';

  @override
  String get skip => 'Pause';

  @override
  String get next => 'Start';

  @override
  String get appPromoOpenError => 'Could not open the store page.';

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
  String get notificationFinishedTitle => 'Simple Focus Timer';

  @override
  String get notificationFinishedToBreakBody => 'Let\'s take a break.';

  @override
  String get notificationFinishedToFocusBody =>
      'Let\'s start the next focus session.';

  @override
  String get appTitle => 'Simple Focus Timer';
}
