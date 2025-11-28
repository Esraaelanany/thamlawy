import 'package:firebase_storage/firebase_storage.dart';
import 'package:http/http.dart' as http;

class ImageUploadService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  /// تحميل صورة من URL ورفعها إلى Firebase Storage
  Future<String> uploadImageFromUrl(String imageUrl, String propertyId, int imageIndex) async {
    try {
      // تحميل الصورة من URL
      final response = await http.get(Uri.parse(imageUrl));
      
      if (response.statusCode != 200) {
        throw 'فشل تحميل الصورة من URL: ${response.statusCode}';
      }

      // رفع الصورة إلى Firebase Storage
      String fileName = 'properties/$propertyId/image_$imageIndex.jpg';
      Reference ref = _storage.ref().child(fileName);
      
      UploadTask uploadTask = ref.putData(
        response.bodyBytes,
        SettableMetadata(contentType: 'image/jpeg'),
      );
      
      TaskSnapshot snapshot = await uploadTask;
      String downloadUrl = await snapshot.ref.getDownloadURL();
      
      return downloadUrl;
    } catch (e) {
      throw 'حدث خطأ في رفع الصورة: $e';
    }
  }

  /// رفع جميع صور عقار من URLs
  Future<List<String>> uploadPropertyImages(
    List<String> imageUrls,
    String propertyId,
  ) async {
    List<String> uploadedUrls = [];
    
    for (int i = 0; i < imageUrls.length; i++) {
      try {
        String uploadedUrl = await uploadImageFromUrl(imageUrls[i], propertyId, i);
        uploadedUrls.add(uploadedUrl);
        print('تم رفع الصورة ${i + 1}/${imageUrls.length} للعقار $propertyId');
      } catch (e) {
        print('خطأ في رفع الصورة ${i + 1}: $e');
        // في حالة الفشل، نستخدم URL الأصلي
        uploadedUrls.add(imageUrls[i]);
      }
    }
    
    return uploadedUrls;
  }

  /// رفع جميع صور جميع العقارات
  Future<Map<int, List<String>>> uploadAllPropertiesImages(
    Map<int, List<String>> propertiesImages,
  ) async {
    Map<int, List<String>> uploadedPropertiesImages = {};
    
    for (var entry in propertiesImages.entries) {
      int propertyId = entry.key;
      List<String> imageUrls = entry.value;
      
      try {
        List<String> uploadedUrls = await uploadPropertyImages(
          imageUrls,
          propertyId.toString(),
        );
        uploadedPropertiesImages[propertyId] = uploadedUrls;
        print('تم رفع جميع صور العقار $propertyId');
      } catch (e) {
        print('خطأ في رفع صور العقار $propertyId: $e');
        // في حالة الفشل، نستخدم URLs الأصلية
        uploadedPropertiesImages[propertyId] = imageUrls;
      }
    }
    
    return uploadedPropertiesImages;
  }
}

