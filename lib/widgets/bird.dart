import 'package:flame_audio/flame_audio.dart';
import 'package:flappy_bird_game/flame_io.dart';
import 'package:flappy_bird_game/game_io.dart';

class Bird extends SpriteGroupComponent<BirdMovement>
        // ignore: deprecated_member_use
        with
        // ignore: deprecated_member_use
        HasGameRef<FlappyBirdGame>,
        CollisionCallbacks {
  Bird();

  int score = 0;
  double _velocityY = 0;
  bool _isHoldingFly = false;

  @override
  Future<void> onLoad() async {
    final birdMidFlap = await gameRef.loadSprite(Assets.birdMidFlap);
    final birdUpFlap = await gameRef.loadSprite(Assets.birdUpFlap);
    final birdDownFlap = await gameRef.loadSprite(Assets.birdDownFlap);

    size = Vector2(50, 40);
    position = Vector2(50, gameRef.size.y / 2 - size.y / 2);

    sprites = {
      BirdMovement.middle: birdMidFlap,
      BirdMovement.up: birdUpFlap,
      BirdMovement.down: birdDownFlap,
    };
    current = BirdMovement.middle;

    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (_isHoldingFly) {
      _velocityY = Config.holdLiftVelocity;
      current = BirdMovement.up;
    } else {
      _velocityY += Config.birdGravity * dt;
      if (_velocityY > 120) {
        current = BirdMovement.down;
      } else if (_velocityY >= -40) {
        current = BirdMovement.middle;
      }
    }

    position.y += _velocityY * dt;

    if (position.y < 0) {
      position.y = 0;
      gameOver();
    }
  }

  void fly() {
    _velocityY = Config.jumpVelocity;
    FlameAudio.play(Assets.flying);

    current = BirdMovement.up;
    add(
      ScaleEffect.by(
        Vector2(1.0, 1.0),
        EffectController(duration: 0.1),
        onComplete: () {
          if (!_isHoldingFly && _velocityY >= 0) {
            current = BirdMovement.middle;
          }
        },
      ),
    );
  }

  void startHoldingFly() {
    if (gameRef.isHit) return;
    _isHoldingFly = true;
    _velocityY = Config.holdLiftVelocity;
    current = BirdMovement.up;
  }

  void stopHoldingFly() {
    _isHoldingFly = false;
  }

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    super.onCollisionStart(intersectionPoints, other);
    gameOver();
  }

  void reset() {
    position = Vector2(50, gameRef.size.y / 2 - size.y / 2);
    _velocityY = 0;
    _isHoldingFly = false;
    current = BirdMovement.middle;
    score = 0;
    gameRef.isHit = false;
  }

  void gameOver() {
    _isHoldingFly = false;
    FlameAudio.play(Assets.collision);

    if (gameRef.isHit) return;
    gameRef.isHit = true;
    gameRef.overlays.add('gameOver');
    gameRef.pauseEngine();
  }
}


// // import 'package:flame/components.dart';
// import 'package:flutter/material.dart';
// import 'package:flappy_bird_game/flame_io.dart';
// import 'package:flappy_bird_game/game_io.dart';

// class Bird extends SpriteGroupComponent<BirdMovement>
//     // ignore: deprecated_member_use
//     with HasGameRef<FlappyBirdGame>, CollisionCallbacks {
//   Bird();

//   int score = 0;

//   @override
//   Future<void> onLoad() async {
//     final birdMidFlap = await gameRef.loadSprite(Assets.birdMidFlap);
//     final birdUpFlap = await gameRef.loadSprite(Assets.birdUpFlap);
//     final birdDownFlap = await gameRef.loadSprite(Assets.birdDownFlap);

//     gameRef.bird;

//     size = Vector2(50, 40);
//     position = Vector2(50, gameRef.size.y / 2 - size.y / 2);
//     current = BirdMovement.middle;
//     sprites = {
//       BirdMovement.middle: birdMidFlap,
//       BirdMovement.up: birdUpFlap,
//       BirdMovement.down: birdDownFlap,
//     };

//     add(CircleHitbox());
//   }

//   @override
//   void update(double dt) {
//     super.update(dt);
//     position.y += Config.birdVelocity * dt;
//     if (position.y < 1) {
//       gameOver();
//     }
//   }

//   void fly() {
//     add(
//       MoveByEffect(
//         Vector2(0, Config.gravity),
//         EffectController(duration: 0.2, curve: Curves.decelerate),
//         onComplete: () => current = BirdMovement.down,
//       ),
//     );
//     // FlameAudio.play(Assets.flying);
//     current = BirdMovement.up;
//   }

//   @override
//   void onCollisionStart(
//     Set<Vector2> intersectionPoints,
//     PositionComponent other,
//   ) {
//     super.onCollisionStart(intersectionPoints, other);

//     gameOver();
//   }

//   void reset() {
//     position = Vector2(50, gameRef.size.y / 2 - size.y / 2);
//     score = 0;
//   }

//   void gameOver() {
//     // FlameAudio.play(Assets.collision);
//     game.isHit = true;
//     gameRef.overlays.add('gameOver');
//     gameRef.pauseEngine();
//   }
// }
