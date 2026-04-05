# Teresa App - Complete Build Guide

## 🚀 Option 1: Build Locally (Recommended)

### Prerequisites
1. Install Flutter: https://docs.flutter.dev/get-started/install
2. Install Android Studio (for Android SDK)
3. Accept Android licenses: `flutter doctor --android-licenses`

### Build Steps
```bash
# Navigate to app
cd teresa-app/android-app

# Get dependencies
flutter pub get

# Build APK
flutter build apk --release
```

### APK Location
```
build/app/outputs/flutter-apk/app-release.apk
```

---

## 🌐 Option 2: GitHub Actions (Free)

### Steps
1. Create a GitHub repository
2. Push the `teresa-app` folder
3. Go to Actions → "Build Teresa APK"
4. Download APK from Artifacts

---

## 📱 Features

### Voice Assistant
- Wake word: "Hey Teresa"
- Voice recognition (Arabic + English)
- Text-to-speech responses

### Remote Control
- SMS (send/receive)
- Location tracking
- Camera capture
- App management
- Notifications

### UI
- Dark gradient theme
- Animated voice orb
- Wave visualizer
- Modern Material Design 3

---

## 🎨 Customization

### Change Server URL
Edit `lib/services/api_service.dart`:
```dart
static const String baseUrl = 'https://your-server.com/api';
```

### Change App Name
Edit `android/app/src/main/AndroidManifest.xml`:
```xml
android:label="Your App Name"
```

---

## 🔧 Troubleshooting

### "Gradle daemon disappeared"
- Reduce memory in `gradle.properties`
- Use `--no-daemon` flag

### "Kernel snapshot failed"
- Clean build: `flutter clean`
- Delete `.dart_tool` folder
- Try again

### "SDK location not found"
- Set `ANDROID_HOME` environment variable
- Or create `local.properties` with `sdk.dir=/path/to/sdk`

---

Made with ❤️ by Teresa 🐆
