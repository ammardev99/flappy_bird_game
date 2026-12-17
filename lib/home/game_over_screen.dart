import 'package:flutter/material.dart';

import '../game_io.dart';

class GameOverScreen extends StatelessWidget {
  final FlappyBirdGame game;
  final VoidCallback? onHomePressed;

  static const String id = 'gameOver';

  const GameOverScreen({super.key, required this.game, this.onHomePressed});

  void _handleRestart() {
    game.restartGame();
  }

  void _handleHome() {
    if (onHomePressed != null) {
      onHomePressed!();
      return;
    }
    game.returnToMenu();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black38,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Score: ${game.bird.score}',
              style: const TextStyle(
                fontSize: 60,
                color: Colors.white,
                fontFamily: 'Game',
              ),
            ),
            const SizedBox(height: 20),
            Image.asset(Assets.gameOver),
            const SizedBox(height: 10),

            TextButton(
              onPressed: _handleHome,
              child: const Text(
                'Home',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontFamily: 'Game',
                ),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _handleRestart,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 12,
                ),
              ),
              child: const Text(
                'Restart',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
