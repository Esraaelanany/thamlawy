import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleService extends ChangeNotifier {
  static const String _languageKey = 'language';
  static const String _themeKey = 'theme';
  
  Locale _currentLocale = const Locale('ar');
  ThemeMode _currentTheme = ThemeMode.light;
  
  Locale get currentLocale => _currentLocale;
  ThemeMode get currentTheme => _currentTheme;
  
  bool get isArabic => _currentLocale.languageCode == 'ar';
  bool get isDarkMode => _currentTheme == ThemeMode.dark;
  
  static final List<Locale> supportedLocales = [
    const Locale('ar'),
    const Locale('en'),
  ];
  
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Load saved language
    final languageCode = prefs.getString(_languageKey) ?? 'ar';
    _currentLocale = Locale(languageCode);
    
    // Load saved theme
    final themeIndex = prefs.getInt(_themeKey) ?? 0;
    _currentTheme = ThemeMode.values[themeIndex];
    
    notifyListeners();
  }
  
  Future<void> changeLanguage(Locale locale) async {
    if (_currentLocale == locale) return;
    
    _currentLocale = locale;
    notifyListeners();
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, locale.languageCode);
  }
  
  Future<void> changeTheme(ThemeMode theme) async {
    if (_currentTheme == theme) return;
    
    _currentTheme = theme;
    notifyListeners();
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_themeKey, theme.index);
  }
  
  void toggleTheme() {
    changeTheme(_currentTheme == ThemeMode.light ? ThemeMode.dark : ThemeMode.light);
  }
  
  void toggleLanguage() {
    changeLanguage(_currentLocale.languageCode == 'ar' ? const Locale('en') : const Locale('ar'));
  }
}
