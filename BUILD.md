# Teresa App - Build APK

## Quick Start (Recommended)

Since GitHub Actions is having issues, build locally:

### Requirements
- Flutter SDK 3.19+
- Android Studio / Android SDK
- Java 17

### Steps

1. **Clone the repo:**
   ```bash
   git clone https://github.com/mrrobot0o/teresa-app.git
   cd teresa-app/android-app
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Build APK:**
   ```bash
   flutter build apk --release
   ```

4. **Find APK:**
   ```
   build/app/outputs/flutter-apk/app-release.apk
   ```

## Alternative: Codemagic (Free for Flutter)

1. Go to https://codemagic.io
2. Sign in with GitHub
3. Add your repository: mrrobot0o/teresa-app
4. Select Flutter workflow
5. Build! (takes ~10 min)

## Need Help?

- Flutter install: https://docs.flutter.dev/get-started/install
- Android setup: https://docs.flutter.dev/get-started/install/android
