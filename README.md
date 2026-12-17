# Flappy Bird Game (Flutter + Flame)

A Flutter & Flame Flappy Bird arcade game featuring multi-level sound control, a clean menu overlay, restart/home game-over flow, and a modular theme/controller structure ready for reskinning into themed editions (such as Paper Plane, Flappy Space, Flappy Bee, Jungle Escape, and Flappy Fish).

## Features

- **Gameplay & Controls:** Tap to flap, hold to climb steadily, collision detection, dynamic pipe gaps, and live score tracking.
- **3-Level Sound Control (`Off` / `Low` / `On`):** Speaker toggle button in the main menu (`SpeakerButton`) backed by centralized sound management.
- **Menu & Game Over Flow:** Tap-to-start main menu overlay and a game-over overlay with **Restart** (clears active pipes and resets the bird) and **Home** (returns to the menu cleanly).
- **Theme & Controller Architecture:** Structured with `lib/controllers/`, `lib/controller_io.dart`, `lib/themes/`, and `lib/game_io.dart` to support reusable theme assets and audio across editions.

## Project Structure (`lib/`)

- `main.dart` — App entry point and `GameWidget` overlay setup.
- `game_io.dart` / `flame_io.dart` — Shared barrel exports for game, UI, and Flame components.
- `controller_io.dart` / `controllers/` — Sound state and playback controller logic.
- `themes/` — Theme configuration definitions for reskinning assets and audio.
- `config/assets.dart` & `config/configuration.dart` — Asset paths and tunable gameplay constants.
- `home/flappy_bird_game.dart` — Core Flame game loop and input handlers.
- `home/main_menu_screen.dart` & `home/game_over_screen.dart` — Menu and game-over UI overlays.
- `widgets/bird.dart`, `widgets/pipe.dart`, `widgets/pipe_group.dart`, `widgets/background.dart`, `widgets/ground.dart`, `widgets/speaker_sound.dart` — Game entities and UI controls.

## Getting Started

1. Ensure Flutter and Dart SDKs are installed and configured.
