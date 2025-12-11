import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../components/rounded_icon_btn.dart';
import '../../../constants.dart';
import '../../../models/Product.dart';
import '../../../size_config.dart';
import '../../../services/favorite_service.dart';
import '../../../services/auth_service.dart';

class ColorDots extends StatefulWidget {
  const ColorDots({
    Key? key,
    required this.product,
  }) : super(key: key);

  final Property product;

  @override
  _ColorDotsState createState() => _ColorDotsState();
}

class _ColorDotsState extends State<ColorDots> {
  bool _isFavorite = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadFavoriteStatus();
  }

  Future<void> _loadFavoriteStatus() async {
    final favoriteService = Provider.of<FavoriteService>(context, listen: false);
    final authService = Provider.of<AuthService>(context, listen: false);
    final user = authService.currentUser;

    if (user != null) {
      // للمستخدمين المسجلين - التحقق من Firebase
      final isFav = await favoriteService.isFavoriteFirebase(user.uid, widget.product.id);
      setState(() {
        _isFavorite = isFav;
      });
    } else {
      // للمستخدمين غير المسجلين - التحقق من Local Storage
      final isFav = await favoriteService.isFavorite(widget.product.id);
      setState(() {
        _isFavorite = isFav;
      });
    }
  }

  Future<void> _toggleFavorite() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final favoriteService = Provider.of<FavoriteService>(context, listen: false);
      final authService = Provider.of<AuthService>(context, listen: false);
      final user = authService.currentUser;

      if (user != null) {
        // للمستخدمين المسجلين - حفظ في Firebase
        await favoriteService.toggleFavoriteFirebase(user.uid, widget.product);
      } else {
        // للمستخدمين غير المسجلين - حفظ محلياً
        await favoriteService.toggleFavoriteLocal(widget.product.id);
      }

      setState(() {
        _isFavorite = !_isFavorite;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isFavorite ? 'تم إزالة العقار من المفضلة' : 'تم إضافة العقار للمفضلة'),
          duration: Duration(seconds: 2),
          backgroundColor: _isFavorite ? Colors.orange : Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('حدث خطأ: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          EdgeInsets.symmetric(horizontal: getProportionateScreenWidth(20)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "تفاصيل العقار",
                  style: TextStyle(
                    fontSize: getProportionateScreenWidth(18),
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Icon(Icons.bed, color: kPrimaryColor, size: 18),
                    SizedBox(width: 5),
                    Flexible(
                      child: Text(
                        "${widget.product.bedrooms} غرف نوم",
                        style: TextStyle(fontSize: getProportionateScreenWidth(14)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.bathtub_outlined, color: kPrimaryColor, size: 18),
                    SizedBox(width: 5),
                    Flexible(
                      child: Text(
                        "${widget.product.bathrooms} حمام",
                        style: TextStyle(fontSize: getProportionateScreenWidth(14)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Icon(Icons.square_foot, color: kPrimaryColor, size: 18),
                    SizedBox(width: 5),
                    Flexible(
                      child: Text(
                        "${widget.product.area} متر مربع",
                        style: TextStyle(fontSize: getProportionateScreenWidth(14)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 15),
                    Icon(Icons.location_on, color: kPrimaryColor, size: 18),
                    SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        widget.product.location,
                        style: TextStyle(fontSize: getProportionateScreenWidth(14)),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Spacer(),
          RoundedIconBtn(
            icon: _isFavorite ? Icons.favorite : Icons.favorite_border,
            press: _isLoading ? () {} : () => _toggleFavorite(),
          ),
        ],
      ),
    );
  }
}


