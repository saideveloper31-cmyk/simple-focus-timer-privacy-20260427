import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/timer_runtime_services_provider.dart';
import '../../../core/providers/timer_settings_provider.dart';
import '../domain/focus_phase.dart';
import 'focus_timer_state.dart';

final focusTimerControllerProvider =
    NotifierProvider<FocusTimerController, FocusTimerState>(
      FocusTimerController.new,
    );

class FocusTimerController extends Notifier<FocusTimerState> {
  Timer? _ticker;
  DateTime? _expectedEndAt;
  bool _isDisposed = false;

  @override
  FocusTimerState build() {
    _isDisposed = false;
    ref.onDispose(() {
      _isDisposed = true;
      _ticker?.cancel();
    });
    unawaited(_restoreSessionIfNeeded());
    final initial = _durationFor(FocusPhase.focus);
    return FocusTimerState(
      phase: FocusPhase.focus,
      total: initial,
      remaining: initial,
      isRunning: false,
    );
  }

  void togglePlayPause() {
    if (state.isRunning) {
      _stopTicker();
      state = state.copyWith(isRunning: false);
      _expectedEndAt = null;
      unawaited(ref.read(timerNotificationClientProvider).clearRunning());
      unawaited(ref.read(ambientSoundClientProvider).pause());
      unawaited(ref.read(timerSessionStoreClientProvider).clear());
      return;
    }
    _startTicker();
    state = state.copyWith(isRunning: true);
    final settings = ref.read(timerSettingsProvider);
    if (settings.ambientSoundEnabled) {
      unawaited(ref.read(ambientSoundClientProvider).play());
    }
  }

  void resetCurrentPhase() {
    _stopTicker();
    final duration = ref.read(timerSettingsProvider);
    final target = state.phase == FocusPhase.focus
        ? Duration(minutes: duration.focusMinutes)
        : Duration(minutes: duration.breakMinutes);
    state = state.copyWith(total: target, remaining: target, isRunning: false);
    _expectedEndAt = null;
    unawaited(ref.read(timerNotificationClientProvider).clearRunning());
    unawaited(ref.read(timerSessionStoreClientProvider).clear());
  }

  void switchPhase(FocusPhase phase) {
    if (state.phase == phase) {
      return;
    }
    _stopTicker();
    final duration = _durationFor(phase);
    state = FocusTimerState(
      phase: phase,
      total: duration,
      remaining: duration,
      isRunning: false,
    );
    _expectedEndAt = null;
    unawaited(ref.read(timerNotificationClientProvider).clearRunning());
    unawaited(ref.read(timerSessionStoreClientProvider).clear());
  }

  void _startTicker({bool keepExpectedEndAt = false}) {
    _stopTicker();
    _expectedEndAt = keepExpectedEndAt && _expectedEndAt != null
        ? _expectedEndAt
        : DateTime.now().add(state.remaining);
    final endAt = _expectedEndAt;
    final settings = ref.read(timerSettingsProvider);
    if (endAt != null && settings.backgroundModeEnabled) {
      unawaited(
        ref
            .read(timerSessionStoreClientProvider)
            .save(phaseName: state.phase.name, endAt: endAt),
      );
    }
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      _syncByNow();

      if (state.remaining.inSeconds <= 0) {
        final next = state.phase == FocusPhase.focus
            ? FocusPhase.shortBreak
            : FocusPhase.focus;
        final duration = ref.read(timerSettingsProvider);
        final nextDuration = next == FocusPhase.focus
            ? Duration(minutes: duration.focusMinutes)
            : Duration(minutes: duration.breakMinutes);
        state = FocusTimerState(
          phase: next,
          total: nextDuration,
          remaining: nextDuration,
          isRunning: false,
        );
        _stopTicker();
        _expectedEndAt = null;
        final settings = ref.read(timerSettingsProvider);
        if (settings.notificationsEnabled) {
          unawaited(
            ref
                .read(timerNotificationClientProvider)
                .showFinished(nextIsBreakPhase: next == FocusPhase.shortBreak),
          );
        }
        unawaited(ref.read(ambientSoundClientProvider).pause());
        unawaited(ref.read(timerSessionStoreClientProvider).clear());
        return;
      }

      final settings = ref.read(timerSettingsProvider);
      if (settings.notificationsEnabled && settings.backgroundModeEnabled) {
        unawaited(
          ref
              .read(timerNotificationClientProvider)
              .showRunning(
                remainingSeconds: state.remaining.inSeconds,
                isFocusPhase: state.phase == FocusPhase.focus,
              ),
        );
      }
    });
  }

  Duration _durationFor(FocusPhase phase) {
    final settings = ref.read(timerSettingsProvider);
    return phase == FocusPhase.focus
        ? Duration(minutes: settings.focusMinutes)
        : Duration(minutes: settings.breakMinutes);
  }

  void syncWithNow() {
    if (!state.isRunning) return;
    _syncByNow();
  }

  void applyDurationsFromSettings() {
    if (state.isRunning) return;
    final settings = ref.read(timerSettingsProvider);
    final duration = state.phase == FocusPhase.focus
        ? Duration(minutes: settings.focusMinutes)
        : Duration(minutes: settings.breakMinutes);
    state = state.copyWith(total: duration, remaining: duration);
  }

  void _syncByNow() {
    final end = _expectedEndAt;
    if (end == null) return;
    final remaining = end.difference(DateTime.now());
    state = state.copyWith(
      remaining: remaining.isNegative ? Duration.zero : remaining,
    );
  }

  void _stopTicker() {
    _ticker?.cancel();
    _ticker = null;
  }

  Future<void> _restoreSessionIfNeeded() async {
    if (_isDisposed) {
      return;
    }
    final settings = ref.read(timerSettingsProvider);
    if (!settings.backgroundModeEnabled) {
      return;
    }
    final session = await ref.read(timerSessionStoreClientProvider).load();
    if (_isDisposed) {
      return;
    }
    if (session == null) {
      return;
    }

    final restoredPhase = session.phaseName == FocusPhase.shortBreak.name
        ? FocusPhase.shortBreak
        : FocusPhase.focus;
    final endAt = DateTime.fromMillisecondsSinceEpoch(session.endAtMs);
    final remaining = endAt.difference(DateTime.now());
    if (remaining <= Duration.zero) {
      await ref.read(timerSessionStoreClientProvider).clear();
      return;
    }
    if (_isDisposed) {
      return;
    }

    state = FocusTimerState(
      phase: restoredPhase,
      total: _durationFor(restoredPhase),
      remaining: remaining,
      isRunning: true,
    );
    _expectedEndAt = endAt;
    _startTicker(keepExpectedEndAt: true);
    state = state.copyWith(isRunning: true);
  }
}
