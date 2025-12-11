import 'package:flutter/material.dart';

import '../../../component/coustom_bottom_nav_bar.dart';
import '../splash/components/enums.dart';
import 'components/body.dart';

class HomeScreen extends StatelessWidget {
  static String routeName = "/home";
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 30,
              width: 100,
              child: Image.asset(
                'assets/images/thamlawey_logo.png',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Text(
                    'ثملاوي العقارية',
                    style: TextStyle(fontSize: 16),
                  );
                },
              ),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.bug_report),
            onPressed: () {
              Navigator.pushNamed(context, '/test-firebase');
            },
            tooltip: 'اختبار Firebase',
          ),
        ],
      ),
      body: Body(),
      bottomNavigationBar: CustomBottomNavBar(selectedMenu: MenuState.home),
    );
  }
}
