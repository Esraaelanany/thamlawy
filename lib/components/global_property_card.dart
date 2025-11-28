import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:thamlawey/models/global_property.dart';
import 'package:thamlawey/constants.dart';
import 'package:thamlawey/screens/size_config.dart';

class GlobalPropertyCard extends StatelessWidget {
  final GlobalProperty property;

  const GlobalPropertyCard({
    Key? key,
    required this.property,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Card(
        elevation: 0,
        color: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section
            _buildImageSection(context),
            
            // Content Section
            Padding(
              padding: EdgeInsets.all(getProportionateScreenWidth(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Country and Type
                  _buildCountryAndType(context),
                  
                  SizedBox(height: getProportionateScreenHeight(8)),
                  
                  // Title
                  _buildTitle(context),
                  
                  SizedBox(height: getProportionateScreenHeight(8)),
                  
                  // Location
                  _buildLocation(context),
                  
                  SizedBox(height: getProportionateScreenHeight(12)),
                  
                  // Details
                  _buildDetails(context),
                  
                  SizedBox(height: getProportionateScreenHeight(12)),
                  
                  // Price and Rating
                  _buildPriceAndRating(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSection(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
          child: CachedNetworkImage(
            imageUrl: property.images.isNotEmpty ? property.images[0] : '',
            width: double.infinity,
            height: getProportionateScreenHeight(200),
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              height: getProportionateScreenHeight(200),
              color: kPrimaryColor.withOpacity(0.1),
              child: Center(
                child: CircularProgressIndicator(
                  color: kPrimaryColor,
                ),
              ),
            ),
            errorWidget: (context, url, error) => Container(
              height: getProportionateScreenHeight(200),
              color: kPrimaryColor.withOpacity(0.1),
              child: Icon(
                Icons.home,
                color: kPrimaryColor,
                size: 50,
              ),
            ),
          ),
        ),
        
        // Country Flag
        Positioned(
          top: getProportionateScreenHeight(12),
          left: getProportionateScreenWidth(12),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: getProportionateScreenWidth(8),
              vertical: getProportionateScreenHeight(4),
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  property.countryFlag,
                  style: TextStyle(fontSize: getProportionateScreenWidth(16)),
                ),
                SizedBox(width: getProportionateScreenWidth(4)),
                Text(
                  property.country,
                  style: TextStyle(
                    fontSize: getProportionateScreenWidth(12),
                    fontWeight: FontWeight.w600,
                    color: kTextColor,
                  ),
                ),
              ],
            ),
          ),
        ),
        
        // Property Type Badge
        Positioned(
          top: getProportionateScreenHeight(12),
          right: getProportionateScreenWidth(12),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: getProportionateScreenWidth(12),
              vertical: getProportionateScreenHeight(6),
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: property.propertyType == 'sale' 
                    ? [Colors.green, Colors.green.shade700]
                    : [Colors.blue, Colors.blue.shade700],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  property.propertyType == 'sale' ? Icons.sell : Icons.home_work,
                  color: Colors.white,
                  size: getProportionateScreenWidth(14),
                ),
                SizedBox(width: getProportionateScreenWidth(4)),
                Text(
                  property.propertyType == 'sale' ? 'للبيع' : 'للإيجار',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: getProportionateScreenWidth(12),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        
        // Favorite Button
        Positioned(
          bottom: getProportionateScreenHeight(12),
          right: getProportionateScreenWidth(12),
          child: Container(
            padding: EdgeInsets.all(getProportionateScreenWidth(8)),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              property.isFavourite ? Icons.favorite : Icons.favorite_border,
              color: property.isFavourite ? Color(0xFFE91E63) : kSecondaryColor,
              size: getProportionateScreenWidth(20),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCountryAndType(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: getProportionateScreenWidth(8),
            vertical: getProportionateScreenHeight(4),
          ),
          decoration: BoxDecoration(
            color: kPrimaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.public,
                size: getProportionateScreenWidth(14),
                color: kPrimaryColor,
              ),
              SizedBox(width: getProportionateScreenWidth(4)),
              Text(
                property.country,
                style: TextStyle(
                  fontSize: getProportionateScreenWidth(12),
                  fontWeight: FontWeight.w600,
                  color: kPrimaryColor,
                ),
              ),
            ],
          ),
        ),
        Spacer(),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: getProportionateScreenWidth(8),
            vertical: getProportionateScreenHeight(4),
          ),
          decoration: BoxDecoration(
            color: property.propertyType == 'sale' 
                ? Colors.green.withOpacity(0.1)
                : Colors.blue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            property.propertyType == 'sale' ? 'للبيع' : 'للإيجار',
            style: TextStyle(
              fontSize: getProportionateScreenWidth(12),
              fontWeight: FontWeight.w600,
              color: property.propertyType == 'sale' ? Colors.green : Colors.blue,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      property.title,
      style: TextStyle(
        fontSize: getProportionateScreenWidth(16),
        fontWeight: FontWeight.bold,
        color: kTextColor,
        height: 1.3,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildLocation(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: getProportionateScreenWidth(8),
        vertical: getProportionateScreenHeight(4),
      ),
      decoration: BoxDecoration(
        color: kPrimaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: kPrimaryColor.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.location_on,
            size: getProportionateScreenWidth(16),
            color: kPrimaryColor,
          ),
          SizedBox(width: getProportionateScreenWidth(4)),
          Flexible(
            child: Text(
              property.location,
              style: TextStyle(
                fontSize: getProportionateScreenWidth(12),
                fontWeight: FontWeight.w500,
                color: kPrimaryColor,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetails(BuildContext context) {
    return Row(
      children: [
        _buildDetailIcon(
          Icons.bed,
          '${property.bedrooms}',
          context,
        ),
        SizedBox(width: getProportionateScreenWidth(16)),
        _buildDetailIcon(
          Icons.bathtub,
          '${property.bathrooms}',
          context,
        ),
        SizedBox(width: getProportionateScreenWidth(16)),
        _buildDetailIcon(
          Icons.square_foot,
          '${property.area.toInt()}',
          context,
        ),
        Spacer(),
        _buildDetailIcon(
          Icons.star,
          '${property.rating}',
          context,
          color: Colors.amber,
        ),
      ],
    );
  }

  Widget _buildDetailIcon(IconData icon, String text, BuildContext context, {Color? color}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: getProportionateScreenWidth(16),
          color: color ?? kSecondaryColor,
        ),
        SizedBox(width: getProportionateScreenWidth(4)),
        Text(
          text,
          style: TextStyle(
            fontSize: getProportionateScreenWidth(12),
            fontWeight: FontWeight.w500,
            color: color ?? kSecondaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildPriceAndRating(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: getProportionateScreenWidth(12),
              vertical: getProportionateScreenHeight(8),
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [kPrimaryColor, kPrimaryColor.withOpacity(0.8)],
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: kPrimaryColor.withOpacity(0.3),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Text(
              '${_formatPrice(property.price)} ${property.currency}',
              style: TextStyle(
                color: Colors.white,
                fontSize: getProportionateScreenWidth(16),
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        SizedBox(width: getProportionateScreenWidth(12)),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: getProportionateScreenWidth(8),
            vertical: getProportionateScreenHeight(6),
          ),
          decoration: BoxDecoration(
            color: Colors.amber.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.star,
                size: getProportionateScreenWidth(16),
                color: Colors.amber,
              ),
              SizedBox(width: getProportionateScreenWidth(4)),
              Text(
                '${property.rating}',
                style: TextStyle(
                  fontSize: getProportionateScreenWidth(14),
                  fontWeight: FontWeight.w600,
                  color: Colors.amber.shade700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatPrice(double price) {
    if (price >= 1000000) {
      return '${(price / 1000000).toStringAsFixed(1)}M';
    } else if (price >= 1000) {
      return '${(price / 1000).toStringAsFixed(1)}K';
    } else {
      return price.toStringAsFixed(0);
    }
  }
}
