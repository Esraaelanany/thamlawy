import 'package:shared_preferences/shared_preferences.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/Product.dart';

class FavoriteService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static const String _favoritesKey = 'favorite_properties';

  // حفظ المفضلة محلياً (للمستخدمين غير المسجلين)
  Future<void> toggleFavoriteLocal(int propertyId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavoriteIds();
    
    if (favorites.contains(propertyId)) {
      favorites.remove(propertyId);
    } else {
      favorites.add(propertyId);
    }
    
    await prefs.setStringList(_favoritesKey, favorites.map((id) => id.toString()).toList());
  }

  // جلب قائمة معرفات المفضلة محلياً
  Future<List<int>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesList = prefs.getStringList(_favoritesKey) ?? [];
    return favoritesList.map((id) => int.tryParse(id) ?? 0).where((id) => id > 0).toList();
  }

  // التحقق من كون العقار مفضلاً
  Future<bool> isFavorite(int propertyId) async {
    final favorites = await getFavoriteIds();
    return favorites.contains(propertyId);
  }

  // حفظ المفضلة في Firebase (للمستخدمين المسجلين)
  Future<void> toggleFavoriteFirebase(String userId, Property property) async {
    try {
      final favoriteRef = _firestore
          .collection('users')
          .doc(userId)
          .collection('favorites')
          .doc(property.id.toString());

      final doc = await favoriteRef.get();
      
      if (doc.exists) {
        // إزالة من المفضلة
        await favoriteRef.delete();
      } else {
        // إضافة للمفضلة
        await favoriteRef.set({
          'propertyId': property.id,
          'propertyTitle': property.title,
          'propertyPrice': property.price,
          'propertyLocation': property.location,
          'propertyImage': property.images.isNotEmpty ? property.images[0] : '',
          'propertyType': property.propertyType,
          'addedAt': FieldValue.serverTimestamp(),
        });
      }
    } catch (e) {
      throw 'حدث خطأ في تحديث المفضلة: $e';
    }
  }

  // جلب المفضلة من Firebase
  Stream<List<Map<String, dynamic>>> getFavoritesFirebase(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .orderBy('addedAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data();
        data['id'] = doc.id;
        return data;
      }).toList();
    });
  }

  // التحقق من كون العقار مفضلاً في Firebase
  Future<bool> isFavoriteFirebase(String userId, int propertyId) async {
    try {
      final doc = await _firestore
          .collection('users')
          .doc(userId)
          .collection('favorites')
          .doc(propertyId.toString())
          .get();
      return doc.exists;
    } catch (e) {
      return false;
    }
  }
}




