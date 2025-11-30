import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../models/Product.dart';
import '../../constants.dart';
import '../../size_config.dart';
import '../../components/default_button.dart';
import '../../services/auth_service.dart';
import '../../services/order_service.dart';

class OrderScreen extends StatefulWidget {
  static String routeName = "/order";

  @override
  _OrderScreenState createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _notesController = TextEditingController();
  
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final authService = Provider.of<AuthService>(context, listen: false);
    final user = authService.currentUser;
    
    if (user != null) {
      try {
        final userData = await authService.getUserData(user.uid);
        if (userData != null) {
          setState(() {
            _nameController.text = userData['name'] ?? user.displayName ?? '';
            _emailController.text = userData['email'] ?? user.email ?? '';
            _phoneController.text = userData['phone'] ?? '';
            _addressController.text = userData['address'] ?? '';
          });
        } else {
          setState(() {
            _nameController.text = user.displayName ?? '';
            _emailController.text = user.email ?? '';
          });
        }
      } catch (e) {
        setState(() {
          _nameController.text = user.displayName ?? '';
          _emailController.text = user.email ?? '';
        });
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submitOrder(Property property) async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final authService = Provider.of<AuthService>(context, listen: false);
      final user = authService.currentUser;

      if (user == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('يجب تسجيل الدخول أولاً'),
            backgroundColor: Colors.red,
          ),
        );
        Navigator.pushReplacementNamed(context, '/login');
        return;
      }

      final orderService = Provider.of<OrderService>(context, listen: false);
      
      await orderService.createOrder(
        userId: user.uid,
        property: property,
        customerName: _nameController.text.trim(),
        customerPhone: _phoneController.text.trim(),
        customerEmail: _emailController.text.trim(),
        customerAddress: _addressController.text.trim(),
        notes: _notesController.text.trim(),
      );

      // عرض رسالة نجاح
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('تم إرسال الطلب بنجاح!'),
          content: Text('شكراً لك! تم إرسال طلبك بنجاح. سنتواصل معك قريباً.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // إغلاق الـ Dialog
                Navigator.of(context).pop(); // العودة للشاشة السابقة
              },
              child: Text('حسناً'),
            ),
          ],
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('حدث خطأ أثناء إرسال الطلب: $e'),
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
  Widget build(BuildContext context) {
    final Property property = ModalRoute.of(context)!.settings.arguments as Property;

    return Scaffold(
      appBar: AppBar(
        title: Text('طلب شراء عقار'),
        centerTitle: true,
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: getProportionateScreenWidth(20),
            vertical: getProportionateScreenHeight(20),
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // معلومات العقار
                _buildPropertyInfo(property),
                SizedBox(height: getProportionateScreenHeight(30)),
                
                // معلومات العميل
                Text(
                  'معلومات العميل',
                  style: TextStyle(
                    fontSize: getProportionateScreenWidth(20),
                    fontWeight: FontWeight.bold,
                    color: kTextColor,
                  ),
                ),
                SizedBox(height: getProportionateScreenHeight(15)),
                
                // الاسم
                _buildTextFormField(
                  controller: _nameController,
                  label: 'الاسم الكامل',
                  hint: 'أدخل اسمك الكامل',
                  icon: Icons.person,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return kNamelNullError;
                    }
                    return null;
                  },
                ),
                SizedBox(height: getProportionateScreenHeight(15)),
                
                // الهاتف
                _buildTextFormField(
                  controller: _phoneController,
                  label: 'رقم الهاتف',
                  hint: 'أدخل رقم هاتفك',
                  icon: Icons.phone,
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return kPhoneNumberNullError;
                    }
                    return null;
                  },
                ),
                SizedBox(height: getProportionateScreenHeight(15)),
                
                // البريد الإلكتروني
                _buildTextFormField(
                  controller: _emailController,
                  label: 'البريد الإلكتروني',
                  hint: 'أدخل بريدك الإلكتروني',
                  icon: Icons.email,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return kEmailNullError;
                    }
                    if (!emailValidatorRegExp.hasMatch(value)) {
                      return kInvalidEmailError;
                    }
                    return null;
                  },
                ),
                SizedBox(height: getProportionateScreenHeight(15)),
                
                // العنوان
                _buildTextFormField(
                  controller: _addressController,
                  label: 'العنوان',
                  hint: 'أدخل عنوانك',
                  icon: Icons.location_on,
                  maxLines: 2,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return kAddressNullError;
                    }
                    return null;
                  },
                ),
                SizedBox(height: getProportionateScreenHeight(15)),
                
                // ملاحظات
                _buildTextFormField(
                  controller: _notesController,
                  label: 'ملاحظات (اختياري)',
                  hint: 'أضف أي ملاحظات إضافية',
                  icon: Icons.note,
                  maxLines: 3,
                ),
                SizedBox(height: getProportionateScreenHeight(30)),
                
                // زر إتمام الطلب
                DefaultButton(
                  text: _isLoading ? 'جاري الإرسال...' : 'إتمام الطلب',
                  press: _isLoading ? null : () => _submitOrder(property),
                ),
                SizedBox(height: getProportionateScreenHeight(20)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPropertyInfo(Property property) {
    return Container(
      padding: EdgeInsets.all(getProportionateScreenWidth(15)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'معلومات العقار',
            style: TextStyle(
              fontSize: getProportionateScreenWidth(20),
              fontWeight: FontWeight.bold,
              color: kTextColor,
            ),
          ),
          SizedBox(height: getProportionateScreenHeight(15)),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // صورة العقار
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: CachedNetworkImage(
                  imageUrl: property.images.isNotEmpty ? property.images[0] : '',
                  width: getProportionateScreenWidth(100),
                  height: getProportionateScreenHeight(100),
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    width: getProportionateScreenWidth(100),
                    height: getProportionateScreenHeight(100),
                    color: Colors.grey[300],
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (context, url, error) => Container(
                    width: getProportionateScreenWidth(100),
                    height: getProportionateScreenHeight(100),
                    color: Colors.grey[300],
                    child: Icon(Icons.home, size: 50),
                  ),
                ),
              ),
              SizedBox(width: getProportionateScreenWidth(15)),
              // معلومات العقار
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      property.title,
                      style: TextStyle(
                        fontSize: getProportionateScreenWidth(16),
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: getProportionateScreenHeight(5)),
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 16, color: kSecondaryColor),
                        SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            property.location,
                            style: TextStyle(
                              fontSize: getProportionateScreenWidth(14),
                              color: kSecondaryColor,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: getProportionateScreenHeight(10)),
                    Text(
                      '${_formatPrice(property.price)} درهم',
                      style: TextStyle(
                        fontSize: getProportionateScreenWidth(18),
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
    );
  }

  Widget _buildTextFormField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        border: outlineInputBorder(),
        enabledBorder: outlineInputBorder(),
        focusedBorder: outlineInputBorder(),
        errorBorder: outlineInputBorder(),
        focusedErrorBorder: outlineInputBorder(),
      ),
    );
  }

  String _formatPrice(double price) {
    if (price >= 1000000) {
      return '${(price / 1000000).toStringAsFixed(2)}M';
    } else if (price >= 1000) {
      return '${(price / 1000).toStringAsFixed(0)}K';
    }
    return price.toStringAsFixed(0);
  }
}

