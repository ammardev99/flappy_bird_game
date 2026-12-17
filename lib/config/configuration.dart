class Config {
  Config._();

  // World & obstacles
  static const double groundHeight = 110.0;
  static const double cloudsHeight = 70.0;
  static const double gameSpeed = 200.0;
  static const double pipeInterval = 1.5;
  static const double pipeGap = 185.0;
  static const double pipeWidth = 56.0;

  // Bird physics (px/s^2 and px/s; negative Y is upward)
  static const double birdGravity = 550.0;
  static const double jumpVelocity = -240.0;
  static const double holdLiftVelocity = -190.0;
}
