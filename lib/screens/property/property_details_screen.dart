import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../models/Property.dart';
import '../../models/Product.dart' as ProductModel;
import '../../constants.dart';
import '../../components/default_button.dart';
import '../order/order_screen.dart';

class PropertyDetailsScreen extends StatelessWidget {
  static String routeName = "/property_details";

  @override
  Widget build(BuildContext context) {
    final Property property = ModalRoute.of(context)!.settings.arguments as Property;
    
    return Scaffold(
      appBar: AppBar(
        title: Text('تفاصيل العقار'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Property Image
            Container(
              height: 300,
              width: double.infinity,
              child: CachedNetworkImage(
                imageUrl: property.imageUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: Colors.grey[300],
                  child: Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (context, url, error) => Container(
                  color: Colors.grey[300],
                  child: Icon(Icons.error, size: 50),
                ),
              ),
            ),
            
            // Property Info
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Mode
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          property.title,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: property.mode == PropertyMode.sale 
                              ? Colors.green 
                              : Colors.blue,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          property.mode.displayName,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  SizedBox(height: 16),
                  
                  // Price
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: kPrimaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'السعر',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                            Text(
                              '${property.price.toStringAsFixed(0)} ${property.currency}',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: kPrimaryColor,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          property.mode == PropertyMode.sale ? 'للبيع' : 'شهرياً',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 24),
                  
                  // Location
                  _buildInfoRow(
                    icon: Icons.location_on,
                    title: 'الموقع',
                    value: property.location,
                  ),
                  
                  SizedBox(height: 16),
                  
                  // Description
                  Text(
                    'الوصف',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    property.description,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                  ),
                  
                  SizedBox(height: 24),
                  
                  // Contact Section
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'معلومات الاتصال',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  // TODO: Implement call functionality
                                  _showSnackBar(context, 'ميزة الاتصال قيد التطوير');
                                },
                                icon: Icon(Icons.phone),
                                label: Text('اتصال'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  // TODO: Implement message functionality
                                  _showSnackBar(context, 'ميزة الرسائل قيد التطوير');
                                },
                                icon: Icon(Icons.message),
                                label: Text('رسالة'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 24),
                  
                  // Property Details
                  Text(
                    'تفاصيل العقار',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        _buildDetailRow('نوع العقار', 'عقار سكني'),
                        Divider(),
                        _buildDetailRow('المساحة', 'غير محدد'),
                        Divider(),
                        _buildDetailRow('عدد الغرف', 'غير محدد'),
                        Divider(),
                        _buildDetailRow('تاريخ النشر', _formatDate(property.createdAt)),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 24),
                  
                  // زر طلب شراء العقار
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: DefaultButton(
                      text: 'طلب شراء العقار',
                      press: () {
                        // تحويل Property إلى Property من Product.dart
                        final productProperty = _convertToProductProperty(property);
                        Navigator.pushNamed(
                          context,
                          OrderScreen.routeName,
                          arguments: productProperty,
                        );
                      },
                    ),
                  ),
                  
                  SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // تحويل Property من Property.dart إلى Property من Product.dart
  ProductModel.Property _convertToProductProperty(Property property) {
    return ProductModel.Property(
      id: int.tryParse(property.id) ?? 0,
      images: property.imageUrl.isNotEmpty ? [property.imageUrl] : [],
      title: property.title,
      price: property.price,
      description: property.description,
      location: property.location,
      propertyType: property.mode == PropertyMode.sale ? 'sale' : 'rent',
      bedrooms: 0, // يمكن إضافة هذه القيم لاحقاً
      bathrooms: 0,
      area: 0.0,
      rating: 0.0,
      isFavourite: false,
      isPopular: false,
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, color: kPrimaryColor, size: 20),
        SizedBox(width: 8),
        Text(
          '$title: ',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[700],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
