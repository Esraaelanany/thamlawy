# 🔧 إصلاح إعداد Firebase - تطبيق ثملاوي العقارية

## ⚠️ **المشكلة:**
```
The supplied auth credential is incorrect, malformed or has expired
```

## 🚀 **الحلول:**

### **الحل الأول: التحقق من Firebase Console**

1. **اذهب إلى [Firebase Console](https://console.firebase.google.com/)**
2. **اختر مشروع "thamlaway"**
3. **اذهب إلى Authentication > Sign-in method**
4. **تأكد من تفعيل "Email/Password"**
5. **اضغط "Save"**

### **الحل الثاني: إعادة إعداد Firebase**

#### **1. إنشاء مشروع جديد:**
1. **اذهب إلى [Firebase Console](https://console.firebase.google.com/)**
2. **اضغط "Create a project"**
3. **اسم المشروع: `thamlaway`**
4. **فعّل Google Analytics (اختياري)**
5. **اضغط "Create project"**

#### **2. إعداد Authentication:**
1. **اذهب إلى Authentication > Sign-in method**
2. **اضغط على "Email/Password"**
3. **فعّل "Enable"**
4. **اضغط "Save"**

#### **3. إعداد Firestore:**
1. **اذهب إلى Firestore Database**
2. **اضغط "Create database"**
3. **اختر "Start in test mode"**
4. **اختر موقع قريب منك**
5. **اضغط "Done"**

#### **4. إعداد Storage:**
1. **اذهب إلى Storage**
2. **اضغط "Get started"**
3. **اختر "Start in test mode"**
4. **اختر نفس موقع Firestore**
5. **اضغط "Next"**

#### **5. إعداد Android App:**
1. **اذهب إلى Project Settings > General**
2. **اضغط "Add app" > Android**
3. **Package name: `com.example.thamlawey`**
4. **App nickname: `Thamlawey Android`**
5. **اضغط "Register app"**
6. **حمل `google-services.json`**
7. **ضعه في `android/app/`**

#### **6. تحديث firebase_options.dart:**
1. **افتح `lib/firebase_options.dart`**
2. **استبدل القيم الافتراضية بقيمك من Firebase Console**

### **الحل الثالث: استخدام FlutterFire CLI**

```bash
# تثبيت FlutterFire CLI
flutter pub global activate flutterfire_cli

# تسجيل الدخول
firebase login

# إعداد Firebase
flutterfire configure
```

### **الحل الرابع: اختبار سريع**

#### **1. إنشاء مستخدم من Firebase Console:**
1. **اذهب إلى Authentication > Users**
2. **اضغط "Add user"**
3. **البريد الإلكتروني: `test@example.com`**
4. **كلمة المرور: `12345678`**
5. **اضغط "Add user"**

#### **2. اختبار من التطبيق:**
1. **افتح التطبيق**
2. **اضغط "تسجيل الدخول"**
3. **أدخل البيانات:**
   - البريد الإلكتروني: `test@example.com`
   - كلمة المرور: `12345678`
4. **اضغط "تسجيل الدخول"**

## 🔍 **التحقق من الإعداد:**

### **1. تأكد من google-services.json:**
- موجود في `android/app/`
- يحتوي على البيانات الصحيحة

### **2. تأكد من firebase_options.dart:**
- يحتوي على القيم الصحيحة من Firebase Console

### **3. تأكد من Authentication:**
- مفعل في Firebase Console
- Email/Password مفعل

## 🎯 **نصائح مهمة:**

1. **تأكد من اتصال الإنترنت**
2. **تأكد من صحة البيانات في Firebase Console**
3. **تأكد من تفعيل جميع الخدمات**
4. **جرب إعادة تشغيل التطبيق**

## 🚀 **بعد الإصلاح:**

ستتمكن من:
- ✅ تسجيل الدخول
- ✅ إنشاء حسابات جديدة
- ✅ إضافة العقارات
- ✅ عرض العقارات

**التطبيق سيعمل بشكل مثالي!** 🎉
