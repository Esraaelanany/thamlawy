import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/Product.dart';

class OrderService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // إنشاء طلب شراء جديد
  Future<String> createOrder({
    required String userId,
    required Property property,
    required String customerName,
    required String customerPhone,
    required String customerEmail,
    required String customerAddress,
    String? notes,
  }) async {
    try {
      final orderData = {
        'userId': userId,
        'propertyId': property.id.toString(),
        'propertyTitle': property.title,
        'propertyPrice': property.price,
        'propertyLocation': property.location,
        'propertyImage': property.images.isNotEmpty ? property.images[0] : '',
        'customerName': customerName,
        'customerPhone': customerPhone,
        'customerEmail': customerEmail,
        'customerAddress': customerAddress,
        'notes': notes ?? '',
        'status': 'pending', // pending, confirmed, cancelled
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      };

      DocumentReference docRef = await _firestore
          .collection('orders')
          .add(orderData);

      return docRef.id;
    } catch (e) {
      throw 'حدث خطأ في إنشاء الطلب: $e';
    }
  }

  // جلب طلبات المستخدم
  Stream<List<Map<String, dynamic>>> getUserOrders(String userId) {
    return _firestore
        .collection('orders')
        .where('userId', isEqualTo: userId)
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

  // جلب جميع الطلبات (للمدير)
  Stream<List<Map<String, dynamic>>> getAllOrders() {
    return _firestore
        .collection('orders')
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

  // تحديث حالة الطلب
  Future<void> updateOrderStatus(String orderId, String status) async {
    try {
      await _firestore
          .collection('orders')
          .doc(orderId)
          .update({
        'status': status,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw 'حدث خطأ في تحديث حالة الطلب: $e';
    }
  }

  // حذف الطلب
  Future<void> deleteOrder(String orderId) async {
    try {
      await _firestore
          .collection('orders')
          .doc(orderId)
          .delete();
    } catch (e) {
      throw 'حدث خطأ في حذف الطلب: $e';
    }
  }

  // إنشاء طلب مع معلومات الدفع
  Future<String> createOrderWithPayment({
    required String userId,
    required Property property,
    required String customerName,
    required String customerPhone,
    required String customerEmail,
    required String customerAddress,
    String? notes,
    required String paymentMethod,
    Map<String, String>? paymentDetails,
  }) async {
    try {
      final orderData = {
        'userId': userId,
        'propertyId': property.id.toString(),
        'propertyTitle': property.title,
        'propertyPrice': property.price,
        'propertyLocation': property.location,
        'propertyImage': property.images.isNotEmpty ? property.images[0] : '',
        'customerName': customerName,
        'customerPhone': customerPhone,
        'customerEmail': customerEmail,
        'customerAddress': customerAddress,
        'notes': notes ?? '',
        'paymentMethod': paymentMethod, // card, wallet, bank, cash
        'paymentStatus': 'completed', // completed, pending, failed
        'paymentDetails': paymentDetails ?? {},
        'status': 'pending', // pending, confirmed, cancelled
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      };

      DocumentReference docRef = await _firestore
          .collection('orders')
          .add(orderData);

      return docRef.id;
    } catch (e) {
      throw 'حدث خطأ في إنشاء الطلب: $e';
    }
  }
}


