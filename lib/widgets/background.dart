import 'package:flappy_bird_game/flame_io.dart';
import 'package:flappy_bird_game/game_io.dart';

// ignore: deprecated_member_use
class Background extends SpriteComponent with HasGameRef<FlappyBirdGame> {
  Background();

  @override
  Future<void> onLoad() async {
    size = gameRef.size;
    position = Vector2.zero();
    sprite = await gameRef.loadSprite(Assets.background);
  }
}
