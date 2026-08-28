Redemptor Achievements Demo

This minimal Flutter app demonstrates an Achievements UI like the screenshot you provided. It includes two cards:
- Steps (6 badges)
- Weight (4 badges)

How to run

1. Install Flutter: https://flutter.dev/docs/get-started/install
2. From this repository root, run:
   - flutter pub get
   - flutter run

What I added

- pubspec.yaml: minimal Flutter project config
- lib/main.dart: the Achievements screen implementation

Next steps you might want

- Replace the placeholder icons with your custom badge artwork and add them to the assets folder (update pubspec.yaml accordingly).
- Wire these achievements up to real user data (steps/weight) and dynamically flip badges between locked/unlocked.
- Add navigation to detail screens for each achievement and persistent storage (SQLite / shared_preferences / backend).

If you'd like, I can:
- Convert this to a full Flutter project with Android/iOS build files.
- Replace the placeholder icons with uploaded images and update assets
- Implement persistence and state management (provider, riverpod, bloc)
