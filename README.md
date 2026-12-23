# Finger Tap Game

A two-player game on one screen. Each player taps their side to expand its coloured area and score five points per tap.

## Try it

Place the phone between two players and press **START**. Tap your side until one colour crosses the winning threshold. The result screen shows the winning player and score.

## Run locally

Install Flutter and start an emulator or connect a device. Check the setup with `flutter doctor`, then run the following commands.

```sh
git clone https://github.com/SantheeshCS/finger_tap_game.git
cd finger_tap_game
flutter pub get
flutter run
```

The interface and state logic are in [lib/main.dart](lib/main.dart). See [pubspec.yaml](pubspec.yaml) for dependencies and SDK requirements.
