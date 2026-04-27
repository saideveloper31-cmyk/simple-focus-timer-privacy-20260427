import 'package:daily_focus_timer/core/providers/timer_settings_provider.dart';
import 'package:daily_focus_timer/core/timer/timer_settings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('TimerSettingsNotifier', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('初期値はデフォルト設定になる', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      await Future<void>.delayed(const Duration(milliseconds: 1));
      final state = container.read(timerSettingsProvider);

      expect(state.focusMinutes, 25);
      expect(state.breakMinutes, 5);
      expect(state.notificationsEnabled, isTrue);
      expect(state.ambientSoundEnabled, isFalse);
      expect(state.backgroundModeEnabled, isTrue);
      expect(state.hourglassStyle.name, 'classic');
      expect(state.timerStyle.name, 'digital');
    });

    test('時間設定更新が状態に反映される', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final notifier = container.read(timerSettingsProvider.notifier);

      await notifier.updateDurations(focusMinutes: 50, breakMinutes: 10);
      final state = container.read(timerSettingsProvider);

      expect(state.focusMinutes, 50);
      expect(state.breakMinutes, 10);
    });

    test('通知/環境音/バックグラウンドの切替が反映される', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final notifier = container.read(timerSettingsProvider.notifier);

      await notifier.setNotifications(false);
      await notifier.setAmbientSound(true);
      await notifier.setBackgroundMode(false);
      await notifier.setHourglassStyle(HourglassVisualStyle.modern);
      await notifier.setTimerStyle(TimerVisualStyle.ring);
      final state = container.read(timerSettingsProvider);

      expect(state.notificationsEnabled, isFalse);
      expect(state.ambientSoundEnabled, isTrue);
      expect(state.backgroundModeEnabled, isFalse);
      expect(state.hourglassStyle, HourglassVisualStyle.modern);
      expect(state.timerStyle, TimerVisualStyle.ring);
    });

    test('更新した設定は新しいProviderContainerでも復元される', () async {
      final first = ProviderContainer();
      addTearDown(first.dispose);
      final notifier = first.read(timerSettingsProvider.notifier);

      await notifier.updateDurations(focusMinutes: 45, breakMinutes: 8);
      await notifier.setNotifications(false);
      await notifier.setAmbientSound(true);
      await notifier.setBackgroundMode(false);
      await notifier.setHourglassStyle(HourglassVisualStyle.modern);
      await notifier.setTimerStyle(TimerVisualStyle.ring);

      final second = ProviderContainer();
      addTearDown(second.dispose);
      var restored = second.read(timerSettingsProvider);
      for (var i = 0; i < 30; i++) {
        restored = second.read(timerSettingsProvider);
        if (restored.focusMinutes == 45 && restored.breakMinutes == 8) {
          break;
        }
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }

      expect(restored.focusMinutes, 45);
      expect(restored.breakMinutes, 8);
      expect(restored.notificationsEnabled, isFalse);
      expect(restored.ambientSoundEnabled, isTrue);
      expect(restored.backgroundModeEnabled, isFalse);
      expect(restored.hourglassStyle, HourglassVisualStyle.modern);
      expect(restored.timerStyle, TimerVisualStyle.ring);
    });

    test('連続更新後は最終値が再読込でも維持される', () async {
      final first = ProviderContainer();
      addTearDown(first.dispose);
      final notifier = first.read(timerSettingsProvider.notifier);

      await notifier.updateDurations(focusMinutes: 30, breakMinutes: 6);
      await notifier.updateDurations(focusMinutes: 40, breakMinutes: 9);
      await notifier.setNotifications(false);
      await notifier.setNotifications(true);
      await notifier.setAmbientSound(true);
      await notifier.setAmbientSound(false);
      await notifier.setBackgroundMode(false);
      await notifier.setBackgroundMode(true);
      await notifier.setHourglassStyle(HourglassVisualStyle.modern);
      await notifier.setHourglassStyle(HourglassVisualStyle.classic);
      await notifier.setTimerStyle(TimerVisualStyle.ring);
      await notifier.setTimerStyle(TimerVisualStyle.digital);

      final second = ProviderContainer();
      addTearDown(second.dispose);
      var restored = second.read(timerSettingsProvider);
      for (var i = 0; i < 30; i++) {
        restored = second.read(timerSettingsProvider);
        if (restored.focusMinutes == 40 && restored.breakMinutes == 9) {
          break;
        }
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }

      expect(restored.focusMinutes, 40);
      expect(restored.breakMinutes, 9);
      expect(restored.notificationsEnabled, isTrue);
      expect(restored.ambientSoundEnabled, isFalse);
      expect(restored.backgroundModeEnabled, isTrue);
      expect(restored.hourglassStyle, HourglassVisualStyle.classic);
      expect(restored.timerStyle, TimerVisualStyle.digital);
    });
  });
}
