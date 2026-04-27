enum HourglassVisualStyle { classic, modern }

enum TimerVisualStyle { digital, ring }

class TimerSettings {
  const TimerSettings({
    required this.focusMinutes,
    required this.breakMinutes,
    required this.notificationsEnabled,
    required this.ambientSoundEnabled,
    required this.backgroundModeEnabled,
    required this.hourglassStyle,
    required this.timerStyle,
  });

  final int focusMinutes;
  final int breakMinutes;
  final bool notificationsEnabled;
  final bool ambientSoundEnabled;
  final bool backgroundModeEnabled;
  final HourglassVisualStyle hourglassStyle;
  final TimerVisualStyle timerStyle;

  static const defaults = TimerSettings(
    focusMinutes: 25,
    breakMinutes: 5,
    notificationsEnabled: true,
    ambientSoundEnabled: false,
    backgroundModeEnabled: true,
    hourglassStyle: HourglassVisualStyle.classic,
    timerStyle: TimerVisualStyle.digital,
  );

  TimerSettings copyWith({
    int? focusMinutes,
    int? breakMinutes,
    bool? notificationsEnabled,
    bool? ambientSoundEnabled,
    bool? backgroundModeEnabled,
    HourglassVisualStyle? hourglassStyle,
    TimerVisualStyle? timerStyle,
  }) {
    return TimerSettings(
      focusMinutes: focusMinutes ?? this.focusMinutes,
      breakMinutes: breakMinutes ?? this.breakMinutes,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      ambientSoundEnabled: ambientSoundEnabled ?? this.ambientSoundEnabled,
      backgroundModeEnabled:
          backgroundModeEnabled ?? this.backgroundModeEnabled,
      hourglassStyle: hourglassStyle ?? this.hourglassStyle,
      timerStyle: timerStyle ?? this.timerStyle,
    );
  }
}
