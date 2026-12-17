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

    final ground = await Flame.images.load(Assets.ground);
    parallax = Parallax(
      [
        ParallaxLayer(
          ParallaxImage(
            ground,
            fill: LayerFill.height,
            repeat: ImageRepeat.repeatX,
          ),
        ),
      ],
      baseVelocity: Vector2(-Config.gameSpeed, 0),
    );

    add(
      RectangleHitbox(
        position: Vector2.zero(),
        size: Vector2(size.x, size.y),
      ),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
    parallax?.baseVelocity = Vector2(-Config.gameSpeed, 0);
  }
}


// import 'package:flappy_bird_game/flame_io.dart';
// import 'package:flappy_bird_game/game_io.dart';

// class Ground extends ParallaxComponent<FlappyBirdGame>
//     // ignore: deprecated_member_use
//     with HasGameRef<FlappyBirdGame> {
//   Ground();

//   @override
//   Future<void> onLoad() async {
//     final ground = await Flame.images.load(Assets.ground);
//     parallax = Parallax([
//       ParallaxLayer(
//         ParallaxImage(ground, fill: LayerFill.none),
//       ),
//     ]);
//     add(
//       RectangleHitbox(
//         position: Vector2(0, gameRef.size.y - Config.groundHeight),
//         size: Vector2(gameRef.size.x, Config.groundHeight),
//       ),
//     );
//   }

//   @override
//   void update(double dt) {
//     super.update(dt);
//     parallax?.baseVelocity.x = Config.gameSpeed;
//   }
// }
