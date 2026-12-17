import 'package:flame_audio/flame_audio.dart';

enum SoundLevel { off, low, on }

class SoundController {
  SoundController({SoundLevel initialLevel = SoundLevel.on})
      : _level = initialLevel;

  SoundLevel _level;
  SoundLevel get level => _level;

  double get volume {
    switch (_level) {
      case SoundLevel.off:
        return 0.0;
      case SoundLevel.low:
        return 0.3;
      case SoundLevel.on:
        return 1.0;
    }
  }

  /// Cycles On -> Low -> Off -> On and returns the new level.
  SoundLevel cycle({String? feedbackAsset}) {
    switch (_level) {
      case SoundLevel.on:
        _level = SoundLevel.low;
      case SoundLevel.low:
        _level = SoundLevel.off;
      case SoundLevel.off:
        _level = SoundLevel.on;
    }

    if (_level != SoundLevel.off && feedbackAsset != null) {
      play(feedbackAsset);
    }

    return _level;
  }

  void play(String fileName) {
    if (_level == SoundLevel.off) return;
    try {
      FlameAudio.play(fileName, volume: volume);
    } catch (_) {
      // Keep gameplay resilient if an audio asset fails to play
    }
  }
}
