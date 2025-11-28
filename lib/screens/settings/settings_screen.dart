import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thamlawey/l10n/app_localizations.dart';
import 'package:thamlawey/services/locale_service.dart';
import 'package:thamlawey/screens/size_config.dart';

class SettingsScreen extends StatelessWidget {
  static const String routeName = '/settings';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final localeService = Provider.of<LocaleService>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.theme),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(getProportionateScreenWidth(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Language Section
            _buildSectionHeader(context, l10n.language),
            SizedBox(height: getProportionateScreenHeight(10)),
            _buildLanguageSelector(context, localeService, l10n),
            
            SizedBox(height: getProportionateScreenHeight(30)),
            
            // Theme Section
            _buildSectionHeader(context, l10n.theme),
            SizedBox(height: getProportionateScreenHeight(10)),
            _buildThemeSelector(context, localeService, l10n),
            
            SizedBox(height: getProportionateScreenHeight(30)),
            
            // Global Properties Section
            _buildSectionHeader(context, l10n.globalProperties),
            SizedBox(height: getProportionateScreenHeight(10)),
            _buildGlobalPropertiesInfo(context, l10n),
            
            SizedBox(height: getProportionateScreenHeight(20)),
            
            // View Global Properties Button
            _buildViewGlobalPropertiesButton(context, l10n),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: getProportionateScreenWidth(18),
        fontWeight: FontWeight.bold,
        color: Theme.of(context).primaryColor,
      ),
    );
  }

  Widget _buildLanguageSelector(BuildContext context, LocaleService localeService, AppLocalizations l10n) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(getProportionateScreenWidth(16)),
        child: Column(
          children: [
            ListTile(
              leading: Icon(Icons.language, color: Theme.of(context).primaryColor),
              title: Text(l10n.language),
              subtitle: Text(localeService.isArabic ? 'العربية' : 'English'),
              trailing: Switch(
                value: localeService.isArabic,
                onChanged: (value) {
                  localeService.toggleLanguage();
                },
                activeColor: Theme.of(context).primaryColor,
              ),
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.translate, color: Theme.of(context).primaryColor),
              title: Text(localeService.isArabic ? 'العربية' : 'Arabic'),
              trailing: Radio<bool>(
                value: true,
                groupValue: localeService.isArabic,
                onChanged: (value) {
                  localeService.changeLanguage(const Locale('ar'));
                },
                activeColor: Theme.of(context).primaryColor,
              ),
            ),
            ListTile(
              leading: Icon(Icons.language, color: Theme.of(context).primaryColor),
              title: Text('English'),
              trailing: Radio<bool>(
                value: false,
                groupValue: localeService.isArabic,
                onChanged: (value) {
                  localeService.changeLanguage(const Locale('en'));
                },
                activeColor: Theme.of(context).primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeSelector(BuildContext context, LocaleService localeService, AppLocalizations l10n) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(getProportionateScreenWidth(16)),
        child: Column(
          children: [
            ListTile(
              leading: Icon(Icons.brightness_6, color: Theme.of(context).primaryColor),
              title: Text(l10n.theme),
              subtitle: Text(localeService.isDarkMode ? l10n.darkTheme : l10n.lightTheme),
              trailing: Switch(
                value: localeService.isDarkMode,
                onChanged: (value) {
                  localeService.toggleTheme();
                },
                activeColor: Theme.of(context).primaryColor,
              ),
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.light_mode, color: Colors.orange),
              title: Text(l10n.lightTheme),
              trailing: Radio<ThemeMode>(
                value: ThemeMode.light,
                groupValue: localeService.currentTheme,
                onChanged: (value) {
                  localeService.changeTheme(ThemeMode.light);
                },
                activeColor: Theme.of(context).primaryColor,
              ),
            ),
            ListTile(
              leading: Icon(Icons.dark_mode, color: Colors.blue),
              title: Text(l10n.darkTheme),
              trailing: Radio<ThemeMode>(
                value: ThemeMode.dark,
                groupValue: localeService.currentTheme,
                onChanged: (value) {
                  localeService.changeTheme(ThemeMode.dark);
                },
                activeColor: Theme.of(context).primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGlobalPropertiesInfo(BuildContext context, AppLocalizations l10n) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(getProportionateScreenWidth(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: Icon(Icons.public, color: Theme.of(context).primaryColor),
              title: Text(l10n.globalProperties),
              subtitle: Text('متاح في جميع أنحاء العالم'),
            ),
            SizedBox(height: getProportionateScreenHeight(10)),
            _buildCountryInfo(context, l10n.egypt, '🇪🇬'),
            _buildCountryInfo(context, l10n.kuwait, '🇰🇼'),
            _buildCountryInfo(context, l10n.saudiArabia, '🇸🇦'),
            _buildCountryInfo(context, l10n.uae, '🇦🇪'),
          ],
        ),
      ),
    );
  }

  Widget _buildCountryInfo(BuildContext context, String country, String flag) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: getProportionateScreenHeight(4)),
      child: Row(
        children: [
          Text(flag, style: TextStyle(fontSize: getProportionateScreenWidth(20))),
          SizedBox(width: getProportionateScreenWidth(10)),
          Text(
            country,
            style: TextStyle(
              fontSize: getProportionateScreenWidth(14),
              fontWeight: FontWeight.w500,
            ),
          ),
          Spacer(),
          Icon(Icons.check_circle, color: Colors.green, size: getProportionateScreenWidth(16)),
        ],
      ),
    );
  }

  Widget _buildViewGlobalPropertiesButton(BuildContext context, AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, '/global-properties');
        },
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(
            vertical: getProportionateScreenHeight(16),
            horizontal: getProportionateScreenWidth(24),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.public, color: Colors.white),
            SizedBox(width: getProportionateScreenWidth(8)),
            Text(
              'View Global Properties',
              style: TextStyle(
                fontSize: getProportionateScreenWidth(16),
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
