import 'package:flappy_bird_game/flame_io.dart';
import 'package:flappy_bird_game/game_io.dart';

// ignore: deprecated_member_use
class Pipe extends SpriteComponent with HasGameRef<FlappyBirdGame> {
  Pipe({
    required this.pipePosition,
    required double height,
  }) : super(size: Vector2(Config.pipeWidth, height));

  final PipePosition pipePosition;

  @override
  Future<void> onLoad() async {
    final assetPath =
        pipePosition == PipePosition.top ? Assets.pipeRotated : Assets.pipe;
    sprite = await gameRef.loadSprite(assetPath);

    final heightMinusGround = gameRef.size.y - Config.groundHeight;
    position.y = pipePosition == PipePosition.top
        ? 0
        : heightMinusGround - size.y;

    add(RectangleHitbox());
  }
}
