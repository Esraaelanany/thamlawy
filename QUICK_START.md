# تشغيل تطبيق ثملاوي العقارية

## الخطوات السريعة

### 1. إعداد Firebase
```bash
# 1. اذهب إلى https://console.firebase.google.com/
# 2. أنشئ مشروع جديد باسم "thamlaway"
# 3. فعّل Authentication (Email/Password)
# 4. فعّل Firestore Database
# 5. فعّل Storage
# 6. حمل google-services.json وضعه في android/app/
```

### 2. تحديث Firebase Configuration
```bash
# افتح lib/firebase_options.dart
# استبدل القيم الافتراضية بقيمك من Firebase Console
```

### 3. تشغيل التطبيق
```bash
flutter run
```

## الميزات المتوفرة

✅ **تسجيل الدخول والحساب**
- تسجيل حساب جديد
- تسجيل الدخول
- تسجيل الخروج

✅ **إدارة العقارات**
- عرض العقارات
- فلترة (بيع/إيجار)
- البحث في العقارات
- تفاصيل العقار
- إضافة عقار جديد مع صورة

✅ **Firebase Integration**
- Authentication
- Firestore Database
- Storage للصور

## بيانات تجريبية

التطبيق يحتوي على بيانات وهمية جاهزة:
- 5 عقارات متنوعة
- صور من picsum.photos
- بيانات باللغة العربية

## استكشاف الأخطاء

### إذا ظهر خطأ Firebase
1. تأكد من تحديث `firebase_options.dart`
2. تأكد من وجود `google-services.json`
3. تأكد من تفعيل الخدمات في Firebase Console

### إذا ظهر خطأ في الصور
1. تأكد من إعطاء صلاحيات الكاميرا
2. تأكد من إعداد Storage في Firebase

## الدعم

التطبيق جاهز للتشغيل بعد إعداد Firebase فقط!
