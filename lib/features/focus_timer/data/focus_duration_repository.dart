import '../domain/focus_phase.dart';

class FocusDurationRepository {
  const FocusDurationRepository();

  Duration durationFor(FocusPhase phase) {
    switch (phase) {
      case FocusPhase.focus:
        return const Duration(minutes: 25);
      case FocusPhase.shortBreak:
        return const Duration(minutes: 5);
    }
  }
}
