import 'package:flappy_bird_game/flame_io.dart';
import 'package:flappy_bird_game/game_io.dart';
import 'package:flutter/painting.dart';

class FlappyBirdGame extends FlameGame
    with TapCallbacks, HasCollisionDetection {
  FlappyBirdGame();

  late Bird bird;
  Timer interval = Timer(Config.pipeInterval, repeat: true);
  bool isHit = false;
  late TextComponent score;

  @override
  Future<void> onLoad() async {
    bird = Bird();
    score = buildScore();

    await addAll([
      Background(),
      Ground(),
      bird,
      score,
    ]);

    interval.onTick = () => add(PipeGroup());
  }

  TextComponent buildScore() {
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
  void onTapDown(TapDownEvent event) {
    bird.fly();
  }

  @override
  void onLongTapDown(TapDownEvent event) {
    bird.startHoldingFly();
  }

  @override
  void onTapUp(TapUpEvent event) {
    bird.stopHoldingFly();
  }

  @override
  void onTapCancel(TapCancelEvent event) {
    bird.stopHoldingFly();
  }

  @override
  void update(double dt) {
    super.update(dt);
    interval.update(dt);
    score.text = 'Score: ${bird.score}';
  }
}

// import 'package:flame/input.dart';
// import 'package:flappy_bird_game/flame_io.dart';
// import 'package:flappy_bird_game/game_io.dart';
// import 'package:flutter/painting.dart';

// // ignore: deprecated_member_use
// class FlappyBirdGame extends FlameGame with TapDetector, HasCollisionDetection {
//   FlappyBirdGame();

//   late Bird bird;
//   Timer interval = Timer(Config.pipeInterval, repeat: true);
//   bool isHit = false;
//   late TextComponent score;

//   @override
//   Future<void> onLoad() async {
//     bird = Bird();
//     score = buildScore();

//     await addAll([
//       Background(),
//       Ground(),
//       bird,
//       score,
//     ]);

//     interval.onTick = () => add(PipeGroup());
//   }

//   TextComponent buildScore() {
//     return TextComponent(
//       position: Vector2(size.x / 2, size.y * 0.1),
//       anchor: Anchor.center,
//       textRenderer: TextPaint(
//         style: const TextStyle(
//           fontSize: 40,
//           fontFamily: 'Game',
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//   }

//   @override
//   void onTap() {
//     bird.fly();
//   }

//   @override
//   void update(double dt) {
//     super.update(dt);
//     interval.update(dt);
//     score.text = 'Score: ${bird.score}';
//   }
// }

// import 'package:flappy_bird_game/flame_io.dart';
// import 'package:flappy_bird_game/game_io.dart';
// import 'package:flame/input.dart';
// import 'package:flutter/painting.dart';

// // ignore: deprecated_member_use
// class FlappyBirdGame extends FlameGame with TapDetector, HasCollisionDetection {
//   FlappyBirdGame();

//   late Bird bird;
//   Timer interval = Timer(Config.pipeInterval, repeat: true);
//   bool isHit = false;
//   late TextComponent score;
//   @override
//   Future<void> onLoad() async {
//     addAll([Background(), Ground(), bird = Bird(), score = buildScore()]);

//     interval.onTick = () => add(PipeGroup());
//   }

//   TextComponent buildScore() {
//     return TextComponent(
//       position: Vector2(size.x / 2, size.y / 2 * 0.2),
//       anchor: Anchor.center,
//       textRenderer: TextPaint(
//         style: const TextStyle(
//           fontSize: 40,
//           fontFamily: 'Game',
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//   }

//   @override
//   void onTap() {
//     bird.fly();
//   }

//   @override
//   void update(double dt) {
//     super.update(dt);
//     interval.update(dt);
//     score.text = 'Score: ${bird.score}';
//   }
// }
