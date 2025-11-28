import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../constants.dart';
import '../../../size_config.dart';

class SplashContent extends StatelessWidget {
  const SplashContent({
    Key? key,
    this.text,
    this.image,
    this.isNetworkImage = false,
  }) : super(key: key);
  final String? text, image;
  final bool isNetworkImage;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          Spacer(),
          Text(
            "ثملاوي العقارية",
            style: TextStyle(
              fontSize: getProportionateScreenWidth(36),
              color: kPrimaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: getProportionateScreenHeight(20)),
          Text(
            text!,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: getProportionateScreenWidth(16),
              color: kTextColor,
            ),
          ),
          Spacer(flex: 2),
          Container(
            height: getProportionateScreenHeight(300),
            width: getProportionateScreenWidth(300),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: isNetworkImage && image != null
                  ? CachedNetworkImage(
                      imageUrl: image!,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: kSecondaryColor.withOpacity(0.1),
                        child: Center(
                          child: CircularProgressIndicator(
                            color: kPrimaryColor,
                          ),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: kSecondaryColor.withOpacity(0.1),
                        child: Icon(
                          Icons.home,
                          size: 80,
                          color: kPrimaryColor,
                        ),
                      ),
                    )
                  : image != null
                      ? Image.asset(
                          image!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            color: kSecondaryColor.withOpacity(0.1),
                            child: Icon(
                              Icons.home,
                              size: 80,
                              color: kPrimaryColor,
                            ),
                          ),
                        )
                      : Container(
                          color: kSecondaryColor.withOpacity(0.1),
                          child: Icon(
                            Icons.home,
                            size: 80,
                            color: kPrimaryColor,
                          ),
                        ),
            ),
          ),
        ],
      ),
    );
  }
}
