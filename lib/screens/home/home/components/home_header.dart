import 'package:flutter/material.dart';
import 'package:thamlawey/l10n/app_localizations.dart';

import '../../../cartscreen/cart_screen.dart';
import '../../../../constants.dart';
import '../../../../models/Product.dart';
import '../../../../models/Cart.dart';
import '../../../size_config.dart';
import 'icon_btn_with_counter.dart';
import 'search_field.dart';

class HomeHeader extends StatefulWidget {
  final Function(String)? onSearchChanged;
  final String? searchQuery;

  const HomeHeader({
    Key? key,
    this.onSearchChanged,
    this.searchQuery,
  }) : super(key: key);

  @override
  _HomeHeaderState createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.searchQuery ?? '');
  }

  @override
  void didUpdateWidget(HomeHeader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.searchQuery != oldWidget.searchQuery) {
      _searchController.text = widget.searchQuery ?? '';
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: getProportionateScreenWidth(20),
        vertical: getProportionateScreenHeight(10),
      ),
      child: Column(
        children: [
          // شريط البحث والأيقونات
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: SearchField(
                  controller: _searchController,
                  onChanged: widget.onSearchChanged,
                ),
              ),
              SizedBox(width: 10),
              IconBtnWithCounter(
                svgSrc: "assets/icons/Cart Icon.svg",
                numOfitem: demoCarts.length,
                press: () => Navigator.pushNamed(context, CartScreen.routeName),
              ),
              SizedBox(width: 10),
              IconBtnWithCounter(
                svgSrc: "assets/icons/Bell.svg",
                numOfitem: 3,
                press: () {},
              ),
            ],
          ),
          SizedBox(height: getProportionateScreenHeight(15)),
          // ترحيب
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.welcome,
                    style: TextStyle(
                      fontSize: getProportionateScreenWidth(18),
                      fontWeight: FontWeight.w600,
                      color: kTextColor,
                    ),
                  ),
                  Text(
                    l10n.searchForProperty,
                    style: TextStyle(
                      fontSize: getProportionateScreenWidth(14),
                      color: kSecondaryColor,
                    ),
                  ),
                ],
              ),
              Spacer(),
              // إحصائيات سريعة
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: kPrimaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.home, size: 16, color: kPrimaryColor),
                    SizedBox(width: 4),
                    Text(
                      "${demoProperties.length} ${l10n.properties}",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: kPrimaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
