import '../domain/focus_phase.dart';

class FocusTimerState {
  const FocusTimerState({
    required this.phase,
    required this.total,
    required this.remaining,
    required this.isRunning,
  });

  final FocusPhase phase;
  final Duration total;
  final Duration remaining;
  final bool isRunning;

  double get progress {
    if (total.inSeconds <= 0) {
      return 0;
    }
    final done = total.inSeconds - remaining.inSeconds;
    return (done / total.inSeconds).clamp(0, 1);
  }

  FocusTimerState copyWith({
    FocusPhase? phase,
    Duration? total,
    Duration? remaining,
    bool? isRunning,
  }) {
    return FocusTimerState(
      phase: phase ?? this.phase,
      total: total ?? this.total,
      remaining: remaining ?? this.remaining,
      isRunning: isRunning ?? this.isRunning,
    );
  }
}
