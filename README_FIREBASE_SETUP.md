# إعداد تطبيق ثملاوي العقارية مع Firebase

## المتطلبات
- Flutter SDK 3.9.0 أو أحدث
- Android Studio أو VS Code
- حساب Google (لإعداد Firebase)

## خطوات الإعداد

### 1. إعداد Firebase Project

1. اذهب إلى [Firebase Console](https://console.firebase.google.com/)
2. أنشئ مشروع جديد باسم "thamlaway"
3. فعّل Authentication و Firestore و Storage

### 2. إعداد Authentication
1. في Firebase Console، اذهب إلى Authentication > Sign-in method
2. فعّل "Email/Password" provider
3. احفظ إعدادات المصادقة

### 3. إعداد Firestore Database
1. اذهب إلى Firestore Database
2. أنشئ قاعدة بيانات في وضع الإنتاج
3. اختر موقع قريب منك (مثل asia-southeast1)
4. ابدأ مجموعة "properties" فارغة

### 4. إعداد Storage
1. اذهب إلى Storage
2. ابدأ Storage
3. اختر نفس موقع Firestore

### 5. تحديث ملفات التكوين

#### Android
1. في Firebase Console، اذهب إلى Project Settings > General
2. أضف تطبيق Android:
   - Package name: `com.example.thamlawey`
   - Download `google-services.json`
   - ضع الملف في `android/app/`

#### iOS (اختياري)
1. أضف تطبيق iOS:
   - Bundle ID: `com.example.thamlawey`
   - Download `GoogleService-Info.plist`
   - ضع الملف في `ios/Runner/`

### 6. تحديث Firebase Options

قم بتحديث ملف `lib/firebase_options.dart` بالمعلومات الصحيحة من Firebase Console:

```dart
static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'YOUR_API_KEY',
  appId: 'YOUR_APP_ID',
  messagingSenderId: 'YOUR_SENDER_ID',
  projectId: 'thamlaway',
  storageBucket: 'thamlaway.appspot.com',
);
```

### 7. تشغيل التطبيق

```bash
# تثبيت Dependencies
flutter pub get

# تشغيل التطبيق
flutter run
```

## الميزات المتوفرة

### ✅ تم إنجازه
- [x] تسجيل الدخول وتسجيل الحساب
- [x] الصفحة الرئيسية مع عرض العقارات
- [x] فلترة العقارات (بيع/إيجار)
- [x] البحث في العقارات
- [x] صفحة تفاصيل العقار
- [x] إضافة عقار جديد مع رفع الصور
- [x] ربط كامل مع Firebase (Auth + Firestore + Storage)
- [x] بيانات وهمية للعقارات
- [x] واجهة مستخدم عربية

### 🔄 قيد التطوير
- [ ] تحرير العقارات
- [ ] حذف العقارات
- [ ] إدارة الملف الشخصي
- [ ] إشعارات
- [ ] المفضلة
- [ ] خريطة المواقع

## هيكل المشروع

```
lib/
├── models/
│   └── Property.dart          # موديل بيانات العقار
├── services/
│   ├── auth_service.dart      # خدمة المصادقة
│   └── property_service.dart  # خدمة إدارة العقارات
├── screens/
│   ├── auth/
│   │   ├── login_screen.dart     # تسجيل الدخول
│   │   └── sign_up_screen.dart   # تسجيل الحساب
│   ├── home/
│   │   └── home_screen.dart      # الصفحة الرئيسية
│   └── property/
│       ├── property_details_screen.dart  # تفاصيل العقار
│       └── add_property_screen.dart      # إضافة عقار
├── components/                # مكونات قابلة لإعادة الاستخدام
├── constants.dart            # الثوابت
└── main.dart                 # نقطة البداية
```

## استكشاف الأخطاء

### مشاكل شائعة

1. **خطأ في Firebase Configuration**
   - تأكد من تحديث `firebase_options.dart`
   - تأكد من وجود `google-services.json` في المكان الصحيح

2. **خطأ في الصور**
   - تأكد من إعطاء صلاحيات الكاميرا والصور
   - تأكد من إعداد Storage في Firebase

3. **خطأ في المصادقة**
   - تأكد من تفعيل Email/Password في Firebase Console
   - تأكد من إعدادات الأمان

## الدعم

للمساعدة أو الاستفسارات، يرجى التواصل مع فريق التطوير.

---

**ملاحظة**: هذا التطبيق جاهز للتشغيل بعد إكمال إعداد Firebase كما هو موضح أعلاه.
