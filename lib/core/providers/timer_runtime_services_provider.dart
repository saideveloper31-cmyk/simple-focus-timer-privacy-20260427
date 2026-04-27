import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/ambient_sound_service.dart';
import '../services/timer_notification_service.dart';
import '../services/timer_session_store.dart';

abstract class TimerNotificationClient {
  Future<void> showRunning({
    required int remainingSeconds,
    required bool isFocusPhase,
  });
  Future<void> showFinished({required bool nextIsBreakPhase});
  Future<void> clearRunning();
}

abstract class AmbientSoundClient {
  Future<void> play();
  Future<void> pause();
}

abstract class TimerSessionStoreClient {
  Future<void> save({required String phaseName, required DateTime endAt});
  Future<TimerSessionData?> load();
  Future<void> clear();
}

class TimerNotificationClientImpl implements TimerNotificationClient {
  const TimerNotificationClientImpl();

  @override
  Future<void> showRunning({
    required int remainingSeconds,
    required bool isFocusPhase,
  }) {
    return TimerNotificationService.instance.showRunning(
      remainingSeconds: remainingSeconds,
      isFocusPhase: isFocusPhase,
    );
  }

  @override
  Future<void> showFinished({required bool nextIsBreakPhase}) {
    return TimerNotificationService.instance.showFinished(
      nextIsBreakPhase: nextIsBreakPhase,
    );
  }

  @override
  Future<void> clearRunning() {
    return TimerNotificationService.instance.clearRunning();
  }
}

class AmbientSoundClientImpl implements AmbientSoundClient {
  const AmbientSoundClientImpl();

  @override
  Future<void> play() {
    return AmbientSoundService.instance.play();
  }

  @override
  Future<void> pause() {
    return AmbientSoundService.instance.pause();
  }
}

class TimerSessionStoreClientImpl implements TimerSessionStoreClient {
  const TimerSessionStoreClientImpl();

  @override
  Future<void> save({required String phaseName, required DateTime endAt}) {
    return TimerSessionStore.instance.save(phaseName: phaseName, endAt: endAt);
  }

  @override
  Future<TimerSessionData?> load() {
    return TimerSessionStore.instance.load();
  }

  @override
  Future<void> clear() {
    return TimerSessionStore.instance.clear();
  }
}

final timerNotificationClientProvider = Provider<TimerNotificationClient>(
  (ref) => const TimerNotificationClientImpl(),
);

final ambientSoundClientProvider = Provider<AmbientSoundClient>(
  (ref) => const AmbientSoundClientImpl(),
);

final timerSessionStoreClientProvider = Provider<TimerSessionStoreClient>(
  (ref) => const TimerSessionStoreClientImpl(),
);
