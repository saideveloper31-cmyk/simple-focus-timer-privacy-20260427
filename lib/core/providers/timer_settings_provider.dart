import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/timer_session_store.dart';
import '../timer/timer_settings.dart';

final timerSettingsProvider =
    NotifierProvider<TimerSettingsNotifier, TimerSettings>(
      TimerSettingsNotifier.new,
    );

class TimerSettingsNotifier extends Notifier<TimerSettings> {
  static const _focusKey = 'timer.focusMinutes';
  static const _breakKey = 'timer.breakMinutes';
  static const _notificationKey = 'timer.notificationsEnabled';
  static const _ambientKey = 'timer.ambientSoundEnabled';
  static const _backgroundKey = 'timer.backgroundModeEnabled';
  static const _hourglassStyleKey = 'timer.hourglassStyle';
  static const _timerStyleKey = 'timer.timerStyle';

  SharedPreferences? _prefs;
  Future<void>? _loadFuture;

  @override
  TimerSettings build() {
    _loadFuture ??= _load();
    return TimerSettings.defaults;
  }

  Future<void> _load() async {
    final prefs = await _ensurePrefs();
    state = TimerSettings(
      focusMinutes:
          prefs.getInt(_focusKey) ?? TimerSettings.defaults.focusMinutes,
      breakMinutes:
          prefs.getInt(_breakKey) ?? TimerSettings.defaults.breakMinutes,
      notificationsEnabled:
          prefs.getBool(_notificationKey) ??
          TimerSettings.defaults.notificationsEnabled,
      ambientSoundEnabled:
          prefs.getBool(_ambientKey) ??
          TimerSettings.defaults.ambientSoundEnabled,
      backgroundModeEnabled:
          prefs.getBool(_backgroundKey) ??
          TimerSettings.defaults.backgroundModeEnabled,
      hourglassStyle:
          HourglassVisualStyle
              .values[(prefs.getInt(_hourglassStyleKey) ?? 0).clamp(0, HourglassVisualStyle.values.length - 1)],
      timerStyle:
          TimerVisualStyle
              .values[(prefs.getInt(_timerStyleKey) ?? 0).clamp(0, TimerVisualStyle.values.length - 1)],
    );
  }

  Future<void> updateDurations({
    required int focusMinutes,
    required int breakMinutes,
  }) async {
    await _loadFuture;
    final prefs = await _ensurePrefs();
    state = state.copyWith(
      focusMinutes: focusMinutes,
      breakMinutes: breakMinutes,
    );
    await prefs.setInt(_focusKey, focusMinutes);
    await prefs.setInt(_breakKey, breakMinutes);
  }

  Future<void> setNotifications(bool value) async {
    await _loadFuture;
    final prefs = await _ensurePrefs();
    state = state.copyWith(notificationsEnabled: value);
    await prefs.setBool(_notificationKey, value);
  }

  Future<void> setAmbientSound(bool value) async {
    await _loadFuture;
    final prefs = await _ensurePrefs();
    state = state.copyWith(ambientSoundEnabled: value);
    await prefs.setBool(_ambientKey, value);
  }

  Future<void> setBackgroundMode(bool value) async {
    await _loadFuture;
    final prefs = await _ensurePrefs();
    state = state.copyWith(backgroundModeEnabled: value);
    await prefs.setBool(_backgroundKey, value);
    if (!value) {
      await TimerSessionStore.instance.clear();
    }
  }

  Future<void> setHourglassStyle(HourglassVisualStyle value) async {
    await _loadFuture;
    final prefs = await _ensurePrefs();
    state = state.copyWith(hourglassStyle: value);
    await prefs.setInt(_hourglassStyleKey, value.index);
  }

  Future<void> setTimerStyle(TimerVisualStyle value) async {
    await _loadFuture;
    final prefs = await _ensurePrefs();
    state = state.copyWith(timerStyle: value);
    await prefs.setInt(_timerStyleKey, value.index);
  }

  Future<SharedPreferences> _ensurePrefs() async {
    final current = _prefs;
    if (current != null) {
      return current;
    }
    final loaded = await SharedPreferences.getInstance();
    _prefs = loaded;
    return loaded;
  }
}
