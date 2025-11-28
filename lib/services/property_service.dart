import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/Property.dart';

class PropertyService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get all properties
  Stream<List<Property>> getProperties() {
    return _firestore
        .collection('properties')
        .snapshots()
        .map((snapshot) {
      List<Property> properties = snapshot.docs.map((doc) {
        return Property.fromMap(doc.data());
      }).toList();
      
      // Sort by createdAt locally to avoid Firestore index requirement
      properties.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return properties;
    });
  }

  // Get properties by mode (sale/rent)
  Stream<List<Property>> getPropertiesByMode(PropertyMode mode) {
    return _firestore
        .collection('properties')
        .where('mode', isEqualTo: mode.toString().split('.').last)
        .snapshots()
        .map((snapshot) {
      List<Property> properties = snapshot.docs.map((doc) {
        return Property.fromMap(doc.data());
      }).toList();
      
      // Sort by createdAt locally to avoid Firestore index requirement
      properties.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return properties;
    });
  }

  // Get properties by user
  Stream<List<Property>> getUserProperties(String userId) {
    return _firestore
        .collection('properties')
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) {
      List<Property> properties = snapshot.docs.map((doc) {
        return Property.fromMap(doc.data());
      }).toList();
      
      // Sort by createdAt locally to avoid Firestore index requirement
      properties.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return properties;
    });
  }

  // Get single property
  Future<Property?> getProperty(String propertyId) async {
    try {
      DocumentSnapshot doc = await _firestore
          .collection('properties')
          .doc(propertyId)
          .get();
      
      if (doc.exists) {
        return Property.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      throw 'حدث خطأ في جلب بيانات العقار: $e';
    }
  }

  // Add new property
  Future<String> addProperty(Property property, File? imageFile) async {
    try {
      String? imageUrl;
      
      // Upload image if provided
      if (imageFile != null) {
        imageUrl = await _uploadImage(imageFile, property.id);
      } else {
        // Use placeholder image
        imageUrl = 'https://picsum.photos/400/300?random=${property.id.hashCode}';
      }

      // Update property with image URL
      Property updatedProperty = property.copyWith(
        imageUrl: imageUrl,
        userId: _auth.currentUser?.uid ?? '',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Add to Firestore
      await _firestore
          .collection('properties')
          .doc(property.id)
          .set(updatedProperty.toMap());

      return property.id;
    } catch (e) {
      throw 'حدث خطأ في إضافة العقار: $e';
    }
  }

  // Update property
  Future<void> updateProperty(Property property, File? imageFile) async {
    try {
      String? imageUrl = property.imageUrl;
      
      // Upload new image if provided
      if (imageFile != null) {
        imageUrl = await _uploadImage(imageFile, property.id);
      }

      // Update property with new data
      Property updatedProperty = property.copyWith(
        imageUrl: imageUrl,
        updatedAt: DateTime.now(),
      );

      // Update in Firestore
      await _firestore
          .collection('properties')
          .doc(property.id)
          .update(updatedProperty.toMap());
    } catch (e) {
      throw 'حدث خطأ في تحديث العقار: $e';
    }
  }

  // Delete property
  Future<void> deleteProperty(String propertyId) async {
    try {
      // Delete from Firestore
      await _firestore
          .collection('properties')
          .doc(propertyId)
          .delete();
    } catch (e) {
      throw 'حدث خطأ في حذف العقار: $e';
    }
  }

  // Upload image to Firebase Storage
  Future<String> _uploadImage(File imageFile, String propertyId) async {
    try {
      String fileName = 'properties/$propertyId/${DateTime.now().millisecondsSinceEpoch}.jpg';
      Reference ref = _storage.ref().child(fileName);
      
      UploadTask uploadTask = ref.putFile(imageFile);
      TaskSnapshot snapshot = await uploadTask;
      
      return await snapshot.ref.getDownloadURL();
    } catch (e) {
      throw 'حدث خطأ في رفع الصورة: $e';
    }
  }

  // Search properties
  Stream<List<Property>> searchProperties(String query) {
    return _firestore
        .collection('properties')
        .where('title', isGreaterThanOrEqualTo: query)
        .where('title', isLessThan: query + 'z')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Property.fromMap(doc.data());
      }).toList();
    });
  }

  // Get properties by location
  Stream<List<Property>> getPropertiesByLocation(String location) {
    return _firestore
        .collection('properties')
        .where('location', isEqualTo: location)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Property.fromMap(doc.data());
      }).toList();
    });
  }

  // Get properties by price range
  Stream<List<Property>> getPropertiesByPriceRange({
    required double minPrice,
    required double maxPrice,
  }) {
    return _firestore
        .collection('properties')
        .where('price', isGreaterThanOrEqualTo: minPrice)
        .where('price', isLessThanOrEqualTo: maxPrice)
        .orderBy('price')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Property.fromMap(doc.data());
      }).toList();
    });
  }

  // Add sample data
  Future<void> addSampleData() async {
    try {
      List<Property> sampleProperties = [
        Property(
          id: 'property_1',
          title: 'فيلا فاخرة في الرياض',
          description: 'فيلا فاخرة بمساحة 500 متر مربع، تتكون من 5 غرف نوم و3 صالات، مع حديقة واسعة وموقف سيارات.',
          location: 'الرياض، حي النرجس',
          price: 2500000,
          currency: 'SAR',
          mode: PropertyMode.sale,
          imageUrl: 'https://picsum.photos/400/300?random=1',
          userId: 'sample_user',
          createdAt: DateTime.now().subtract(Duration(days: 1)),
          updatedAt: DateTime.now().subtract(Duration(days: 1)),
        ),
        Property(
          id: 'property_2',
          title: 'شقة للإيجار في جدة',
          description: 'شقة حديثة بمساحة 120 متر مربع، تتكون من 3 غرف نوم وصالة، مع إطلالة على البحر.',
          location: 'جدة، حي الروضة',
          price: 5000,
          currency: 'SAR',
          mode: PropertyMode.rent,
          imageUrl: 'https://picsum.photos/400/300?random=2',
          userId: 'sample_user',
          createdAt: DateTime.now().subtract(Duration(days: 2)),
          updatedAt: DateTime.now().subtract(Duration(days: 2)),
        ),
        Property(
          id: 'property_3',
          title: 'أرض سكنية في الدمام',
          description: 'أرض سكنية بمساحة 600 متر مربع، في موقع مميز قريب من الخدمات والمرافق.',
          location: 'الدمام، حي الفيصلية',
          price: 800000,
          currency: 'SAR',
          mode: PropertyMode.sale,
          imageUrl: 'https://picsum.photos/400/300?random=3',
          userId: 'sample_user',
          createdAt: DateTime.now().subtract(Duration(days: 3)),
          updatedAt: DateTime.now().subtract(Duration(days: 3)),
        ),
        Property(
          id: 'property_4',
          title: 'مكتب تجاري للإيجار',
          description: 'مكتب تجاري بمساحة 80 متر مربع، في مبنى تجاري حديث، مناسب للشركات الصغيرة.',
          location: 'الرياض، حي العليا',
          price: 3000,
          currency: 'SAR',
          mode: PropertyMode.rent,
          imageUrl: 'https://picsum.photos/400/300?random=4',
          userId: 'sample_user',
          createdAt: DateTime.now().subtract(Duration(days: 4)),
          updatedAt: DateTime.now().subtract(Duration(days: 4)),
        ),
        Property(
          id: 'property_5',
          title: 'قصر فاخر في مكة',
          description: 'قصر فاخر بمساحة 1000 متر مربع، يتكون من 8 غرف نوم و5 صالات، مع مسبح وحديقة كبيرة.',
          location: 'مكة المكرمة، حي الزاهر',
          price: 5000000,
          currency: 'SAR',
          mode: PropertyMode.sale,
          imageUrl: 'https://picsum.photos/400/300?random=5',
          userId: 'sample_user',
          createdAt: DateTime.now().subtract(Duration(days: 5)),
          updatedAt: DateTime.now().subtract(Duration(days: 5)),
        ),
      ];

      for (Property property in sampleProperties) {
        await _firestore
            .collection('properties')
            .doc(property.id)
            .set(property.toMap());
      }
    } catch (e) {
      throw 'حدث خطأ في إضافة البيانات التجريبية: $e';
    }
  }

  // إضافة طلب حجز جديد
  Future<void> addBooking(Map<String, dynamic> bookingData) async {
    try {
      await _firestore
          .collection('bookings')
          .add(bookingData);
    } catch (e) {
      throw 'حدث خطأ في إضافة طلب الحجز: $e';
    }
  }

  // جلب طلبات الحجز للمستخدم
  Stream<List<Map<String, dynamic>>> getUserBookings(String userId) {
    return _firestore
        .collection('bookings')
        .where('customerEmail', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data();
        data['id'] = doc.id;
        return data;
      }).toList();
    });
  }

  // جلب جميع طلبات الحجز (للمدير)
  Stream<List<Map<String, dynamic>>> getAllBookings() {
    return _firestore
        .collection('bookings')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data();
        data['id'] = doc.id;
        return data;
      }).toList();
    });
  }

  // تحديث حالة طلب الحجز
  Future<void> updateBookingStatus(String bookingId, String status) async {
    try {
      await _firestore
          .collection('bookings')
          .doc(bookingId)
          .update({
        'status': status,
        'updatedAt': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      throw 'حدث خطأ في تحديث حالة الحجز: $e';
    }
  }
}
