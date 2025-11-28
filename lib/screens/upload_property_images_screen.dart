import 'package:flutter/material.dart';
import 'package:thamlawey/services/image_upload_service.dart';
import 'package:thamlawey/models/Product.dart';

class UploadPropertyImagesScreen extends StatefulWidget {
  static String routeName = "/upload-property-images";

  @override
  _UploadPropertyImagesScreenState createState() => _UploadPropertyImagesScreenState();
}

class _UploadPropertyImagesScreenState extends State<UploadPropertyImagesScreen> {
  final ImageUploadService _imageUploadService = ImageUploadService();
  bool _isUploading = false;
  String _statusMessage = '';
  Map<int, List<String>> _uploadedImages = {};
  int _currentPropertyIndex = 0;
  int _totalProperties = 0;

  @override
  void initState() {
    super.initState();
    _totalProperties = demoProperties.length;
  }

  Future<void> _uploadAllImages() async {
    setState(() {
      _isUploading = true;
      _statusMessage = 'بدء رفع الصور...';
      _uploadedImages = {};
      _currentPropertyIndex = 0;
    });

    try {
      // تجميع جميع صور العقارات
      Map<int, List<String>> propertiesImages = {};
      for (var property in demoProperties) {
        propertiesImages[property.id] = property.images;
      }

      // رفع الصور
      Map<int, List<String>> uploadedImages = 
          await _imageUploadService.uploadAllPropertiesImages(propertiesImages);

      setState(() {
        _uploadedImages = uploadedImages;
        _statusMessage = 'تم رفع جميع الصور بنجاح!';
        _currentPropertyIndex = _totalProperties;
      });

      // عرض النتائج
      _showResultsDialog(uploadedImages);
    } catch (e) {
      setState(() {
        _statusMessage = 'حدث خطأ: $e';
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('حدث خطأ في رفع الصور: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() {
        _isUploading = false;
      });
    }
  }

  void _showResultsDialog(Map<int, List<String>> uploadedImages) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('نتائج رفع الصور'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('تم رفع صور ${uploadedImages.length} عقار'),
              SizedBox(height: 16),
              ...uploadedImages.entries.map((entry) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    'العقار ${entry.key}: ${entry.value.length} صورة',
                    style: TextStyle(fontSize: 12),
                  ),
                );
              }),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('حسناً'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('رفع صور العقارات'),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'معلومات',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text('عدد العقارات: $_totalProperties'),
                    Text('إجمالي الصور: ${demoProperties.fold<int>(0, (sum, p) => sum + p.images.length)}'),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            if (_isUploading) ...[
              LinearProgressIndicator(),
              SizedBox(height: 16),
              Text(
                _statusMessage,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              if (_currentPropertyIndex > 0)
                Text(
                  'العقار $_currentPropertyIndex من $_totalProperties',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
            ] else ...[
              ElevatedButton.icon(
                onPressed: _uploadAllImages,
                icon: Icon(Icons.cloud_upload),
                label: Text('رفع جميع الصور إلى Firebase Storage'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
            SizedBox(height: 24),
            if (_statusMessage.isNotEmpty && !_isUploading)
              Card(
                color: _statusMessage.contains('نجاح') 
                    ? Colors.green.shade50 
                    : Colors.red.shade50,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    _statusMessage,
                    style: TextStyle(
                      color: _statusMessage.contains('نجاح') 
                          ? Colors.green.shade900 
                          : Colors.red.shade900,
                    ),
                  ),
                ),
              ),
            if (_uploadedImages.isNotEmpty) ...[
              SizedBox(height: 16),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'الصور المرفوعة:',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Expanded(
                          child: ListView.builder(
                            itemCount: _uploadedImages.length,
                            itemBuilder: (context, index) {
                              var entry = _uploadedImages.entries.elementAt(index);
                              return ListTile(
                                title: Text('العقار ${entry.key}'),
                                subtitle: Text('${entry.value.length} صورة'),
                                trailing: Icon(Icons.check_circle, color: Colors.green),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

