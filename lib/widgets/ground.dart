import 'package:flappy_bird_game/flame_io.dart';
import 'package:flappy_bird_game/game_io.dart';
import 'package:flutter/painting.dart';

class Ground extends ParallaxComponent<FlappyBirdGame>
    // ignore: deprecated_member_use
    with HasGameRef<FlappyBirdGame> {
  Ground();

  @override
  Future<void> onLoad() async {
    position = Vector2(0, gameRef.size.y - Config.groundHeight);
    size = Vector2(gameRef.size.x, Config.groundHeight);

    final groundImage = await Flame.images.load(Assets.ground);
    parallax = Parallax(
      [
        ParallaxLayer(
          ParallaxImage(
            groundImage,
            fill: LayerFill.height,
            repeat: ImageRepeat.repeatX,
          ),
        ),
      ],
      baseVelocity: Vector2(-Config.gameSpeed, 0),
    );

    add(RectangleHitbox(size: size));
  }

  @override
  void update(double dt) {
    super.update(dt);
    parallax?.baseVelocity = Vector2(-Config.gameSpeed, 0);
  }
}
