import 'package:flutter/material.dart';
import 'package:thamlawey/l10n/app_localizations.dart';

import '../../../constants.dart';
import '../../../size_config.dart';

class SearchField extends StatelessWidget {
  final Function(String)? onChanged;
  final TextEditingController? controller;
  final String? hintText;

  const SearchField({
    Key? key,
    this.onChanged,
    this.controller,
    this.hintText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    
    return Container(
      width: SizeConfig.screenWidth * 0.6,
      decoration: BoxDecoration(
        color: kSecondaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
            horizontal: getProportionateScreenWidth(20),
            vertical: getProportionateScreenWidth(9),
          ),
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          hintText: hintText ?? (l10n != null ? l10n.searchForProperty : "ابحث عن عقار"),
          prefixIcon: Icon(Icons.search),
        ),
      ),
    );
  }
}
