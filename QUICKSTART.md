# Quick Start Guide

## Run the App

```bash
# 1. Get dependencies
flutter pub get

# 2. Run on connected device
flutter run

# Or run on specific device
flutter devices
flutter run -d <device-id>
```

## Build APK

```bash
# Option 1: Use the build script
./build_apk.sh

# Option 2: Manual build
flutter build apk --release
```

APK will be at: `build/app/outputs/flutter-apk/app-release.apk`

## Project Structure

```
lib/
├── data/
│   ├── models/
│   │   ├── ambience.dart          # Ambience data model
│   │   └── reflection.dart        # Reflection data model
│   └── repositories/
│       ├── ambience_repository.dart   # Loads ambiences from JSON
│       └── reflection_repository.dart # Hive persistence
├── features/
│   ├── ambience/
│   │   ├── ambience_list_screen.dart    # Home screen
│   │   ├── ambience_details_screen.dart # Details view
│   │   └── ambience_provider.dart       # State management
│   ├── player/
│   │   ├── session_player_screen.dart   # Full player
│   │   └── player_provider.dart         # Audio & timer logic
│   └── journal/
│       ├── reflection_screen.dart       # Post-session journal
│       ├── journal_history_screen.dart  # All reflections
│       ├── reflection_detail_screen.dart # Single reflection
│       └── journal_provider.dart        # Persistence logic
├── shared/
│   ├── theme/
│   │   └── app_theme.dart          # App-wide theme
│   └── widgets/
│       └── mini_player.dart        # Bottom mini player
└── main.dart                       # App entry point

assets/
├── data/
│   └── ambiences.json              # 6 ambiences data
├── audio/
│   └── *.mp3                       # Audio files
└── images/
    └── *.jpg                       # Placeholder images
```

## Key Features

✅ Browse 6 ambiences with search & filter
✅ Immersive session player with audio
✅ Mini player for background sessions
✅ Post-session reflection journal
✅ Journal history with mood tracking
✅ Local persistence with Hive

## Tech Stack

- **State Management**: Riverpod
- **Persistence**: Hive
- **Audio**: audioplayers
- **Architecture**: Clean Architecture (Repository Pattern)

## Test Flow

1. Launch → See ambiences
2. Search/Filter → Results update
3. Tap ambience → See details
4. Start session → Player opens
5. Audio plays → Timer counts
6. Navigate back → Mini player appears
7. End session → Reflection screen
8. Save reflection → View in history

## Troubleshooting

**Audio not playing?**
- Check assets are included in pubspec.yaml
- Verify audio files exist in assets/audio/

**Build errors?**
- Run: `flutter clean && flutter pub get`
- Regenerate adapters: `dart run build_runner build --delete-conflicting-outputs`

**Hive errors?**
- Delete app data and reinstall
- Check Hive adapters are registered in main.dart

## Development

```bash
# Hot reload during development
flutter run

# Analyze code
flutter analyze

# Format code
dart format lib/

# Generate Hive adapters after model changes
dart run build_runner build --delete-conflicting-outputs
```

## Contact

For questions, refer to README.md or IMPLEMENTATION.md
