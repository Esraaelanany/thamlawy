# 🏠 تطبيق ثملاوي العقارية

تطبيق Flutter متكامل لإدارة وعرض العقارات مع دعم كامل للغة العربية وربط مع Firebase.

## 📋 نظرة عامة

تطبيق **ثملاوي العقارية** هو منصة شاملة لإدارة العقارات تتيح للمستخدمين:
- عرض العقارات المتاحة (للبيع/للإيجار)
- إضافة عقارات جديدة مع رفع الصور
- البحث والفلترة في العقارات
- إدارة الحسابات الشخصية
- عرض العقارات العالمية

## ✨ الميزات الرئيسية

### 🔐 المصادقة والأمان
- ✅ تسجيل الدخول باستخدام البريد الإلكتروني وكلمة المرور
- ✅ إنشاء حساب جديد
- ✅ إعادة تعيين كلمة المرور
- ✅ تسجيل الخروج
- ✅ حماية البيانات باستخدام Firebase Authentication

### 🏘️ إدارة العقارات
- ✅ عرض قائمة العقارات مع الصور
- ✅ فلترة العقارات (الكل، للبيع، للإيجار، شائع، مفضل)
- ✅ البحث في العقارات بالعنوان والموقع
- ✅ عرض تفاصيل العقار الكاملة
- ✅ إضافة عقار جديد مع رفع الصور
- ✅ عرض العقارات العالمية

### 🎨 واجهة المستخدم
- ✅ تصميم عصري وجذاب
- ✅ دعم كامل للغة العربية (RTL)
- ✅ دعم الوضع الفاتح والداكن
- ✅ تصميم متجاوب لجميع أحجام الشاشات
- ✅ تجربة مستخدم سلسة

### 🔥 التكامل مع Firebase
- ✅ Firebase Authentication للمصادقة
- ✅ Cloud Firestore لتخزين البيانات
- ✅ Firebase Storage لرفع الصور
- ✅ Real-time updates للبيانات

## 🛠️ التقنيات المستخدمة

- **Flutter** - إطار العمل الرئيسي
- **Dart** - لغة البرمجة
- **Firebase** - Backend as a Service
  - Firebase Authentication
  - Cloud Firestore
  - Firebase Storage
- **Provider** - إدارة الحالة
- **Cached Network Image** - تحسين عرض الصور
- **Flutter Localizations** - دعم اللغات

## 📦 متطلبات التشغيل

- Flutter SDK (3.0 أو أحدث)
- Dart SDK (3.0 أو أحدث)
- Android Studio / VS Code
- حساب Firebase
- جهاز Android/iOS أو محاكي

## 🚀 خطوات التشغيل

### 1. استنساخ المشروع
```bash
git clone <repository-url>
cd thamlawey
```

### 2. تثبيت التبعيات
```bash
flutter pub get
```

### 3. إعداد Firebase

#### أ. إنشاء مشروع Firebase
1. اذهب إلى [Firebase Console](https://console.firebase.google.com/)
2. أنشئ مشروع جديد باسم "thamlawy"
3. أضف تطبيق Android/iOS

#### ب. تفعيل الخدمات
1. **Authentication**: 
   - اذهب إلى Authentication > Sign-in method
   - فعّل Email/Password

2. **Firestore Database**:
   - اذهب إلى Firestore Database
   - أنشئ قاعدة بيانات في وضع الاختبار

3. **Storage**:
   - اذهب إلى Storage
   - ابدأ في وضع الاختبار

#### ج. تحديث الإعدادات
1. انسخ `google-services.json` إلى `android/app/`
2. حدّث `lib/firebase_options.dart` بقيم مشروعك

#### د. قواعد Firestore
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if true;
    }
  }
}
```

#### هـ. قواعد Storage
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /{allPaths=**} {
      allow read, write: if true;
    }
  }
}
```

### 4. تشغيل التطبيق
```bash
flutter run
```

## 📁 هيكل المشروع

```
lib/
├── components/              # مكونات قابلة لإعادة الاستخدام
│   ├── product_card.dart
│   ├── global_property_card.dart
│   └── ...
├── models/                 # نماذج البيانات
│   ├── Property.dart
│   ├── global_property.dart
│   └── ...
├── screens/                # شاشات التطبيق
│   ├── auth/              # صفحات المصادقة
│   │   ├── login_screen.dart
│   │   └── sign_up_screen.dart
│   ├── home/              # الصفحة الرئيسية
│   │   └── home_screen.dart
│   ├── property/           # صفحات العقارات
│   │   ├── property_details_screen.dart
│   │   ├── add_property_screen.dart
│   │   └── property_booking_screen.dart
│   ├── global_properties/  # العقارات العالمية
│   ├── settings/           # الإعدادات
│   └── splash/             # شاشة البداية
├── services/               # الخدمات
│   ├── auth_service.dart
│   ├── property_service.dart
│   └── locale_service.dart
├── constants.dart          # الثوابت
├── routes.dart             # مسارات التطبيق
├── theme.dart              # الثيمات
└── main.dart               # نقطة البداية
```

## 🎯 الصفحات الرئيسية

1. **شاشة البداية (Splash Screen)**
   - عرض شعار التطبيق
   - الانتقال التلقائي للصفحة الرئيسية

2. **صفحة تسجيل الدخول (Login Screen)**
   - تسجيل الدخول بالبريد الإلكتروني
   - رابط لإنشاء حساب جديد
   - إعادة تعيين كلمة المرور

3. **صفحة التسجيل (Sign Up Screen)**
   - إنشاء حساب جديد
   - التحقق من البيانات

4. **الصفحة الرئيسية (Home Screen)**
   - عرض قائمة العقارات
   - شريط البحث
   - فلاتر (الكل، للبيع، للإيجار)
   - زر إضافة عقار جديد

5. **صفحة تفاصيل العقار (Property Details Screen)**
   - عرض جميع تفاصيل العقار
   - معرض الصور
   - معلومات الاتصال
   - زر الحجز

6. **صفحة إضافة عقار (Add Property Screen)**
   - نموذج إضافة عقار جديد
   - رفع الصور
   - حفظ البيانات في Firebase

7. **صفحة العقارات العالمية (Global Properties Screen)**
   - عرض العقارات من دول مختلفة
   - فلترة حسب الدولة

8. **صفحة الإعدادات (Settings Screen)**
   - تغيير اللغة
   - تغيير الثيم (فاتح/داكن)
   - معلومات التطبيق

## 🔧 الملفات المهمة

- `lib/main.dart` - نقطة البداية وتكوين التطبيق
- `lib/routes.dart` - تعريف جميع مسارات التطبيق
- `lib/services/auth_service.dart` - خدمة المصادقة
- `lib/services/property_service.dart` - خدمة إدارة العقارات
- `lib/models/Property.dart` - نموذج بيانات العقار
- `lib/constants.dart` - الثوابت والألوان

## 📱 كيفية الاستخدام

### للمستخدمين الجدد:
1. افتح التطبيق
2. اضغط على "إنشاء حساب جديد"
3. أدخل بياناتك (الاسم، البريد الإلكتروني، كلمة المرور)
4. اضغط "تسجيل"
5. سجل الدخول باستخدام بياناتك

### لإضافة عقار جديد:
1. سجل الدخول
2. اضغط على زر "+" في الصفحة الرئيسية
3. املأ بيانات العقار:
   - العنوان
   - الوصف
   - الموقع
   - السعر
   - نوع العقار (بيع/إيجار)
   - عدد الغرف والحمامات
   - المساحة
4. أضف صورة للعقار
5. اضغط "حفظ"

### للبحث والفلترة:
1. استخدم شريط البحث للبحث في العناوين
2. اختر الفلتر المناسب (الكل، للبيع، للإيجار)
3. اضغط على أي عقار لعرض التفاصيل

## 🐛 استكشاف الأخطاء

### مشكلة: خطأ في Firebase
**الحل:**
- تأكد من تحديث `firebase_options.dart`
- تأكد من وجود `google-services.json` في `android/app/`
- تأكد من تفعيل الخدمات في Firebase Console

### مشكلة: خطأ في الصور
**الحل:**
- تأكد من إعطاء صلاحيات الكاميرا والصور
- تأكد من إعداد Storage في Firebase
- تحقق من قواعد Storage

### مشكلة: خطأ PERMISSION_DENIED
**الحل:**
- تأكد من قواعد Firestore و Storage
- تأكد من تفعيل Authentication

## 📝 ملاحظات مهمة

- ⚠️ قواعد Firebase الحالية مفتوحة للاختبار فقط
- 🔒 في الإنتاج، يجب تقييد الصلاحيات
- 📱 التطبيق يدعم Android و iOS
- 🌍 دعم كامل للغة العربية (RTL)

## 👥 المساهمون

- فريق تطوير ثملاوي العقارية

## 📄 الترخيص

هذا المشروع مخصص للاستخدام التعليمي والتجاري.

## 📞 الدعم

للمساعدة والدعم، يرجى التواصل مع فريق التطوير.

---

**تم التطوير باستخدام Flutter و Firebase** 🚀
