#!/bin/bash

# Teresa App - Build Script
# This script builds the APK file

echo "🐆 Building Teresa App..."
echo ""

# Navigate to app directory
cd "$(dirname "$0")/android-app"

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed!"
    echo "Please install Flutter from: https://flutter.dev"
    exit 1
fi

# Get dependencies
echo "📦 Getting dependencies..."
flutter pub get

# Build APK
echo ""
echo "🔨 Building APK..."
flutter build apk --release

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Build successful!"
    echo "📱 APK location: build/app/outputs/flutter-apk/app-release.apk"
    echo ""
    echo "To install on device:"
    echo "  flutter install"
else
    echo ""
    echo "❌ Build failed!"
    exit 1
fi
