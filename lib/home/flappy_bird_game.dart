import 'package:flappy_bird_game/flame_io.dart';
import 'package:flappy_bird_game/game_io.dart';
import 'package:flutter/painting.dart';

import '../controller_io.dart';

class FlappyBirdGame extends FlameGame
    with TapCallbacks, HasCollisionDetection {
  FlappyBirdGame();

  final SoundController soundController = SoundController();

  late Bird bird;
  Timer interval = Timer(Config.pipeInterval, repeat: true);
  bool isHit = false;
  late TextComponent score;

  @override
  Future<void> onLoad() async {
    bird = Bird();
    score = _buildScore();

    await addAll([Background(), Ground(), bird, score]);

    interval.onTick = () => add(PipeGroup());
  }

  TextComponent _buildScore() {
    return TextComponent(
      position: Vector2(size.x / 2, size.y * 0.1),
      anchor: Anchor.center,
      textRenderer: TextPaint(
        style: const TextStyle(
          fontSize: 40,
          fontFamily: 'Game',
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  void onTapDown(TapDownEvent event) => bird.fly();

  @override
  void onLongTapDown(TapDownEvent event) => bird.startHoldingFly();

  @override
  void onTapUp(TapUpEvent event) => bird.stopHoldingFly();

  @override
  void onTapCancel(TapCancelEvent event) => bird.stopHoldingFly();

  void restartGame() {
    _clearPipes();
    bird.reset();
    overlays.remove('gameOver');
    resumeEngine();
  }

  void returnToMenu() {
    _clearPipes();
    bird.reset();
    overlays.remove('gameOver');
    overlays.add('mainMenu');
    pauseEngine();
  }

  void _clearPipes() {
    final existingPipes = children.whereType<PipeGroup>().toList();
    removeAll(existingPipes);
  }

  @override
  void update(double dt) {
    super.update(dt);
    interval.update(dt);
    score.text = 'Score: ${bird.score}';
  }
}
