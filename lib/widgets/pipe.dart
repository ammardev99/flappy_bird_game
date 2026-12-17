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
    final pipeSprite = await gameRef.loadSprite(
      pipePosition == PipePosition.top ? Assets.pipeRotated : Assets.pipe,
    );
    sprite = pipeSprite;

    final heightMinusGround = gameRef.size.y - Config.groundHeight;
    position.y = pipePosition == PipePosition.top
        ? 0
        : heightMinusGround - size.y;

    add(RectangleHitbox());
  }
}


// import 'package:flappy_bird_game/flame_io.dart';
// import 'package:flappy_bird_game/game_io.dart';

// // ignore: deprecated_member_use
// class Pipe extends SpriteComponent with HasGameRef<FlappyBirdGame> {
//   Pipe({required this.pipePosition, required this.height});

//   @override
//   final double height;
//   final PipePosition pipePosition;

//   @override
//   Future<void> onLoad() async {
//     final pipe = await Flame.images.load(Assets.pipe);
//     final pipeRotated = await Flame.images.load(Assets.pipeRotated);
//     size = Vector2(50, height);

//     switch (pipePosition) {
//       case PipePosition.top:
//         position.y = 0;
//         sprite = Sprite(pipeRotated);
//         break;
//       case PipePosition.bottom:
//         position.y = gameRef.size.y - size.y - Config.groundHeight;
//         sprite = Sprite(pipe);
//         break;
//     }

//     add(RectangleHitbox());
//   }
// }
