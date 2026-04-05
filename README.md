# 🐆 Teresa Voice Assistant

A beautiful Flutter voice assistant app with AI-powered responses.

## 📱 Building the APK

### Option 1: Codemagic (Recommended - Free)

1. Go to [Codemagic](https://codemagic.io)
2. Click "Start for free"
3. Sign in with GitHub
4. Click "Add application"
5. Select this repository: `mrrobot0o/teresa-app`
6. Choose Flutter workflow
7. Click "Start new build"
8. Wait ~10 minutes
9. Download your APK! 🎉

### Option 2: Build Locally

```bash
# Install Flutter: https://docs.flutter.dev/get-started/install

# Clone the repo
git clone https://github.com/mrrobot0o/teresa-app.git
cd teresa-app/android-app

# Get dependencies
flutter pub get

# Build APK
flutter build apk --release

# APK location:
# build/app/outputs/flutter-apk/app-release.apk
```

## 🎨 Features

- 🎤 Voice input with beautiful wave animation
- 💬 Chat-style conversation UI
- 🌙 Dark mode support
- ⚡ Fast and responsive
- 🔒 Privacy-focused

## 📂 Project Structure

```
teresa-app/
├── android-app/     # Flutter app
│   ├── lib/
│   │   ├── main.dart
│   │   ├── screens/
│   │   ├── widgets/
│   │   ├── providers/
│   │   └── services/
│   └── pubspec.yaml
└── api-server/      # Node.js backend
    └── src/
        └── index.js
```

## 🚀 API Server

```bash
cd api-server
npm install
npm start
```

## 📄 License

MIT
