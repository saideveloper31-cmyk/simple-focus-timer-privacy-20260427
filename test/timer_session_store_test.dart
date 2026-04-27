import 'package:daily_focus_timer/core/services/timer_session_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('TimerSessionStore', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('save したセッションを load で復元できる', () async {
      final store = TimerSessionStore.instance;
      final endAt = DateTime(2026, 1, 2, 3, 4, 5);

      await store.save(phaseName: 'focus', endAt: endAt);
      final session = await store.load();

      expect(session, isNotNull);
      expect(session!.phaseName, 'focus');
      expect(session.endAtMs, endAt.millisecondsSinceEpoch);
    });

    test('clear 後は load が null を返す', () async {
      final store = TimerSessionStore.instance;
      await store.save(
        phaseName: 'shortBreak',
        endAt: DateTime(2026, 1, 2, 3, 4, 5),
      );

      await store.clear();
      final session = await store.load();

      expect(session, isNull);
    });
  });
}
