import 'package:flutter/material.dart';

import '../game_io.dart';

class GameOverScreen extends StatelessWidget {
  final FlappyBirdGame game;
  final VoidCallback? onHomePressed;

  // ignore: use_super_parameters
  const GameOverScreen({Key? key, required this.game, this.onHomePressed})
    : super(key: key);

  @override
  Widget build(BuildContext context) => Material(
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
          const SizedBox(height: 20),
          TextButton(
            onPressed: _onHome,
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
            onPressed: onRestart,
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            child: const Text('Restart', style: TextStyle(fontSize: 20)),
          ),
        ],
      ),
    ),
  );

  void onRestart() {
    game.bird.reset();
    game.overlays.remove('gameOver');
    final existingPipes = game.children.whereType<PipeGroup>().toList();
    game.removeAll(existingPipes);
    game.resumeEngine();
  }

  void _onHome() {
    game.bird.reset();
    game.overlays.remove('gameOver');
    game.overlays.add(
      'mainMenu',
    ); // make sure this matches your overlayBuilderMap key

    final existingPipes = game.children.whereType<PipeGroup>().toList();
    game.removeAll(existingPipes);

    game.pauseEngine();
  }
}

// import 'package:flutter/material.dart';

// import '../game_io.dart';

// class GameOverScreen extends StatelessWidget {
//   final FlappyBirdGame game;

//   // ignore: use_super_parameters
//   const GameOverScreen({Key? key, required this.game}) : super(key: key);

//   @override
//   Widget build(BuildContext context) => Material(
//         color: Colors.black38,
//         child: Center(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(
//                 'Score: ${game.bird.score}',
//                 style: const TextStyle(
//                   fontSize: 60,
//                   color: Colors.white,
//                   fontFamily: 'Game',
//                 ),
//               ),
//               const SizedBox(height: 20),
//               Image.asset(Assets.gameOver),
//               const SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: onRestart,
//                 style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
//                 child: const Text(
//                   'Restart',
//                   style: TextStyle(fontSize: 20),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );

//   void onRestart() {
//     game.bird.reset();
//     game.overlays.remove('gameOver');
//     game.resumeEngine();
//   }
// }
