import 'package:flutter/cupertino.dart';

import '../model/CartItem.dart';
import '../model/variant_model.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  List<CartItem> get items => _items;
  int get totalItems =>
      _items.fold(0, (sum, item) => sum + item.quantity);
  double get totalPrice =>
      _items.fold(0, (sum, item) => sum + item.variant.price * item.quantity);

  void addToCart(Variant variant) {
    final index = _items.indexWhere((e) => e.variant.id == variant.id);

    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(variant: variant));
    }
    notifyListeners();
  }
  void increaseQty(String variantId) {
    final item = _items.firstWhere((e) => e.variant.id == variantId);
    item.quantity++;
    notifyListeners();
  }
  void decreaseQty(String variantId) {
    final item = _items.firstWhere((e) => e.variant.id == variantId);
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.removeWhere((e) => e.variant.id == variantId);
    }
    notifyListeners();
  }
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}