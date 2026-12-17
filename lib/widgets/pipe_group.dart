import 'dart:math';

import 'package:flame_audio/flame_audio.dart';
import 'package:flappy_bird_game/flame_io.dart';
import 'package:flappy_bird_game/game_io.dart';

// ignore: deprecated_member_use
class PipeGroup extends PositionComponent with HasGameRef<FlappyBirdGame> {
  PipeGroup();

  final _random = Random();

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
    final bottomHeight =
        (heightMinusGround - (centerY + spacing / 2)).clamp(20.0, heightMinusGround);

    addAll([
      Pipe(pipePosition: PipePosition.top, height: topHeight),
      Pipe(pipePosition: PipePosition.bottom, height: bottomHeight),
    ]);
  }

 void updateScore() {
    gameRef.bird.score += 1;
    try {
      FlameAudio.play(Assets.point);
    } catch (_) {}
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.x -= Config.gameSpeed * dt;

    if (position.x < -Config.pipeWidth) {
      removeFromParent();
      updateScore();
    }
  }
}

// import 'dart:math';

// import 'package:flappy_bird_game/flame_io.dart';
// import 'package:flappy_bird_game/game_io.dart';

// // ignore: deprecated_member_use
// class PipeGroup extends PositionComponent with HasGameRef<FlappyBirdGame> {
//   PipeGroup();

//   final _random = Random();

//   @override
//   Future<void> onLoad() async {
//     position.x = gameRef.size.x;

//     final heightMinusGround = gameRef.size.y - Config.groundHeight;
//     final spacing = 120 + _random.nextDouble() * 40; // ~120–160px gap
//     final minCenterY = spacing / 2 + 40;
//     final maxCenterY = heightMinusGround - spacing / 2 - 40;
//     final centerY = minCenterY +
//         _random.nextDouble() * (maxCenterY - minCenterY).clamp(20, 400);

//     final topHeight = (centerY - spacing / 2).clamp(20.0, heightMinusGround);
//     final bottomHeight =
//         (heightMinusGround - (centerY + spacing / 2)).clamp(20.0, heightMinusGround);

//     addAll([
//       Pipe(pipePosition: PipePosition.top, height: topHeight),
//       Pipe(pipePosition: PipePosition.bottom, height: bottomHeight),
//     ]);
//   }

//   void updateScore() {
//     gameRef.bird.score += 1;
//   }

//   @override
//   void update(double dt) {
//     super.update(dt);
//     position.x -= Config.gameSpeed * dt;

//     if (position.x < -Config.pipeWidth) {
//       removeFromParent();
//       updateScore();
//     }

//     if (gameRef.isHit) {
//       removeFromParent();
//     }
//   }
// }

// import 'dart:math';

// import 'package:flappy_bird_game/flame_io.dart';
// import 'package:flappy_bird_game/game_io.dart';

// // ignore: deprecated_member_use
// class PipeGroup extends PositionComponent with HasGameRef<FlappyBirdGame> {
//   PipeGroup();

//   final _random = Random();

//   @override
//   Future<void> onLoad() async {
//     position.x = gameRef.size.x;

//     final heightMinusGround = gameRef.size.y - Config.groundHeight;
//     final spacing = 100 + _random.nextDouble() * (heightMinusGround / 4);
//     final centerY =
//         spacing + _random.nextDouble() * (heightMinusGround - spacing);

//     addAll([
//       Pipe(pipePosition: PipePosition.top, height: centerY - spacing / 2),
//       Pipe(
//         pipePosition: PipePosition.bottom,
//         height: heightMinusGround - (centerY + spacing / 2),
//       ),
//     ]);
//   }

//   void updateScore() {
//     gameRef.bird.score += 1;
//     // FlameAudio.play(Assets.point);
//   }

//   @override
//   void update(double dt) {

    
//     super.update(dt);
//     position.x -= Config.gameSpeed * dt;

//     if (position.x < -10) {
//       removeFromParent();
//       updateScore();
//     }

//     if (gameRef.isHit) {
//       removeFromParent();
//       gameRef.isHit = false;
//     }
//   }


// }
