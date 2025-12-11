import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:thamlawey/firebase_options.dart';
import 'package:thamlawey/routes.dart';
import 'package:thamlawey/screens/splash/splash_screen.dart';
import 'package:thamlawey/screens/auth/login_screen.dart';
import 'package:thamlawey/screens/home/home/home_screen.dart';
import 'package:thamlawey/services/auth_service.dart';
import 'package:thamlawey/services/property_service.dart';
import 'package:thamlawey/services/order_service.dart';
import 'package:thamlawey/services/favorite_service.dart';
import 'package:thamlawey/services/locale_service.dart';
import 'package:thamlawey/theme.dart';
import 'package:thamlawey/screens/size_config.dart';
import 'package:thamlawey/l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // Initialize locale service
  final localeService = LocaleService();
  await localeService.init();
  
  runApp(MyApp(localeService: localeService));
}

class MyApp extends StatelessWidget {
  final LocaleService localeService;
  
  const MyApp({super.key, required this.localeService});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: localeService,
      child: MultiProvider(
        providers: [
          Provider(create: (_) => AuthService()),
          Provider(create: (_) => PropertyService()),
          Provider(create: (_) => OrderService()),
          Provider(create: (_) => FavoriteService()),
        ],
        child: Consumer<LocaleService>(
          builder: (context, localeService, child) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'ثملاوي العقارية',
              theme: theme(),
              darkTheme: darkTheme(),
              themeMode: localeService.currentTheme,
              locale: localeService.currentLocale,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: LocaleService.supportedLocales,
              home: Builder(
                builder: (context) {
                  // تهيئة SizeConfig هنا
                  SizeConfig.init(context);
                  return SplashScreen();
                },
              ),
              routes: routes,
            );
          },
        ),
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: Provider.of<AuthService>(context).authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SplashScreen();
        }
        
        if (snapshot.hasData) {
          return HomeScreen();
        } else {
          return LoginScreen();
        }
      },
    );
  }
}
