import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../models/Product.dart';
import '../../constants.dart';
import '../../size_config.dart';
import '../../components/default_button.dart';
import '../../services/auth_service.dart';
import '../../services/order_service.dart';

class PaymentScreen extends StatefulWidget {
  static String routeName = "/payment";

  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _selectedPaymentMethod = 'card'; // card, wallet, bank, cash
  final _cardNumberController = TextEditingController();
  final _cardNameController = TextEditingController();
  final _cardExpiryController = TextEditingController();
  final _cardCvvController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  // بيانات الطلب
  Property? _property;
  Map<String, String>? _orderData;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      if (args != null) {
        _property = args['property'] as Property;
        _orderData = args['orderData'] as Map<String, String>;
        _isInitialized = true;
      }
    }
  }

  @override
  void dispose() {
    _cardNumberController.dispose();
    _cardNameController.dispose();
    _cardExpiryController.dispose();
    _cardCvvController.dispose();
    super.dispose();
  }

  Future<void> _processPayment() async {
    // التحقق من صحة البيانات إذا كانت طريقة الدفع بطاقة ائتمان
    if (_selectedPaymentMethod == 'card') {
      if (!_formKey.currentState!.validate()) {
        return;
      }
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

      // إنشاء الطلب مع معلومات الدفع
      final orderId = await orderService.createOrderWithPayment(
        userId: user.uid,
        property: _property!,
        customerName: _orderData!['customerName']!,
        customerPhone: _orderData!['customerPhone']!,
        customerEmail: _orderData!['customerEmail']!,
        customerAddress: _orderData!['customerAddress']!,
        notes: _orderData!['notes'],
        paymentMethod: _selectedPaymentMethod,
        paymentDetails: _selectedPaymentMethod == 'card' ? {
          'cardNumber': _cardNumberController.text.replaceAll(' ', ''),
          'cardName': _cardNameController.text,
          'cardExpiry': _cardExpiryController.text,
          'cardCvv': _cardCvvController.text,
        } : null,
      );

      // محاكاة معالجة الدفع
      await Future.delayed(Duration(seconds: 2));

      // عرض رسالة نجاح
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 30),
              SizedBox(width: 10),
              Text('تم الدفع بنجاح!'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('شكراً لك! تم إتمام طلبك ودفعك بنجاح.'),
              SizedBox(height: 10),
              Text('رقم الطلب: $orderId', style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              Text('سنتواصل معك قريباً لتأكيد الطلب.'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // إغلاق الـ Dialog
                Navigator.of(context).popUntil((route) => route.isFirst); // العودة للصفحة الرئيسية
              },
              child: Text('حسناً', style: TextStyle(color: kPrimaryColor)),
            ),
          ],
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('حدث خطأ أثناء معالجة الدفع: $e'),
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
    // التحقق من أن البيانات محملة
    if (!_isInitialized || _property == null || _orderData == null) {
      return Scaffold(
        appBar: AppBar(
          title: Text('الدفع'),
          centerTitle: true,
          backgroundColor: kPrimaryColor,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('الدفع'),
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
                // ملخص الطلب
                _buildOrderSummary(),
                SizedBox(height: getProportionateScreenHeight(30)),
                
                // عنوان طرق الدفع
                Text(
                  'اختر طريقة الدفع',
                  style: TextStyle(
                    fontSize: getProportionateScreenWidth(20),
                    fontWeight: FontWeight.bold,
                    color: kTextColor,
                  ),
                ),
                SizedBox(height: getProportionateScreenHeight(15)),
                
                // طرق الدفع
                _buildPaymentMethodOption(
                  value: 'card',
                  title: 'بطاقة ائتمان/خصم',
                  icon: Icons.credit_card,
                  description: 'Visa, Mastercard, Mada',
                ),
                SizedBox(height: getProportionateScreenHeight(10)),
                
                _buildPaymentMethodOption(
                  value: 'wallet',
                  title: 'محفظة إلكترونية',
                  icon: Icons.account_balance_wallet,
                  description: 'Apple Pay, Google Pay, STC Pay',
                ),
                SizedBox(height: getProportionateScreenHeight(10)),
                
                _buildPaymentMethodOption(
                  value: 'bank',
                  title: 'تحويل بنكي',
                  icon: Icons.account_balance,
                  description: 'تحويل مباشر إلى الحساب البنكي',
                ),
                SizedBox(height: getProportionateScreenHeight(10)),
                
                _buildPaymentMethodOption(
                  value: 'cash',
                  title: 'دفع نقدي',
                  icon: Icons.money,
                  description: 'الدفع عند الاستلام',
                ),
                SizedBox(height: getProportionateScreenHeight(30)),
                
                // تفاصيل بطاقة الائتمان (تظهر فقط عند اختيار بطاقة ائتمان)
                if (_selectedPaymentMethod == 'card') ...[
                  Text(
                    'معلومات البطاقة',
                    style: TextStyle(
                      fontSize: getProportionateScreenWidth(18),
                      fontWeight: FontWeight.bold,
                      color: kTextColor,
                    ),
                  ),
                  SizedBox(height: getProportionateScreenHeight(15)),
                  
                  _buildCardFormField(
                    controller: _cardNumberController,
                    label: 'رقم البطاقة',
                    hint: '1234 5678 9012 3456',
                    icon: Icons.credit_card,
                    keyboardType: TextInputType.number,
                    maxLength: 19,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'الرجاء إدخال رقم البطاقة';
                      }
                      final cardNumber = value.replaceAll(' ', '');
                      if (cardNumber.length < 13 || cardNumber.length > 19) {
                        return 'رقم البطاقة غير صحيح';
                      }
                      return null;
                    },
                    onChanged: (value) {
                      // تنسيق رقم البطاقة
                      final text = value.replaceAll(' ', '');
                      var formatted = '';
                      for (int i = 0; i < text.length; i++) {
                        if (i > 0 && i % 4 == 0) {
                          formatted += ' ';
                        }
                        formatted += text[i];
                      }
                      _cardNumberController.value = TextEditingValue(
                        text: formatted,
                        selection: TextSelection.collapsed(offset: formatted.length),
                      );
                    },
                  ),
                  SizedBox(height: getProportionateScreenHeight(15)),
                  
                  _buildCardFormField(
                    controller: _cardNameController,
                    label: 'اسم حامل البطاقة',
                    hint: 'الاسم كما هو مكتوب على البطاقة',
                    icon: Icons.person,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'الرجاء إدخال اسم حامل البطاقة';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: getProportionateScreenHeight(15)),
                  
                  Row(
                    children: [
                      Expanded(
                        child: _buildCardFormField(
                          controller: _cardExpiryController,
                          label: 'تاريخ الانتهاء',
                          hint: 'MM/YY',
                          icon: Icons.calendar_today,
                          keyboardType: TextInputType.number,
                          maxLength: 5,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'مطلوب';
                            }
                            if (!RegExp(r'^\d{2}/\d{2}$').hasMatch(value)) {
                              return 'صيغة غير صحيحة';
                            }
                            return null;
                          },
                          onChanged: (value) {
                            // تنسيق تاريخ الانتهاء
                            var formatted = value.replaceAll('/', '');
                            if (formatted.length >= 2) {
                              formatted = formatted.substring(0, 2) + '/' + (formatted.length > 2 ? formatted.substring(2, 4) : '');
                            }
                            _cardExpiryController.value = TextEditingValue(
                              text: formatted,
                              selection: TextSelection.collapsed(offset: formatted.length),
                            );
                          },
                        ),
                      ),
                      SizedBox(width: getProportionateScreenWidth(15)),
                      Expanded(
                        child: _buildCardFormField(
                          controller: _cardCvvController,
                          label: 'CVV',
                          hint: '123',
                          icon: Icons.lock,
                          keyboardType: TextInputType.number,
                          maxLength: 3,
                          obscureText: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'مطلوب';
                            }
                            if (value.length != 3) {
                              return 'يجب أن يكون 3 أرقام';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: getProportionateScreenHeight(30)),
                ],
                
                // زر إتمام الدفع
                DefaultButton(
                  text: _isLoading ? 'جاري المعالجة...' : 'إتمام الدفع',
                  press: _isLoading ? null : _processPayment,
                ),
                SizedBox(height: getProportionateScreenHeight(20)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOrderSummary() {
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
            'ملخص الطلب',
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
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: CachedNetworkImage(
                  imageUrl: _property!.images.isNotEmpty ? _property!.images[0] : '',
                  width: getProportionateScreenWidth(80),
                  height: getProportionateScreenHeight(80),
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    width: getProportionateScreenWidth(80),
                    height: getProportionateScreenHeight(80),
                    color: Colors.grey[300],
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (context, url, error) => Container(
                    width: getProportionateScreenWidth(80),
                    height: getProportionateScreenHeight(80),
                    color: Colors.grey[300],
                    child: Icon(Icons.home, size: 40),
                  ),
                ),
              ),
              SizedBox(width: getProportionateScreenWidth(15)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _property!.title,
                      style: TextStyle(
                        fontSize: getProportionateScreenWidth(16),
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: getProportionateScreenHeight(5)),
                    Text(
                      _property!.location,
                      style: TextStyle(
                        fontSize: getProportionateScreenWidth(14),
                        color: kSecondaryColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: getProportionateScreenHeight(15)),
          Divider(),
          SizedBox(height: getProportionateScreenHeight(10)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'المجموع',
                style: TextStyle(
                  fontSize: getProportionateScreenWidth(18),
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${_formatPrice(_property!.price)} درهم',
                style: TextStyle(
                  fontSize: getProportionateScreenWidth(20),
                  fontWeight: FontWeight.bold,
                  color: kPrimaryColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodOption({
    required String value,
    required String title,
    required IconData icon,
    required String description,
  }) {
    final isSelected = _selectedPaymentMethod == value;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPaymentMethod = value;
        });
      },
      child: Container(
        padding: EdgeInsets.all(getProportionateScreenWidth(15)),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryColor.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected ? kPrimaryColor : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(getProportionateScreenWidth(10)),
              decoration: BoxDecoration(
                color: isSelected ? kPrimaryColor : Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : kTextColor,
                size: getProportionateScreenWidth(24),
              ),
            ),
            SizedBox(width: getProportionateScreenWidth(15)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: getProportionateScreenWidth(16),
                      fontWeight: FontWeight.bold,
                      color: isSelected ? kPrimaryColor : kTextColor,
                    ),
                  ),
                  SizedBox(height: getProportionateScreenHeight(5)),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: getProportionateScreenWidth(12),
                      color: kSecondaryColor,
                    ),
                  ),
                ],
              ),
            ),
            Radio<String>(
              value: value,
              groupValue: _selectedPaymentMethod,
              onChanged: (value) {
                setState(() {
                  _selectedPaymentMethod = value!;
                });
              },
              activeColor: kPrimaryColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardFormField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    int? maxLength,
    bool obscureText = false,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLength: maxLength,
      obscureText: obscureText,
      validator: validator,
      onChanged: onChanged,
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

