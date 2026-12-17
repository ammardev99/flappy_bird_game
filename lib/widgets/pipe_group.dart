import 'dart:math';

import 'package:flappy_bird_game/flame_io.dart';
import 'package:flappy_bird_game/game_io.dart';

// ignore: deprecated_member_use
class PipeGroup extends PositionComponent with HasGameRef<FlappyBirdGame> {
  PipeGroup();

  final Random _random = Random();

  @override
  Future<void> onLoad() async {
    position.x = gameRef.size.x;

    final heightMinusGround = gameRef.size.y - Config.groundHeight;
    final spacing = Config.pipeGap;
    final minCenterY = spacing / 2 + 45;
    final maxCenterY = heightMinusGround - spacing / 2 - 45;
    final centerY = maxCenterY > minCenterY
        ? minCenterY + _random.nextDouble() * (maxCenterY - minCenterY)
        : heightMinusGround / 2;

    final topHeight = (centerY - spacing / 2).clamp(20.0, heightMinusGround);
    final bottomHeight = (heightMinusGround - (centerY + spacing / 2))
        .clamp(20.0, heightMinusGround);

    addAll([
      Pipe(pipePosition: PipePosition.top, height: topHeight),
      Pipe(pipePosition: PipePosition.bottom, height: bottomHeight),
    ]);
  }

  void _awardPoint() {
    if (gameRef.isHit) return;
    gameRef.bird.score += 1;
    gameRef.soundController.play(Assets.point);
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (gameRef.isHit) return;

    position.x -= Config.gameSpeed * dt;

    if (position.x < -Config.pipeWidth) {
      _awardPoint();
      removeFromParent();
    }
  }
}
