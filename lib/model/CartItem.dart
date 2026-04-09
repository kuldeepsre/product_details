import 'package:online_shop/model/variant_model.dart';

import 'package:flutter/material.dart';


class CartItem {
  final Variant variant;
  int quantity;

  CartItem({required this.variant, this.quantity = 1});
}

