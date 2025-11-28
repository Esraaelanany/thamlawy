import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../models/Property.dart';
import '../models/Product.dart' as ProductModel;

class DataUploadService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  // رفع البيانات على مشروع Firebase مختلف
  Future<void> uploadDemoPropertiesToProject({
    required String projectId,
    required String apiKey,
    required String appId,
    required String messagingSenderId,
    String? storageBucket,
    String? authDomain,
  }) async {
    try {
      print('🚀 بدء رفع بيانات العقارات إلى مشروع Firebase: $projectId');
      
      // إنشاء FirebaseApp جديد للمشروع المختلف
      final FirebaseOptions options = FirebaseOptions(
        apiKey: apiKey,
        appId: appId,
        messagingSenderId: messagingSenderId,
        projectId: projectId,
        storageBucket: storageBucket ?? '$projectId.firebasestorage.app',
        authDomain: authDomain ?? '$projectId.firebaseapp.com',
      );
      
      // إنشاء FirebaseApp جديد
      final FirebaseApp secondaryApp = await Firebase.initializeApp(
        name: 'secondary_$projectId',
        options: options,
      );
      
      // استخدام Firestore من المشروع الجديد
      final FirebaseFirestore secondaryFirestore = FirebaseFirestore.instanceFor(app: secondaryApp);
      
      int uploaded = 0;
      for (ProductModel.Property property in ProductModel.demoProperties) {
        // تحويل Property إلى Property model الجديد
        Property newProperty = Property(
          id: 'property_${property.id}',
          title: property.title,
          description: property.description,
          location: property.location,
          price: property.price,
          currency: 'AED',
          mode: property.propertyType == 'sale' ? PropertyMode.sale : PropertyMode.rent,
          imageUrl: property.images.isNotEmpty ? property.images[0] : '',
          userId: 'demo_user',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        // رفع العقار إلى Firestore في المشروع الجديد
        await secondaryFirestore
            .collection('properties')
            .doc(newProperty.id)
            .set(newProperty.toMap());
        
        uploaded++;
        print('✅ تم رفع العقار ($uploaded/${ProductModel.demoProperties.length}): ${property.title}');
      }
      
      // حذف FirebaseApp الثانوي بعد الانتهاء
      await secondaryApp.delete();
      
      print('🎉 تم رفع جميع العقارات بنجاح إلى مشروع $projectId! ($uploaded عقار)');
      
    } catch (e) {
      print('❌ خطأ في رفع البيانات إلى المشروع الجديد: $e');
      rethrow;
    }
  }

  // رفع جميع بيانات العقارات التجريبية إلى Firebase
  Future<void> uploadDemoProperties() async {
    try {
      print('🚀 بدء رفع بيانات العقارات إلى Firebase...');
      
      for (ProductModel.Property property in ProductModel.demoProperties) {
        // تحويل Property إلى Property model الجديد
        Property newProperty = Property(
          id: 'property_${property.id}',
          title: property.title,
          description: property.description,
          location: property.location,
          price: property.price,
          currency: 'AED', // درهم إماراتي
          mode: property.propertyType == 'sale' ? PropertyMode.sale : PropertyMode.rent,
          imageUrl: property.images.isNotEmpty ? property.images[0] : '',
          userId: 'demo_user',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        // رفع العقار إلى Firestore
        await _firestore
            .collection('properties')
            .doc(newProperty.id)
            .set(newProperty.toMap());
        
        print('✅ تم رفع العقار: ${property.title}');
      }
      
      print('🎉 تم رفع جميع العقارات بنجاح!');
      
    } catch (e) {
      print('❌ خطأ في رفع البيانات: $e');
      rethrow;
    }
  }

  // رفع عقار واحد
  Future<void> uploadSingleProperty(Property property) async {
    try {
      await _firestore
          .collection('properties')
          .doc(property.id)
          .set(property.toMap());
      
      print('✅ تم رفع العقار: ${property.title}');
      
    } catch (e) {
      print('❌ خطأ في رفع العقار: $e');
      rethrow;
    }
  }

  // رفع البيانات مع التحقق من عدم التكرار
  Future<void> uploadDemoPropertiesForce() async {
    try {
      print('🚀 بدء رفع بيانات العقارات إلى Firebase (إجبار)...');
      
      int uploaded = 0;
      for (ProductModel.Property property in ProductModel.demoProperties) {
        // تحويل Property إلى Property model الجديد
        Property newProperty = Property(
          id: 'property_${property.id}',
          title: property.title,
          description: property.description,
          location: property.location,
          price: property.price,
          currency: 'AED',
          mode: property.propertyType == 'sale' ? PropertyMode.sale : PropertyMode.rent,
          imageUrl: property.images.isNotEmpty ? property.images[0] : '',
          userId: 'demo_user',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );

        // رفع العقار إلى Firestore (سيستبدل إذا كان موجوداً)
        await _firestore
            .collection('properties')
            .doc(newProperty.id)
            .set(newProperty.toMap());
        
        uploaded++;
        print('✅ تم رفع العقار ($uploaded/${ProductModel.demoProperties.length}): ${property.title}');
      }
      
      print('🎉 تم رفع جميع العقارات بنجاح! ($uploaded عقار)');
      
    } catch (e) {
      print('❌ خطأ في رفع البيانات: $e');
      rethrow;
    }
  }

  // حذف جميع العقارات التجريبية
  Future<void> deleteDemoProperties() async {
    try {
      print('🗑️ بدء حذف العقارات التجريبية...');
      
      for (ProductModel.Property property in ProductModel.demoProperties) {
        await _firestore
            .collection('properties')
            .doc('property_${property.id}')
            .delete();
        
        print('✅ تم حذف العقار: ${property.title}');
      }
      
      print('🎉 تم حذف جميع العقارات التجريبية!');
      
    } catch (e) {
      print('❌ خطأ في حذف البيانات: $e');
      rethrow;
    }
  }

  // جلب عدد العقارات في Firebase
  Future<int> getPropertiesCount() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection('properties').get();
      return snapshot.docs.length;
    } catch (e) {
      print('❌ خطأ في جلب عدد العقارات: $e');
      return 0;
    }
  }

  // جلب جميع العقارات من Firebase
  Future<List<Map<String, dynamic>>> getAllProperties() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection('properties').get();
      return snapshot.docs.map((doc) => doc.data() as Map<String, dynamic>).toList();
    } catch (e) {
      print('❌ خطأ في جلب العقارات: $e');
      return [];
    }
  }
}
