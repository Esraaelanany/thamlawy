import 'package:flutter/material.dart';
import '../../../constants.dart';
import '../../../size_config.dart';
import '../../components/rounded_icon_btn.dart';
import '../../models/Product.dart';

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

class ColorDot extends StatelessWidget {
  const ColorDot({
    Key? key,
    required this.color,
    this.isSelected = false,
  }) : super(key: key);

  final Color color;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 2),
      padding: EdgeInsets.all(getProportionateScreenWidth(8)),
      height: getProportionateScreenWidth(40),
      width: getProportionateScreenWidth(40),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border:
            Border.all(color: isSelected ? kPrimaryColor : Colors.transparent),
        shape: BoxShape.circle,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
