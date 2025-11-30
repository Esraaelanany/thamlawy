import 'package:flutter/material.dart';
import 'package:thamlawey/l10n/app_localizations.dart';

import '../../../../constants.dart';
import '../../../../models/Product.dart';
import '../../../../models/Property.dart' as PropertyModel;
import '../../../../screens/details/details_screen.dart';
import '../../../size_config.dart';
import '../../home_screen.dart';
import 'section_title.dart';

class PopularProperties extends StatefulWidget {
  final String? searchQuery;

  const PopularProperties({
    Key? key,
    this.searchQuery,
  }) : super(key: key);

  @override
  _PopularPropertiesState createState() => _PopularPropertiesState();
}

class _PopularPropertiesState extends State<PopularProperties> {
  String selectedFilter = 'all';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    // فلترة العقارات حسب البحث والفلتر
    List<Property> filteredProperties = demoProperties.where((property) {
      // فلترة حسب الفلتر المختار
      if (!_shouldShowProperty(property)) {
        return false;
      }
      
      // فلترة حسب البحث
      if (widget.searchQuery != null && widget.searchQuery!.isNotEmpty) {
        String query = widget.searchQuery!.toLowerCase();
        return property.title.toLowerCase().contains(query) ||
               property.location.toLowerCase().contains(query) ||
               property.description.toLowerCase().contains(query);
      }
      
      return true;
    }).toList();
    
    return Column(
      children: [
        Padding(
          padding:
              EdgeInsets.symmetric(horizontal: getProportionateScreenWidth(20)),
          child: SectionTitle(title: l10n.globalProperties, press: () {}),
        ),
        SizedBox(height: getProportionateScreenWidth(10)),
        // فلاتر العقارات
        Container(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: getProportionateScreenWidth(20)),
            children: [
              _buildFilterChip('all', l10n.all),
              SizedBox(width: 8),
              _buildFilterChip('sale', l10n.sale),
              SizedBox(width: 8),
              _buildFilterChip('rent', l10n.rent),
              SizedBox(width: 8),
              _buildFilterChip('popular', l10n.popular),
              SizedBox(width: 8),
              _buildFilterChip('favorite', l10n.favorite),
            ],
          ),
        ),
        SizedBox(height: getProportionateScreenWidth(20)),
        // قائمة العقارات
        filteredProperties.isEmpty
            ? Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(Icons.search_off, size: 64, color: Colors.grey),
                    SizedBox(height: 16),
                    Text(
                      'لا توجد نتائج للبحث',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              )
            : SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ...List.generate(
                      filteredProperties.length,
                      (index) {
                        return Container(
                          width: getProportionateScreenWidth(300),
                          margin: EdgeInsets.only(right: getProportionateScreenWidth(10)),
                          child: PropertyCard(
                            property: _convertToPropertyModel(filteredProperties[index]),
                            onTap: () {
                              // الانتقال إلى صفحة التفاصيل
                              Navigator.pushNamed(
                                context,
                                DetailsScreen.routeName,
                                arguments: PropertyDetailsArguments(
                                  property: filteredProperties[index],
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                    SizedBox(width: getProportionateScreenWidth(20)),
                  ],
                ),
              ),
      ],
    );
  }

  Widget _buildFilterChip(String value, String label) {
    bool isSelected = selectedFilter == value;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = value;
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

  bool _shouldShowProperty(Property property) {
    switch (selectedFilter) {
      case 'sale':
        return property.propertyType == 'sale';
      case 'rent':
        return property.propertyType == 'rent';
      case 'popular':
        return property.isPopular;
      case 'favorite':
        return property.isFavourite;
      case 'all':
      default:
        return true;
    }
  }

  PropertyModel.Property _convertToPropertyModel(Property productProperty) {
    return PropertyModel.Property(
      id: productProperty.id.toString(),
      title: productProperty.title,
      description: productProperty.description,
      location: productProperty.location,
      price: productProperty.price,
      currency: 'AED',
      mode: productProperty.propertyType == 'sale'
          ? PropertyModel.PropertyMode.sale
          : PropertyModel.PropertyMode.rent,
      imageUrl: productProperty.images.isNotEmpty
          ? productProperty.images[0]
          : '',
      userId: '',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}
