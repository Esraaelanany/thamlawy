import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../constants.dart';
import '../../size_config.dart';
import '../../models/Product.dart';
import '../../services/favorite_service.dart';
import '../../services/auth_service.dart';
import '../../component/coustom_bottom_nav_bar.dart';
import '../home/splash/components/enums.dart';
import '../details/details_screen.dart';

class FavoritesScreen extends StatefulWidget {
  static String routeName = "/favorites";

  @override
  _FavoritesScreenState createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    final favoriteService = Provider.of<FavoriteService>(context, listen: false);
    final authService = Provider.of<AuthService>(context, listen: false);
    final user = authService.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: Text('المفضلة'),
        centerTitle: true,
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
      ),
      body: user != null
          ? StreamBuilder<List<Map<String, dynamic>>>(
              stream: favoriteService.getFavoritesFirebase(user.uid),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.error_outline, size: 64, color: Colors.red),
                        SizedBox(height: 16),
                        Text('حدث خطأ: ${snapshot.error}'),
                      ],
                    ),
                  );
                }

                final favorites = snapshot.data ?? [];

                if (favorites.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.favorite_border, size: 80, color: Colors.grey),
                        SizedBox(height: 20),
                        Text(
                          'لا توجد عقارات في المفضلة',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'اضغط على زر القلب لإضافة عقارات للمفضلة',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[500],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: EdgeInsets.all(getProportionateScreenWidth(16)),
                  itemCount: favorites.length,
                  itemBuilder: (context, index) {
                    final favorite = favorites[index];
                    return _buildFavoriteCard(favorite, favoriteService, user.uid);
                  },
                );
              },
            )
          : FutureBuilder<List<int>>(
              future: favoriteService.getFavoriteIds(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }

                final favoriteIds = snapshot.data ?? [];
                final favoriteProperties = demoProperties
                    .where((property) => favoriteIds.contains(property.id))
                    .toList();

                if (favoriteProperties.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.favorite_border, size: 80, color: Colors.grey),
                        SizedBox(height: 20),
                        Text(
                          'لا توجد عقارات في المفضلة',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'اضغط على زر القلب لإضافة عقارات للمفضلة',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[500],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: EdgeInsets.all(getProportionateScreenWidth(16)),
                  itemCount: favoriteProperties.length,
                  itemBuilder: (context, index) {
                    final property = favoriteProperties[index];
                    return _buildPropertyCard(property, favoriteService);
                  },
                );
              },
            ),
      bottomNavigationBar: CustomBottomNavBar(selectedMenu: MenuState.favourite),
    );
  }

  Widget _buildFavoriteCard(
    Map<String, dynamic> favorite,
    FavoriteService favoriteService,
    String userId,
  ) {
    return Card(
      margin: EdgeInsets.only(bottom: getProportionateScreenHeight(16)),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: InkWell(
        onTap: () {
          // البحث عن العقار في demoProperties
          final property = demoProperties.firstWhere(
            (p) => p.id == favorite['propertyId'],
            orElse: () => demoProperties[0],
          );
          Navigator.pushNamed(
            context,
            DetailsScreen.routeName,
            arguments: PropertyDetailsArguments(property: property),
          );
        },
        borderRadius: BorderRadius.circular(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
                  child: CachedNetworkImage(
                    imageUrl: favorite['propertyImage'] ?? '',
                    height: getProportionateScreenHeight(200),
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      height: getProportionateScreenHeight(200),
                      color: Colors.grey[300],
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    errorWidget: (context, url, error) => Container(
                      height: getProportionateScreenHeight(200),
                      color: Colors.grey[300],
                      child: Icon(Icons.home, size: 50),
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: IconButton(
                    icon: Icon(Icons.favorite, color: Colors.red),
                    onPressed: () async {
                      // إزالة من المفضلة
                      final property = demoProperties.firstWhere(
                        (p) => p.id == favorite['propertyId'],
                        orElse: () => demoProperties[0],
                      );
                      await favoriteService.toggleFavoriteFirebase(userId, property);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('تم إزالة العقار من المفضلة'),
                          backgroundColor: Colors.orange,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(getProportionateScreenWidth(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    favorite['propertyTitle'] ?? '',
                    style: TextStyle(
                      fontSize: getProportionateScreenWidth(18),
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: getProportionateScreenHeight(8)),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: kSecondaryColor),
                      SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          favorite['propertyLocation'] ?? '',
                          style: TextStyle(
                            fontSize: getProportionateScreenWidth(14),
                            color: kSecondaryColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: getProportionateScreenHeight(12)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${favorite['propertyPrice']?.toStringAsFixed(0) ?? '0'} درهم',
                        style: TextStyle(
                          fontSize: getProportionateScreenWidth(20),
                          fontWeight: FontWeight.bold,
                          color: kPrimaryColor,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: favorite['propertyType'] == 'sale'
                              ? Colors.green
                              : Colors.blue,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          favorite['propertyType'] == 'sale' ? 'للبيع' : 'للإيجار',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: getProportionateScreenWidth(12),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPropertyCard(Property property, FavoriteService favoriteService) {
    return Card(
      margin: EdgeInsets.only(bottom: getProportionateScreenHeight(16)),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            DetailsScreen.routeName,
            arguments: PropertyDetailsArguments(property: property),
          );
        },
        borderRadius: BorderRadius.circular(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
                  child: CachedNetworkImage(
                    imageUrl: property.images.isNotEmpty ? property.images[0] : '',
                    height: getProportionateScreenHeight(200),
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      height: getProportionateScreenHeight(200),
                      color: Colors.grey[300],
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    errorWidget: (context, url, error) => Container(
                      height: getProportionateScreenHeight(200),
                      color: Colors.grey[300],
                      child: Icon(Icons.home, size: 50),
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: IconButton(
                    icon: Icon(Icons.favorite, color: Colors.red),
                    onPressed: () async {
                      await favoriteService.toggleFavoriteLocal(property.id);
                      setState(() {}); // إعادة بناء الواجهة
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('تم إزالة العقار من المفضلة'),
                          backgroundColor: Colors.orange,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(getProportionateScreenWidth(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    property.title,
                    style: TextStyle(
                      fontSize: getProportionateScreenWidth(18),
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: getProportionateScreenHeight(8)),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: kSecondaryColor),
                      SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          property.location,
                          style: TextStyle(
                            fontSize: getProportionateScreenWidth(14),
                            color: kSecondaryColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: getProportionateScreenHeight(12)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${property.price.toStringAsFixed(0)} درهم',
                        style: TextStyle(
                          fontSize: getProportionateScreenWidth(20),
                          fontWeight: FontWeight.bold,
                          color: kPrimaryColor,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: property.propertyType == 'sale'
                              ? Colors.green
                              : Colors.blue,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          property.propertyType == 'sale' ? 'للبيع' : 'للإيجار',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: getProportionateScreenWidth(12),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

