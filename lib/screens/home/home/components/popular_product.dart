import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thamlawey/l10n/app_localizations.dart';

import '../../../../constants.dart';
import '../../../../models/Product.dart';
import '../../../../models/Property.dart' as PropertyModel;
import '../../../../screens/details/details_screen.dart';
import '../../../../services/favorite_service.dart';
import '../../../../services/auth_service.dart';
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

class _PopularPropertiesState extends State<PopularProperties> with WidgetsBindingObserver {
  String selectedFilter = 'all';
  Set<int> _favoriteIds = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadFavorites();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // إعادة تحميل المفضلة عند العودة للتطبيق
      _loadFavorites();
    }
  }

  Future<void> _loadFavorites() async {
    final favoriteService = Provider.of<FavoriteService>(context, listen: false);
    final authService = Provider.of<AuthService>(context, listen: false);
    final user = authService.currentUser;

    try {
      if (user != null) {
        // للمستخدمين المسجلين - جلب من Firebase
        final favoritesStream = favoriteService.getFavoritesFirebase(user.uid);
        favoritesStream.listen((favorites) {
          if (mounted) {
            setState(() {
              _favoriteIds = favorites.map((fav) => fav['propertyId'] as int).toSet();
            });
          }
        });
      } else {
        // للمستخدمين غير المسجلين - جلب من Local Storage
        final favorites = await favoriteService.getFavoriteIds();
        if (mounted) {
          setState(() {
            _favoriteIds = favorites.toSet();
          });
        }
      }
    } catch (e) {
      print('خطأ في تحميل المفضلة: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    // فلترة العقارات حسب البحث والفلتر
    List<Property> filteredProperties = demoProperties.where((property) {
      // فلترة حسب الفلتر المختار
      bool shouldShow = false;
      switch (selectedFilter) {
        case 'sale':
          shouldShow = property.propertyType == 'sale';
          break;
        case 'rent':
          shouldShow = property.propertyType == 'rent';
          break;
        case 'popular':
          shouldShow = property.isPopular;
          break;
        case 'favorite':
          // التحقق من المفضلة من الخدمة
          shouldShow = _favoriteIds.contains(property.id);
          break;
        case 'all':
        default:
          shouldShow = true;
          break;
      }
      
      if (!shouldShow) {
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
                            onTap: () async {
                              // الانتقال إلى صفحة التفاصيل
                              await Navigator.pushNamed(
                                context,
                                DetailsScreen.routeName,
                                arguments: PropertyDetailsArguments(
                                  property: filteredProperties[index],
                                ),
                              );
                              // إعادة تحميل المفضلة بعد العودة من صفحة التفاصيل
                              _loadFavorites();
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
