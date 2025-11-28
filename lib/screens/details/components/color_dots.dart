import 'package:flutter/material.dart';

import '../../../components/rounded_icon_btn.dart';
import '../../../constants.dart';
import '../../../models/Product.dart';
import '../../../size_config.dart';

class ColorDots extends StatelessWidget {
  const ColorDots({
    Key? key,
    required this.product,
  }) : super(key: key);

  final Property product;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          EdgeInsets.symmetric(horizontal: getProportionateScreenWidth(20)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "تفاصيل العقار",
                  style: TextStyle(
                    fontSize: getProportionateScreenWidth(18),
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Icon(Icons.bed, color: kPrimaryColor),
                    SizedBox(width: 5),
                    Text("${product.bedrooms} غرف نوم"),
                    SizedBox(width: 20),
                    Icon(Icons.bathtub_outlined, color: kPrimaryColor),
                    SizedBox(width: 5),
                    Text("${product.bathrooms} حمام"),
                  ],
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Icon(Icons.square_foot, color: kPrimaryColor),
                    SizedBox(width: 5),
                    Text("${product.area} متر مربع"),
                    SizedBox(width: 20),
                    Icon(Icons.location_on, color: kPrimaryColor),
                    SizedBox(width: 5),
                    Text(product.location),
                  ],
                ),
              ],
            ),
          ),
          Spacer(),
          RoundedIconBtn(
            icon: Icons.favorite_border,
            press: () {},
          ),
        ],
      ),
    );
  }
}


