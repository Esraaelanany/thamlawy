import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  static const String routeName = '/signup';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final AuthService _authService = AuthService();
  String error = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('تسجيل حساب جديد')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'الاسم'),
            ),
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: 'البريد الإلكتروني'),
            ),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(labelText: 'كلمة المرور'),
              obscureText: true,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                setState(() {
                  error = '';
                });
                
                // التحقق من صحة البيانات
                if (nameController.text.trim().isEmpty) {
                  setState(() {
                    error = 'يرجى إدخال الاسم';
                  });
                  return;
                }
         
                if (emailController.text.trim().isEmpty) {
                  setState(() {
                    error = 'يرجى إدخال البريد الإلكتروني';
                  });
                  return;
                }
                
                if (!emailController.text.trim().contains('@')) {
                  setState(() {
                    error = 'يرجى إدخال بريد إلكتروني صحيح';
                  });
                  return;
                }
                
                if (passwordController.text.trim().isEmpty) {
                  setState(() {
                    error = 'يرجى إدخال كلمة المرور';
                  });
                  return;
                }
                
                if (passwordController.text.trim().length < 6) {
                  setState(() {
                    error = 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
                  });
                  return;
                }
                
                try {
                  final user = await _authService.registerWithEmailAndPassword(
                    email: emailController.text.trim(),
                    password: passwordController.text.trim(),
                    name: nameController.text.trim(),
                  );
                  
                  if (user != null) {
                    // إظهار رسالة نجاح
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Row(
                          children: [
                            Icon(Icons.check_circle, color: Colors.white),
                            SizedBox(width: 8),
                            Text('تم إنشاء الحساب بنجاح!'),
                          ],
                        ),
                        backgroundColor: Colors.green,
                        duration: Duration(seconds: 3),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                    
                    // انتقل للصفحة الرئيسية
                    Navigator.pushReplacementNamed(context, '/home');
                  } else {
                    setState(() {
                      error = 'فشل إنشاء الحساب. جرب بيانات أخرى.';
                    });
                  }
                } catch (e) {
                  String errorMessage = e.toString();
                  
                  // إظهار رسالة خطأ
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Row(
                        children: [
                          Icon(Icons.error, color: Colors.white),
                          SizedBox(width: 8),
                          Expanded(child: Text(errorMessage)),
                        ],
                      ),
                      backgroundColor: Colors.red,
                      duration: Duration(seconds: 4),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                  
                  setState(() {
                    error = errorMessage;
                  });
                }
              },
              child: Text('تسجيل'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('لديك حساب؟ سجل الدخول'),
            ),
            if (error.isNotEmpty)
              Text(error, style: TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }
}
