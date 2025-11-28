# 🔥 قائمة فحص إعداد Firebase

## ✅ خطوات إعداد Firebase Console

### 1. **Authentication**
- [ ] اذهب إلى [Firebase Console](https://console.firebase.google.com/u/0/project/thamlawy/overview)
- [ ] اختر مشروع `thamlawy`
- [ ] اذهب إلى **Authentication** > **Sign-in method**
- [ ] فعّل **Email/Password** authentication
- [ ] تأكد من أن الحالة **Enabled**

### 2. **Firestore Database**
- [ ] اذهب إلى **Firestore Database**
- [ ] اضغط **Create database**
- [ ] اختر **Start in test mode** (للاختبار)
- [ ] اختر موقع قاعدة البيانات (مثل `us-central1`)

### 3. **Storage**
- [ ] اذهب إلى **Storage**
- [ ] اضغط **Get started**
- [ ] اختر **Start in test mode**
- [ ] اختر نفس موقع قاعدة البيانات

### 4. **قواعد Firestore (مهم جداً!)**
اذهب إلى **Firestore Database** > **Rules** واكتب:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Allow read/write access to all users (للاختبار فقط)
    match /{document=**} {
      allow read, write: if true;
    }
  }
}
```

### 5. **قواعد Storage (مهم جداً!)**
اذهب إلى **Storage** > **Rules** واكتب:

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

## 🧪 اختبار Firebase

### في التطبيق:
1. شغّل التطبيق
2. اضغط على أيقونة 🐛 في AppBar
3. اضغط **"اختبار الاتصال بـ Firebase"**
4. اضغط **"اختبار Firebase Auth"**

### النتائج المتوقعة:
- ✅ **نجح الاتصال**: Firebase يعمل بشكل صحيح
- ❌ **فشل الاتصال**: تحقق من الإعدادات أعلاه

## 🔧 حل المشاكل الشائعة

### مشكلة: "Permission denied"
**الحل**: تأكد من قواعد Firestore و Storage (الخطوات 4 و 5)

### مشكلة: "Authentication failed"
**الحل**: تأكد من تفعيل Email/Password في Authentication

### مشكلة: "Project not found"
**الحل**: تأكد من أن `projectId` في `firebase_options.dart` هو `thamlawy`

## 📱 اختبار التسجيل

بعد إعداد Firebase:
1. اذهب إلى صفحة التسجيل
2. أدخل بيانات جديدة
3. اضغط **"تسجيل"**
4. يجب أن تظهر رسالة نجاح خضراء
5. تحقق من Firebase Console > Authentication > Users

## 🎯 النتيجة النهائية

إذا نجحت جميع الاختبارات:
- ✅ Firebase Core يعمل
- ✅ Firebase Auth يعمل  
- ✅ Firestore يعمل
- ✅ Storage يعمل
- ✅ التسجيل يعمل
- ✅ تسجيل الدخول يعمل

---

**ملاحظة**: هذه القواعد مفتوحة للاختبار فقط. في الإنتاج، يجب تقييد الصلاحيات!
