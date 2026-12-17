class GameTheme {
  const GameTheme({
    required this.id,
    required this.title,
    required this.background,
    required this.ground,
    required this.clouds,
    required this.pipe,
    required this.pipeRotated,
    required this.birdMidFlap,
    required this.birdUpFlap,
    required this.birdDownFlap,
    required this.menu,
    required this.message,
    required this.gameOver,
    this.homeBgm = 'audio/home_bgm.ogg',
    this.gamePlayBgm = 'audio/gameplay_bgm.ogg',
    this.flySound = 'fly.wav',
    this.collisionSound = 'collision.wav',
    this.pointSound = 'point.wav',
    this.restartSound = 'restart.wav',
    this.groundHeight = 110.0,
    this.cloudsHeight = 70.0,
    this.gameSpeed = 200.0,
    this.pipeInterval = 1.5,
    this.pipeGap = 185.0,
    this.pipeWidth = 56.0,
    this.birdGravity = 550.0,
    this.jumpVelocity = -240.0,
    this.holdLiftVelocity = -190.0,
  });

  final String id;
  final String title;

  // Flame image assets (under assets/images/)
  final String background;
  final String ground;
  final String clouds;
  final String pipe;
  final String pipeRotated;
  final String birdMidFlap;
  final String birdUpFlap;
  final String birdDownFlap;

  // Flutter UI image assets
  final String menu;
  final String message;
  final String gameOver;

  // Background music (FlameAudio.bgm expects path relative to assets/, e.g. 'audio/home.mp3')
  final String homeBgm;
  final String gamePlayBgm;

  // One-shot gameplay & UI sound effects (FlameAudio.play expects path relative to assets/audio/)
  final String flySound;
  final String collisionSound;
  final String pointSound;
  final String restartSound;

  // Tunable gameplay values
  final double groundHeight;
  final double cloudsHeight;
  final double gameSpeed;
  final double pipeInterval;
  final double pipeGap;
  final double pipeWidth;
  final double birdGravity;
  final double jumpVelocity;
  final double holdLiftVelocity;
}
