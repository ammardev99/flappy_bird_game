import 'package:flappy_bird_game/game_io.dart';
import 'package:flutter/material.dart';

import '../controller_io.dart';

class SpeakerButton extends StatefulWidget {
  const SpeakerButton({super.key, required this.game});

  final FlappyBirdGame game;

  @override
  State<SpeakerButton> createState() => _SpeakerButtonState();
}

class _SpeakerButtonState extends State<SpeakerButton> {
  IconData _iconFor(SoundLevel level) {
    switch (level) {
      case SoundLevel.off:
        return Icons.volume_off;
      case SoundLevel.low:
        return Icons.volume_down;
      case SoundLevel.on:
        return Icons.volume_up;
    }
  }

  @override
  Widget build(BuildContext context) {
    final level = widget.game.soundController.level;

    return IconButton.filled(
      style: IconButton.styleFrom(
        backgroundColor: Colors.grey[200],
        foregroundColor: Colors.black87,
      ),
      onPressed: () {
        setState(() {
          widget.game.soundController.cycle(feedbackAsset: Assets.flying);
        });
      },
      icon: Icon(_iconFor(level)),
    );
  }
}
