import 'package:flappy_bird_game/flame_io.dart';
import 'package:flappy_bird_game/game_io.dart';

// ignore: deprecated_member_use
class Background extends SpriteComponent with HasGameRef<FlappyBirdGame> {
  Background();

  @override
  Future<void> onLoad() async {
    final background = await Flame.images.load(Assets.background);
    size = gameRef.size;
    position = Vector2.zero();
    sprite = Sprite(background);
  }
}

// import 'dart:async';

// import 'package:flappy_bird_game/flame_io.dart';
// import 'package:flappy_bird_game/game_io.dart';

// // ignore: deprecated_member_use
// class Background extends SpriteComponent with HasGameRef<FlappyBirdGame> {
//   Background();

//   @override
//   Future<void> onLoad() async {
//     final background = await Flame.images.load(Assets.backgorund);
//     size = gameRef.size;
//     sprite = Sprite(background);
//   }
// }
