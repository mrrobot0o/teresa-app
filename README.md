# 🐆 Teresa - Your AI Assistant

تطبيق مساعد ذكي متكامل للتحكم بالهاتف عن بعد وبالصوت.

## 📱 الميزات

### من الهاتف
- **Voice Assistant**: "Hey Teresa" للتفعيل بالصوت
- **Speech Recognition**: تحويل الصوت لنص
- **Text-to-Speech**: Teresa تتكلم معك
- **تصميم عصري وجذاب** أفضل من Siri

### عن بعد (عبر API)
- إرسال واستقبال SMS
- قراءة الإشعارات
- مشاركة الموقع GPS
- الكاميرا (صور من الأمام/الخلف)
- قائمة التطبيقات
- أوامر Shell

---

## 🚀 كيف تبني الـ APK

### الطريقة 1: GitHub Actions (الأسهل)

1. أنشئ repository جديد على GitHub
2. ارفع هذا المشروع:
```bash
cd teresa-app
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/teresa-app.git
git push -u origin main
```
3. روح لـ **Actions** في الـ repository
4. اضغط **Build Teresa APK**
5. انتظر البناء (3-5 دقائق)
6. حمّل الـ APK من **Artifacts**

### الطريقة 2: محلياً على جهازك

1. ثبّت Flutter: https://flutter.dev
2. افتح Terminal:
```bash
cd teresa-app/android-app
flutter pub get
flutter build apk --release
```
3. الـ APK سيكون في: `build/app/outputs/flutter-apk/app-release.apk`

---

## 🖥️ تشغيل الـ API Server

```bash
cd teresa-app/api-server
npm install
npm start
```

الخادم سيعمل على: `http://localhost:3000`

---

## 📡 API Endpoints

| Endpoint | Description |
|----------|-------------|
| `GET /api/devices` | قائمة الأجهزة المتصلة |
| `POST /api/command` | إرسال أمر للهاتف |
| `GET /api/sms/:deviceId` | قراءة SMS |
| `POST /api/sms/send` | إرسال SMS |
| `GET /api/location/:deviceId` | الحصول على الموقع |
| `POST /api/camera/capture` | التقاط صورة |
| `GET /api/apps/:deviceId` | قائمة التطبيقات |
| `GET /api/notifications/:deviceId` | قراءة الإشعارات |

---

## 🔒 الأمان

- غيّر `JWT_SECRET` و `API_KEY` في `.env`
- استخدم HTTPS في الإنتاج
- قيّد صلاحيات Android حسب الحاجة

---

## 📂 هيكل المشروع

```
teresa-app/
├── android-app/           # تطبيق Flutter
│   ├── lib/
│   │   ├── main.dart
│   │   ├── screens/       # الشاشات
│   │   ├── widgets/       # العناصر
│   │   ├── providers/     # State management
│   │   └── services/      # API services
│   ├── assets/            # الصور والأصوات
│   └── pubspec.yaml       # Dependencies
│
├── api-server/            # خادم Node.js
│   └── src/
│       └── index.js
│
└── .github/
    └── workflows/
        └── build.yml      # GitHub Actions
```

---

## 🎨 التصميم

- ألوان بنفسجية متدرجة
- تأثيرات متحركة
- Wave visualizer للصوت
- UI عصري وبسيط

---

Made with ❤️ by Teresa 🐆
