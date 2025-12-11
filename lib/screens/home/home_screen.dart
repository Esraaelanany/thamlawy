import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../services/auth_service.dart';
import '../../services/property_service.dart';
import '../../services/data_upload_service.dart';
import '../../models/Property.dart';
import '../../constants.dart';
import '../auth/login_screen.dart';
import '../property/property_details_screen.dart';
import '../property/add_property_screen.dart';
import '../upload_to_other_firebase_screen.dart';

class HomeScreen extends StatefulWidget {
  static String routeName = "/home";

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PropertyMode? selectedMode;
  String searchQuery = '';
  final TextEditingController _searchController = TextEditingController();
  final DataUploadService _dataUploadService = DataUploadService();
  bool _isUploading = false;

  @override
  void initState() {
    super.initState();
    // رفع البيانات التجريبية إلى Firebase عند أول تحميل
    _uploadDemoDataIfNeeded();
  }

  Future<void> _uploadDemoDataIfNeeded() async {
    try {
      // التحقق من وجود بيانات في Firebase
      int count = await _dataUploadService.getPropertiesCount();
      
      // إذا لم تكن هناك بيانات، قم برفع البيانات التجريبية
      if (count == 0) {
        print('🚀 لا توجد بيانات في Firebase، يمكنك رفع البيانات باستخدام زر الرفع في AppBar');
      } else {
        print('✅ البيانات موجودة بالفعل في Firebase ($count عقار)');
      }
    } catch (e) {
      print('❌ خطأ في التحقق من البيانات: $e');
      // لا نرفع تلقائياً في حالة الخطأ، نترك المستخدم يرفع يدوياً
    }
  }

  Future<void> _uploadDataManually() async {
    try {
      setState(() {
        _isUploading = true;
      });

      print('🚀 بدء رفع البيانات إلى Firebase...');
      await _dataUploadService.uploadDemoProperties();
      print('🎉 تم رفع جميع البيانات بنجاح!');

      // إظهار رسالة نجاح
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✅ تم رفع جميع البيانات بنجاح!'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 3),
          ),
        );
      }

      setState(() {
        _isUploading = false;
      });
    } catch (e) {
      print('❌ خطأ في رفع البيانات: $e');
      
      // إظهار رسالة خطأ
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ فشل رفع البيانات: $e'),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 5),
          ),
        );
      }

      setState(() {
        _isUploading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ثملاوي العقارية'),
        centerTitle: true,
        actions: [
          // زر رفع البيانات على مشروع آخر
          IconButton(
            icon: Icon(Icons.cloud_upload_outlined),
            tooltip: 'رفع البيانات على Firebase آخر',
            onPressed: () {
              Navigator.pushNamed(context, '/upload-other-firebase');
            },
          ),
          // زر رفع البيانات على المشروع الحالي
          IconButton(
            icon: Icon(Icons.cloud_upload),
            tooltip: 'رفع البيانات إلى Firebase الحالي',
            onPressed: _isUploading ? null : () async {
              await _uploadDataManually();
            },
          ),
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              final authService = Provider.of<AuthService>(context, listen: false);
              await authService.signOut();
              Navigator.pushReplacementNamed(context, LoginScreen.routeName);
            },
          ),
        ],
      ),
      body: _isUploading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('جاري رفع البيانات إلى Firebase...'),
                ],
              ),
            )
          : Column(
        children: [
          // Search and Filter Section
          Container(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                // Search Bar
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'البحث في العقارات...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                ),
                SizedBox(height: 16),
                // Filter Chips
                Row(
                  children: [
                    FilterChip(
                      label: Text('الكل'),
                      selected: selectedMode == null,
                      onSelected: (selected) {
                        setState(() {
                          selectedMode = null;
                        });
                      },
                    ),
                    SizedBox(width: 8),
                    FilterChip(
                      label: Text('للبيع'),
                      selected: selectedMode == PropertyMode.sale,
                      onSelected: (selected) {
                        setState(() {
                          selectedMode = selected ? PropertyMode.sale : null;
                        });
                      },
                    ),
                    SizedBox(width: 8),
                    FilterChip(
                      label: Text('للإيجار'),
                      selected: selectedMode == PropertyMode.rent,
                      onSelected: (selected) {
                        setState(() {
                          selectedMode = selected ? PropertyMode.rent : null;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Properties List
          Expanded(
            child: Consumer<PropertyService>(
              builder: (context, propertyService, child) {
                return StreamBuilder<List<Property>>(
                  stream: selectedMode == null 
                      ? propertyService.getProperties()
                      : propertyService.getPropertiesByMode(selectedMode!),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    }
                    
                    if (snapshot.hasError) {
                      return Center(
                        child: Text('حدث خطأ: ${snapshot.error}'),
                      );
                    }
                    
                    List<Property> properties = snapshot.data ?? [];
                    
                    // Filter by search query
                    if (searchQuery.isNotEmpty) {
                      properties = properties.where((property) =>
                          property.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
                          property.location.toLowerCase().contains(searchQuery.toLowerCase())
                      ).toList();
                    }
                    
                    if (properties.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.home, size: 64, color: Colors.grey),
                            SizedBox(height: 16),
                            Text('لا توجد عقارات متاحة'),
                          ],
                        ),
                      );
                    }
                    
                    return ListView.builder(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      itemCount: properties.length,
                      itemBuilder: (context, index) {
                        Property property = properties[index];
                        return PropertyCard(
                          property: property,
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              PropertyDetailsScreen.routeName,
                              arguments: property,
                            );
                          },
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AddPropertyScreen.routeName);
        },
        child: Icon(Icons.add),
        tooltip: 'إضافة عقار جديد',
      ),
    );
  }
}

class PropertyCard extends StatelessWidget {
  final Property property;
  final VoidCallback onTap;

  const PropertyCard({
    Key? key,
    required this.property,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Property Image
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              child: CachedNetworkImage(
                imageUrl: property.imageUrl,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                alignment: Alignment.center,
                placeholder: (context, url) => Container(
                  height: 180,
                  color: Colors.grey[300],
                  child: Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (context, url, error) => Container(
                  height: 180,
                  color: Colors.grey[300],
                  child: Icon(Icons.error, size: 50),
                ),
              ),
            ),
            // Property Details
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
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: property.mode == PropertyMode.sale 
                              ? Colors.green 
                              : Colors.blue,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          property.mode.displayName,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  // Location
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: Colors.grey),
                      SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          property.location,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  // Description
                  Text(
                    property.description,
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 12),
                  // Price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${property.price.toStringAsFixed(0)} ${property.currency}',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: kPrimaryColor,
                        ),
                      ),
                      Text(
                        property.mode == PropertyMode.sale ? 'للبيع' : 'شهرياً',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}