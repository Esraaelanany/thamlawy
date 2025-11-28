# تنفيذ الواجهات: التصميم والبرمجة

## الهدف
- توحيد العقود بين الطبقات (Services, UI, Data) لضمان قابلية الاستبدال والاختبار.
- فصل المسؤوليات عبر واجهات واضحة تضمن مرونة التطوير والتوسعة.

## ما هي الواجهة
- الواجهة هي عقد يحدد التواقيع العامة للوظائف والخصائص دون تفاصيل التنفيذ.
- في Dart تُعرّف عادة عبر `abstract class` وتُستهلك عبر الاعتماد على النوع التجريدي لا الواقعي.

## لماذا الواجهات
- تقليل التشابك بين الطبقات عبر قلب الاعتماد (Dependency Inversion).
- تسهيل الاستبدال والاختبار باستخدام Mocks/Stubs.
- دعم تعدد التنفيذات (محلي، سحابي، ذاكرة مؤقتة) خلف نفس العقد.

## عملية التصميم
1. تحديد المسؤوليات
   - تعريف ما يجب على الواجهة تقديمه بوصف نتائج قابلة للقياس.
   - حصر الأساليب في أقل مجموعة تلزم المستهلك (Interface Segregation).
2. تعريف العقود
   - تحديد التواقيع: المدخلات، المخرجات، الأنواع، والوضعية المتوقعة.
   - توحيد نماذج البيانات ونتائج الأخطاء.
3. إدارة الأخطاء
   - تحديد خريطة أخطاء معيارية قابلة للعرض للمستخدم.
   - فصل أخطاء النطاق عن أخطاء الشبكة والتخزين.
4. التزامن والتدفق
   - اختيار `Future<T>` للعمليات الأحادية و`Stream<T>` لتدفقات الحالة.
5. الإصدار والتوسع
   - تصميم قابل للإضافة دون كسر العقود عبر توحيد قيم افتراضية وامتدادات.

## عملية البرمجة
1. تعريف الواجهة التجريدية
```dart
abstract class IAuthService {
  User? get currentUser;
  Stream<User?> get authStateChanges;
  Future<UserCredential?> signInWithEmailAndPassword({required String email, required String password});
  Future<UserCredential?> registerWithEmailAndPassword({required String email, required String password, required String name});
  Future<void> signOut();
  Future<void> resetPassword(String email);
}
```

2. التنفيذ الواقعي خلف العقد
```dart
class FirebaseAuthService implements IAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? get currentUser => _auth.currentUser;
  Stream<User?> get authStateChanges => _auth.authStateChanges();
  Future<UserCredential?> signInWithEmailAndPassword({required String email, required String password}) async {
    return await _auth.signInWithEmailAndPassword(email: email, password: password);
  }
  Future<UserCredential?> registerWithEmailAndPassword({required String email, required String password, required String name}) async {
    final result = await _auth.createUserWithEmailAndPassword(email: email, password: password);
    await result.user?.updateDisplayName(name);
    return result;
  }
  Future<void> signOut() async { await _auth.signOut(); }
  Future<void> resetPassword(String email) async { await _auth.sendPasswordResetEmail(email: email); }
}
```

3. الحقن والربط في الطبقة التقديمية
```dart
MultiProvider(
  providers: [
    Provider<IAuthService>(create: (_) => FirebaseAuthService()),
  ],
  child: MaterialApp(...),
)
```

4. اختبار التنفيذ عبر بدائل
```dart
class FakeAuthService implements IAuthService {
  User? _user;
  final _controller = StreamController<User?>.broadcast();
  User? get currentUser => _user;
  Stream<User?> get authStateChanges => _controller.stream;
  Future<UserCredential?> signInWithEmailAndPassword({required String email, required String password}) async { _user = User(...); _controller.add(_user); return null; }
  Future<UserCredential?> registerWithEmailAndPassword({required String email, required String password, required String name}) async { _user = User(...); _controller.add(_user); return null; }
  Future<void> signOut() async { _user = null; _controller.add(null); }
  Future<void> resetPassword(String email) async {}
}
```

5. فصل الأخطاء وتوحيد الرسائل
- طبقة التنفيذ تحول رموز الأخطاء إلى رسائل مستخدم معيارية.
- طبقة الواجهة تُبقي العقود ثابتة وتمنع تسرب تفاصيل المورّد.

## مثال في المشروع الحالي
- خدمة المصادقة: `lib/services/auth_service.dart` يمكن فصل عقدها في واجهة `IAuthService` كما في الأمثلة.
- خدمة العقارات: `lib/services/property_service.dart` يمكن فصل عقدها في واجهة `IPropertyService`:
```dart
abstract class IPropertyService {
  Stream<List<Property>> getProperties();
  Stream<List<Property>> getPropertiesByMode(PropertyMode mode);
  Stream<List<Property>> getUserProperties(String userId);
  Future<Property?> getProperty(String propertyId);
  Future<String> addProperty(Property property, File? imageFile);
  Future<void> updateProperty(Property property, File? imageFile);
  Future<void> deleteProperty(String propertyId);
  Stream<List<Property>> searchProperties(String query);
}
```

- الاستهلاك في الواجهة: الشاشة الرئيسية تستخدم `StreamBuilder<List<Property>>` لتحديث واجهة المستخدم فوراً بناءً على تدفق البيانات.
  - المرجع: `lib/screens/home/home_screen.dart:121-179`.

## التدفق بين التصميم والتنفيذ
- المتطلبات → تعريف واجهة تجريدية → تنفيذ واقعي خلف العقد → ربط عبر الحقن → اختبار عبر بدائل → مراقبة الإنتاج.
- كل خطوة تحافظ على ثبات العقود بحيث لا تتأثر الطبقة التقديمية بالتغييرات الداخلية.

## مبادئ تصميم الواجهات
- SRP: واجهة بمسؤولية واحدة.
- ISP: تقسيم الواجهات الكبيرة إلى واجهات أصغر للمستهلكين المختلفين.
- DIP: الطبقات العليا تعتمد على التجريد لا التنفيذات.
- LSP: أي تنفيذ يجب أن يُستبدل دون كسر توقعات المستهلك.

## أنماط مستخدمة في Flutter
- Provider وChangeNotifier للحقن والملاحظة.
- `Future` و`Stream` لإدارة العمليات غير المتزامنة وتدفق الحالة.
- نماذج بيانات قابلة للتحويل إلى/من خرائط لـ Firestore.

## خطة تبني الواجهات في المشروع
1. استخراج عقود الخدمات إلى `lib/services/interfaces/` كصفوف `abstract`.
2. تعديل موفّر الحالة ليحقن الواجهات بدلاً من التنفيذات الصريحة.
3. إضافة بدائل اختبارية وربطها بوضع الاختبار.
4. توحيد رسائل الأخطاء وطبقة التحويل.
5. توثيق العقود واستخدامها في الشاشات.

## فوائد مباشرة
- مرونة الاستبدال بين Firebase وتنفيذات أخرى دون تغيير الواجهة.
- قابلية اختبار أعلى عبر حقن مزيفات.
- تقليل المخاطرة عند التعديلات الداخلية.

## مخاطر يجب الانتباه لها
- الإفراط في التجريد يزيد التعقيد بلا قيمة.
- عقود غير دقيقة تؤدي إلى تسرب التفاصيل أو التواءات في الواجهة.

## ملاحق
- أمثلة ربط في `MaterialApp` عبر Provider: `lib/main.dart:38-45`.
- واجهة بيانات العقار: `lib/models/Property.dart:1-107`.
- تدفق المصادقة إلى الواجهة: `lib/main.dart:77-95`.