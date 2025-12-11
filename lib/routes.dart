import 'package:flutter/widgets.dart';
import 'package:thamlawey/screens/cartscreen/cart_screen.dart';
import 'package:thamlawey/screens/complete_profile/complete_profile_screen.dart';
import 'package:thamlawey/screens/components/home/otp/otp_screen.dart';
import 'package:thamlawey/screens/details/details_screen.dart';
import 'package:thamlawey/screens/forgot_password/forgot_password_screen.dart';
import 'package:thamlawey/screens/home/components/login_success/login_success_screen.dart';
import 'package:thamlawey/screens/home/home/home_screen.dart';
import 'package:thamlawey/screens/home/profile/profile_screen.dart';
import 'package:thamlawey/screens/home/sign_in/sign_in_screen.dart';
import 'package:thamlawey/screens/splash/splash_screen.dart';
import 'package:thamlawey/screens/auth/login_screen.dart';
import 'package:thamlawey/screens/auth/sign_up_screen.dart';
import 'package:thamlawey/screens/property/property_details_screen.dart';
import 'package:thamlawey/screens/property/add_property_screen.dart';
import 'package:thamlawey/screens/property/property_booking_screen.dart';
import 'package:thamlawey/screens/settings/settings_screen.dart';
import 'package:thamlawey/screens/global_properties/global_properties_screen.dart';
import 'package:thamlawey/screens/test_firebase_screen.dart';
import 'package:thamlawey/screens/upload_to_other_firebase_screen.dart';
import 'package:thamlawey/screens/upload_property_images_screen.dart';
import 'package:thamlawey/screens/order/order_screen.dart';
import 'package:thamlawey/screens/payment/payment_screen.dart';
import 'package:thamlawey/screens/favorites/favorites_screen.dart';
import 'package:thamlawey/screens/chat/chat_screen.dart';

// We use name route
// All our routes will be available here
final Map<String, WidgetBuilder> routes = {
  SplashScreen.routeName: (context) => SplashScreen(),
  SignInScreen.routeName: (context) => LoginScreen(),
  '/signin': (context) => LoginScreen(),
  '/login': (context) => LoginScreen(),
  ForgotPasswordScreen.routeName: (context) => ForgotPasswordScreen(),
  LoginSuccessScreen.routeName: (context) => LoginSuccessScreen(),
  '/signup': (context) => SignUpScreen(),
  CompleteProfileScreen.routeName: (context) => CompleteProfileScreen(),
  OtpScreen.routeName: (context) => OtpScreen(),
  HomeScreen.routeName: (context) => HomeScreen(),
  '/home': (context) => HomeScreen(),
  DetailsScreen.routeName: (context) => DetailsScreen(),
  CartScreen.routeName: (context) => CartScreen(),
  ProfileScreen.routeName: (context) => ProfileScreen(),
  // New property routes
  PropertyDetailsScreen.routeName: (context) => PropertyDetailsScreen(),
  AddPropertyScreen.routeName: (context) => AddPropertyScreen(),
  PropertyBookingScreen.routeName: (context) => PropertyBookingScreen(),
  // Settings routes
  SettingsScreen.routeName: (context) => SettingsScreen(),
  // Global properties routes
  GlobalPropertiesScreen.routeName: (context) => GlobalPropertiesScreen(),
  // Test routes
  '/test-firebase': (context) => TestFirebaseScreen(),
  // Upload to other Firebase
  '/upload-other-firebase': (context) => UploadToOtherFirebaseScreen(),
  // Upload property images
  UploadPropertyImagesScreen.routeName: (context) => UploadPropertyImagesScreen(),
  // Order screen
  OrderScreen.routeName: (context) => OrderScreen(),
  // Payment screen
  PaymentScreen.routeName: (context) => PaymentScreen(),
  // Favorites screen
  FavoritesScreen.routeName: (context) => FavoritesScreen(),
  // Chat screen
  ChatScreen.routeName: (context) => ChatScreen(),
};
