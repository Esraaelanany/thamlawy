import 'package:flutter/material.dart';
import '../../services/data_upload_service.dart';

class UploadToOtherFirebaseScreen extends StatefulWidget {
  @override
  _UploadToOtherFirebaseScreenState createState() => _UploadToOtherFirebaseScreenState();
}

class _UploadToOtherFirebaseScreenState extends State<UploadToOtherFirebaseScreen> {
  final _formKey = GlobalKey<FormState>();
  final DataUploadService _dataUploadService = DataUploadService();
  
  final TextEditingController _projectIdController = TextEditingController();
  final TextEditingController _apiKeyController = TextEditingController();
  final TextEditingController _appIdController = TextEditingController();
  final TextEditingController _messagingSenderIdController = TextEditingController();
  final TextEditingController _storageBucketController = TextEditingController();
  final TextEditingController _authDomainController = TextEditingController();
  
  bool _isUploading = false;
  String _status = '';

  @override
  void dispose() {
    _projectIdController.dispose();
    _apiKeyController.dispose();
    _appIdController.dispose();
    _messagingSenderIdController.dispose();
    _storageBucketController.dispose();
    _authDomainController.dispose();
    super.dispose();
  }

  Future<void> _uploadData() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isUploading = true;
      _status = 'جاري رفع البيانات...';
    });

    try {
      await _dataUploadService.uploadDemoPropertiesToProject(
        projectId: _projectIdController.text.trim(),
        apiKey: _apiKeyController.text.trim(),
        appId: _appIdController.text.trim(),
        messagingSenderId: _messagingSenderIdController.text.trim(),
        storageBucket: _storageBucketController.text.trim().isEmpty 
            ? null 
            : _storageBucketController.text.trim(),
        authDomain: _authDomainController.text.trim().isEmpty 
            ? null 
            : _authDomainController.text.trim(),
      );

      setState(() {
        _status = '✅ تم رفع جميع البيانات بنجاح!';
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✅ تم رفع جميع البيانات بنجاح!'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      setState(() {
        _status = '❌ فشل رفع البيانات: $e';
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ فشل رفع البيانات: $e'),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 5),
          ),
        );
      }
    } finally {
      setState(() {
        _isUploading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('رفع البيانات على Firebase آخر'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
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
                        'إدخال تفاصيل المشروع الجديد',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'يمكنك الحصول على هذه المعلومات من Firebase Console > Project Settings > General',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _projectIdController,
                decoration: InputDecoration(
                  labelText: 'Project ID *',
                  hintText: 'مثال: thamlaway',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'يجب إدخال Project ID';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _apiKeyController,
                decoration: InputDecoration(
                  labelText: 'API Key *',
                  hintText: 'مثال: AIzaSy...',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'يجب إدخال API Key';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _appIdController,
                decoration: InputDecoration(
                  labelText: 'App ID *',
                  hintText: 'مثال: 1:230307334110:android:...',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'يجب إدخال App ID';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _messagingSenderIdController,
                decoration: InputDecoration(
                  labelText: 'Messaging Sender ID *',
                  hintText: 'مثال: 230307334110',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'يجب إدخال Messaging Sender ID';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _storageBucketController,
                decoration: InputDecoration(
                  labelText: 'Storage Bucket (اختياري)',
                  hintText: 'مثال: thamlaway.firebasestorage.app',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _authDomainController,
                decoration: InputDecoration(
                  labelText: 'Auth Domain (اختياري)',
                  hintText: 'مثال: thamlaway.firebaseapp.com',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 24),
              if (_status.isNotEmpty)
                Card(
                  color: _status.contains('✅') 
                      ? Colors.green[50] 
                      : _status.contains('❌') 
                          ? Colors.red[50] 
                          : Colors.blue[50],
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      _status,
                      style: TextStyle(
                        color: _status.contains('✅') 
                            ? Colors.green[900] 
                            : _status.contains('❌') 
                                ? Colors.red[900] 
                                : Colors.blue[900],
                      ),
                    ),
                  ),
                ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: _isUploading ? null : _uploadData,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.blue,
                ),
                child: _isUploading
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          ),
                          SizedBox(width: 12),
                          Text('جاري الرفع...'),
                        ],
                      )
                    : Text(
                        'رفع البيانات',
                        style: TextStyle(fontSize: 16),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


