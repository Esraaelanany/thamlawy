import 'package:flutter/material.dart';

import 'constants.dart';

// Dark theme colors
const kDarkBackgroundColor = Color(0xFF121212);
const kDarkCardColor = Color(0xFF1E1E1E);
const kDarkTextColor = Color(0xFFFFFFFF);
const kDarkSecondaryColor = Color(0xFF424242);
const kDarkBorderColor = Color(0xFF333333);

ThemeData theme() {
  return ThemeData(
    scaffoldBackgroundColor: kBackgroundColor,
    fontFamily: "Muli",
    appBarTheme: appBarTheme(),
    textTheme: textTheme(),
    inputDecorationTheme: inputDecorationTheme(),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    primaryColor: kPrimaryColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: kPrimaryColor,
      primary: kPrimaryColor,
      secondary: kSecondaryColor,
      surface: kCardColor,
      background: kBackgroundColor,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: kTextColor,
      onBackground: kTextColor,
    ),
    cardTheme: CardThemeData(
      color: kCardColor,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
  );
}

InputDecorationTheme inputDecorationTheme() {
  OutlineInputBorder outlineInputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(28),
    borderSide: BorderSide(color: kTextColor),
    gapPadding: 10,
  );
  return InputDecorationTheme(
    // If  you are using latest version of flutter then lable text and hint text shown like this
    // if you r using flutter less then 1.20.* then maybe this is not working properly
    // if we are define our floatingLabelBehavior in our theme then it's not applayed
    floatingLabelBehavior: FloatingLabelBehavior.always,
    contentPadding: EdgeInsets.symmetric(horizontal: 42, vertical: 20),
    enabledBorder: outlineInputBorder,
    focusedBorder: outlineInputBorder,
    border: outlineInputBorder,
  );
}

TextTheme textTheme() {
  return TextTheme(
    displayLarge: TextStyle(
      color: kTextColor,
      fontSize: 32,
      fontWeight: FontWeight.bold,
      fontFamily: "Muli",
    ),
    displayMedium: TextStyle(
      color: kTextColor,
      fontSize: 28,
      fontWeight: FontWeight.bold,
      fontFamily: "Muli",
    ),
    displaySmall: TextStyle(
      color: kTextColor,
      fontSize: 24,
      fontWeight: FontWeight.w600,
      fontFamily: "Muli",
    ),
    headlineLarge: TextStyle(
      color: kTextColor,
      fontSize: 22,
      fontWeight: FontWeight.w600,
      fontFamily: "Muli",
    ),
    headlineMedium: TextStyle(
      color: kTextColor,
      fontSize: 20,
      fontWeight: FontWeight.w600,
      fontFamily: "Muli",
    ),
    headlineSmall: TextStyle(
      color: kTextColor,
      fontSize: 18,
      fontWeight: FontWeight.w600,
      fontFamily: "Muli",
    ),
    titleLarge: TextStyle(
      color: kTextColor,
      fontSize: 16,
      fontWeight: FontWeight.w600,
      fontFamily: "Muli",
    ),
    titleMedium: TextStyle(
      color: kTextColor,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      fontFamily: "Muli",
    ),
    titleSmall: TextStyle(
      color: kTextColor,
      fontSize: 12,
      fontWeight: FontWeight.w500,
      fontFamily: "Muli",
    ),
    bodyLarge: TextStyle(
      color: kTextColor,
      fontSize: 16,
      fontWeight: FontWeight.normal,
      fontFamily: "Muli",
    ),
    bodyMedium: TextStyle(
      color: kTextColor,
      fontSize: 14,
      fontWeight: FontWeight.normal,
      fontFamily: "Muli",
    ),
    bodySmall: TextStyle(
      color: kTextColor,
      fontSize: 12,
      fontWeight: FontWeight.normal,
      fontFamily: "Muli",
    ),
    labelLarge: TextStyle(
      color: kTextColor,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      fontFamily: "Muli",
    ),
    labelMedium: TextStyle(
      color: kTextColor,
      fontSize: 12,
      fontWeight: FontWeight.w500,
      fontFamily: "Muli",
    ),
    labelSmall: TextStyle(
      color: kTextColor,
      fontSize: 10,
      fontWeight: FontWeight.w500,
      fontFamily: "Muli",
    ),
  );
}

ThemeData darkTheme() {
  return ThemeData(
    scaffoldBackgroundColor: kDarkBackgroundColor,
    fontFamily: "Muli",
    appBarTheme: darkAppBarTheme(),
    textTheme: darkTextTheme(),
    inputDecorationTheme: darkInputDecorationTheme(),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    primaryColor: kPrimaryColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: kPrimaryColor,
      primary: kPrimaryColor,
      secondary: kDarkSecondaryColor,
      surface: kDarkCardColor,
      background: kDarkBackgroundColor,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: kDarkTextColor,
      onBackground: kDarkTextColor,
      brightness: Brightness.dark,
    ),
    cardTheme: CardThemeData(
      color: kDarkCardColor,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
  );
}

InputDecorationTheme darkInputDecorationTheme() {
  OutlineInputBorder outlineInputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(28),
    borderSide: BorderSide(color: kDarkBorderColor),
    gapPadding: 10,
  );
  return InputDecorationTheme(
    floatingLabelBehavior: FloatingLabelBehavior.always,
    contentPadding: EdgeInsets.symmetric(horizontal: 42, vertical: 20),
    enabledBorder: outlineInputBorder,
    focusedBorder: outlineInputBorder,
    border: outlineInputBorder,
    labelStyle: TextStyle(color: kDarkTextColor),
    hintStyle: TextStyle(color: kDarkTextColor.withOpacity(0.7)),
  );
}

TextTheme darkTextTheme() {
  return TextTheme(
    displayLarge: TextStyle(
      color: kDarkTextColor,
      fontSize: 32,
      fontWeight: FontWeight.bold,
      fontFamily: "Muli",
    ),
    displayMedium: TextStyle(
      color: kDarkTextColor,
      fontSize: 28,
      fontWeight: FontWeight.bold,
      fontFamily: "Muli",
    ),
    displaySmall: TextStyle(
      color: kDarkTextColor,
      fontSize: 24,
      fontWeight: FontWeight.w600,
      fontFamily: "Muli",
    ),
    headlineLarge: TextStyle(
      color: kDarkTextColor,
      fontSize: 22,
      fontWeight: FontWeight.w600,
      fontFamily: "Muli",
    ),
    headlineMedium: TextStyle(
      color: kDarkTextColor,
      fontSize: 20,
      fontWeight: FontWeight.w600,
      fontFamily: "Muli",
    ),
    headlineSmall: TextStyle(
      color: kDarkTextColor,
      fontSize: 18,
      fontWeight: FontWeight.w600,
      fontFamily: "Muli",
    ),
    titleLarge: TextStyle(
      color: kDarkTextColor,
      fontSize: 16,
      fontWeight: FontWeight.w600,
      fontFamily: "Muli",
    ),
    titleMedium: TextStyle(
      color: kDarkTextColor,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      fontFamily: "Muli",
    ),
    titleSmall: TextStyle(
      color: kDarkTextColor,
      fontSize: 12,
      fontWeight: FontWeight.w500,
      fontFamily: "Muli",
    ),
    bodyLarge: TextStyle(
      color: kDarkTextColor,
      fontSize: 16,
      fontWeight: FontWeight.normal,
      fontFamily: "Muli",
    ),
    bodyMedium: TextStyle(
      color: kDarkTextColor,
      fontSize: 14,
      fontWeight: FontWeight.normal,
      fontFamily: "Muli",
    ),
    bodySmall: TextStyle(
      color: kDarkTextColor,
      fontSize: 12,
      fontWeight: FontWeight.normal,
      fontFamily: "Muli",
    ),
    labelLarge: TextStyle(
      color: kDarkTextColor,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      fontFamily: "Muli",
    ),
    labelMedium: TextStyle(
      color: kDarkTextColor,
      fontSize: 12,
      fontWeight: FontWeight.w500,
      fontFamily: "Muli",
    ),
    labelSmall: TextStyle(
      color: kDarkTextColor,
      fontSize: 10,
      fontWeight: FontWeight.w500,
      fontFamily: "Muli",
    ),
  );
}

AppBarTheme darkAppBarTheme() {
  return AppBarTheme(
    color: kPrimaryColor,
    elevation: 2,
    iconTheme: IconThemeData(color: Colors.white),
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
  );
}

AppBarTheme appBarTheme() {
  return AppBarTheme(
    color: kPrimaryColor,
    elevation: 2,
    iconTheme: IconThemeData(color: Colors.white),
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
    // systemOverlayStyle: SystemUiOverlayStyle.light,
  );
}
