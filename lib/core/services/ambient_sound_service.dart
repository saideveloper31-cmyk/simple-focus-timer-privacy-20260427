import 'package:audio_session/audio_session.dart';
import 'package:just_audio/just_audio.dart';

class AmbientSoundService {
  AmbientSoundService._();
  static final instance = AmbientSoundService._();

  final AudioPlayer _player = AudioPlayer();
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;
    final session = await AudioSession.instance;
    // 画面ロック時も環境音を継続できるよう再生向けセッションを使う。
    await session.configure(
      const AudioSessionConfiguration(
        avAudioSessionCategory: AVAudioSessionCategory.playback,
        avAudioSessionCategoryOptions: AVAudioSessionCategoryOptions.mixWithOthers,
        avAudioSessionMode: AVAudioSessionMode.defaultMode,
        avAudioSessionRouteSharingPolicy:
            AVAudioSessionRouteSharingPolicy.defaultPolicy,
        avAudioSessionSetActiveOptions: AVAudioSessionSetActiveOptions.none,
        androidAudioAttributes: AndroidAudioAttributes(
          contentType: AndroidAudioContentType.music,
          usage: AndroidAudioUsage.media,
        ),
        androidAudioFocusGainType: AndroidAudioFocusGainType.gain,
        androidWillPauseWhenDucked: false,
      ),
    );
    await _player.setLoopMode(LoopMode.one);
    await _player.setAsset('assets/audio/ambient.mp3');
    _initialized = true;
  }

  Future<void> play() async {
    await initialize();
    await _player.play();
  }

  Future<void> pause() async {
    await _player.pause();
  }
}
