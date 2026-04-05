# Teresa - Build Instructions

## 🚀 Quick Start

### Prerequisites
- Flutter SDK (3.0+)
- Node.js (18+)
- Android Studio / Xcode (optional, for building)

---

## 📱 Building the Android App

### 1. Install Flutter dependencies
```bash
cd android-app
flutter pub get
```

### 2. Build APK
```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release
```

### 3. Build App Bundle (for Play Store)
```bash
flutter build appbundle --release
```

### 4. Install on connected device
```bash
flutter install
```

---

## 🖥️ Running the API Server

### 1. Install dependencies
```bash
cd api-server
npm install
```

### 2. Configure environment
```bash
cp .env.example .env
# Edit .env with your settings
```

### 3. Start server
```bash
# Development
npm run dev

# Production
npm start
```

### 4. Deploy to production
The API server can be deployed to:
- PrivateClaw instance
- VPS (DigitalOcean, Linode, etc.)
- Heroku
- Railway
- Render

---

## 📡 API Endpoints

### Authentication
All API requests require Bearer token:
```
Authorization: Bearer YOUR_API_KEY
```

### Devices
- `GET /api/devices` - List connected devices
- `GET /api/device/:id` - Get device info

### SMS
- `GET /api/sms/:deviceId` - Get SMS messages
- `POST /api/sms/send` - Send SMS

### Location
- `GET /api/location/:deviceId` - Get current location

### Camera
- `POST /api/camera/capture` - Capture photo

### Apps
- `GET /api/apps/:deviceId` - List installed apps
- `POST /api/apps/open` - Open an app

### Notifications
- `GET /api/notifications/:deviceId` - Get notifications

### Commands
- `POST /api/command` - Send custom command

---

## 🔧 Configuration

### App Configuration
Edit `lib/services/api_service.dart`:
```dart
static const String baseUrl = 'https://your-server.com/api';
```

### Server Configuration
Edit `.env`:
```
PORT=3000
JWT_SECRET=your-secret-key
API_KEY=your-api-key
```

---

## 🔒 Security Notes

1. **Change default keys** - Always change JWT_SECRET and API_KEY in production
2. **Use HTTPS** - Always use HTTPS in production
3. **Restrict permissions** - Only grant necessary Android permissions
4. **Rate limiting** - Add rate limiting for production use
5. **Database** - Replace in-memory storage with real database

---

## 📂 Project Structure

```
teresa-app/
├── android-app/           # Flutter app
│   ├── lib/
│   │   ├── main.dart      # Entry point
│   │   ├── screens/       # UI screens
│   │   ├── widgets/       # Reusable widgets
│   │   ├── providers/     # State management
│   │   ├── services/      # API & device services
│   │   └── models/        # Data models
│   └── android/           # Android native code
│
├── api-server/            # Node.js API server
│   └── src/
│       └── index.js       # Server entry point
│
└── docs/                  # Documentation
```

---

## 🐛 Troubleshooting

### Flutter build fails
```bash
flutter clean
flutter pub get
flutter build apk
```

### Device not connecting
- Check internet connection
- Verify server URL in app config
- Check firewall settings

### Permissions denied
- Grant all permissions in Android settings
- Enable notification access in settings

---

Made with ❤️ by Teresa
