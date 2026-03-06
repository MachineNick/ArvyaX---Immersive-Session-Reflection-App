#!/bin/bash

echo "Building ArvyaX APK..."
echo ""

# Clean previous builds
echo "Cleaning previous builds..."
flutter clean

# Get dependencies
echo "Getting dependencies..."
flutter pub get

# Generate Hive adapters
echo "Generating Hive adapters..."
dart run build_runner build --delete-conflicting-outputs

# Build APK
echo "Building release APK..."
flutter build apk --release

echo ""
echo "✅ Build complete!"
echo "APK location: build/app/outputs/flutter-apk/app-release.apk"
