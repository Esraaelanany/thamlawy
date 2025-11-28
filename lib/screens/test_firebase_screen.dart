import 'package:flutter/material.dart';
import '../test_firebase.dart';
import '../services/data_upload_service.dart';

class TestFirebaseScreen extends StatefulWidget {
  @override
  _TestFirebaseScreenState createState() => _TestFirebaseScreenState();
}

class _TestFirebaseScreenState extends State<TestFirebaseScreen> {
  String _status = 'جاهز للاختبار';
  bool _isLoading = false;
  final DataUploadService _dataUploadService = DataUploadService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('اختبار Firebase'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'حالة Firebase:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      _status,
                      style: TextStyle(
                        fontSize: 16,
                        color: _status.contains('✅') || _status.contains('🎉')
                            ? Colors.green
                            : _status.contains('❌')
                                ? Colors.red
                                : Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isLoading ? null : _testConnection,
              child: _isLoading
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        SizedBox(width: 10),
                        Text('جاري الاختبار...'),
                      ],
                    )
                  : Text('اختبار الاتصال بـ Firebase'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 15),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: _isLoading ? null : _testAuth,
              child: _isLoading
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        SizedBox(width: 10),
                        Text('جاري الاختبار...'),
                      ],
                    )
                  : Text('اختبار Firebase Auth'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 15),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: _isLoading ? null : _uploadProperties,
              child: _isLoading
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        SizedBox(width: 10),
                        Text('جاري الرفع...'),
                      ],
                    )
                  : Text('رفع بيانات العقارات'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 15),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: _isLoading ? null : _checkPropertiesCount,
              child: _isLoading
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        SizedBox(width: 10),
                        Text('جاري التحقق...'),
                      ],
                    )
                  : Text('التحقق من عدد العقارات'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 15),
              ),
            ),
            SizedBox(height: 20),
            Card(
              color: Colors.orange[50],
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ملاحظات مهمة:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange[800],
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '• تأكد من أن Firebase Console مُهيأ بشكل صحيح\n'
                      '• تأكد من تفعيل Authentication في Firebase\n'
                      '• تأكد من تفعيل Firestore Database\n'
                      '• تأكد من أن القواعد تسمح بالقراءة والكتابة',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.orange[700],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _testConnection() async {
    setState(() {
      _isLoading = true;
      _status = 'جاري اختبار الاتصال...';
    });

    try {
      await FirebaseTest.testFirebaseConnection();
      setState(() {
        _status = '✅ تم اختبار Firebase بنجاح!';
      });
    } catch (e) {
      setState(() {
        _status = '❌ فشل اختبار Firebase: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _testAuth() async {
    setState(() {
      _isLoading = true;
      _status = 'جاري اختبار Firebase Auth...';
    });

    try {
      await FirebaseTest.testAuth();
      setState(() {
        _status = '🎉 تم اختبار Firebase Auth بنجاح!';
      });
    } catch (e) {
      setState(() {
        _status = '❌ فشل اختبار Firebase Auth: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _uploadProperties() async {
    setState(() {
      _isLoading = true;
      _status = 'جاري رفع بيانات العقارات...';
    });

    try {
      await _dataUploadService.uploadDemoProperties();
      setState(() {
        _status = '🎉 تم رفع جميع العقارات بنجاح!';
      });
    } catch (e) {
      setState(() {
        _status = '❌ فشل رفع العقارات: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _checkPropertiesCount() async {
    setState(() {
      _isLoading = true;
      _status = 'جاري التحقق من عدد العقارات...';
    });

    try {
      int count = await _dataUploadService.getPropertiesCount();
      setState(() {
        _status = '📊 عدد العقارات في Firebase: $count';
      });
    } catch (e) {
      setState(() {
        _status = '❌ فشل التحقق من العقارات: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }
}
