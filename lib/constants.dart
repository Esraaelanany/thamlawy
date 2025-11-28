import 'package:flutter/material.dart';
import 'package:thamlawey/screens/size_config.dart';

const kPrimaryColor = Color(0xFF0D47A1); // Dark Blue
const kPrimaryLightColor = Color(0xFFE3F2FD); // Light Blue
const kPrimaryGradientColor = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFF0D47A1), Color(0xFF1565C0)], // Dark Blue gradient
);
const kSecondaryColor = Color(0xFF37474F); // Dark Gray
const kTextColor = Color(0xFF1A1A1A); // Very Dark Gray
const kAccentColor = Color(0xFF263238); // Dark Blue Gray
const kBackgroundColor = Color(0xFFF8F9FA); // Very Light Gray
const kCardColor = Color(0xFFFFFFFF); // White
const kBorderColor = Color(0xFFE0E0E0); // Light Border

const kAnimationDuration = Duration(milliseconds: 200);

final headingStyle = TextStyle(
  fontSize: getProportionateScreenWidth(28),
  fontWeight: FontWeight.bold,
  color: Colors.black,
  height: 1.5,
);

const defaultDuration = Duration(milliseconds: 250);

// Form Error
final RegExp emailValidatorRegExp =
    RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
const String kEmailNullError = "يرجى إدخال البريد الإلكتروني";
const String kInvalidEmailError = "يرجى إدخال بريد إلكتروني صحيح";
const String kPassNullError = "يرجى إدخال كلمة المرور";
const String kShortPassError = "كلمة المرور قصيرة جداً";
const String kMatchPassError = "كلمات المرور غير متطابقة";
const String kNamelNullError = "يرجى إدخال الاسم";
const String kPhoneNumberNullError = "يرجى إدخال رقم الهاتف";
const String kAddressNullError = "يرجى إدخال العنوان";

final otpInputDecoration = InputDecoration(
  contentPadding:
      EdgeInsets.symmetric(vertical: getProportionateScreenWidth(15)),
  border: outlineInputBorder(),
  focusedBorder: outlineInputBorder(),
  enabledBorder: outlineInputBorder(),
);

OutlineInputBorder outlineInputBorder() {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(getProportionateScreenWidth(15)),
    borderSide: BorderSide(color: kTextColor),
  );
}
