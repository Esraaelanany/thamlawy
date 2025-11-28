import 'package:flutter/material.dart';
import 'package:thamlawey/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:thamlawey/models/global_property.dart';
import 'package:thamlawey/screens/size_config.dart';
import 'package:thamlawey/constants.dart';
import 'package:thamlawey/services/locale_service.dart';
import 'package:thamlawey/components/global_property_card.dart';

class GlobalPropertiesScreen extends StatefulWidget {
  static const String routeName = '/global-properties';

  @override
  _GlobalPropertiesScreenState createState() => _GlobalPropertiesScreenState();
}

class _GlobalPropertiesScreenState extends State<GlobalPropertiesScreen> {
  String selectedCountry = 'all';
  String selectedType = 'all';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final localeService = Provider.of<LocaleService>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.globalProperties),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Filters Section
          _buildFiltersSection(context, l10n),
          
          // Properties List
          Expanded(
            child: _buildPropertiesList(context, l10n, localeService),
          ),
        ],
      ),
    );
  }

  Widget _buildFiltersSection(BuildContext context, AppLocalizations l10n) {
    return Container(
      padding: EdgeInsets.all(getProportionateScreenWidth(16)),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Country Filter
          Text(
            'Filter by Country',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(height: getProportionateScreenHeight(8)),
          Container(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildFilterChip('all', 'All Countries', context),
                SizedBox(width: 8),
                _buildFilterChip('egypt', '${l10n.egypt} 🇪🇬', context),
                SizedBox(width: 8),
                _buildFilterChip('kuwait', '${l10n.kuwait} 🇰🇼', context),
                SizedBox(width: 8),
                _buildFilterChip('saudi', '${l10n.saudiArabia} 🇸🇦', context),
                SizedBox(width: 8),
                _buildFilterChip('uae', '${l10n.uae} 🇦🇪', context),
              ],
            ),
          ),
          
          SizedBox(height: getProportionateScreenHeight(16)),
          
          // Type Filter
          Text(
            'Filter by Type',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(height: getProportionateScreenHeight(8)),
          Container(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildTypeFilterChip('all', l10n.all, context),
                SizedBox(width: 8),
                _buildTypeFilterChip('sale', l10n.sale, context),
                SizedBox(width: 8),
                _buildTypeFilterChip('rent', l10n.rent, context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String value, String label, BuildContext context) {
    bool isSelected = selectedCountry == value;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCountry = value;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryColor : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? kPrimaryColor : kBorderColor,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : kTextColor,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildTypeFilterChip(String value, String label, BuildContext context) {
    bool isSelected = selectedType == value;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedType = value;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryColor : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? kPrimaryColor : kBorderColor,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : kTextColor,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildPropertiesList(BuildContext context, AppLocalizations l10n, LocaleService localeService) {
    List<GlobalProperty> filteredProperties = globalProperties.where((property) {
      bool countryMatch = selectedCountry == 'all' || 
          (selectedCountry == 'egypt' && property.country == 'مصر') ||
          (selectedCountry == 'kuwait' && property.country == 'الكويت') ||
          (selectedCountry == 'saudi' && property.country == 'السعودية') ||
          (selectedCountry == 'uae' && property.country == 'الإمارات');
      
      bool typeMatch = selectedType == 'all' || property.propertyType == selectedType;
      
      return countryMatch && typeMatch;
    }).toList();

    if (filteredProperties.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 64,
              color: kSecondaryColor,
            ),
            SizedBox(height: getProportionateScreenHeight(16)),
            Text(
              'No properties found',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            SizedBox(height: getProportionateScreenHeight(8)),
            Text(
              'Try adjusting your filters',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(getProportionateScreenWidth(16)),
      itemCount: filteredProperties.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.only(bottom: getProportionateScreenHeight(16)),
          child: GlobalPropertyCard(property: filteredProperties[index]),
        );
      },
    );
  }
}
