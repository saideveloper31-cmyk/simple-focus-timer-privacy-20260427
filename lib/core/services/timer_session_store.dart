import 'package:shared_preferences/shared_preferences.dart';

class TimerSessionData {
  const TimerSessionData({required this.phaseName, required this.endAtMs});

  final String phaseName;
  final int endAtMs;
}

class TimerSessionStore {
  TimerSessionStore._();
  static final instance = TimerSessionStore._();

  static const _phaseKey = 'timer.session.phase';
  static const _endAtKey = 'timer.session.endAtMs';

  Future<void> save({
    required String phaseName,
    required DateTime endAt,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_phaseKey, phaseName);
    await prefs.setInt(_endAtKey, endAt.millisecondsSinceEpoch);
  }

  Future<TimerSessionData?> load() async {
    final prefs = await SharedPreferences.getInstance();
    final phase = prefs.getString(_phaseKey);
    final endAtMs = prefs.getInt(_endAtKey);
    if (phase == null || endAtMs == null) {
      return null;
    }
    return TimerSessionData(phaseName: phase, endAtMs: endAtMs);
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_phaseKey);
    await prefs.remove(_endAtKey);
  }
}
