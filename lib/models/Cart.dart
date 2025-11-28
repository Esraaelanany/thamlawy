import 'package:flutter/material.dart';

import 'Product.dart';

class Cart {
  final Property property;
  final int numOfItem;

  Cart({required this.property, required this.numOfItem});
}

// Demo data for our cart

List<Cart> demoCarts = [
  Cart(property: demoProperties[0], numOfItem: 2),
  Cart(property: demoProperties[1], numOfItem: 1),
  Cart(property: demoProperties[3], numOfItem: 1),
];
