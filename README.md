# ArvyaX - Immersive Session + Reflection App

A minimal, clean Flutter application for immersive meditation sessions with journaling capabilities.

## Features

- **Ambience Library**: Browse 6 curated ambiences with search and tag filtering
- **Session Player**: Immersive audio playback with timer and controls
- **Mini Player**: Persistent player across screens
- **Reflection Journal**: Post-session journaling with mood tracking
- **Journal History**: View all past reflections
- **Local Persistence**: All data stored locally using Hive

## How to Run

### Prerequisites
- Flutter SDK (3.10.3 or higher)
- Dart SDK
- Android Studio / Xcode (for mobile builds)

### Steps

1. **Install dependencies**:
```bash
flutter pub get
```

2. **Generate Hive adapters** (already done):
```bash
dart run build_runner build --delete-conflicting-outputs
```

3. **Run the app**:
```bash
# For Android
flutter run

# For iOS
flutter run -d ios

# For specific device
flutter devices
flutter run -d <device-id>
```

4. **Build APK**:
```bash
flutter build apk --release
# APK will be at: build/app/outputs/flutter-apk/app-release.apk
```

## Architecture

### Folder Structure

```
lib/
├── data/
│   ├── models/           # Data models (Ambience, Reflection)
│   └── repositories/     # Data access layer
├── features/
│   ├── ambience/         # Ambience browsing & details
│   ├── player/           # Session player & controls
│   └── journal/          # Reflection & history
├── shared/
│   ├── theme/            # App theme
│   └── widgets/          # Reusable widgets (MiniPlayer)
└── main.dart             # App entry point
```

### State Management: Riverpod

**Why Riverpod?**
- Compile-safe provider system
- Better testability than Provider
- No BuildContext required
- Excellent for complex state dependencies

**Data Flow:**
```
Repository → Provider → Controller/Notifier → UI
```

**Example Flow:**
1. `AmbienceRepository` loads JSON data
2. `ambiencesProvider` exposes data as FutureProvider
3. `filteredAmbiencesProvider` applies search/filter logic
4. UI widgets consume filtered data via `ref.watch()`

### Key Providers

- **ambiencesProvider**: Loads ambiences from JSON
- **filteredAmbiencesProvider**: Applies search/tag filters
- **sessionControllerProvider**: Manages audio playback & timer
- **reflectionsProvider**: Loads journal history from Hive

### Persistence: Hive

**Why Hive?**
- Fast, lightweight NoSQL database
- Type-safe with code generation
- Perfect for local-first apps
- No native dependencies

**Stored Data:**
- Reflections (journal entries with mood & timestamp)
- Session state (for mini-player restoration)

## Packages Used

| Package | Purpose |
|---------|---------|
| `flutter_riverpod` | State management - compile-safe, testable |
| `hive` + `hive_flutter` | Local NoSQL database for persistence |
| `audioplayers` | Audio playback with loop support |
| `path_provider` | Access device storage paths |
| `hive_generator` | Generate type adapters for Hive |
| `build_runner` | Code generation tool |

## Key Implementation Details

### Audio Playback
- Uses `audioplayers` package with `ReleaseMode.loop`
- Audio loops continuously until session timer completes
- Session duration independent of audio length
- Proper cleanup on session end

### Session Timer
- Separate timer from audio playback
- Tracks elapsed time vs total duration
- Auto-ends session when duration reached
- Persists state for mini-player

### Mini Player
- Appears when session active and user navigates away
- Shows progress indicator, title, play/pause
- Tapping returns to full player
- Visible on home and details screens

### Search & Filter
- Client-side filtering (no backend needed)
- Search by title or description
- Filter by tag (Focus/Calm/Sleep/Reset)
- Empty state with clear filters button

## Tradeoffs & Future Improvements

### With 2 More Days, I Would Add:

1. **Better Audio Assets**
   - High-quality ambient soundscapes
   - Multiple audio layers per ambience
   - Fade in/out transitions

2. **Enhanced Animations**
   - More sophisticated breathing animations
   - Particle systems for each ambience type
   - Smooth transitions between screens

3. **App Lifecycle Handling**
   - Pause timer when app backgrounds
   - Resume correctly on foreground
   - Handle phone calls/interruptions

4. **Analytics**
   - Local event logging (session_start, session_end, journal_saved)
   - Session completion rates
   - Most popular ambiences

5. **Accessibility**
   - Screen reader support
   - Larger text size handling
   - High contrast mode
   - Keyboard navigation

6. **Testing**
   - Unit tests for providers
   - Widget tests for UI components
   - Integration tests for full flows

7. **Performance**
   - Image caching strategy
   - Lazy loading for journal history
   - Memory optimization for long sessions

8. **UX Enhancements**
   - Onboarding flow
   - Session history with stats
   - Favorite ambiences
   - Custom session durations
   - Export journal entries

## Design Decisions

### Why These Choices?

1. **Riverpod over Bloc**: Simpler for this app size, less boilerplate
2. **Hive over SQLite**: Faster for simple key-value storage, no SQL needed
3. **Local JSON over API**: Offline-first, faster load times
4. **Minimal animations**: Focus on stability over flashiness
5. **Single audio loop**: Simpler implementation, reliable playback

### What I Prioritized

- **Clean architecture**: Clear separation of concerns
- **Correctness**: Audio works, persistence works, no crashes
- **Usability**: Intuitive flow, clear feedback
- **Code quality**: Small files, meaningful names, reusable widgets

## Known Limitations

- Placeholder images (empty files)
- Basic audio file (short loop)
- No dark mode (would add with theme tokens)
- No haptic feedback
- No app lifecycle handling
- No analytics logging

## Testing the App

### Test Flow:
1. Launch app → See 6 ambiences
2. Search "Forest" → See filtered results
3. Tap "Focus" chip → See only Focus ambiences
4. Tap "Forest Focus" → See details
5. Tap "Start Session" → Player opens
6. Audio plays, timer counts up
7. Tap back → Mini player appears
8. Tap mini player → Return to full player
9. Tap "End Session" → Confirmation dialog
10. Confirm → Reflection screen
11. Write journal, select mood, save
12. Tap history icon → See saved reflection
13. Tap reflection → See full entry

## Build Information

- **Flutter Version**: 3.10.3
- **Dart Version**: 3.10.0
- **Target SDK**: Android 21+, iOS 12+
- **Build Time**: ~6 hours

## Contact

For questions about implementation decisions or architecture choices, please refer to this README or the inline code comments.

---

**Note**: This is a demonstration project built for the ArvyaX Flutter Developer interview assignment. Focus was on clean architecture, correctness, and usability over pixel-perfect design.
