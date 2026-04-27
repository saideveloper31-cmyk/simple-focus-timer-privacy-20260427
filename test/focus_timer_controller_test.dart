import 'package:daily_focus_timer/core/providers/timer_runtime_services_provider.dart';
import 'package:daily_focus_timer/core/services/timer_session_store.dart';
import 'package:daily_focus_timer/features/focus_timer/domain/focus_phase.dart';
import 'package:daily_focus_timer/features/focus_timer/presentation/focus_timer_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeNotificationClient implements TimerNotificationClient {
  int runningCalls = 0;
  int finishedCalls = 0;
  int clearCalls = 0;

  @override
  Future<void> clearRunning() async {
    clearCalls++;
  }

  @override
  Future<void> showFinished({required bool nextIsBreakPhase}) async {
    finishedCalls++;
  }

  @override
  Future<void> showRunning({
    required int remainingSeconds,
    required bool isFocusPhase,
  }) async {
    runningCalls++;
  }
}

class _FakeAmbientSoundClient implements AmbientSoundClient {
  int playCalls = 0;
  int pauseCalls = 0;

  @override
  Future<void> pause() async {
    pauseCalls++;
  }

  @override
  Future<void> play() async {
    playCalls++;
  }
}

class _FakeSessionStoreClient implements TimerSessionStoreClient {
  String? phaseName;
  int? endAtMs;
  int saveCalls = 0;
  int clearCalls = 0;

  @override
  Future<void> clear() async {
    clearCalls++;
    phaseName = null;
    endAtMs = null;
  }

  @override
  Future<TimerSessionData?> load() async {
    final phase = phaseName;
    final endAt = endAtMs;
    if (phase == null || endAt == null) {
      return null;
    }
    return TimerSessionData(phaseName: phase, endAtMs: endAt);
  }

  @override
  Future<void> save({
    required String phaseName,
    required DateTime endAt,
  }) async {
    saveCalls++;
    this.phaseName = phaseName;
    endAtMs = endAt.millisecondsSinceEpoch;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('FocusTimerController', () {
    test('保存済みセッションがあると再起動相当で復元される', () async {
      final endAt = DateTime.now().add(const Duration(minutes: 3));
      SharedPreferences.setMockInitialValues({
        'timer.focusMinutes': 25,
        'timer.breakMinutes': 5,
        'timer.notificationsEnabled': false,
        'timer.ambientSoundEnabled': false,
        'timer.backgroundModeEnabled': true,
        'timer.session.phase': FocusPhase.shortBreak.name,
        'timer.session.endAtMs': endAt.millisecondsSinceEpoch,
      });

      final container = ProviderContainer();
      addTearDown(container.dispose);

      var state = container.read(focusTimerControllerProvider);
      for (var i = 0; i < 40; i++) {
        state = container.read(focusTimerControllerProvider);
        if (state.isRunning) {
          break;
        }
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }

      expect(state.isRunning, isTrue);
      expect(state.phase, FocusPhase.shortBreak);
      expect(state.remaining.inSeconds, greaterThan(0));
      expect(state.total, const Duration(minutes: 5));
    });

    test('期限切れセッションは復元せず停止状態になる', () async {
      final endAt = DateTime.now().subtract(const Duration(minutes: 1));
      SharedPreferences.setMockInitialValues({
        'timer.focusMinutes': 25,
        'timer.breakMinutes': 5,
        'timer.notificationsEnabled': false,
        'timer.ambientSoundEnabled': false,
        'timer.backgroundModeEnabled': true,
        'timer.session.phase': FocusPhase.focus.name,
        'timer.session.endAtMs': endAt.millisecondsSinceEpoch,
      });

      final container = ProviderContainer();
      addTearDown(container.dispose);

      var state = container.read(focusTimerControllerProvider);
      for (var i = 0; i < 20; i++) {
        state = container.read(focusTimerControllerProvider);
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }

      expect(state.isRunning, isFalse);
      expect(state.phase, FocusPhase.focus);
      expect(state.total, const Duration(minutes: 25));
      expect(state.remaining, const Duration(minutes: 25));
    });

    test('環境音ONで開始時に play が呼ばれる', () async {
      SharedPreferences.setMockInitialValues({
        'timer.focusMinutes': 25,
        'timer.breakMinutes': 5,
        'timer.notificationsEnabled': false,
        'timer.ambientSoundEnabled': true,
        'timer.backgroundModeEnabled': true,
      });
      final fakeNotification = _FakeNotificationClient();
      final fakeAmbient = _FakeAmbientSoundClient();
      final fakeSession = _FakeSessionStoreClient();

      final container = ProviderContainer(
        overrides: [
          timerNotificationClientProvider.overrideWithValue(fakeNotification),
          ambientSoundClientProvider.overrideWithValue(fakeAmbient),
          timerSessionStoreClientProvider.overrideWithValue(fakeSession),
        ],
      );
      addTearDown(container.dispose);

      container.read(focusTimerControllerProvider);
      await Future<void>.delayed(const Duration(milliseconds: 30));
      container.read(focusTimerControllerProvider.notifier).togglePlayPause();
      await Future<void>.delayed(const Duration(milliseconds: 10));

      expect(fakeAmbient.playCalls, 1);
      expect(fakeNotification.clearCalls, 0);
      expect(fakeSession.saveCalls, greaterThanOrEqualTo(1));
    });

    test('停止時に通知クリアと環境音 pause が呼ばれる', () async {
      SharedPreferences.setMockInitialValues({
        'timer.focusMinutes': 25,
        'timer.breakMinutes': 5,
        'timer.notificationsEnabled': false,
        'timer.ambientSoundEnabled': true,
        'timer.backgroundModeEnabled': true,
      });
      final fakeNotification = _FakeNotificationClient();
      final fakeAmbient = _FakeAmbientSoundClient();
      final fakeSession = _FakeSessionStoreClient();

      final container = ProviderContainer(
        overrides: [
          timerNotificationClientProvider.overrideWithValue(fakeNotification),
          ambientSoundClientProvider.overrideWithValue(fakeAmbient),
          timerSessionStoreClientProvider.overrideWithValue(fakeSession),
        ],
      );
      addTearDown(container.dispose);

      container.read(focusTimerControllerProvider);
      await Future<void>.delayed(const Duration(milliseconds: 30));
      final controller = container.read(focusTimerControllerProvider.notifier);
      controller.togglePlayPause();
      await Future<void>.delayed(const Duration(milliseconds: 10));
      controller.togglePlayPause();
      await Future<void>.delayed(const Duration(milliseconds: 10));

      expect(fakeAmbient.pauseCalls, greaterThanOrEqualTo(1));
      expect(fakeNotification.clearCalls, greaterThanOrEqualTo(1));
      expect(fakeSession.clearCalls, greaterThanOrEqualTo(1));
    });

    test('バックグラウンド継続OFFでは開始時にセッション保存しない', () async {
      SharedPreferences.setMockInitialValues({
        'timer.focusMinutes': 25,
        'timer.breakMinutes': 5,
        'timer.notificationsEnabled': false,
        'timer.ambientSoundEnabled': false,
        'timer.backgroundModeEnabled': false,
      });
      final fakeNotification = _FakeNotificationClient();
      final fakeAmbient = _FakeAmbientSoundClient();
      final fakeSession = _FakeSessionStoreClient();

      final container = ProviderContainer(
        overrides: [
          timerNotificationClientProvider.overrideWithValue(fakeNotification),
          ambientSoundClientProvider.overrideWithValue(fakeAmbient),
          timerSessionStoreClientProvider.overrideWithValue(fakeSession),
        ],
      );
      addTearDown(container.dispose);

      container.read(focusTimerControllerProvider);
      await Future<void>.delayed(const Duration(milliseconds: 30));
      container.read(focusTimerControllerProvider.notifier).togglePlayPause();
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(fakeSession.saveCalls, 0);
      expect(fakeAmbient.playCalls, 0);
      expect(fakeNotification.runningCalls, 0);
    });
  });
}
