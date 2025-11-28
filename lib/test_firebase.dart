import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

class FirebaseTest {
  static Future<void> testFirebaseConnection() async {
    try {
      print('🔥 بدء اختبار Firebase...');
      
      // اختبار Firebase Core
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      print('✅ Firebase Core مُهيأ بنجاح');
      
      // اختبار Firebase Auth
      FirebaseAuth auth = FirebaseAuth.instance;
      print('✅ Firebase Auth متاح');
      
      // اختبار Firestore
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      print('✅ Firestore متاح');
      
      // اختبار إنشاء مستند تجريبي
      await firestore.collection('test').doc('connection').set({
        'timestamp': FieldValue.serverTimestamp(),
        'message': 'Firebase connection test successful',
      });
      print('✅ تم إنشاء مستند تجريبي في Firestore');
      
      // حذف المستند التجريبي
      await firestore.collection('test').doc('connection').delete();
      print('✅ تم حذف المستند التجريبي');
      
      print('🎉 جميع اختبارات Firebase نجحت!');
      
    } catch (e) {
      print('❌ خطأ في Firebase: $e');
      rethrow;
    }
  }
  
  static Future<void> testAuth() async {
    try {
      print('🔐 بدء اختبار Firebase Auth...');
      
      FirebaseAuth auth = FirebaseAuth.instance;
      
      // اختبار إنشاء مستخدم تجريبي
      String testEmail = 'test@example.com';
      String testPassword = 'testpassword123';
      
      try {
        // محاولة حذف المستخدم إذا كان موجوداً
        UserCredential? existingUser = await auth.signInWithEmailAndPassword(
          email: testEmail,
          password: testPassword,
        );
        if (existingUser.user != null) {
          await existingUser.user!.delete();
          print('✅ تم حذف المستخدم التجريبي الموجود');
        }
      } catch (e) {
        // المستخدم غير موجود، هذا طبيعي
        print('ℹ️ المستخدم التجريبي غير موجود (هذا طبيعي)');
      }
      
      // إنشاء مستخدم جديد
      UserCredential userCredential = await auth.createUserWithEmailAndPassword(
        email: testEmail,
        password: testPassword,
      );
      
      print('✅ تم إنشاء مستخدم تجريبي: ${userCredential.user?.uid}');
      
      // تحديث اسم المستخدم
      await userCredential.user?.updateDisplayName('Test User');
      print('✅ تم تحديث اسم المستخدم');
      
      // إنشاء مستند في Firestore
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      await firestore.collection('users').doc(userCredential.user?.uid).set({
        'uid': userCredential.user?.uid,
        'email': testEmail,
        'name': 'Test User',
        'createdAt': FieldValue.serverTimestamp(),
      });
      print('✅ تم إنشاء مستند المستخدم في Firestore');
      
      // تسجيل الخروج
      await auth.signOut();
      print('✅ تم تسجيل الخروج');
      
      // حذف المستخدم
      await userCredential.user?.delete();
      print('✅ تم حذف المستخدم التجريبي');
      
      print('🎉 جميع اختبارات Firebase Auth نجحت!');
      
    } catch (e) {
      print('❌ خطأ في Firebase Auth: $e');
      rethrow;
    }
  }
}
