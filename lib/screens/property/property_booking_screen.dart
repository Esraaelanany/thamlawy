import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/Product.dart';
import '../../services/property_service.dart';
import '../../constants.dart';

class PropertyBookingScreen extends StatefulWidget {
  static String routeName = "/property-booking";

  @override
  _PropertyBookingScreenState createState() => _PropertyBookingScreenState();
}

class _PropertyBookingScreenState extends State<PropertyBookingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();
  
  DateTime? _visitDate;
  TimeOfDay? _visitTime;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final Property property = ModalRoute.of(context)!.settings.arguments as Property;
    
    return Scaffold(
      appBar: AppBar(
        title: Text("حجز موعد للمعاينة"),
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // معلومات العقار
              _buildPropertyInfo(property),
              SizedBox(height: 24),
              
              // معلومات الحجز
              _buildBookingForm(),
              SizedBox(height: 24),
              
              // أزرار الحجز
              _buildBookingButtons(property),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPropertyInfo(Property property) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "معلومات العقار",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kPrimaryColor,
              ),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    property.images[0],
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 80,
                      height: 80,
                      color: Colors.grey[300],
                      child: Icon(Icons.home, color: kPrimaryColor),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        property.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: kTextColor,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4),
                      Text(
                        property.location,
                        style: TextStyle(
                          fontSize: 14,
                          color: kSecondaryColor,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "${property.price.toStringAsFixed(0)} درهم${property.propertyType == 'rent' ? ' شهرياً' : ''}",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: kPrimaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingForm() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "معلومات الحجز",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kPrimaryColor,
              ),
            ),
            SizedBox(height: 16),
            
            // الاسم
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: "الاسم الكامل",
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'يرجى إدخال الاسم';
                }
                return null;
              },
            ),
            SizedBox(height: 16),
            
            // رقم الهاتف
            TextFormField(
              controller: _phoneController,
              decoration: InputDecoration(
                labelText: "رقم الهاتف",
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              keyboardType: TextInputType.phone,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'يرجى إدخال رقم الهاتف';
                }
                if (value.length < 10) {
                  return 'رقم الهاتف يجب أن يكون 10 أرقام على الأقل';
                }
                return null;
              },
            ),
            SizedBox(height: 16),
            
            // البريد الإلكتروني
            TextFormField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: "البريد الإلكتروني",
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'يرجى إدخال البريد الإلكتروني';
                }
                if (!value.contains('@')) {
                  return 'يرجى إدخال بريد إلكتروني صحيح';
                }
                return null;
              },
            ),
            SizedBox(height: 16),
            
            // تاريخ المعاينة
            InkWell(
              onTap: _selectDate,
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(Icons.calendar_today, color: kPrimaryColor),
                    SizedBox(width: 12),
                    Text(
                      _visitDate == null 
                          ? "اختر تاريخ المعاينة" 
                          : "${_visitDate!.day}/${_visitDate!.month}/${_visitDate!.year}",
                      style: TextStyle(
                        fontSize: 16,
                        color: _visitDate == null ? Colors.grey : kTextColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            
            // وقت المعاينة
            InkWell(
              onTap: _selectTime,
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(Icons.access_time, color: kPrimaryColor),
                    SizedBox(width: 12),
                    Text(
                      _visitTime == null 
                          ? "اختر وقت المعاينة" 
                          : "${_visitTime!.hour}:${_visitTime!.minute.toString().padLeft(2, '0')}",
                      style: TextStyle(
                        fontSize: 16,
                        color: _visitTime == null ? Colors.grey : kTextColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            
            // رسالة إضافية
            TextFormField(
              controller: _messageController,
              decoration: InputDecoration(
                labelText: "رسالة إضافية (اختياري)",
                prefixIcon: Icon(Icons.message),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingButtons(Property property) {
    return Column(
      children: [
        // إجمالي التكلفة
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: kPrimaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: kPrimaryColor.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              Text(
                "إجمالي التكلفة",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: kPrimaryColor,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "${property.price.toStringAsFixed(0)} درهم${property.propertyType == 'rent' ? ' شهرياً' : ''}",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: kPrimaryColor,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16),
        
        // أزرار الحجز
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: _isLoading ? null : () => _submitBooking(property),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: _isLoading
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
                          SizedBox(width: 8),
                          Text("جاري الحجز..."),
                        ],
                      )
                    : Text(
                        "تأكيد الحجز",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 30)),
    );
    if (picked != null && picked != _visitDate) {
      setState(() {
        _visitDate = picked;
      });
    }
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null && picked != _visitTime) {
      setState(() {
        _visitTime = picked;
      });
    }
  }

  Future<void> _submitBooking(Property property) async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_visitDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("يرجى اختيار تاريخ المعاينة"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (_visitTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("يرجى اختيار وقت المعاينة"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final propertyService = Provider.of<PropertyService>(context, listen: false);
      
      // إنشاء طلب حجز
      final bookingData = {
        'propertyId': property.id.toString(),
        'propertyTitle': property.title,
        'propertyPrice': property.price,
        'propertyType': property.propertyType,
        'customerName': _nameController.text.trim(),
        'customerPhone': _phoneController.text.trim(),
        'customerEmail': _emailController.text.trim(),
        'visitDate': _visitDate!.toIso8601String(),
        'visitTime': '${_visitTime!.hour}:${_visitTime!.minute.toString().padLeft(2, '0')}',
        'message': _messageController.text.trim(),
        'status': 'pending',
        'createdAt': DateTime.now().toIso8601String(),
      };

      // حفظ طلب الحجز في Firebase
      await propertyService.addBooking(bookingData);

      // إظهار رسالة نجاح
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 8),
              Text("تم إرسال طلب الحجز بنجاح!"),
            ],
          ),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 3),
        ),
      );

      // العودة للصفحة السابقة
      Navigator.pop(context);

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("حدث خطأ في إرسال طلب الحجز: $e"),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }
}
