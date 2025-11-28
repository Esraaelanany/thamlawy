import 'package:flutter/material.dart';

import '../../models/Product.dart';
import 'components/body.dart';
import 'components/custom_app_bar.dart';

class DetailsScreen extends StatelessWidget {
  static String routeName = "/details";

  @override
  Widget build(BuildContext context) {
    final PropertyDetailsArguments agrs =
        ModalRoute.of(context)!.settings.arguments as PropertyDetailsArguments;
    return Scaffold(
      backgroundColor: Color(0xFFF5F6F9),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(AppBar().preferredSize.height),
        child: CustomAppBar(rating: agrs.property.rating),
      ),
      body: Body(property: agrs.property),
    );
  }
}

class PropertyDetailsArguments {
  final Property property;

  PropertyDetailsArguments({required this.property});
}
