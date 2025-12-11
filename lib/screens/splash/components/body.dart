import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// This is the best practice
import '../../../constants.dart';
import '../../../size_config.dart';
import '../components/splash_content.dart';
import '../../../components/default_button.dart';
import '../../../services/auth_service.dart';
import '../../../screens/auth/login_screen.dart';
import '../../../screens/home/home/home_screen.dart';
import '../../../models/Product.dart';

class Body extends StatefulWidget {
  @override
  _BodyState createState() => _BodyState();
}

class _BodyState extends State<Body> {
  int currentPage = 0;
  
  // استخدام صور العقارات من demoProperties
  List<Map<String, dynamic>> get splashData {
    // أخذ أول 3 عقارات شائعة لعرضها في Splash Screen
    List<Property> popularProperties = demoProperties
        .where((p) => p.isPopular)
        .take(3)
        .toList();
    
    // إذا لم تكن هناك 3 عقارات شائعة، نأخذ أي 3 عقارات
    if (popularProperties.length < 3) {
      popularProperties = demoProperties.take(3).toList();
    }
    
    return [
      {
        "text": "مرحباً بك في ثملاوي العقارية!",
        "image": popularProperties.isNotEmpty && popularProperties[0].images.isNotEmpty
            ? popularProperties[0].images[0]
            : "https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800&h=600&fit=crop&auto=format",
        "isNetworkImage": true,
      },
      {
        "text": "نساعدك في العثور على أفضل العقارات \nللبيع والإيجار في الإمارات",
        "image": popularProperties.length > 1 && popularProperties[1].images.isNotEmpty
            ? popularProperties[1].images[0]
            : "https://images.unsplash.com/photo-1600607687644-c7171b42498b?w=800&h=600&fit=crop&auto=format",
        "isNetworkImage": true,
      },
      {
        "text": "اكتشف عقارات فاخرة بأسعار منافسة \nمع خدمة عملاء متميزة",
        "image": popularProperties.length > 2 && popularProperties[2].images.isNotEmpty
            ? popularProperties[2].images[0]
            : "https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=800&h=600&fit=crop&auto=format",
        "isNetworkImage": true,
      },
    ];
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        width: double.infinity,
        child: Column(
          children: <Widget>[
            Expanded(
              flex: 3,
              child: PageView.builder(
                onPageChanged: (value) {
                  setState(() {
                    currentPage = value;
                  });
                },
                itemCount: splashData.length,
                itemBuilder: (context, index) => SplashContent(
                  image: splashData[index]["image"] as String?,
                  text: splashData[index]['text'] as String?,
                  isNetworkImage: splashData[index]["isNetworkImage"] as bool? ?? false,
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: getProportionateScreenWidth(20)),
                child: Column(
                  children: <Widget>[
                    Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        splashData.length,
                        (index) => buildDot(index: index),
                      ),
                    ),
                    Spacer(flex: 3),
                    DefaultButton(
                      text: "استمر",
                      press: () {
                        _navigateToNextScreen(context);
                      },
                    ),
                    Spacer(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  AnimatedContainer buildDot({int? index}) {
    return AnimatedContainer(
      duration: kAnimationDuration,
      margin: EdgeInsets.only(right: 5),
      height: 6,
      width: currentPage == index ? 20 : 6,
      decoration: BoxDecoration(
        color: currentPage == index ? kPrimaryColor : Color(0xFFD8D8D8),
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }

  void _navigateToNextScreen(BuildContext context) {
    final authService = Provider.of<AuthService>(context, listen: false);
    final user = authService.currentUser;
    
    if (user != null) {
      // المستخدم مسجل دخول - انتقل إلى الصفحة الرئيسية
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    } else {
      // المستخدم غير مسجل دخول - انتقل إلى صفحة تسجيل الدخول
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    }
  }
}
