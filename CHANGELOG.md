# Changelog

All notable changes to this project are documented in this file.

## [1.0.0] - 2026-12-17

**Author:** AmmarDev99

### Added

- Added `SpeakerButton` (`lib/widgets/speaker_sound.dart`) with `Off`, `Low`, and `On` states styled with a `Colors.grey[200]` fill and placed on `MainMenuScreen`.
- Added controller and theme scaffolding (`lib/controllers/`, `lib/controller_io.dart`, `lib/themes/`) to support centralized sound control and multi-theme reskinning.
- Added **Home** and **Restart** actions on `GameOverScreen` with pipe cleanup and bird state reset.

### Changed

- Routed bird flap, collision, and pipe scoring sound effects through centralized audio handling rather than direct scattered calls.
- Refined `FlappyBirdGame`, `Bird`, `Pipe`, `PipeGroup`, `Background`, and `Ground` update/collision guards and removed legacy commented-out code blocks.
- Standardized asset constants in `lib/config/assets.dart` (fixing `Assets.background`) and organized gameplay constants in `lib/config/configuration.dart`.

### Fixed

- Resolved the missing `Overlay` assertion on `SpeakerButton` by avoiding `RawTooltip` when mounted without an ancestor `Overlay`.
- Fixed `IconButton.filled` background styling to use `IconButton.styleFrom(backgroundColor: Colors.grey[200])`.
- Fixed missing `playSound` method references in `Bird` and `PipeGroup`.
