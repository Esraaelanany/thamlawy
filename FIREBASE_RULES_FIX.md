# 🔥 إصلاح قواعد Firebase - خطوات سريعة

## ❌ المشكلة الحالية:
```
PERMISSION_DENIED: Missing or insufficient permissions
```

## ✅ الحل السريع:

### 1. اذهب إلى Firebase Console:
[Firebase Console - Project thamlawy](https://console.firebase.google.com/u/0/project/thamlawy/firestore/rules)

### 2. قواعد Firestore (مهم جداً!):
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

### 3. قواعد Storage:
[Firebase Console - Storage Rules](https://console.firebase.google.com/u/0/project/thamlawy/storage/rules)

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

### 4. خطوات التطبيق:
1. انسخ القواعد أعلاه
2. الصقها في Firebase Console
3. اضغط **"Publish"**
4. انتظر 30 ثانية
5. جرب التطبيق مرة أخرى

## 🎯 النتيجة المتوقعة:
- ✅ لا أخطاء PERMISSION_DENIED
- ✅ يمكن رفع البيانات
- ✅ يمكن قراءة البيانات
- ✅ يمكن إنشاء حسابات جديدة

## ⚠️ تحذير:
هذه القواعد مفتوحة للاختبار فقط! في الإنتاج، يجب تقييد الصلاحيات.

---

**بعد تطبيق القواعد، جرب:**
1. إنشاء حساب جديد
2. رفع بيانات العقارات
3. عرض العقارات
